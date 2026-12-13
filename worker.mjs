import { compile, loadRuntime } from "./engine/runtime.mjs";
const names = ["read","write","net","env","run","ffi","sys","import"];
for (const name of names) {
  if ((await Deno.permissions.query({name})).state !== "denied") throw Error("bad permissions");
}
globalThis.process = undefined; // select Emscripten's web environment
globalThis.window = globalThis;
const bytes = new Uint8Array(await new Response(Deno.stdin.readable).arrayBuffer());
const t0 = performance.now();
const wasmModule = await WebAssembly.compile(bytes.subarray(0,15266329));
const assets = await loadRuntime(bytes.subarray(15266329,31180831));
const source = new TextDecoder("utf-8",{fatal:true}).decode(bytes.subarray(31180831));
const t1 = performance.now();
let logBytes = 0;
const r = await compile(source,{assets, wasmModule, format:["svg","midi"],
  onLog(s){ if ((logBytes += 1+s.length)>65536) throw Error("log quota"); }});
const t2 = performance.now();
let total = 0;
const files = [];
if (!r.exitCode) {
  for (const [name,buf] of Object.entries(r.files)) {
    if (files.length>=9 || (total+=buf.length)>8388608) throw Error("output quota");
    files.push([name,buf.toBase64()]);
  }
}
console.log(JSON.stringify({code:r.exitCode,logs:r.logs.join("\n").slice(-2048),files,
  load_ms:Math.round(t1-t0),compile_ms:Math.round(t2-t1)}));



