import test from "node:test";
import assert from "node:assert/strict";
import { spawn } from "node:child_process";
import { readFileSync } from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const serverDir = path.resolve(__dirname, "..");
const repoRoot = path.resolve(serverDir, "..");
const pkg = JSON.parse(readFileSync(path.join(serverDir, "package.json"), "utf8"));
const metadata = JSON.parse(
  readFileSync(path.join(repoRoot, "scripts", ".catalog", "metadata.json"), "utf8")
);
const knownPath = `scripts/${metadata.scripts[0].path}`;

async function startServer() {
  const proc = spawn(process.execPath, ["build/index.js"], {
    cwd: serverDir,
    stdio: ["pipe", "pipe", "pipe"],
  });
  let buffer = "";
  let nextId = 1;
  const pending = new Map();

  proc.stdout.setEncoding("utf8");
  proc.stdout.on("data", (chunk) => {
    buffer += chunk;
    let newline;
    while ((newline = buffer.indexOf("\n")) >= 0) {
      const line = buffer.slice(0, newline).trim();
      buffer = buffer.slice(newline + 1);
      if (!line) continue;
      let message;
      try {
        message = JSON.parse(line);
      } catch {
        continue;
      }
      if (message.id && pending.has(message.id)) {
        const resolve = pending.get(message.id);
        pending.delete(message.id);
        resolve(message);
      }
    }
  });
  proc.stderr.resume();

  function request(method, params = {}) {
    const id = nextId++;
    return new Promise((resolve, reject) => {
      const timer = setTimeout(() => {
        pending.delete(id);
        reject(new Error(`Timed out waiting for ${method}`));
      }, 15000);
      pending.set(id, (message) => {
        clearTimeout(timer);
        resolve(message);
      });
      proc.stdin.write(JSON.stringify({ jsonrpc: "2.0", id, method, params }) + "\n");
    });
  }

  async function callTool(name, args = {}) {
    const response = await request("tools/call", { name, arguments: args });
    assert.ok(response.result, `expected result for ${name}: ${JSON.stringify(response)}`);
    const text = response.result.content?.[0]?.text ?? "";
    let json = null;
    if (!response.result.isError) {
      try {
        json = JSON.parse(text);
      } catch {
        // leave json null for non-JSON responses
      }
    }
    return { isError: Boolean(response.result.isError), text, json };
  }

  async function close() {
    if (proc.exitCode === null) {
      const exited = new Promise((resolve) => proc.once("exit", resolve));
      proc.kill();
      await exited;
    }
  }

  const init = await request("initialize", {
    protocolVersion: "2024-11-05",
    capabilities: {},
    clientInfo: { name: "mcp-tests", version: "1.0.0" },
  });
  assert.ok(init.result, `initialize failed: ${JSON.stringify(init)}`);
  return { request, callTool, close, init };
}

test("initialize reports package version and capabilities", async () => {
  const client = await startServer();
  try {
    assert.equal(client.init.result.serverInfo.name, "bug-free-umbrella");
    assert.equal(client.init.result.serverInfo.version, pkg.version);
    assert.ok(client.init.result.capabilities.tools);
    assert.ok(client.init.result.capabilities.resources);
    assert.ok(client.init.result.capabilities.prompts);
  } finally {
    await client.close();
  }
});

test("tools/list exposes the five catalog tools", async () => {
  const client = await startServer();
  try {
    const response = await client.request("tools/list");
    const names = response.result.tools.map((tool) => tool.name).sort();
    assert.deepEqual(names, [
      "get_script",
      "get_script_help",
      "list_categories",
      "search_scripts",
      "validate_script",
    ]);
    const search = response.result.tools.find((tool) => tool.name === "search_scripts");
    const getScript = response.result.tools.find((tool) => tool.name === "get_script");
    assert.equal(search.inputSchema.properties.limit.type, "integer");
    assert.equal(getScript.inputSchema.properties.startLine.type, "integer");
    assert.equal(getScript.inputSchema.properties.lineCount.type, "integer");
  } finally {
    await client.close();
  }
});

test("list_categories reports the full catalog inventory", async () => {
  const client = await startServer();
  try {
    const { isError, json } = await client.callTool("list_categories");
    assert.equal(isError, false);
    assert.equal(json.totalScripts, 381);
    assert.equal(json.totalDomains, 8);
    assert.equal(json.domains.length, 8);
    const sum = json.domains.reduce((total, domain) => total + domain.count, 0);
    assert.equal(sum, json.totalScripts);
  } finally {
    await client.close();
  }
});

test("search_scripts respects query, category and limit", async () => {
  const client = await startServer();
  try {
    const limited = await client.callTool("search_scripts", { query: "compliance", limit: 3 });
    assert.equal(limited.isError, false);
    assert.ok(limited.json.length > 0 && limited.json.length <= 3);
    for (const entry of limited.json) {
      assert.ok(entry.path.startsWith("scripts/"));
      assert.ok(entry.path.endsWith(".ps1"));
    }

    const byCategory = await client.callTool("search_scripts", {
      query: "audit",
      category: "security",
      limit: 5,
    });
    assert.equal(byCategory.isError, false);
    assert.ok(byCategory.json.length > 0);
    for (const entry of byCategory.json) {
      assert.equal(entry.category, "security");
    }

    const none = await client.callTool("search_scripts", { query: "zzzz-no-such-script-zzzz" });
    assert.equal(none.isError, false);
    assert.deepEqual(none.json, []);
  } finally {
    await client.close();
  }
});

test("get_script returns preview and help for a catalogued script", async () => {
  const client = await startServer();
  try {
    const { isError, json } = await client.callTool("get_script", { path: knownPath });
    assert.equal(isError, false);
    assert.equal(json.path, knownPath);
    assert.ok(json.lineCount > 0);
    assert.equal(json.lineCount, json.returnedLines);
    assert.ok(json.preview.includes(".SYNOPSIS") || json.helpBlock?.includes(".SYNOPSIS"));
  } finally {
    await client.close();
  }
});

test("get_script returns the complete multi-line synopsis", async () => {
  const client = await startServer();
  try {
    const ssmsPath = "scripts/endpoints/remediation/winget/development/SSMS/Invoke-WingetSSMS.ps1";
    const { isError, json } = await client.callTool("get_script", { path: ssmsPath });
    assert.equal(isError, false);
    assert.match(json.synopsis, /Remediations\.$/);
  } finally {
    await client.close();
  }
});

test("get_script paginates with startLine and lineCount", async () => {
  const client = await startServer();
  try {
    const full = await client.callTool("get_script", { path: knownPath });
    assert.equal(full.isError, false);
    const raw = readFileSync(path.join(repoRoot, knownPath), "utf8");
    const physicalLines = raw.split(/\r?\n/).length - (raw.endsWith("\n") ? 1 : 0);
    assert.equal(full.json.totalLines, physicalLines);
    assert.equal(full.json.startLine, 1);
    assert.equal(full.json.hasMoreBefore, false);
    assert.ok(full.json.returnedLines > 0);
    assert.equal(full.json.endLine, full.json.returnedLines);
    assert.equal(full.json.lineCount, full.json.returnedLines);

    const page = await client.callTool("get_script", { path: knownPath, startLine: 2, lineCount: 3 });
    assert.equal(page.isError, false);
    assert.equal(page.json.startLine, 2);
    assert.equal(page.json.returnedLines, 3);
    assert.equal(page.json.lineCount, 3);
    assert.equal(page.json.endLine, 4);
    assert.equal(page.json.preview.split("\n").length, 3);
    assert.equal(page.json.hasMoreBefore, true);
    assert.equal(page.json.hasMoreAfter, true);
    assert.equal(page.json.truncated, true);
    assert.equal(page.json.totalLines, full.json.totalLines);

    const tail = await client.callTool("get_script", {
      path: knownPath,
      startLine: full.json.totalLines,
      lineCount: 5,
    });
    assert.equal(tail.isError, false);
    assert.equal(tail.json.startLine, full.json.totalLines);
    assert.equal(tail.json.endLine, full.json.totalLines);
    assert.equal(tail.json.returnedLines, 1);
    assert.equal(tail.json.lineCount, 1);
    assert.ok(tail.json.preview.trim().length > 0);
    assert.equal(tail.json.hasMoreAfter, false);
    assert.equal(tail.json.truncated, false);
  } finally {
    await client.close();
  }
});

test("get_script rejects startLine beyond EOF and canonicalizes valid input paths", async () => {
  const client = await startServer();
  try {
    const full = await client.callTool("get_script", { path: knownPath });
    const beyond = await client.callTool("get_script", {
      path: knownPath,
      startLine: full.json.totalLines + 1,
      lineCount: 5,
    });
    assert.equal(beyond.isError, true);
    assert.match(beyond.text, /exceeds totalLines/);

    const backslashPath = knownPath.replace(/\//g, "\\");
    const backslashResult = await client.callTool("get_script", { path: backslashPath });
    assert.equal(backslashResult.isError, false);
    assert.equal(backslashResult.json.path, knownPath);
    assert.equal(backslashResult.json.name, path.posix.basename(knownPath, ".ps1"));

    const relativePart = knownPath.replace(/^scripts\//, "");
    const dottedPath = `scripts/cloud/../${relativePart}`;
    const dottedResult = await client.callTool("get_script", { path: dottedPath });
    assert.equal(dottedResult.isError, false);
    assert.equal(dottedResult.json.path, knownPath);
    assert.equal(dottedResult.json.name, path.posix.basename(knownPath, ".ps1"));
  } finally {
    await client.close();
  }
});

test("get_script rejects invalid pagination parameters", async () => {
  const client = await startServer();
  try {
    for (const args of [
      { path: knownPath, startLine: 0 },
      { path: knownPath, lineCount: 0 },
      { path: knownPath, lineCount: 501 },
      { path: knownPath, startLine: 1.5 },
    ]) {
      const result = await client.callTool("get_script", args);
      assert.equal(result.isError, true, `expected rejection for ${JSON.stringify(args)}`);
    }
  } finally {
    await client.close();
  }
});

test("script path validation rejects traversal, non-ps1 and missing files", async () => {
  const client = await startServer();
  try {
    const badPaths = [
      "../package.json",
      "scripts/../package.json",
      "scripts/.catalog/metadata.json",
      "/etc/passwd",
      "scripts/../outside.ps1",
      "scripts/does-not-exist.ps1",
    ];
    for (const badPath of badPaths) {
      const result = await client.callTool("get_script", { path: badPath });
      assert.equal(result.isError, true, `expected rejection for ${badPath}`);
    }
  } finally {
    await client.close();
  }
});

test("get_script_help and validate_script work on a catalogued script", async () => {
  const client = await startServer();
  try {
    const help = await client.callTool("get_script_help", { path: knownPath });
    assert.equal(help.isError, false);
    assert.ok(help.json.help.includes(".SYNOPSIS"));

    const validation = await client.callTool("validate_script", { path: knownPath });
    assert.equal(validation.isError, false);
    assert.equal(typeof validation.json.passed, "boolean");
    assert.equal(validation.json.checks.hasSynopsis, true);
  } finally {
    await client.close();
  }
});

test("resources and prompts are advertised and served", async () => {
  const client = await startServer();
  try {
    const resources = await client.request("resources/list");
    assert.equal(resources.result.resources[0].uri, "catalog://scripts");

    const catalog = await client.request("resources/read", { uri: "catalog://scripts" });
    const entries = JSON.parse(catalog.result.contents[0].text);
    assert.equal(entries.length, 381);

    const prompts = await client.request("prompts/list");
    assert.ok(prompts.result.prompts.some((prompt) => prompt.name === "find-script"));

    const prompt = await client.request("prompts/get", {
      name: "find-script",
      arguments: { task: "audit devices", domain: "intune" },
    });
    assert.match(prompt.result.messages[0].content.text, /audit devices/);

    const missingTask = await client.request("prompts/get", {
      name: "find-script",
      arguments: {},
    });
    assert.equal(missingTask.error?.code, -32602);

    const unknownPrompt = await client.request("prompts/get", { name: "nope" });
    assert.equal(unknownPrompt.error?.code, -32602);

    const unknownResource = await client.request("resources/read", { uri: "catalog://nope" });
    assert.equal(unknownResource.error?.code, -32602);
  } finally {
    await client.close();
  }
});

test("unknown tool returns an error result", async () => {
  const client = await startServer();
  try {
    const result = await client.callTool("not_a_tool", {});
    assert.equal(result.isError, true);
    assert.match(result.text, /Unknown tool: not_a_tool/);
  } finally {
    await client.close();
  }
});
