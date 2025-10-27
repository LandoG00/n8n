# Mely's LinkedIn Automation - Quick Start Guide

**Get your LinkedIn automation running in 30 minutes**

---

## Prerequisites Checklist

Before starting, ensure you have:

- [ ] n8n instance running (cloud or self-hosted)
- [ ] Microsoft 365 Business account
- [ ] Anthropic API key ([get one here](https://console.anthropic.com/))
- [ ] OpenAI API key ([get one here](https://platform.openai.com/api-keys))
- [ ] LinkedIn Company Page access
- [ ] Slack workspace (optional)

---

## Step 1: Create Excel Workbook (5 minutes)

### 1.1 Create the File

1. Log into **Microsoft 365** → **OneDrive Business**
2. Click **New** → **Excel workbook**
3. Name it: `melys_linkedin_master.xlsx`
4. Open the workbook

### 1.2 Create the Table

1. In cell A1, create these headers:

```
ID | Source_URL | Headline | Summary | Post_EN | Post_ES | Image_Link | Status | Publish_Date | JSON_Path | LinkedIn_URL | Timestamp
```

2. Select the entire row (A1:L1)
3. Click **Insert** → **Table**
4. Check **My table has headers** → **OK**
5. Click **Table Design** → **Table Name**: `LinkedIn_Posts_Table`
6. Save the workbook

### 1.3 Set Column Formats

- Column I (Publish_Date): Format as **Date** (yyyy-mm-dd)
- Columns E & F (Post_EN, Post_ES): Enable **Wrap Text**

✅ **Done!** Excel is ready.

---

## Step 2: Create Directory Structure (2 minutes)

On your n8n server or accessible file system:

```bash
# Create directories
mkdir -p /melys_linkedin/{posts,images,archive}

# Set permissions (if self-hosted)
chown -R n8n:n8n /melys_linkedin
chmod -R 755 /melys_linkedin

# Verify
ls -la /melys_linkedin
```

**Expected output:**
```
drwxr-xr-x posts
drwxr-xr-x images
drwxr-xr-x archive
```

✅ **Done!** File system ready.

---

## Step 3: Import Workflow (3 minutes)

### 3.1 Download the Workflow

Download `melys_linkedin_workflow.json` to your computer.

### 3.2 Import to n8n

1. Open your n8n instance
2. Click **Workflows** (left sidebar)
3. Click **Import** (top right)
4. Click **Select a file** → Choose `melys_linkedin_workflow.json`
5. Click **Import**

You should see a workflow with ~30 nodes.

✅ **Done!** Workflow imported.

---

## Step 4: Configure Credentials (10 minutes)

### 4.1 Microsoft Excel OAuth2

1. In n8n, go to **Credentials** → **New**
2. Search for **Microsoft Excel**
3. Select **Microsoft Excel OAuth2 API**
4. Click **Sign in with Microsoft**
5. Authenticate with your Microsoft 365 account
6. Grant permissions:
   - `Files.ReadWrite`
   - `Files.ReadWrite.All`
   - `Sites.ReadWrite.All`
7. Click **Create**

**Name it:** `Microsoft Excel - Mely's`

### 4.2 Anthropic (Claude AI)

1. Go to https://console.anthropic.com/
2. Click **API Keys** → **Create Key**
3. Copy the API key
4. In n8n: **Credentials** → **New** → **Anthropic API**
5. Paste the API key
6. Click **Create**

**Name it:** `Anthropic - Mely's`

### 4.3 OpenAI (DALL-E)

1. Go to https://platform.openai.com/api-keys
2. Click **Create new secret key**
3. Copy the key
4. In n8n: **Credentials** → **New** → **OpenAI API**
5. Paste the API key
6. Click **Create**

**Name it:** `OpenAI - Mely's`

### 4.4 LinkedIn OAuth2

1. Go to https://www.linkedin.com/developers/apps
2. Create a new app (if you don't have one)
3. In app settings:
   - **Redirect URL**: `https://your-n8n-url/rest/oauth2-credential/callback`
   - **Products**: Request access to **Marketing Developer Platform**
4. Copy **Client ID** and **Client Secret**
5. In n8n: **Credentials** → **New** → **LinkedIn OAuth2 API**
6. Enter Client ID and Secret
7. Click **Connect** → Authorize
8. Click **Create**

**Name it:** `LinkedIn - Mely's Company Page`

### 4.5 Slack (Optional)

1. Go to https://api.slack.com/apps
2. Create a new app
3. Add OAuth scopes: `chat:write`, `channels:read`
4. Install app to workspace
5. Copy **OAuth Token**
6. In n8n: **Credentials** → **New** → **Slack OAuth2 API**
7. Complete OAuth flow
8. Click **Create**

**Name it:** `Slack - Mely's Notifications`

✅ **Done!** All credentials configured.

---

## Step 5: Assign Credentials to Nodes (5 minutes)

### 5.1 Open the Workflow

Click on the imported workflow to open it.

### 5.2 Assign Each Credential

Go through each node and assign the credentials you created:

**Excel Nodes** (5 nodes):
- Excel - Initialize Worksheet
- Excel - Add Content Row
- Excel - Get Approved Posts
- Excel - Mark as Posted
- Excel - Get Recent Posts

→ Assign: `Microsoft Excel - Mely's`

**Claude AI Node** (1 node):
- Claude AI - Content Generator

→ Assign: `Anthropic - Mely's`

**DALL-E Node** (1 node):
- DALL-E Image Generator

→ Assign: `OpenAI - Mely's`

**LinkedIn Node** (1 node):
- LinkedIn - Publish Post

→ Assign: `LinkedIn - Mely's Company Page`

**Slack Nodes** (3 nodes, optional):
- Slack - Success Notification
- Slack - Error Alert
- Slack - Weekly Report

→ Assign: `Slack - Mely's Notifications`

### 5.3 Update File Paths

If your directory is NOT `/melys_linkedin/`, update these nodes:

1. **JSON Validation & Duplicate Check**
   - Find: `/melys_linkedin/posts`
   - Replace with: `YOUR_PATH/posts`

2. **Save Image Data**
   - Find: `/melys_linkedin/images`
   - Replace with: `YOUR_PATH/images`

3. **Archive JSON File**
   - Find: `/melys_linkedin/archive`
   - Replace with: `YOUR_PATH/archive`

✅ **Done!** All nodes configured.

---

## Step 6: Test the Workflow (5 minutes)

### 6.1 Test Content Generation

1. Click on **Content Collection Trigger** node
2. Click **Test workflow** button (top right)
3. Click **Execute Workflow**

**Expected result:**
- RSS feeds are fetched
- Content is normalized
- JSON validation runs
- Claude generates bilingual content
- DALL-E creates an image
- New row appears in Excel with status "In Review"

**Check your Excel:**
- Open `melys_linkedin_master.xlsx`
- You should see a new row with generated content

### 6.2 Test Publishing Flow (Manual)

1. In Excel, find the test row
2. Set **Status** = `Approved`
3. Set **Publish_Date** = today's date (format: `2025-01-20`)
4. Save Excel

5. In n8n workflow, click **Daily Publisher (4 PM El Paso)** node
6. Click **Test workflow** → **Execute Workflow**

**Expected result:**
- Post publishes to LinkedIn
- Excel status updates to "Posted"
- LinkedIn URL is recorded
- Notification sent to Slack (if configured)

**⚠️ NOTE:** This will publish a REAL post to LinkedIn. To avoid this:
- Use a test LinkedIn account, OR
- Don't set Status to "Approved" and just verify the Excel read operation works

✅ **Done!** Workflow tested and working.

---

## Step 7: Activate Automation (2 minutes)

### 7.1 Disable One-Time Setup Node

1. Find node: **Excel - Initialize Worksheet**
2. Right-click → **Disable**
3. This was only needed for first run

### 7.2 Activate Triggers

Click on each trigger node and toggle **Active**:

1. **Content Collection Trigger**
   - Runs every 6 hours
   - Toggle **Active** → ON

2. **Daily Publisher (4 PM El Paso)**
   - Runs daily at 4 PM (America/Denver timezone)
   - Toggle **Active** → ON

3. **Weekly Report (Monday 9 AM)**
   - Runs every Monday at 9 AM
   - Toggle **Active** → ON

### 7.3 Save Workflow

Click **Save** (top right)

✅ **Done!** Automation is live!

---

## Daily Operations

### Content Approval Workflow

**Every day at 4 PM, approved posts will auto-publish.**

**Your tasks:**

1. **Review** new content in Excel (Status = "In Review")
2. **Edit** if needed (directly in Excel):
   - Post_EN (English version)
   - Post_ES (Spanish version)
   - Image_Link (replace with custom image if desired)
3. **Set** Publish_Date (format: YYYY-MM-DD)
4. **Change** Status to "Approved"
5. **Wait** for 4 PM (or manually trigger for immediate publish)

### Monitoring

**Check daily:**
- Slack notifications (or email)
- Excel for new "In Review" posts
- LinkedIn for published posts

**Check weekly:**
- Monday morning performance report
- Review engagement on published posts
- Optimize content strategy based on data

---

## Troubleshooting

### Issue: No content generated

**Quick Fix:**
1. Check RSS feeds are accessible (try URLs in browser)
2. Verify Claude API key is valid
3. Check n8n execution logs for errors
4. Manually execute workflow to see error details

### Issue: Content not publishing

**Quick Fix:**
1. Verify Status = "Approved" (case-sensitive)
2. Verify Publish_Date = today (format: YYYY-MM-DD)
3. Check LinkedIn OAuth token is valid
4. Review n8n execution logs

### Issue: Excel connection failed

**Quick Fix:**
1. Re-authenticate Microsoft Excel credential
2. Verify workbook is shared with service account
3. Check workbook name matches exactly: `melys_linkedin_master.xlsx`
4. Ensure table name is: `LinkedIn_Posts_Table`

### Issue: Duplicate posts

**Quick Fix:**
1. Check JSON validation logic is running
2. Verify file system permissions
3. Manually delete duplicate JSON files
4. Clear duplicate rows in Excel

---

## Next Steps

### Optimization

1. **Content Strategy**
   - Review engagement metrics weekly
   - Adjust Claude prompts based on performance
   - A/B test different content formats

2. **RSS Sources**
   - Add more relevant El Paso news sources
   - Filter for cleaning/facility-related content
   - Adjust collection frequency

3. **Posting Schedule**
   - Experiment with different posting times
   - Test multiple posts per day
   - Analyze best engagement times

### Expansion

1. **Additional Platforms**
   - Add Twitter/X integration
   - Add Facebook business page
   - Create newsletter from content

2. **Enhanced Features**
   - Add performance analytics dashboard
   - Implement content A/B testing
   - Create content calendar view

3. **Team Collaboration**
   - Add approval workflow notifications
   - Create content guidelines document
   - Train team on Excel approval process

---

## Support Resources

### Documentation
- [Full Setup Guide](./SETUP_GUIDE.md) - Comprehensive setup instructions
- [Architecture](./ARCHITECTURE.md) - System design and data flows
- [Claude Prompts](./CLAUDE_PROMPTS.md) - Prompt templates and examples
- [Excel Structure](./EXCEL_TABLE_STRUCTURE.sql) - Table schema reference

### n8n Resources
- [n8n Docs](https://docs.n8n.io/)
- [n8n Community](https://community.n8n.io/)
- [n8n Academy](https://academy.n8n.io/)

### API Documentation
- [Anthropic Claude](https://docs.anthropic.com/)
- [OpenAI DALL-E](https://platform.openai.com/docs/guides/images)
- [LinkedIn Marketing API](https://learn.microsoft.com/en-us/linkedin/)
- [Microsoft Graph](https://learn.microsoft.com/en-us/graph/)

---

## Quick Reference

### Cron Schedules

```
Content Collection:   Every 6 hours
Daily Publisher:      0 16 * * * (4 PM daily)
Weekly Report:        0 9 * * 1 (9 AM Mondays)
Timezone:             America/Denver (El Paso)
```

### Excel Status Values

```
In Review  → Content generated, awaiting approval
Approved   → Scheduled for publishing
Posted     → Successfully published
```

### File Paths

```
Posts:    /melys_linkedin/posts/YYYY-MM-DD/
Images:   /melys_linkedin/images/YYYY-MM-DD/
Archive:  /melys_linkedin/archive/YYYY-MM-DD/
```

### Important URLs

```
Anthropic Console:  https://console.anthropic.com/
OpenAI Platform:    https://platform.openai.com/
LinkedIn Developers: https://www.linkedin.com/developers/
Microsoft 365:      https://office.com/
```

---

## Success Checklist

After completing this guide, you should have:

- [x] Excel workbook created and configured
- [x] File system directories created
- [x] n8n workflow imported
- [x] All credentials configured and assigned
- [x] Workflow tested successfully
- [x] Automation triggers activated
- [x] First post generated and reviewed
- [x] Understanding of daily approval process
- [x] Monitoring and alerts configured

---

**Congratulations!** Your LinkedIn automation is now live.

Content will be generated every 6 hours and published daily at 4 PM El Paso time.

**Next:** Review content in Excel, approve posts, and watch your LinkedIn presence grow automatically!

---

**Quick Start Guide Version:** 1.0
**Last Updated:** 2025-10-27
**Support:** Refer to full documentation for detailed guidance
