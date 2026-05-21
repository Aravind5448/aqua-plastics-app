# Aqua Plastics — Automated Inspection Logging System

## Overview
A full-stack system combining **Flutter mobile app** (shop floor workers), **Firebase** (free backend), and **Paperclip** (AI agent orchestration) to automate quality inspection logging at Aqua Plastics.

---

## 1. Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                  Paperclip (Self-hosted)                     │
│  ┌──────────┐  ┌──────────────┐  ┌───────────────────┐     │
│  │   CEO     │  │ Quality Mgr  │  │ Production Super  │     │
│  │ (Claude)  │  │ (OpenClaw)   │  │ (Codex)           │     │
│  └────┬─────┘  └──────┬───────┘  └────────┬──────────┘     │
│       └───────────────┼──────────────────┘                  │
│                       │ Webhook / REST                      │
└───────────────────────┼─────────────────────────────────────┘
                        │
              ┌─────────┴─────────┐
              │   Firebase         │
              │  ┌───────────────┐ │
              │  │  Firestore    │ │
              │  │  Auth         │ │
              │  │  Storage      │ │
              │  │  Functions    │ │
              │  └───────────────┘ │
              └─────────┬─────────┘
                        │
              ┌─────────┴─────────┐
              │  Flutter Mobile   │
              │  App (Workers)    │
              └───────────────────┘
```

## 2. Data Model (Firestore)

### `machines/` — Read-only config
```
{
  id: "AIMM002",
  name: "SJ 120",
  active: true
}
```

### `inspections/` — Each inspection session
```
{
  id: "auto-generated",
  machineId: "AIMM002",
  machineName: "SJ 120",
  date: "2026-05-21",
  shift: "08-20",
  workerId: "user_abc",
  partName: "Impeller 131mm",
  partNumber: "IMP-131",
  material: "PPO",
  color: "Black",
  cavity: 2,
  partWeight: 68,
  runnerWeight: 5,
  overallWeight: 73,
  sampleSize: "Single",
  status: "draft" | "submitted" | "reviewed",
  submittedAt: timestamp,
  paperclipReviewed: false,
  changeovers: [
    {
      partName: "Diffuser R3",
      material: "Plastic",
      color: "White",
      cavity: 1,
      changeTime: "10:30",
      partWeight: 35,
      runnerWeight: 3,
      overallWeight: 38
    }
  ],
  hourlyChecks: {
    "08-09": { shortFill: "ok", flash: "ok", sinkMark: "na", ... },
    "09-10": { ... },
    ...
  },
  checkpoints: [
    { name: "Short Fill", hour08: "ok", hour09: "na", ... remarks: "" },
    ...
  ],
  okCount: 180,
  naCount: 24,
  commonRemarks: "Machine running smoothly"
}
```

### `workers/` — User profiles
```
{
  id: "auth_uid",
  name: "Siva",
  role: "operator" | "supervisor",
  phone: "+91...",
  machineAccess: ["AIMM002", "AIMM005", ...]
}
```

## 3. Flutter App Screens (Worker-Focused)

### Screen 1: Login
- Phone number auth (OTP)
- PIN-based for offline workers
- Big buttons, simple UI

### Screen 2: Dashboard (Home)
- Big date picker
- "New Inspection" button (huge, colored)
- "My Reports" list
- Machine selector with images/icons

### Screen 3: New Inspection
- **Step 1**: Select Machine (big cards with machine names/photos)
- **Step 2**: Fill part details (big input fields, dropdowns)
- **Step 3**: Hourly check grid (toggle OK/NA with big colored buttons)
- **Step 4**: Review & Submit

### Screen 4: Report View
- Read-only inspection report
- Print share option
- Status badge (draft/submitted/reviewed)

## 4. Paperclip AI Agent Roles

| Role | Model | Responsibilities |
|------|-------|-----------------|
| **CEO** | Claude | Set production targets, review monthly quality summaries, approve strategy |
| **Quality Manager** | OpenClaw | Review submitted inspections, flag anomalies (high NA count), generate quality reports |
| **Production Supervisor** | Codex | Track machine utilization, optimize changeover schedules, alert on downtime |
| **Data Analyst** | Claude | Analyze defect trends, monthly production analytics, suggest process improvements |

## 5. Firebase ↔ Paperclip Bridge

Cloud Functions trigger on new inspection submissions:
1. `onInspectionsCreate` → POST to Paperclip webhook (Quality Manager reviews)
2. Paperclip Quality Manager analyzes inspection data
3. If anomaly detected → writes alert back to Firestore
4. Flutter app shows alerts on dashboard

## 6. Tech Stack

| Layer | Technology |
|-------|-----------|
| Mobile App | Flutter (Dart) |
| Backend | Firebase (Auth, Firestore, Storage, Functions) |
| AI Orchestration | Paperclip (self-hosted on VPS/free tier) |
| AI Models | Claude, OpenClaw (BYO API keys) |
| Hosting | Firebase Hosting (web dashboard) + VPS for Paperclip |

## 7. UX Guidelines (for older non-tech workers)

- Text size: 18px minimum, 24px for buttons
- High contrast colors (green = OK, red = NA, blue = action)
- No keyboard typing required — dropdowns, toggles, big buttons
- Tamil language support (i18n)
- Haptic feedback on actions
- Minimal steps to complete inspection (3 taps max)
- Offline-first: works without internet, syncs later
- Voice input option for remarks (speech-to-text)
