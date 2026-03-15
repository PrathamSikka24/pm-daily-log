# pm-daily-log

> Pratham Sikka's 10-week PM job switch tracker. Built in public.

## What this is

A systematic daily logging system for a 10-week PM job switch. Every commit is a day of work. The green squares don't lie.

**Live tracker:** [prathamSikka.github.io/pm-daily-log](https://prathamsikka.github.io/pm-daily-log)

---

## Structure

```
pm-daily-log/
├── docs/
│   └── index.html          ← Live habit tracker (GitHub Pages)
├── logs/
│   ├── template.md         ← Daily log template
│   └── YYYY-MM-DD.md       ← One file per day
├── week-reviews/
│   └── week-01.md          ← Sunday review per week
├── reading-notes/
│   └── torres-continuous-discovery.md
├── .github/
│   └── workflows/
│       ├── daily-log.yml   ← Auto-creates log Issue at 6 AM IST
│       └── weekly-review.yml ← Auto-creates review Issue Sunday
├── log.sh                  ← One command to log and commit
└── README.md
```

---

## Daily ritual (90 seconds)

```bash
bash log.sh
```

This creates `logs/YYYY-MM-DD.md`, opens it, and after you fill it in, commits and pushes automatically. One green square, every day.

---

## GitHub Projects setup

1. Go to the **Projects** tab in this repo
2. New project → **Board** view
3. Columns: `This Week` · `In Progress` · `Done` · `Blocked`
4. Labels to create: `week-1` through `week-10`, `application`, `content`, `interview-prep`, `networking`, `daily-log`, `weekly-review`
5. Each week, create Issues for that week's tasks. Close them as you complete them.

---

## GitHub Actions

Two workflows run automatically:

| Workflow | Schedule | What it creates |
|----------|----------|-----------------|
| `daily-log.yml` | 6:00 AM IST, every day | Pre-formatted daily log Issue |
| `weekly-review.yml` | 8:30 AM IST, every Sunday | Weekly review Issue with all metrics |

To enable: Go to repo Settings → Actions → Allow all actions.

---

## The 10-week goal

Land a PM role at a Series A–C fintech startup in India.

**Target domain:** Fintech  
**Start date:** March 15, 2026  
**Target:** June 2026

---

*Built from scratch during Week 1. Documenting everything.*
