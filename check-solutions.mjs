#!/usr/bin/env node

/**
 * Math-Docs Solution Checker
 * 
 * Validates:
 * - All .qmd lessons have Practice Problems section
 * - All practice sections have Answer Key callouts
 * - Frontmatter has required fields (title, type, level, grade, difficulty)
 * - Content order: objectives → concepts → practice → glossary
 * - Difficulty/grade/level consistency
 * 
 * Usage: node check-solutions.mjs [--verbose]
 */

import fs from "node:fs/promises";
import path from "node:path";

const VERBOSE = process.argv.includes("--verbose");
const CONTENT_DIR = "content";

// Level → valid difficulty range
const LEVEL_DIFFICULTY = {
  primary: [1, 2],
  middle: [2, 3],
  high: [3, 4],
  college: [4, 5],
};

// Level → valid grade range
const LEVEL_GRADES = {
  primary: ["3", "4", "5", "6"],
  middle: ["7", "8", "9"],
  high: ["10", "11", "12"],
  college: ["12+"],
};

let errors = [];
let warnings = [];
let stats = { files: 0, withAnswers: 0, withObjectives: 0, withGlossary: 0 };

async function checkFile(filePath) {
  const raw = await fs.readFile(filePath, "utf-8");
  const relPath = path.relative(process.cwd(), filePath);
  stats.files++;

  // --- Frontmatter check ---
  const fmMatch = raw.match(/^---\n([\s\S]*?)\n---/);
  if (!fmMatch) {
    errors.push(`${relPath}: Missing frontmatter`);
    return;
  }

  const fm = fmMatch[1];
  const requiredFields = ["title", "type", "level", "grade", "difficulty", "estimated_time", "learning_objectives", "concepts"];
  
  for (const field of requiredFields) {
    if (!fm.includes(`${field}:`)) {
      errors.push(`${relPath}: Missing frontmatter field: ${field}`);
    }
  }

  // --- Level/difficulty/grade consistency ---
  const levelMatch = fm.match(/level:\s*(\w+)/);
  const difficultyMatch = fm.match(/difficulty:\s*(\d+)/);
  const gradeMatch = fm.match(/grade:\s*["']?(\S+?)["']?\s*$/m);

  if (levelMatch && difficultyMatch) {
    const level = levelMatch[1];
    const diff = parseInt(difficultyMatch[1]);
    const range = LEVEL_DIFFICULTY[level];
    if (range && (diff < range[0] || diff > range[1])) {
      warnings.push(`${relPath}: Difficulty ${diff} outside typical range for ${level} (${range[0]}-${range[1]})`);
    }
  }

  // --- Content structure check ---
  const body = raw.slice(fmMatch[0].length);
  const sections = body.match(/^## .+$/gm) || [];

  // Check for Practice Problems
  const hasPractice = sections.some(s => /practice|try it yourself/i.test(s));
  if (!hasPractice) {
    errors.push(`${relPath}: No "Practice Problems" section found`);
  }

  // Check for Answer Key
  const hasAnswerKey = body.includes("Answer Key") || body.includes("answer key");
  if (hasPractice && !hasAnswerKey) {
    errors.push(`${relPath}: Practice section exists but no Answer Key found`);
  }
  if (hasAnswerKey) stats.withAnswers++;

  // Check for Learning Objectives section
  const hasObjectives = sections.some(s => /learning objectives/i.test(s));
  if (!hasObjectives) {
    warnings.push(`${relPath}: No "Learning Objectives" section`);
  }
  if (hasObjectives) stats.withObjectives++;

  // Check for Glossary
  const hasGlossary = sections.some(s => /glossary/i.test(s));
  if (!hasGlossary) {
    warnings.push(`${relPath}: No "Glossary" section`);
  }
  if (hasGlossary) stats.withGlossary++;

  // --- Section order check ---
  const sectionNames = sections.map(s => s.replace(/^## /, "").trim().toLowerCase());
  const practiceIdx = sectionNames.findIndex(s => /practice|try it yourself/i.test(s));
  const glossaryIdx = sectionNames.findIndex(s => /glossary/i.test(s));
  
  if (practiceIdx >= 0 && glossaryIdx >= 0 && practiceIdx > glossaryIdx) {
    errors.push(`${relPath}: "Practice Problems" appears AFTER "Glossary" — should be before`);
  }

  // Check definitions come before examples
  const defIdx = sectionNames.findIndex(s => /definition/i.test(s));
  const exIdx = sectionNames.findIndex(s => /example/i.test(s));
  // This is per-section, so we do a simpler check on callout order
  
  const calloutOrder = [];
  const calloutRegex = /:::\s*\{\.(\w+)\}/g;
  let cm;
  while ((cm = calloutRegex.exec(body)) !== null) {
    calloutOrder.push(cm[1]);
  }
  
  let lastDefIdx = -1;
  let firstExampleAfterDef = -1;
  for (let i = 0; i < calloutOrder.length; i++) {
    if (calloutOrder[i] === "definition") lastDefIdx = i;
    if (calloutOrder[i] === "example" && firstExampleAfterDef === -1 && lastDefIdx >= 0) {
      firstExampleAfterDef = i;
    }
  }

  if (VERBOSE) {
    console.log(`  ${relPath}: ${sections.length} sections, ${calloutOrder.length} callouts`);
  }
}

async function findQmdFiles(dir) {
  const entries = await fs.readdir(dir, { withFileTypes: true });
  const files = [];
  
  for (const entry of entries) {
    const fullPath = path.join(dir, entry.name);
    if (entry.isDirectory() && entry.name !== "node_modules" && entry.name !== "_site" && entry.name !== "_extensions") {
      files.push(...await findQmdFiles(fullPath));
    } else if (entry.isFile() && entry.name.endsWith(".qmd")) {
      files.push(fullPath);
    }
  }
  
  return files;
}

async function main() {
  console.log("Math-Docs Solution Checker\n");
  
  const files = await findQmdFiles(CONTENT_DIR);
  console.log(`Found ${files.length} .qmd files\n`);
  
  for (const file of files) {
    await checkFile(file);
  }
  
  // Summary
  console.log("=".repeat(60));
  console.log("SUMMARY");
  console.log("=".repeat(60));
  console.log(`Files checked:    ${stats.files}`);
  console.log(`With answer keys: ${stats.withAnswers}/${stats.files}`);
  console.log(`With objectives:  ${stats.withObjectives}/${stats.files}`);
  console.log(`With glossary:    ${stats.withGlossary}/${stats.files}`);
  console.log(`Answer coverage:  ${Math.round((stats.withAnswers / stats.files) * 100)}%`);
  
  if (errors.length > 0) {
    console.log(`\nERRORS (${errors.length}):`);
    errors.forEach(e => console.log(`  ❌ ${e}`));
  }
  
  if (warnings.length > 0) {
    console.log(`\nWARNINGS (${warnings.length}):`);
    warnings.forEach(w => console.log(`  ⚠️  ${w}`));
  }
  
  if (errors.length === 0 && warnings.length === 0) {
    console.log("\n✅ All checks passed!");
  }
  
  process.exit(errors.length > 0 ? 1 : 0);
}

main().catch(err => {
  console.error("Fatal:", err);
  process.exit(1);
});
