# Week 6 Submission — Assignment 6

## Course-platform entry

- **Fork URL:** https://github.com/AbdallaShaker/sierra-method
- **Branch:** `week6-assignment6`
- **Commit hash:** the latest commit on `week6-assignment6`, given in the
  course-platform submission. A commit cannot contain its own hash.
- **Report:** `coursework/week6/ASSIGNMENT6_REPORT.md`

The report links the remaining required items:

| Item | Path |
| --- | --- |
| Screen capture | `coursework/week6/assignment6/screenshots/workspace.png` |
| Answer comparison | `coursework/week6/assignment6/COMPARISON.md` |
| Skill observations | `coursework/week6/assignment6/SKILL_OBSERVATIONS.md` |
| Chat logs | `coursework/week6/assignment6/runs/` (`W.jsonl` for the read/write session; `B.jsonl` and `C.jsonl` for the comparison) |

## Short reflection

Week 6 showed why agent results have to be checked against the model, and why
my own queries need the same check. The agent and my manual reading both found
two connection-direction violations that my Week 5 conformance query had
reported as zero. The cause was SPARQL scoping inside the query's UNION
branches.

The write exercise separated three kinds of checking:

- **Syntax:** the ownerless test port passed lint.
- **Logic:** it passed OWL reasoning.
- **Method completeness:** it failed the SHACL ownership rule.

The invalid port was removed. The final model contains only the two reviewed
ports and passes lint, SHACL validation, and OWL reasoning.
