# Mely's LinkedIn Automation - System Architecture

## System Overview

```
┌─────────────────────────────────────────────────────────────────────┐
│                    MELY'S LINKEDIN AUTOMATION                        │
│                  Automated Content Generation System                 │
└─────────────────────────────────────────────────────────────────────┘

                            ┌──────────────┐
                            │   n8n Core   │
                            │   Workflow   │
                            └──────┬───────┘
                                   │
        ┌──────────────────────────┼──────────────────────────┐
        │                          │                          │
   ┌────▼────┐              ┌──────▼──────┐          ┌───────▼──────┐
   │ Content │              │  Publishing │          │  Monitoring  │
   │  Flow   │              │     Flow    │          │     Flow     │
   └─────────┘              └─────────────┘          └──────────────┘
```

---

## Content Generation Flow

```
STEP 1: SOURCE COLLECTION (Every 6 Hours)
┌─────────────────────────────────────────────────────────────┐
│  ┌──────────────────┐                                       │
│  │  Cron Trigger    │  Every 6 hours                        │
│  │  (6h interval)   │                                       │
│  └────────┬─────────┘                                       │
│           │                                                 │
│           ├──────────────┬──────────────┬──────────────┐   │
│           │              │              │              │   │
│    ┌──────▼──────┐ ┌────▼─────┐  ┌────▼─────┐  ┌────▼────┐
│    │El Paso Times│ │Borderplex│  │UTEP News│  │City of  │
│    │     RSS     │ │   RSS    │  │   RSS   │  │El Paso  │
│    └──────┬──────┘ └────┬─────┘  └────┬────┘  └────┬────┘
│           │              │              │            │      │
│           └──────────────┴──────────────┴────────────┘      │
│                          │                                  │
│                    ┌─────▼──────┐                          │
│                    │ Normalize  │  Standardize feed data   │
│                    │ Feed Data  │  to common JSON format   │
│                    └─────┬──────┘                          │
└──────────────────────────┼─────────────────────────────────┘
                           │
STEP 2: VALIDATION & DUPLICATE DETECTION
┌──────────────────────────┼─────────────────────────────────┐
│                    ┌─────▼──────┐                          │
│                    │   JSON     │  • Create content hash   │
│                    │Validation  │  • Check duplicates      │
│                    │  & Dup     │  • Create JSON file      │
│                    │  Detection │  • Log results           │
│                    └─────┬──────┘                          │
│                          │                                 │
│                    ┌─────▼──────┐                          │
│                    │   Filter   │  If duplicate:           │
│                    │ Duplicates │    → Log & Skip          │
│                    │ (IF Node)  │  If new:                 │
│                    └─────┬──────┘    → Continue            │
│                          │                                 │
│           ┌──────────────┴──────────────┐                 │
│           │                             │                 │
│      ┌────▼────┐                 ┌──────▼──────┐         │
│      │   Log   │                 │  Continue   │         │
│      │Duplicate│                 │  Processing │         │
│      └─────────┘                 └──────┬──────┘         │
└───────────────────────────────────────┼────────────────────┘
                                        │
STEP 3: AI CONTENT GENERATION
┌──────────────────────────────────────┼────────────────────────┐
│                              ┌───────▼────────┐              │
│                              │   Claude AI    │              │
│                              │    Content     │              │
│                              │   Generator    │              │
│                              │                │              │
│                              │ • Bilingual    │              │
│                              │ • Brand voice  │              │
│                              │ • Structured   │              │
│                              └───────┬────────┘              │
│                                      │                       │
│                              ┌───────▼────────┐              │
│                              │  Parse AI      │              │
│                              │  Response      │              │
│                              │  (Extract JSON)│              │
│                              └───────┬────────┘              │
└──────────────────────────────────────┼────────────────────────┘
                                       │
STEP 4: IMAGE GENERATION
┌──────────────────────────────────────┼────────────────────────┐
│                       ┌──────────────┴──────────────┐         │
│                       │                             │         │
│              ┌────────▼────────┐         ┌──────────▼──────┐ │
│              │  DALL-E Image   │         │   Leonardo AI   │ │
│              │   Generator     │         │  (Alternative)  │ │
│              │  (Primary)      │         │                 │ │
│              └────────┬────────┘         └──────────┬──────┘ │
│                       │                             │         │
│                       └──────────────┬──────────────┘         │
│                                      │                        │
│                              ┌───────▼────────┐               │
│                              │  Save Image    │               │
│                              │     Data       │               │
│                              │ • Store URL    │               │
│                              │ • Local path   │               │
│                              └───────┬────────┘               │
└──────────────────────────────────────┼────────────────────────┘
                                       │
STEP 5: EXCEL STORAGE
┌──────────────────────────────────────┼────────────────────────┐
│                              ┌───────▼────────┐               │
│                              │  Prepare       │               │
│                              │  Excel Row     │               │
│                              │  Data          │               │
│                              └───────┬────────┘               │
│                                      │                        │
│                              ┌───────▼────────┐               │
│                              │ Excel Online   │               │
│                              │   Add Row      │               │
│                              │                │               │
│                              │ Status:        │               │
│                              │ "In Review"    │               │
│                              └────────────────┘               │
└───────────────────────────────────────────────────────────────┘

                         Content ready for review!
```

---

## Publishing Flow

```
DAILY PUBLISHING (4 PM El Paso Time)
┌──────────────────────────────────────────────────────────────┐
│  ┌──────────────────┐                                        │
│  │  Cron Trigger    │  Daily at 4 PM                         │
│  │  (America/Denver)│  (America/Denver timezone)             │
│  └────────┬─────────┘                                        │
│           │                                                  │
│    ┌──────▼──────┐                                           │
│    │Excel Online│  Get rows where:                           │
│    │ Get Rows   │  • Status = "Approved"                     │
│    │            │  • Publish_Date = TODAY                    │
│    └──────┬─────┘                                            │
│           │                                                  │
│    ┌──────▼──────┐                                           │
│    │   Verify    │  Double-check approval                    │
│    │  Approved   │  status                                   │
│    │   Status    │                                           │
│    └──────┬──────┘                                           │
│           │                                                  │
│    ┌──────▼──────┐                                           │
│    │  LinkedIn   │  Post to LinkedIn:                        │
│    │   Publish   │  • English content                        │
│    │    Post     │  • Spanish content                        │
│    │             │  • Image attachment                       │
│    └──────┬──────┘                                           │
│           │                                                  │
│           │  ✅ Success                                      │
│           │                                                  │
│    ┌──────▼──────┐                                           │
│    │  Prepare    │  Create update data:                      │
│    │  Update     │  • Status → "Posted"                      │
│    │   Data      │  • LinkedIn_URL                           │
│    └──────┬──────┘  • Posted_At timestamp                    │
│           │                                                  │
│    ┌──────▼──────┐                                           │
│    │Excel Update │  Mark as Posted                           │
│    │   Status    │                                           │
│    └──────┬──────┘                                           │
│           │                                                  │
│    ┌──────▼──────┐                                           │
│    │  Archive    │  Move JSON to:                            │
│    │   JSON      │  /melys_linkedin/archive/YYYY-MM-DD/      │
│    └──────┬──────┘                                           │
│           │                                                  │
│           ├──────────────┬──────────────┐                    │
│           │              │              │                    │
│    ┌──────▼──────┐ ┌────▼─────┐  ┌────▼─────┐              │
│    │   Slack     │ │  Email   │  │   Log    │              │
│    │Notification │ │ Notify   │  │  Event   │              │
│    └─────────────┘ └──────────┘  └──────────┘              │
└──────────────────────────────────────────────────────────────┘

ERROR HANDLING
┌──────────────────────────────────────────────────────────────┐
│  If LinkedIn Post Fails:                                     │
│    ┌──────────────┐                                          │
│    │ Slack Error  │  Alert team                              │
│    │   Alert      │                                          │
│    └──────┬───────┘                                          │
│           │                                                  │
│    ┌──────▼───────┐                                          │
│    │  Keep Status │  Status stays "Approved"                 │
│    │  "Approved"  │  Will retry tomorrow                     │
│    └──────────────┘                                          │
└──────────────────────────────────────────────────────────────┘
```

---

## Monitoring & Reporting Flow

```
WEEKLY PERFORMANCE REPORT (Monday 9 AM)
┌──────────────────────────────────────────────────────────────┐
│  ┌──────────────────┐                                        │
│  │  Cron Trigger    │  Every Monday                          │
│  │  (Weekly)        │  9 AM El Paso time                     │
│  └────────┬─────────┘                                        │
│           │                                                  │
│    ┌──────▼──────┐                                           │
│    │Excel Online│  Get all rows with:                        │
│    │  Get All   │  • Status = "Posted"                       │
│    │   Posted   │  • Last 50 posts                           │
│    └──────┬─────┘                                            │
│           │                                                  │
│    ┌──────▼──────┐                                           │
│    │  Generate   │  Calculate:                               │
│    │   Weekly    │  • Posts this week                        │
│    │  Summary    │  • Total in system                        │
│    │             │  • Status breakdown                       │
│    │             │  • Top headlines                          │
│    └──────┬──────┘                                           │
│           │                                                  │
│           ├──────────────┬──────────────┐                    │
│           │              │              │                    │
│    ┌──────▼──────┐ ┌────▼─────┐  ┌────▼─────┐              │
│    │   Slack     │ │  Email   │  │  Excel   │              │
│    │   Weekly    │ │  Report  │  │  Chart   │              │
│    │   Report    │ │          │  │ (Optional)│              │
│    └─────────────┘ └──────────┘  └──────────┘              │
└──────────────────────────────────────────────────────────────┘
```

---

## Data Flow Diagram

```
┌─────────────┐
│   RSS       │
│   Feeds     │
└──────┬──────┘
       │ Raw Feed Data
       ▼
┌─────────────┐
│ Normalize   │
└──────┬──────┘
       │ Structured JSON
       ▼
┌─────────────┐
│ Validation  │
└──────┬──────┘
       │ Validated JSON
       ▼
┌─────────────┐         ┌──────────────┐
│ Claude AI   │────────▶│  Generated   │
└─────────────┘         │  Content     │
                        └──────┬───────┘
                               │
                               ▼
                        ┌──────────────┐
                        │  DALL-E      │
                        │  Leonardo    │
                        └──────┬───────┘
                               │
                               ▼
                        ┌──────────────┐
    ┌──────────────────┤ Excel Online │◄──────────────┐
    │                  │ (Microsoft   │               │
    │                  │  365)        │               │
    │                  └──────────────┘               │
    │                                                 │
    │ Status="Approved"                               │
    │ Publish_Date=TODAY                              │
    │                                                 │
    ▼                                                 │
┌─────────────┐                                      │
│  LinkedIn   │                                      │
│  Publish    │                                      │
└──────┬──────┘                                      │
       │ Success: LinkedIn_URL                       │
       └─────────────────────────────────────────────┘
                        Update Status="Posted"
```

---

## File System Structure

```
/melys_linkedin/
│
├── posts/                          # Active content JSONs
│   ├── 2025-01-15/
│   │   ├── post_001.json          # Content hash, metadata
│   │   ├── post_002.json
│   │   └── post_003.json
│   ├── 2025-01-16/
│   └── ...
│
├── images/                         # Generated images
│   ├── 2025-01-15/
│   │   ├── post_001_image.png     # DALL-E/Leonardo output
│   │   ├── post_002_image.png
│   │   └── post_003_image.png
│   ├── 2025-01-16/
│   └── ...
│
└── archive/                        # Published content archive
    ├── 2025-01-15/
    │   └── post_001.json          # Moved after publishing
    ├── 2025-01-16/
    └── ...
```

---

## Excel Online Structure

```
OneDrive Business
└── melys_linkedin_master.xlsx
    └── Worksheet: LinkedIn_Posts
        └── Table: LinkedIn_Posts_Table

Columns:
┌──────┬─────────────┬──────────┬─────────┬─────────┬─────────┬────────────┬────────┬──────────────┬───────────┬──────────────┬───────────┐
│  ID  │ Source_URL  │ Headline │ Summary │ Post_EN │ Post_ES │ Image_Link │ Status │ Publish_Date │ JSON_Path │ LinkedIn_URL │ Timestamp │
├──────┼─────────────┼──────────┼─────────┼─────────┼─────────┼────────────┼────────┼──────────────┼───────────┼──────────────┼───────────┤
│ a3f5 │ https://... │ El Paso  │ Local...│ 📈 El..│ 📈 El..│ https://...│In Review│ 2025-01-20   │ /melys... │              │2025-01-15T│
│ e9c2 │             │ business │         │         │         │            │        │              │           │              │14:30:00Z  │
└──────┴─────────────┴──────────┴─────────┴─────────┴─────────┴────────────┴────────┴──────────────┴───────────┴──────────────┴───────────┘

Status Values:
• In Review  → Content generated, awaiting approval
• Approved   → Scheduled for publishing
• Posted     → Successfully published to LinkedIn
```

---

## Integration Points

### External Services

```
┌─────────────────────────────────────────────────────────┐
│                   External Services                      │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  📰 RSS Feeds                                           │
│     • El Paso Times                                     │
│     • Borderplex Alliance                               │
│     • UTEP News                                         │
│     • City of El Paso Business Portal                   │
│                                                         │
│  🤖 AI Services                                         │
│     • Anthropic Claude API (content generation)         │
│     • OpenAI DALL-E (image generation)                  │
│     • Leonardo AI (alternative image gen)               │
│                                                         │
│  ☁️  Microsoft 365                                      │
│     • OneDrive Business (file storage)                  │
│     • Excel Online (data management)                    │
│     • Microsoft Graph API (integration)                 │
│                                                         │
│  🔗 Social Media                                        │
│     • LinkedIn Marketing API (publishing)               │
│                                                         │
│  📢 Notifications                                       │
│     • Slack (team alerts)                               │
│     • Email (SMTP/SendGrid)                             │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

### API Usage & Rate Limits

```
Service         | Calls/Hour | Daily Limit | Cost Model
─────────────────────────────────────────────────────────
Claude AI       | ~24        | ~100        | Per token
DALL-E          | ~4         | ~20         | Per image
Excel Online    | ~50        | ~1000       | Included in M365
LinkedIn API    | ~4         | ~100        | Free tier
Slack API       | ~10        | ~100        | Free tier
RSS Feeds       | ~4         | ~24         | Free
```

---

## Security Architecture

```
┌─────────────────────────────────────────────────────────┐
│                   Security Layers                        │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  1. Credential Management                               │
│     • n8n encrypted credential storage                  │
│     • OAuth2 tokens (auto-refresh)                      │
│     • API keys in environment variables                 │
│     • No hardcoded secrets in workflow                  │
│                                                         │
│  2. Data Protection                                     │
│     • File system permissions (755)                     │
│     • Excel Online access control                       │
│     • OneDrive Business encryption                      │
│                                                         │
│  3. Access Control                                      │
│     • n8n user authentication                           │
│     • Microsoft 365 conditional access                  │
│     • LinkedIn OAuth scopes (minimal)                   │
│                                                         │
│  4. Audit & Logging                                     │
│     • All workflow executions logged                    │
│     • Excel version history enabled                     │
│     • JSON archive for content trail                    │
│                                                         │
│  5. Content Safety                                      │
│     • Duplicate detection                               │
│     • Manual approval required                          │
│     • Brand compliance checks                           │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## Scalability Considerations

### Current Capacity

```
Component              | Current  | Maximum   | Notes
───────────────────────────────────────────────────────────
RSS Sources            | 3-4      | 20        | Network I/O limit
Content/Day            | 4-6      | 50        | API cost dependent
Excel Rows             | ~100     | 100,000   | Performance threshold
JSON Files/Day         | 4-6      | 100       | File system limit
Concurrent Workflows   | 3        | 10        | n8n plan dependent
```

### Scaling Strategies

1. **Horizontal Scaling**
   - Multiple n8n instances (load balanced)
   - Separate workflows per content type
   - Distributed RSS collection

2. **Vertical Scaling**
   - Increase n8n server resources
   - Optimize node configurations
   - Implement caching layers

3. **Data Management**
   - Archive old Excel data quarterly
   - Implement JSON cleanup (90-day retention)
   - Use database for high-volume scenarios

---

## Disaster Recovery

```
┌─────────────────────────────────────────────────────────┐
│                 Backup & Recovery Plan                   │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  Daily Backups:                                         │
│    ✅ Excel file (OneDrive automatic versioning)        │
│    ✅ n8n workflow export (git commit)                   │
│    ✅ JSON archive (rsync to backup server)             │
│                                                         │
│  Recovery Procedures:                                   │
│    1. Workflow corruption                               │
│       → Import latest workflow.json from git            │
│                                                         │
│    2. Excel data loss                                   │
│       → Restore from OneDrive version history           │
│       → Rebuild from JSON archive if needed             │
│                                                         │
│    3. Credential compromise                             │
│       → Revoke all OAuth tokens                         │
│       → Regenerate API keys                             │
│       → Re-authenticate all services                    │
│                                                         │
│    4. Complete system failure                           │
│       → Provision new n8n instance                      │
│       → Import workflow from backup                     │
│       → Reconfigure credentials                         │
│       → Verify data integrity                           │
│       → Resume operations (< 4 hours)                   │
│                                                         │
│  RTO (Recovery Time Objective): 4 hours                 │
│  RPO (Recovery Point Objective): 24 hours               │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## Performance Metrics

### Target KPIs

```
Metric                          | Target    | Measurement
────────────────────────────────────────────────────────────
Content Generation Time         | < 2 min   | Per post
Publishing Success Rate         | > 95%     | Monthly
Duplicate Detection Accuracy    | > 99%     | Weekly
Workflow Execution Success      | > 98%     | Monthly
API Error Rate                  | < 2%      | Weekly
Manual Intervention Required    | < 10%     | Monthly
```

### Monitoring Dashboard

```
┌─────────────────────────────────────────────────────────┐
│           Operational Metrics (Example)                  │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  This Week:                                             │
│    📝 Posts Generated: 24                               │
│    ✅ Posts Published: 21                               │
│    ⏳ In Review: 3                                      │
│    🚫 Duplicates Avoided: 5                             │
│                                                         │
│  Success Rates:                                         │
│    Content Gen: 100% ████████████████████████           │
│    Publishing:   95% ███████████████████████            │
│    API Uptime:   99% ████████████████████████           │
│                                                         │
│  Response Times:                                        │
│    Avg Content Gen: 45s                                 │
│    Avg Image Gen:   12s                                 │
│    Avg Publish:     3s                                  │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## Technology Stack Summary

```
Layer               | Technology
────────────────────────────────────────────
Workflow Engine     | n8n (self-hosted or cloud)
Content AI          | Anthropic Claude 3.5 Sonnet
Image AI            | OpenAI DALL-E 3 / Leonardo AI
Data Storage        | Microsoft Excel Online (365)
File Storage        | OneDrive Business + Local FS
Publishing          | LinkedIn Marketing API
Notifications       | Slack + Email (SMTP)
Scheduling          | n8n Cron Triggers
Authentication      | OAuth2 (Microsoft, LinkedIn, Slack)
Monitoring          | n8n Execution Logs + Slack Alerts
```

---

## Deployment Models

### Option 1: Cloud-Hosted n8n

```
Pros:
  ✅ No server management
  ✅ Automatic scaling
  ✅ Built-in backups
  ✅ 99.9% uptime SLA

Cons:
  ❌ Monthly subscription cost
  ❌ Less customization
  ❌ File system limitations

Best For: Small teams, rapid deployment
```

### Option 2: Self-Hosted n8n

```
Pros:
  ✅ Full control
  ✅ No usage limits
  ✅ Custom integrations
  ✅ One-time setup cost

Cons:
  ❌ Requires server maintenance
  ❌ Manual backups
  ❌ DevOps expertise needed

Best For: Large organizations, custom requirements
```

### Option 3: Hybrid Approach

```
Setup:
  • n8n on cloud
  • File storage on local/cloud
  • Excel on Microsoft 365

Balance:
  • Managed workflow engine
  • Flexible storage
  • Scalable architecture
```

---

**Document Version:** 1.0
**Last Updated:** 2025-10-27
**Architecture Owner:** Mely's Janitorial Services
**Technical Contact:** [Your n8n Administrator]
