---
title: "Automating Monthly Official Statistics"
author: "Aditya Zarekar"
revealjs:
  theme: simple
  transition: fade
---

# Slide 1

**Goal**: reproducible, auditable monthly statistics pipeline.

---

# Slide 2

**Architecture**
- targets pipeline
- renv + Docker
- DB/API ingestion → ETL → validation → report → archive

---

# Slide 3

**QA & Governance**
- unit tests
- validation rules
- audit logs

---

# Slide 4

**Deployment & Monitoring**
- CI
- scheduler
- alerts

---

# Slide 5

**Demo**
1. Run script
2. Show outputs
3. Logs & tests
