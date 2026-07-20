# Interactive Exams

This directory contains interactive, self-grading exam files powered by [Open-Exam-Application](https://github.com/worakorn/Open-Exam-Application).

## How to Use

1. Open `index.html` in a browser (no server needed)
2. Click "Load from URL" or "Browse File" to load a JSON question bank
3. Take the exam with auto-grading and performance analytics

## Creating Exam Questions

Create a `.json` file with this structure:

```json
{
  "examTitle": "Algebra Fundamentals - Practice Test",
  "examDescription": "Test your knowledge of basic algebra concepts",
  "examTime": 30,
  "questions": [
    {
      "question": "Solve for x: 3x + 7 = 22",
      "options": ["x = 3", "x = 5", "x = 7", "x = 15"],
      "correctAnswer": 1,
      "explanation": "3x + 7 = 22 → 3x = 15 → x = 5"
    }
  ]
}
```

### Question Format

| Field | Type | Description |
|-------|------|-------------|
| `question` | string | The question text (supports HTML/CSS) |
| `options` | array | 4 answer choices |
| `correctAnswer` | integer | Index of correct answer (0-based) |
| `explanation` | string | Optional: shown after answering |

## Sample Files

- `sample-exam.json` — A 10-question algebra fundamentals test
