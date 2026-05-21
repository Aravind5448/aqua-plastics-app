# Paperclip Quickstart Guide — Aqua Plastics

## Dashboard: http://127.0.0.1:3100

## Step 1: Create Your Company
On the Paperclip UI:
1. Click **"Create Company"**
2. Name: **Aqua Plastics**
3. Mission: *"Manufacture high-quality pump impellers and plastic components with zero-defect quality standards"*

## Step 2: Create AI Agents (Roles)

### Agent 1: CEO
- Name: `CEO`
- Model: Claude (or OpenClaw)
- Adapter: OpenClaw / Claude Code
- Budget: $20/month
- Goal: Oversee production targets, review quality metrics

### Agent 2: Quality Manager
- Name: `Quality Manager`
- Model: OpenClaw
- Adapter: OpenClaw
- Budget: $15/month
- Goal: Review inspection reports, flag anomalies

### Agent 3: Production Supervisor
- Name: `Production Supervisor`
- Model: Codex / Claude
- Adapter: CLI
- Budget: $15/month
- Goal: Track machine utilization, optimize schedules

### Agent 4: Data Analyst
- Name: `Data Analyst`
- Model: Claude
- Adapter: OpenClaw
- Budget: $10/month
- Goal: Analyze defect trends, monthly reports

## Step 3: Create Projects
- Name: `Shop Floor Quality`
- Goal: Maintain 0% defect rate through hourly inspections

## Step 4: Create Tasks
Example tasks the agents will work on:
- "Review yesterday's inspection reports"
- "Flag machines with high NA counts"
- "Generate weekly quality summary"

## Step 5: Approve & Run
- Review the CEO's strategy
- Set budgets
- Hit Go — agents run on heartbeats

## CLI Commands Reference

```bash
# List companies
npx paperclipai company list

# Create an agent API key (for connecting OpenClaw/Claude)
npx paperclipai agent local-cli <agent-id>

# List issues/tasks
npx paperclipai issue list

# Backup database
npx paperclipai db:backup

# Run diagnostics
npx paperclipai doctor
```

## Connecting to the Flutter App (Future)
The Flutter mobile app will write inspection data to Firebase. Firebase Cloud Functions will POST to Paperclip's API webhook, which will assign tasks to the Quality Manager agent for review.

## Tips
- Check the Dashboard tab to see what agents are doing
- Use the Ticket System to communicate with agents
- Approve/deny agent proposals from the Approvals tab
- Monitor costs in the Budget tab

## Stopping Paperclip
Press `Ctrl+C` in the terminal where Paperclip is running, or:
```bash
# Find the node process
netstat -ano | findstr :3100
# Kill it
taskkill /PID <pid> /F
```
