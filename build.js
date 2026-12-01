const { transformSync } = require("@swc/core");
const { writeFileSync } = require("node:fs");

const { code } = transformSync("const greet = (name: string) => `hi ${name}`;", {
  jsc: { parser: { syntax: "typescript" } },
});
console.log("SWC native binding loaded:", code);
writeFileSync("public/index.html", `<pre>${code}</pre>\n`);
