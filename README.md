# Mely's Janitorial Services - LinkedIn Automation System

> **Automated bilingual LinkedIn content generation and publishing using n8n, Claude AI, and Excel Online**

---

## 📋 Overview

This production-ready n8n workflow automates LinkedIn content creation for **Mely's Janitorial Services** in El Paso, Texas. The system:

✅ **Collects** business news from El Paso sources via RSS
✅ **Generates** bilingual (English + Spanish) LinkedIn posts using Claude AI
✅ **Creates** branded images with DALL-E/Leonardo AI
✅ **Stores** all content in Excel Online (Microsoft 365)
✅ **Validates** content to prevent duplicates
✅ **Publishes** approved posts automatically to LinkedIn
✅ **Reports** weekly performance metrics

---

## 🚀 Quick Start

**Get started in 30 minutes:**

1. **[Quick Start Guide](./QUICKSTART.md)** ← Start here!
2. Import workflow: `melys_linkedin_workflow.json`
3. Configure 5 API credentials
4. Test and activate

**That's it!** Automated LinkedIn posts begin publishing daily at 4 PM El Paso time.

---

## 📚 Documentation

| Document | Description | Audience |
|----------|-------------|----------|
| **[QUICKSTART.md](./QUICKSTART.md)** | 30-minute setup guide | Everyone |
| **[SETUP_GUIDE.md](./SETUP_GUIDE.md)** | Comprehensive setup & configuration | Admins, DevOps |
| **[ARCHITECTURE.md](./ARCHITECTURE.md)** | System design & data flows | Developers, Architects |
| **[CLAUDE_PROMPTS.md](./CLAUDE_PROMPTS.md)** | AI prompt templates & examples | Content creators, Marketers |
| **[EXCEL_TABLE_STRUCTURE.sql](./EXCEL_TABLE_STRUCTURE.sql)** | Excel table schema reference | Admins, Data managers |

---

## 🎯 Key Features

### Bilingual Content Generation
- **Claude AI** creates professional English + Spanish LinkedIn posts
- Brand-consistent voice and messaging
- El Paso community-focused content
- Educational and valuable, not just promotional

### Smart Duplicate Detection
- JSON-based content hashing
- Prevents duplicate posts from same sources
- 30-day lookback window
- Automatic logging of skipped duplicates

### Excel-Based Workflow
- All content managed in **Excel Online (Microsoft 365)**
- No Google Sheets dependency
- Human approval workflow via Excel status column
- Full audit trail and version history

### Automated Publishing
- Daily posting at 4 PM El Paso time (America/Denver timezone)
- LinkedIn API integration
- Automatic status updates
- Error notifications via Slack/Email

### AI-Generated Images
- DALL-E 3 for branded imagery
- Leonardo AI as alternative
- Petroleum blue (#005C63) and teal (#0A767C) color scheme
- Professional, realistic corporate style

### Monitoring & Reporting
- Weekly performance summaries
- Slack/Email notifications
- Content approval tracking
- Engagement metrics

---

## 🏗️ System Architecture

```
┌─────────────┐
│  RSS Feeds  │  El Paso Times, Borderplex, UTEP, City News
└──────┬──────┘
       │
       ▼
┌─────────────┐
│  Duplicate  │  JSON validation, content hashing
│  Detection  │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│  Claude AI  │  Bilingual content generation
└──────┬──────┘
       │
       ▼
┌─────────────┐
│   DALL-E    │  Branded image creation
└──────┬──────┘
       │
       ▼
┌─────────────┐
│Excel Online │  Content database & approval workflow
└──────┬──────┘
       │ Status="Approved"
       ▼
┌─────────────┐
│  LinkedIn   │  Auto-publish at 4 PM daily
└─────────────┘
```

**[Full architecture details →](./ARCHITECTURE.md)**

---

## 💻 Technology Stack

| Layer | Technology |
|-------|------------|
| **Workflow Engine** | n8n |
| **Content AI** | Anthropic Claude 3.5 Sonnet |
| **Image AI** | OpenAI DALL-E 3 / Leonardo AI |
| **Data Storage** | Microsoft Excel Online (365) |
| **File Storage** | OneDrive Business + Local FS |
| **Publishing** | LinkedIn Marketing API |
| **Notifications** | Slack + Email |
| **Scheduling** | n8n Cron Triggers |

---

## 📊 Workflow Components

### Content Collection Flow
- **Trigger:** Every 6 hours
- **Sources:** 3-4 RSS feeds (El Paso business news)
- **Output:** Normalized JSON data

### Content Generation Flow
- **Input:** RSS feed items
- **Processing:** Duplicate check → Claude AI → DALL-E → Excel
- **Output:** Bilingual posts with images, status "In Review"

### Publishing Flow
- **Trigger:** Daily at 4 PM El Paso time
- **Input:** Excel rows with Status="Approved" and Publish_Date=TODAY
- **Processing:** LinkedIn publish → Update Excel → Archive → Notify
- **Output:** Posted LinkedIn content

### Monitoring Flow
- **Trigger:** Weekly (Mondays 9 AM)
- **Processing:** Aggregate stats from Excel
- **Output:** Performance report via Slack/Email

---

## 🔧 Configuration

### Required Credentials

1. **Microsoft Excel OAuth2** - Excel Online access
2. **Anthropic API** - Claude AI content generation
3. **OpenAI API** - DALL-E image generation
4. **LinkedIn OAuth2** - Post publishing
5. **Slack OAuth2** (optional) - Notifications

### Required Setup

1. **Excel Workbook:** `melys_linkedin_master.xlsx`
   - Worksheet: `LinkedIn_Posts`
   - Table: `LinkedIn_Posts_Table`

2. **File Directories:**
   ```
   /melys_linkedin/
   ├── posts/      # Active content JSONs
   ├── images/     # Generated images
   └── archive/    # Published content
   ```

3. **Timezone:** America/Denver (El Paso, Texas)

**[Full configuration guide →](./SETUP_GUIDE.md)**

---

## 📋 Daily Operations

### Human Tasks

1. **Review** new content in Excel (Status = "In Review")
2. **Edit** posts if needed (directly in Excel cells)
3. **Approve** by changing Status to "Approved"
4. **Schedule** by setting Publish_Date (YYYY-MM-DD)

### Automated Tasks

- Content collection: Every 6 hours
- LinkedIn publishing: Daily at 4 PM
- Weekly reports: Mondays at 9 AM
- Error notifications: Real-time

---

## 🎨 Brand Guidelines

**Company:** Mely's Janitorial Services
**Location:** El Paso, Texas
**Services:** Commercial cleaning, facility maintenance, janitorial services

**Brand Colors:**
- Petroleum Blue: `#005C63`
- Light Gray: `#C2C5CC`
- Teal: `#0A767C`

**Target Audience:**
- Business owners in El Paso
- Facility managers
- Property managers
- Commercial real estate

**Content Tone:**
- Professional but approachable
- Educational and valuable
- Community-focused
- Solution-oriented
- Bilingual (English + Spanish)

**[Full brand guidelines →](./CLAUDE_PROMPTS.md#brand-voice-guidelines)**

---

## 📈 Performance Metrics

### Target KPIs

| Metric | Target | Frequency |
|--------|--------|-----------|
| Content Generation Success | > 98% | Weekly |
| Publishing Success Rate | > 95% | Monthly |
| Duplicate Detection Accuracy | > 99% | Weekly |
| Manual Intervention Required | < 10% | Monthly |

### Monitoring

- **Real-time:** Slack/Email alerts for errors
- **Daily:** Review pending approvals in Excel
- **Weekly:** Performance summary report
- **Monthly:** Engagement analytics from LinkedIn

---

## 🔐 Security

### Credential Management
- All API keys stored in n8n encrypted credentials
- OAuth2 tokens with auto-refresh
- No hardcoded secrets in workflow

### Data Protection
- File system permissions (755)
- Excel Online access control
- OneDrive Business encryption
- JSON archive for audit trail

### Access Control
- n8n user authentication
- Microsoft 365 conditional access
- LinkedIn minimal OAuth scopes
- Manual approval required for all posts

---

## 🆘 Support

### Troubleshooting

**Common issues and quick fixes:**

| Issue | Solution |
|-------|----------|
| No content generated | Check RSS feeds, verify Claude API key |
| Content not publishing | Verify Status="Approved", check date format |
| Excel connection failed | Re-authenticate credential, check workbook sharing |
| Duplicate posts | Verify JSON validation, check file permissions |

**[Full troubleshooting guide →](./SETUP_GUIDE.md#troubleshooting)**

### Resources

- **Documentation:** See files in this directory
- **n8n Community:** https://community.n8n.io/
- **API Docs:** Anthropic, OpenAI, LinkedIn, Microsoft Graph

---

## 📦 Files Included

```
.
├── README.md                      # This file - overview and navigation
├── QUICKSTART.md                  # 30-minute setup guide
├── SETUP_GUIDE.md                 # Comprehensive setup documentation
├── ARCHITECTURE.md                # System design and architecture
├── CLAUDE_PROMPTS.md             # AI prompt templates and examples
├── EXCEL_TABLE_STRUCTURE.sql     # Excel table schema reference
└── melys_linkedin_workflow.json  # n8n workflow (import this)
```

---

## 🚦 Getting Started

### Step 1: Choose Your Path

**Fast Track (30 min):**
→ [QUICKSTART.md](./QUICKSTART.md)

**Comprehensive Setup:**
→ [SETUP_GUIDE.md](./SETUP_GUIDE.md)

**Understanding the System:**
→ [ARCHITECTURE.md](./ARCHITECTURE.md)

### Step 2: Import Workflow

```
1. Download: melys_linkedin_workflow.json
2. n8n → Workflows → Import
3. Select file
4. Configure credentials
```

### Step 3: Test & Deploy

```
1. Test content generation
2. Test publishing flow
3. Activate automation
4. Monitor results
```

---

## 🎓 Learning Path

### For Admins/DevOps
1. Read [ARCHITECTURE.md](./ARCHITECTURE.md) - understand system design
2. Follow [SETUP_GUIDE.md](./SETUP_GUIDE.md) - complete setup
3. Review security and backup procedures
4. Set up monitoring and alerts

### For Content Managers
1. Review [CLAUDE_PROMPTS.md](./CLAUDE_PROMPTS.md) - understand content generation
2. Learn Excel approval workflow
3. Practice editing posts in Excel
4. Monitor engagement and optimize

### For Developers
1. Study [ARCHITECTURE.md](./ARCHITECTURE.md) - system flows
2. Review workflow JSON - understand n8n nodes
3. Customize prompts and logic
4. Extend with additional features

---

## 🔄 Version History

**v1.0** (2025-10-27)
- Initial release
- Bilingual content generation
- Excel Online integration
- Automated publishing
- Weekly reporting
- Comprehensive documentation

---

## 📄 License

**Created for:** Mely's Janitorial Services, El Paso, Texas
**Purpose:** Internal use - LinkedIn content automation
**Restrictions:** Do not redistribute without permission

---

## 🤝 Contributing

This is a custom workflow for Mely's Janitorial Services. For modifications:

1. Create a backup before making changes
2. Test in development environment first
3. Document all customizations
4. Update version history

---

## 📞 Contact

**Technical Support:** [Your n8n Administrator]
**Content Questions:** [Your Marketing Team]
**API Issues:** Refer to respective vendor documentation

---

## ⚡ Quick Reference

### Essential Commands

```bash
# Create directories
mkdir -p /melys_linkedin/{posts,images,archive}

# Set permissions
chmod -R 755 /melys_linkedin

# Check directory structure
ls -la /melys_linkedin
```

### Important URLs

```
Anthropic Console:    https://console.anthropic.com/
OpenAI Platform:      https://platform.openai.com/
LinkedIn Developers:  https://www.linkedin.com/developers/
Microsoft 365:        https://office.com/
n8n Community:        https://community.n8n.io/
```

### Cron Schedules

```
Content Collection:   Every 6 hours
Daily Publisher:      4 PM daily (America/Denver)
Weekly Report:        9 AM Mondays (America/Denver)
```

### Excel Status Values

```
In Review  → Awaiting human approval
Approved   → Scheduled for publishing
Posted     → Successfully published to LinkedIn
```

---

## 🎉 Success Metrics

After deployment, you should see:

- ✅ 4-6 posts generated daily
- ✅ 1 post published daily at 4 PM
- ✅ Zero duplicate posts
- ✅ < 10% manual intervention
- ✅ Weekly performance reports
- ✅ Professional bilingual content
- ✅ Consistent brand voice
- ✅ Growing LinkedIn engagement

---

**Ready to automate your LinkedIn presence?**

→ **[Start with QUICKSTART.md](./QUICKSTART.md)**

---

*Mely's Janitorial Services - LinkedIn Automation System*
*Powered by n8n, Claude AI, and Microsoft 365*
*Version 1.0 | Last Updated: 2025-10-27*
