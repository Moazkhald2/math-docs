// ============================================================
// Convert math-docs exam JSON → Exam-Canvas data.json format
// Usage: node convert-to-exam-canvas.mjs [input.json] [output.json]
// ============================================================
// Exam-Canvas: https://github.com/simplearyan/exam-canvas
// Format: { examData: [{id, name, code, duration, totalMarks, questions}],
//           mockExams: [{id, name, subjectIds, ...}] }
// ============================================================

import { readFileSync, writeFileSync, existsSync } from "fs";
import { resolve, dirname, basename } from "path";
import { fileURLToPath } from "url";

const __dirname = dirname(fileURLToPath(import.meta.url));

const inputPath = process.argv[2] || resolve(__dirname, "sample-exam.json");
const outputPath = process.argv[3] || resolve(__dirname, "data.json");

function convert(input) {
  const subjectId = basename(inputPath, ".json").replace(/[^a-z0-9]/gi, "").toLowerCase().slice(0, 10) || "exam";

  const examData = [{
    id: subjectId,
    name: input.examTitle || "Exam",
    code: (input.examTitle || "EXAM").toUpperCase().replace(/\s+/g, "-").slice(0, 20),
    duration: input.examTime || 30,
    totalMarks: input.questions ? input.questions.length * 4 : 0,
    questions: (input.questions || []).map((q, i) => ({
      id: i + 1,
      text: q.question || "",
      options: q.options || [],
      answer: q.correctAnswer ?? 0,
      solution: q.explanation || "",
    })),
  }];

  const mockExams = [{
    id: `mock_${subjectId}`,
    name: input.examTitle || "Practice Exam",
    examCode: `${subjectId.toUpperCase()}-MOCK`,
    examType: "Mock Practice",
    subjectIds: [subjectId],
    submissionRule: "anytime",
  }];

  return { examData, mockExams, whiteboardData: {} };
}

if (!existsSync(inputPath)) {
  console.error(`Input not found: ${inputPath}`);
  process.exit(1);
}

const input = JSON.parse(readFileSync(inputPath, "utf-8"));
const output = convert(input);
writeFileSync(outputPath, JSON.stringify(output, null, 2));
console.log(`Converted ${inputPath} → ${outputPath}`);
console.log(`  Subjects: ${output.examData.length}`);
console.log(`  Questions: ${output.examData.reduce((s, e) => s + e.questions.length, 0)}`);
console.log(`  Mock exams: ${output.mockExams.length}`);

// Usage instructions
console.log(`\n---`);
console.log(`To use with Exam-Canvas:`);
console.log(`  1. Clone https://github.com/simplearyan/exam-canvas`);
console.log(`  2. Replace public/data.json with this output`);
console.log(`  3. npm install && npm run dev`);
