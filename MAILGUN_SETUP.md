# 📧 Mailgun Email Setup Instructions

## Production-Ready Email Configuration

The platform now uses **Mailgun** for reliable email delivery in production.

### 🚀 Setup Steps

#### 1. Create Mailgun Account
- Go to [mailgun.com](https://www.mailgun.com/)
- Sign up for free account (1,000 emails/month free)
- Verify your account

#### 2. Add Your Domain
- In Mailgun dashboard, go to **Domains**
- Click **Add New Domain**
- Enter your domain (e.g., `rmfunding.com`)
- Follow DNS setup instructions

#### 3. Get API Credentials
- Go to **Settings** → **API Keys**
- Copy your **Private API Key**
- Note your **Domain Name**

#### 4. Update Environment Variables
```bash
# In your .env file
MAILGUN_API_KEY=key-1234567890abcdef1234567890abcdef
MAILGUN_DOMAIN=rmfunding.com
MAILGUN_API_URL=https://api.mailgun.net/v3
DEFAULT_FROM_EMAIL=RM Business Funding <noreply@rmfunding.com>
```

#### 5. DNS Configuration
Add these DNS records to your domain:

**TXT Record:**
```
Name: @
Value: v=spf1 include:mailgun.org ~all
```

**CNAME Records:**
```
Name: email.rmfunding.com
Value: mailgun.org

Name: _domainkey
Value: [Provided by Mailgun]
```

### 🧪 Testing Email Delivery

```python
# Test in Django shell
from django.core.mail import send_mail

send_mail(
    'Test Email',
    'This is a test email from RM Funding.',
    'noreply@rmfunding.com',
    ['test@example.com'],
    fail_silently=False,
)
```

### 📊 Email Features Enabled

✅ **Account Verification Emails**
✅ **Password Reset Emails** 
✅ **Subscription Notifications**
✅ **Grant Deadline Alerts**
✅ **Welcome Emails**
✅ **Admin Notifications**

### 🔧 Development Mode

Without Mailgun credentials, the system falls back to console output:
```
⚠️ Using console email backend - Set MAILGUN_API_KEY for production emails
```

### 💰 Pricing
- **Free**: 1,000 emails/month
- **Flex**: $0.80 per 1,000 emails
- **Growth**: $35/month for 50,000 emails

### 🛡️ Security Features
- DKIM signing
- SPF records
- Bounce handling
- Spam filtering
- Delivery tracking
- Click/open tracking

---

**Ready for Production!** 🚀