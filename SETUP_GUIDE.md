# Mely's Janitorial Services - LinkedIn Automation Setup Guide

## Overview
This guide walks through the complete setup of the n8n workflow for automated LinkedIn content generation and posting using Excel Online (Microsoft 365), Claude AI, and DALL-E.

---

## Table of Contents
1. [Prerequisites](#prerequisites)
2. [Excel Online Setup](#excel-online-setup)
3. [Directory Structure](#directory-structure)
4. [n8n Workflow Import](#n8n-workflow-import)
5. [API Credentials Configuration](#api-credentials-configuration)
6. [Workflow Activation](#workflow-activation)
7. [Testing](#testing)
8. [Troubleshooting](#troubleshooting)

---

## Prerequisites

### Required Services & Accounts
- [ ] **n8n instance** (self-hosted or cloud)
- [ ] **Microsoft 365 Business** account with OneDrive
- [ ] **Anthropic API key** (for Claude AI)
- [ ] **OpenAI API key** (for DALL-E image generation)
- [ ] **LinkedIn Company Page** with API access
- [ ] **Slack workspace** (optional, for notifications)

### Required n8n Nodes
Ensure these nodes are installed in your n8n instance:
- `@n8n/n8n-nodes-microsoft-excel`
- `@n8n/n8n-nodes-anthropic`
- `@n8n/n8n-nodes-openai`
- `@n8n/n8n-nodes-linkedin`
- `@n8n/n8n-nodes-slack`
- Core nodes (RSS Feed, Code, Schedule Trigger, etc.)

---

## Excel Online Setup

### Step 1: Create the Workbook

1. Log into **Microsoft 365** (OneDrive Business)
2. Navigate to **OneDrive** > **Business**
3. Create a new **Excel workbook** named: `melys_linkedin_master.xlsx`
4. Save it in your OneDrive Business root directory

### Step 2: Create the Table Structure

Open the workbook and create a new worksheet named **LinkedIn_Posts** with this structure:

| ID | Source_URL | Headline | Summary | Post_EN | Post_ES | Image_Link | Status | Publish_Date | JSON_Path | LinkedIn_URL | Timestamp |
|---|---|---|---|---|---|---|---|---|---|---|---|
| | | | | | | | | | | | |

**Column Specifications:**

| Column Name | Data Type | Description |
|-------------|-----------|-------------|
| ID | Text | Unique identifier (first 8 chars of content hash) |
| Source_URL | Text | Original article/source URL |
| Headline | Text | Original headline from source |
| Summary | Text | Article summary |
| Post_EN | Text (Long) | Generated English LinkedIn post |
| Post_ES | Text (Long) | Generated Spanish LinkedIn post |
| Image_Link | Text | URL to generated image |
| Status | Text | In Review / Approved / Posted |
| Publish_Date | Date | Scheduled publish date (YYYY-MM-DD) |
| JSON_Path | Text | Path to JSON file |
| LinkedIn_URL | Text | URL of published LinkedIn post |
| Timestamp | DateTime | Creation timestamp |

### Step 3: Format as Excel Table

1. Select all columns including headers
2. Go to **Insert** > **Table**
3. Check "My table has headers"
4. Name the table: `LinkedIn_Posts_Table`
5. Save the workbook

### Step 4: Share Settings

1. Click **Share** in Excel Online
2. Set sharing to **Specific people**
3. Add your n8n service account email
4. Grant **Edit** permissions
5. Copy the **Workbook ID** from the URL (you'll need this later)

---

## Directory Structure

Create these directories on your n8n server (or accessible file system):

```bash
mkdir -p /melys_linkedin/{posts,images,archive}
```

### Detailed Structure:
```
/melys_linkedin/
├── posts/
│   ├── 2025-01-15/
│   │   ├── post_001.json
│   │   ├── post_002.json
│   │   └── ...
│   ├── 2025-01-16/
│   └── ...
├── images/
│   ├── 2025-01-15/
│   │   ├── post_001_image.png
│   │   └── ...
│   └── ...
└── archive/
    ├── 2025-01-15/
    └── ...
```

**Permissions:**
```bash
# Set ownership to n8n user
chown -R n8n:n8n /melys_linkedin

# Set permissions
chmod -R 755 /melys_linkedin
```

---

## n8n Workflow Import

### Step 1: Import Workflow

1. Open your n8n instance
2. Click **Workflows** > **Import**
3. Select `melys_linkedin_workflow.json`
4. Click **Import**

### Step 2: Verify Workflow Structure

You should see these main workflow sections:

**Content Collection Flow:**
```
Content Collection Trigger → RSS Feeds → Normalize →
JSON Validation → Filter Duplicates → Claude AI →
DALL-E → Save Image → Excel
```

**Publishing Flow:**
```
Daily Publisher Trigger → Excel Get Approved →
Verify Status → LinkedIn Post → Update Excel →
Archive → Notifications
```

**Monitoring Flow:**
```
Weekly Report Trigger → Excel Get Recent →
Generate Summary → Slack Report
```

---

## API Credentials Configuration

### 1. Microsoft Excel OAuth2

1. In n8n, go to **Credentials** > **New**
2. Select **Microsoft Excel OAuth2 API**
3. Follow the OAuth flow to authenticate
4. **Scopes needed:**
   - `Files.ReadWrite`
   - `Files.ReadWrite.All`
   - `Sites.ReadWrite.All`
5. Test connection
6. Assign this credential to all Excel nodes

### 2. Anthropic (Claude AI)

1. Go to https://console.anthropic.com/
2. Generate an API key
3. In n8n: **Credentials** > **New** > **Anthropic API**
4. Paste API key
5. Set default model: `claude-3-5-sonnet-20241022`
6. Assign to "Claude AI - Content Generator" node

### 3. OpenAI (DALL-E)

1. Go to https://platform.openai.com/api-keys
2. Create new API key
3. In n8n: **Credentials** > **New** > **OpenAI API**
4. Paste API key
5. Assign to "DALL-E Image Generator" node

### 4. LinkedIn OAuth2

1. Create LinkedIn App at https://www.linkedin.com/developers/
2. Configure OAuth redirect URL: `{your-n8n-url}/rest/oauth2-credential/callback`
3. Required scopes:
   - `w_member_social`
   - `rw_organization_admin` (for company pages)
4. In n8n: **Credentials** > **New** > **LinkedIn OAuth2 API**
5. Enter Client ID and Client Secret
6. Complete OAuth flow
7. Assign to "LinkedIn - Publish Post" node

### 5. Slack (Optional)

1. Create Slack App at https://api.slack.com/apps
2. Add OAuth scopes:
   - `chat:write`
   - `channels:read`
3. Install app to workspace
4. In n8n: **Credentials** > **New** > **Slack OAuth2 API**
5. Complete authentication
6. Assign to notification nodes

---

## Workflow Configuration

### Update Node Parameters

#### 1. Excel Nodes - Update Workbook References

In **ALL Excel nodes**, update:
```json
"workbookId": {
  "__rl": true,
  "value": "YOUR_WORKBOOK_ID_HERE",
  "mode": "id"
}
```

Or use name mode:
```json
"workbookId": {
  "__rl": true,
  "value": "melys_linkedin_master.xlsx",
  "mode": "name"
}
```

#### 2. Update File Paths

If your directory structure differs from `/melys_linkedin/`, update these nodes:
- JSON Validation & Duplicate Check
- Save Image Data
- Archive JSON File

Search for `/melys_linkedin/` and replace with your path.

#### 3. Update Timezone (If Needed)

The workflow is set to **America/Denver** (El Paso, Texas time).

If you need a different timezone, update these nodes:
- **Daily Publisher (4 PM El Paso)** - cron trigger
- **Weekly Report (Monday 9 AM)** - cron trigger

Available timezone: https://en.wikipedia.org/wiki/List_of_tz_database_time_zones

#### 4. Customize Content Prompts

Edit the **Claude AI - Content Generator** node to customize:
- Brand voice
- Hashtag strategy
- Content structure
- Language preferences

#### 5. Customize Image Prompts

Edit **DALL-E Image Generator** node to adjust:
- Visual style
- Brand elements
- Image composition

---

## Workflow Activation

### Step 1: Initial Setup (One-Time)

1. **Disable** the "Excel - Initialize Worksheet" node after first successful run
2. This node creates the worksheet structure - only needed once

### Step 2: Test Content Collection

1. Manually execute the workflow starting from "Content Collection Trigger"
2. Verify:
   - RSS feeds are read
   - JSON files are created in `/melys_linkedin/posts/YYYY-MM-DD/`
   - Excel row is added with status "In Review"
   - Image is generated

### Step 3: Test Publishing Flow

1. In Excel, manually:
   - Set a row's **Status** to "Approved"
   - Set **Publish_Date** to today's date (YYYY-MM-DD)
2. Manually execute "Daily Publisher (4 PM El Paso)" trigger
3. Verify:
   - LinkedIn post is published
   - Excel status updates to "Posted"
   - JSON file moves to archive
   - Notification is sent

### Step 4: Activate Automated Triggers

1. Go to each trigger node:
   - **Content Collection Trigger** (runs every 6 hours)
   - **Daily Publisher (4 PM El Paso)** (runs daily at 4 PM)
   - **Weekly Report (Monday 9 AM)** (runs weekly)
2. Toggle **Active** for each
3. Save workflow

---

## Testing Checklist

### Content Generation Test
- [ ] RSS feeds return data
- [ ] Duplicate detection works (try same URL twice)
- [ ] Claude AI generates bilingual content
- [ ] DALL-E generates branded images
- [ ] JSON files saved correctly
- [ ] Excel row created with "In Review" status

### Publishing Test
- [ ] Approved posts are detected
- [ ] Publish date filtering works
- [ ] LinkedIn post publishes successfully
- [ ] Excel status updates to "Posted"
- [ ] LinkedIn URL is recorded
- [ ] JSON archived correctly
- [ ] Notifications sent

### Error Handling Test
- [ ] Duplicate content is logged and skipped
- [ ] Failed posts trigger error notifications
- [ ] Invalid data is handled gracefully

---

## Operation Guide

### Daily Workflow

**Human Tasks:**
1. Review posts in Excel with status "In Review"
2. Edit content if needed
3. Set **Status** to "Approved"
4. Set **Publish_Date** to desired date
5. Monitor Slack/Email for notifications

**Automated Tasks:**
- Content collection every 6 hours
- Publishing at 4 PM El Paso time (daily)
- Weekly performance report (Mondays 9 AM)

### Content Approval Process

1. **Content appears** in Excel with status "In Review"
2. **Review** both English and Spanish versions
3. **Edit** directly in Excel if needed (Post_EN, Post_ES columns)
4. **Check** image link
5. **Set** Publish_Date (format: YYYY-MM-DD)
6. **Change** Status to "Approved"
7. **Wait** for scheduled publish time (or manually trigger)

### Manual Post Publishing

To publish immediately instead of waiting for 4 PM:

1. Set Status = "Approved" and Publish_Date = today
2. In n8n, manually execute "Daily Publisher (4 PM El Paso)" node
3. Verify post on LinkedIn

---

## Monitoring & Maintenance

### Daily Checks
- [ ] Review "In Review" posts in Excel
- [ ] Check Slack notifications for errors
- [ ] Verify posts published successfully

### Weekly Checks
- [ ] Review weekly performance report
- [ ] Clean up old JSON archives (keep 90 days)
- [ ] Monitor API usage/credits

### Monthly Maintenance
- [ ] Review and update RSS feed sources
- [ ] Optimize Claude AI prompts based on performance
- [ ] Update hashtag strategy
- [ ] Archive old Excel data

---

## Troubleshooting

### Issue: Workflow not triggering automatically

**Solutions:**
1. Check trigger nodes are **Active**
2. Verify n8n scheduler is running
3. Check n8n logs for errors
4. Restart n8n service

### Issue: Excel connection fails

**Solutions:**
1. Verify OAuth token is valid (refresh if needed)
2. Check workbook permissions
3. Verify workbook ID is correct
4. Test connection in credentials

### Issue: No content generated

**Solutions:**
1. Check RSS feeds are accessible
2. Verify Claude API key is valid
3. Check API rate limits
4. Review n8n execution logs

### Issue: Duplicate posts appearing

**Solutions:**
1. Verify JSON validation logic
2. Check file system permissions
3. Clear duplicate JSON files manually
4. Reset content hash algorithm

### Issue: Images not generating

**Solutions:**
1. Verify OpenAI API key
2. Check DALL-E usage limits
3. Review image prompt for policy violations
4. Use Leonardo AI alternative node

### Issue: Posts not publishing to LinkedIn

**Solutions:**
1. Verify LinkedIn OAuth token
2. Check company page permissions
3. Review LinkedIn API rate limits
4. Check post content for policy violations

---

## Advanced Customization

### Adding New RSS Sources

1. Duplicate an RSS node
2. Update the URL
3. Connect to "Normalize Feed Data"
4. Test with manual execution

### Changing Post Frequency

Edit the cron expression in "Daily Publisher":
- Current: `0 16 * * *` (4 PM daily)
- Twice daily: `0 9,16 * * *` (9 AM and 4 PM)
- Weekdays only: `0 16 * * 1-5` (4 PM Mon-Fri)

### Custom Content Filtering

Add an IF node after "Normalize Feed Data" to filter:
- Keywords in headline
- Specific sources
- Date ranges
- Content length

### Integration with Other Platforms

The workflow can be extended to:
- Twitter/X posting
- Facebook business pages
- Email newsletters
- CMS auto-publishing

---

## Security Best Practices

1. **API Keys**
   - Store in n8n credentials (never in code)
   - Rotate keys quarterly
   - Use environment variables for production

2. **File System**
   - Restrict permissions to n8n user only
   - Regular backups of JSON archive
   - Implement file retention policy

3. **Excel Data**
   - Limit sharing to essential accounts
   - Enable audit logging
   - Regular backups via OneDrive versioning

4. **LinkedIn Access**
   - Use dedicated service account
   - Enable 2FA on account
   - Review API access monthly

---

## Performance Optimization

### Reduce API Costs

1. **Claude AI**
   - Cache common prompts
   - Use smaller model for simple tasks
   - Batch process when possible

2. **DALL-E**
   - Generate one image per day, reuse variations
   - Use lower quality for previews
   - Consider Leonardo AI (often cheaper)

### Improve Speed

1. **Parallel Processing**
   - Enable parallel execution in n8n settings
   - Split RSS processing across nodes

2. **Caching**
   - Implement Redis cache for duplicate checking
   - Cache RSS feed results (1 hour)

---

## Support & Resources

### Documentation Links
- [n8n Official Docs](https://docs.n8n.io/)
- [Anthropic Claude API](https://docs.anthropic.com/)
- [OpenAI DALL-E API](https://platform.openai.com/docs/guides/images)
- [LinkedIn Marketing API](https://learn.microsoft.com/en-us/linkedin/)
- [Microsoft Graph Excel API](https://learn.microsoft.com/en-us/graph/api/resources/excel)

### Community Support
- n8n Community Forum
- n8n Discord Server
- Stack Overflow (tag: n8n)

---

## Changelog & Updates

**Version 1.0** (2025-10-27)
- Initial workflow release
- Excel Online integration
- Bilingual content generation
- Scheduled publishing
- Weekly reporting

---

## License & Credits

**Created for:** Mely's Janitorial Services, El Paso, Texas
**Workflow Architecture:** n8n + Microsoft 365 + Claude AI + DALL-E
**Timezone:** America/Denver (El Paso Time)
**Language Support:** English + Spanish

---

**Questions?** Contact your n8n administrator or workflow developer.
