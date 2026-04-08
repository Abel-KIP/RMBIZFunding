Below is the **updated description for your developers**.


---

# Admin Panel — Global-Grade Platform (Single Admin Operation)

The admin panel should function as the **central command system of a global grant intelligence platform**, designed for efficient management by **one administrator located in Kenya**. While the operational team is currently a single person, the system must still be built with **global standards, scalability, and professional data handling**, because the website serves **international grant opportunities and users worldwide**.

The panel should feel like a **modern SaaS operations dashboard**, similar to Stripe, Notion Admin, or professional analytics platforms. The interface must be **clean, structured, and optimized for fast manual workflows**, since all grant opportunities will initially be entered manually by the admin.

Even though only one person manages the system now, the platform architecture should remain **future-ready for team expansion**.

---

# Overall Layout

The admin panel should follow a **three-zone layout** optimized for productivity.

### 1. Left Sidebar (Main Navigation)

A fixed sidebar should contain the core system modules:

* Dashboard
* Grants
* Subscribers
* Payments
* Analytics
* Content
* Notifications
* Localization & Regions
* Settings
* Activity Logs

Since there is **only one admin currently**, the **Admin Users / Roles module can be hidden or simplified** in version one. However, the system architecture should still allow role management later.

Each sidebar item should include a simple icon and expandable structure where needed.

Example:

Grants
• All Grants
• Drafts
• Scheduled
• Published
• Expired
• Verified

Analytics
• Overview
• Users
• Grants
• Revenue
• Geography

---

# Top Header Bar

The header bar should remain visible across the entire admin panel.

Left side:
Global search bar that can search:

* grant titles
* funding organizations
* subscribers
* countries
* tags

Right side:

* Quick action button: **Add Grant**
* Notifications icon
* Timezone indicator
* Admin profile

Since the admin operates from Kenya, the system should default to:

Timezone: **East Africa Time (EAT)**
Currency reference: **KES**

However, the system must still correctly manage **global data such as international grant deadlines and funding currencies**.

---

# Dashboard (Main Landing Page)

The dashboard should give the single admin an immediate overview of the platform.

The first row should contain key metrics:

* Total grants in database
* Published grants
* Grants expiring soon
* Total registered users
* Active subscribers
* Monthly subscription revenue

The next section should show visual charts:

* Grants added over time
* Subscriber growth
* Revenue trend
* Top countries using the platform
* Most viewed grants
* Most searched sectors

There should also be an **Operational Alerts section** highlighting:

* grants expiring within 3 days
* unpublished drafts
* pending bank transfer payments
* subscription renewals due soon

Since only one person manages the platform, these alerts help prioritize daily tasks.

---

# Grants Management (Core System)

This is the **most important module**.

The main screen should display a **data table of all grants** with filtering and sorting capabilities.

Columns should include:

* Grant Title
* Funding Organization
* Country / Region
* Sector
* Funding Amount
* Deadline
* Posted Date
* Status
* Verified

Filters should include:

* Country
* Sector
* Funding amount range
* Deadline window
* Organization type

Even though grants are global, the interface should remain **simple and efficient for one admin entering opportunities manually**.

---

# Grant Creation / Editing Interface

When creating a grant, the interface should be structured to reduce errors.

The form should be divided into sections:

### Overview

* Title
* Funding organization
* Country / Region
* Sector
* Grant amount
* Deadline

### Eligibility

* Eligibility criteria
* Organization types supported

### Application Details

* Application link
* Required documents

### Metadata

* Tags
* Posted date

### Publishing

* Save draft
* Publish
* Schedule publishing
* Mark verified

A preview feature should allow the admin to see:

* **Public preview (locked view)**
* **Subscriber full view**

This ensures the correct information is hidden for non-subscribers.

---

# Subscriber Management

Even with one admin, subscriber management must behave like a **light CRM system**.

The subscriber list should include:

* Name
* Email
* Organization
* Country
* Subscription plan
* Renewal date
* Payment status

Clicking a subscriber should open a profile page containing:

* subscription history
* payment records
* saved grants
* recent activity

The admin should be able to:

* activate accounts
* suspend accounts
* extend subscriptions
* verify bank transfer payments

---

# Payments Module

This module tracks all subscription transactions.

The dashboard should display:

* revenue by subscription plan
* payment method distribution
* successful vs failed payments

Each transaction record should include:

* subscriber
* plan
* amount
* payment method
* transaction reference
* status
* date

Payment channels supported:

* Card
* M-Pesa
* Bank transfer

Since the admin is in Kenya, **M-Pesa transactions will likely require manual verification for some cases**, so the interface must support marking payments as verified.

---

# Analytics Module

This section provides strategic insights about the platform.

Important dashboards should include:

### User Analytics

* registrations
* subscriber conversions
* active users

### Grant Analytics

* most viewed grants
* most bookmarked grants
* sector demand

### Geography Analytics

Because this is a **global platform**, this section should display:

* users by country
* subscribers by region
* demand by geographic region

A world map visualization can help identify where platform usage is strongest.

---

# Content Module

This section manages:

* blog posts
* funding insights
* reports
* platform announcements

Content supports the brand positioning of RM Funding Solutions as a **funding advisory platform with research insights**, not just a listings site .

Posts should support:

* scheduling
* tags
* images
* rich text editing

---

# Notifications Module

This allows the admin to communicate with users.

Possible notification types:

* new grant alerts
* featured grant announcements
* subscription renewal reminders
* platform announcements

Notifications should be sendable to:

* all users
* subscribers only
* users in specific countries
* users interested in certain sectors

---

# Localization & Global Data Handling

Even though the admin operates from Kenya, the system must remain **fully global**.

The platform should support:

* international country lists
* sector classification
* standardized region categories
* multiple currencies
* timezone-safe deadline handling

Deadlines should always be stored internally in a **standardized format**, then displayed correctly for users worldwide.

Currency values from global grants should support international currencies.

This ensures the platform never becomes **Kenya-only in its structure**.

---

# Activity Logs

Every system action should be recorded:

* grant created
* grant edited
* grant published
* subscription activated
* payment verified
* content published

Since there is only one admin, this log acts mainly as an **audit history and troubleshooting tool**.

---

# Settings

This section manages system configuration.

Important categories:

General
Subscription Plans
Payment Channels
Notifications
Branding
SEO Settings
Security Controls

Subscription plans must include:

Monthly — KES 2000
Quarterly — KES 5000
Semi-Annual — KES 10000
Yearly — KES 20000

---

# Design Expectations

The admin panel should feel like **professional SaaS software**, not a basic CMS.

Important UI qualities:

* clean layout
* large readable tables
* clear status badges
* responsive charts
* fast navigation
* desktop-first design

Status badges should include:

Draft
Published
Verified
Expired
Active
Suspended
Paid
Pending

---

# Summary for Developers

Build the admin panel as a **professional SaaS dashboard for a global grant intelligence platform**, optimized for **efficient operation by a single admin based in Kenya**, while maintaining **global data handling, scalable architecture, and enterprise-level analytics capabilities**.
