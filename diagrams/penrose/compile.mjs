// Penrose compile — uses jsdom without native canvas (works for SVG generation)
import { JSDOM } from "jsdom";
import { readFileSync, writeFileSync } from "fs";
import { resolve, dirname } from "path";
import { fileURLToPath } from "url";

const __dirname = dirname(fileURLToPath(import.meta.url));

// Setup minimal DOM before loading Penrose
const dom = new JSDOM("<!DOCTYPE html><html><body></body></html>", {
  url: "http://localhost",
  pretendToBeVisual: false,
});
global.document = dom.window.document;
global.window = dom.window;
global.Node = dom.window.Node;
global.Element = dom.window.Element;
global.SVGElement = dom.window.SVGElement;

const penrose = await import("@penrose/core");

async function main() {
  const dsl = readFileSync(resolve(__dirname, "venn.dsl"), "utf-8");
  const sub = readFileSync(resolve(__dirname, "venn.sub"), "utf-8");
  const sty = readFileSync(resolve(__dirname, "venn.sty"), "utf-8");

  console.log("Compiling...");
  const compiled = await penrose.compile({
    substance: sub, style: sty, domain: dsl, variation: "venn",
  });
  if (compiled.isErr()) {
    console.error("Failed:", penrose.showError(compiled.error));
    process.exit(1);
  }

  let state = compiled.value;
  console.log("Optimizing...");
  let i = 0;
  while (!penrose.isOptimized(state) || !penrose.finalStage(state)) {
    if (penrose.isOptimized(state)) state = penrose.nextStage(state);
    const res = penrose.step(state, { until: () => i++ >= 10 });
    if (res.isErr()) {
      console.error("Step failed:", penrose.showError(res.error));
      process.exit(1);
    }
    state = res.value;
    i++;
  }

  console.log("Rendering SVG...");
  const svgEl = await penrose.toSVG(state, (p) => p, "penrose", false);
  const svg = svgEl.outerHTML;
  writeFileSync(resolve(__dirname, "venn.svg"), svg);
  console.log(`Wrote venn.svg (${svg.length} bytes)`);
}

main().catch((err) => {
  console.error("Failed:", err.message);
  process.exit(1);
});
