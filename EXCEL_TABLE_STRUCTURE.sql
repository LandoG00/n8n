-- EXCEL TABLE STRUCTURE REFERENCE
-- For: Mely's Janitorial Services LinkedIn Automation
-- Table Name: LinkedIn_Posts_Table
-- Worksheet: LinkedIn_Posts

/*
  IMPORTANT: This is NOT actual SQL - Excel Online uses its own table format.
  This file documents the table structure for reference.

  To create this table in Excel Online:
  1. Create headers in row 1
  2. Select the range (A1:L1 plus data rows)
  3. Insert > Table
  4. Name the table "LinkedIn_Posts_Table"
*/

-- COLUMN DEFINITIONS
-- ===================

/*
Column A: ID
- Type: Text
- Description: Unique identifier (first 8 characters of MD5 hash)
- Example: "a3f5e9c2"
- Auto-generated: Yes
- Editable: No
*/

/*
Column B: Source_URL
- Type: Text (Hyperlink)
- Description: URL of original source article
- Example: "https://www.elpasotimes.com/story/news/2025/01/15/..."
- Auto-generated: Yes
- Editable: No
*/

/*
Column C: Headline
- Type: Text
- Description: Original headline from source
- Example: "El Paso businesses see growth in Q4 2024"
- Auto-generated: Yes
- Editable: Yes (for customization)
*/

/*
Column D: Summary
- Type: Text (Long)
- Description: Article summary or snippet
- Example: "Local businesses reported strong performance..."
- Auto-generated: Yes
- Editable: Yes
*/

/*
Column E: Post_EN
- Type: Text (Long)
- Description: Generated English LinkedIn post content
- Max Length: ~1300 characters (LinkedIn limit: 3000)
- Auto-generated: Yes (by Claude AI)
- Editable: Yes (RECOMMENDED to review/edit)
- Format: Markdown-friendly
*/

/*
Column F: Post_ES
- Type: Text (Long)
- Description: Generated Spanish LinkedIn post content
- Max Length: ~1300 characters
- Auto-generated: Yes (by Claude AI)
- Editable: Yes (RECOMMENDED to review/edit)
- Format: Markdown-friendly
*/

/*
Column G: Image_Link
- Type: Text (Hyperlink)
- Description: URL to generated DALL-E/Leonardo image
- Example: "https://oaidalleapiprodscus.blob.core.windows.net/..."
- Auto-generated: Yes
- Editable: Yes (can replace with custom image URL)
*/

/*
Column H: Status
- Type: Text (Dropdown recommended)
- Description: Current workflow status
- Valid Values:
  * "In Review" - Content generated, awaiting human approval
  * "Approved" - Ready to publish (will post on Publish_Date)
  * "Posted" - Successfully published to LinkedIn
  * "Rejected" - Not suitable for posting (optional)
  * "Archived" - Old content (optional)
- Auto-generated: Yes (starts as "In Review")
- Editable: Yes (REQUIRED for publishing)
- DEFAULT: "In Review"
*/

/*
Column I: Publish_Date
- Type: Date
- Format: YYYY-MM-DD (ISO 8601)
- Description: Date when post should be published
- Example: "2025-01-20"
- Auto-generated: No (blank by default)
- Editable: Yes (REQUIRED before approval)
- Validation: Must be >= TODAY()
*/

/*
Column J: JSON_Path
- Type: Text (File Path)
- Description: File system path to source JSON file
- Example: "/melys_linkedin/posts/2025-01-15/post_001.json"
- Auto-generated: Yes
- Editable: No
- Used For: Archiving and audit trail
*/

/*
Column K: LinkedIn_URL
- Type: Text (Hyperlink)
- Description: URL of published LinkedIn post
- Example: "https://www.linkedin.com/feed/update/urn:li:share:1234567890"
- Auto-generated: Yes (after posting)
- Editable: No
- Populated: Only after Status = "Posted"
*/

/*
Column L: Timestamp
- Type: DateTime
- Format: ISO 8601 (YYYY-MM-DDTHH:mm:ss.sssZ)
- Description: When the row was created
- Example: "2025-01-15T10:30:00.000Z"
- Auto-generated: Yes
- Editable: No
- Timezone: UTC
*/

-- EXCEL TABLE SETUP INSTRUCTIONS
-- ================================

/*
STEP 1: Create Headers
In Excel Online, in the worksheet "LinkedIn_Posts", create this header row:

Row 1:
| ID | Source_URL | Headline | Summary | Post_EN | Post_ES | Image_Link | Status | Publish_Date | JSON_Path | LinkedIn_URL | Timestamp |

*/

/*
STEP 2: Format Columns

A. Select columns and apply formats:
   - Column A (ID): Text
   - Column B (Source_URL): Text
   - Column C (Headline): Text
   - Column D (Summary): Text, wrap text enabled
   - Column E (Post_EN): Text, wrap text enabled
   - Column F (Post_ES): Text, wrap text enabled
   - Column G (Image_Link): Text
   - Column H (Status): Text
   - Column I (Publish_Date): Date (format: yyyy-mm-dd)
   - Column J (JSON_Path): Text
   - Column K (LinkedIn_URL): Text
   - Column L (Timestamp): Custom (yyyy-mm-dd hh:mm:ss)

*/

/*
STEP 3: Create Table

1. Select range A1:L1 (headers only to start)
2. Click "Insert" > "Table"
3. Check "My table has headers"
4. Click OK
5. Name the table: "LinkedIn_Posts_Table"
   (Table Tools > Design > Table Name)

*/

/*
STEP 4: Add Data Validation (Optional but Recommended)

For Column H (Status), add dropdown:
1. Select column H (starting from H2)
2. Data > Data Validation
3. Allow: List
4. Source: In Review,Approved,Posted,Rejected,Archived
5. Check "Ignore blank"
6. Click OK

For Column I (Publish_Date), add date validation:
1. Select column I (starting from I2)
2. Data > Data Validation
3. Allow: Date
4. Data: greater than or equal to
5. Formula: =TODAY()
6. Error Alert: "Date must be today or future"
7. Click OK

*/

/*
STEP 5: Conditional Formatting (Optional - for visual status tracking)

Status Color Coding:
1. Select column H (Status column)
2. Home > Conditional Formatting > New Rule
3. Format cells that contain > Specific Text

Rules:
- "In Review" = Yellow background (#FFF3CD), Orange text (#856404)
- "Approved" = Blue background (#D1ECF1), Dark blue text (#0C5460)
- "Posted" = Green background (#D4EDDA), Dark green text (#155724)
- "Rejected" = Red background (#F8D7DA), Dark red text (#721C24)
- "Archived" = Gray background (#E2E3E5), Dark gray text (#383D41)

*/

/*
STEP 6: Freeze Panes (for easier navigation)

1. Click on cell A2 (first data row)
2. View > Freeze Panes > Freeze Top Row
3. (Optional) Also freeze first column if you want ID always visible

*/

/*
STEP 7: Set Column Widths (Recommended)

| Column | Width (pixels) | Reason |
|--------|----------------|--------|
| A (ID) | 80 | Short hash |
| B (Source_URL) | 150 | URLs can be long |
| C (Headline) | 200 | Readable headlines |
| D (Summary) | 250 | Preview text |
| E (Post_EN) | 300 | Full content preview |
| F (Post_ES) | 300 | Full content preview |
| G (Image_Link) | 120 | URL reference |
| H (Status) | 100 | Status text |
| I (Publish_Date) | 120 | Date format |
| J (JSON_Path) | 150 | File path |
| K (LinkedIn_URL) | 150 | Post URL |
| L (Timestamp) | 150 | DateTime |

*/

-- EXAMPLE DATA ROWS
-- ==================

/*
Example Row 1:

ID: f7e3a9c1
Source_URL: https://www.elpasotimes.com/story/business/2025/01/15/el-paso-commercial-growth
Headline: El Paso sees 15% growth in commercial real estate
Summary: The El Paso commercial sector experienced significant growth in Q4 2024, with particular strength in office and retail spaces...
Post_EN: 📈 El Paso's commercial sector is thriving!

Recent data shows a 15% increase in commercial real estate activity. This growth creates more opportunities for professional facility maintenance.

Key insight: Growing businesses need reliable partners to maintain their expanding spaces.

At Mely's Janitorial Services, we're ready to support El Paso's business growth with top-tier commercial cleaning solutions.

Contact us for a cleaner, healthier workspace — melysjanitorial.com

#ElPasoCleaning #FacilityManagement #CommercialCleaning #JanitorialServices #ElPasoBusiness

Post_ES: 📈 ¡El sector comercial de El Paso está prosperando!

Datos recientes muestran un aumento del 15% en la actividad inmobiliaria comercial. Este crecimiento crea más oportunidades para el mantenimiento profesional de instalaciones.

Perspectiva clave: Las empresas en crecimiento necesitan socios confiables para mantener sus espacios en expansión.

En Mely's Janitorial Services, estamos listos para apoyar el crecimiento empresarial de El Paso con soluciones de limpieza comercial de primer nivel.

Contáctenos para un espacio de trabajo más limpio y saludable — melysjanitorial.com

#ElPasoCleaning #FacilityManagement #CommercialCleaning #JanitorialServices #ElPasoBusiness

Image_Link: https://oaidalleapiprodscus.blob.core.windows.net/private/org-xxx/user-xxx/img-abc123.png
Status: In Review
Publish_Date: 2025-01-20
JSON_Path: /melys_linkedin/posts/2025-01-15/post_001.json
LinkedIn_URL:
Timestamp: 2025-01-15T14:30:00.000Z

*/

-- EXCEL FORMULAS (Optional Enhancements)
-- ========================================

/*
Add these formulas in new columns if desired:

Column M: Days Until Publish
=IF(ISBLANK(I2),"Not Scheduled",I2-TODAY())

Column N: Character Count (English)
=LEN(E2)

Column O: Character Count (Spanish)
=LEN(F2)

Column P: Posting Delay (hours)
=IF(K2="","",(L2-K2)*24)

*/

-- FILTERS & VIEWS
-- ================

/*
Create these custom views for easier management:

View 1: "Pending Review"
- Filter: Status = "In Review"
- Sort: Timestamp (newest first)

View 2: "Ready to Publish"
- Filter: Status = "Approved" AND Publish_Date >= TODAY()
- Sort: Publish_Date (earliest first)

View 3: "Published This Week"
- Filter: Status = "Posted" AND Timestamp >= TODAY()-7
- Sort: Timestamp (newest first)

View 4: "All Active"
- Filter: Status NOT IN ("Archived", "Rejected")
- Sort: Timestamp (newest first)

*/

-- BACKUP & MAINTENANCE
-- =====================

/*
RECOMMENDED PRACTICES:

1. Enable Excel Version History
   - OneDrive automatically tracks versions
   - Access via: File > Info > Version History

2. Weekly Backups
   - Download Excel file to local storage
   - Keep last 4 weekly backups

3. Monthly Archives
   - Move rows with Status="Posted" and Timestamp > 90 days
   - to separate worksheet "Archive_YYYY_QX"

4. Data Retention Policy
   - Keep "Posted" items for 90 days in main table
   - Archive older items
   - Permanent deletion after 2 years (legal compliance)

*/

-- TROUBLESHOOTING
-- ================

/*
ISSUE: n8n can't find table

SOLUTION:
1. Verify table name is exactly "LinkedIn_Posts_Table"
2. Check worksheet name is exactly "LinkedIn_Posts"
3. Ensure table includes header row
4. Verify workbook is shared with n8n service account

---

ISSUE: Data not updating

SOLUTION:
1. Check Excel OAuth token in n8n credentials
2. Verify workbook permissions (Edit access required)
3. Test connection in n8n credential settings
4. Check for Excel Online service outages

---

ISSUE: Duplicate rows appearing

SOLUTION:
1. Verify ID column has unique values
2. Check JSON validation logic in workflow
3. Remove duplicate rows manually
4. Re-run workflow with fixed validation

*/

-- INTEGRATION NOTES
-- ==================

/*
n8n Excel Node Configuration:

1. Workbook ID can be found in the Excel Online URL:
   https://[tenant].sharepoint.com/sites/[site]/_layouts/15/Doc.aspx?sourcedoc={WORKBOOK-ID}

2. Use "Resource Locator" mode in n8n:
   - Mode: "By Name" (easier) or "By ID" (more reliable)
   - Value: "melys_linkedin_master.xlsx" or workbook ID

3. Table operations:
   - Add Row: Appends new data
   - Update Row: Requires row ID (use unique ID column)
   - Get Rows: Supports filtering (use for Approved posts query)
   - Delete Row: Use carefully (better to update Status instead)

4. Column mapping:
   - n8n sends JSON object
   - Keys must match Excel column names EXACTLY (case-sensitive)
   - Missing columns will be left blank
   - Extra keys will be ignored

*/

-- API LIMITS & CONSIDERATIONS
-- =============================

/*
Microsoft Graph API (Excel Online) Limits:

- Requests per app per user: 10,000 per 10 minutes
- Maximum rows per request: 5,000
- Maximum concurrent requests: 4 per user
- Table size limit: 1 million rows (practical limit: 100k for performance)

Recommendations:
1. Batch operations when possible
2. Implement retry logic with exponential backoff
3. Cache data locally to reduce API calls
4. Archive old data to keep table size manageable

*/

-- END OF STRUCTURE REFERENCE
