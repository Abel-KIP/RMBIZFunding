# Payment Integration - Quick Start

## ✅ What Changed

The platform now uses:
- **Stripe** for international card payments
- **Flutterwave** for African mobile money, bank transfers, and local payments
- **USD as base currency** - all payments converted to USD

## 🚀 Quick Setup

### 1. Get API Keys

**Stripe** (https://dashboard.stripe.com):
- Sign up / Login
- Get Publishable Key (`pk_test_...`)
- Get Secret Key (`sk_test_...`)

**Flutterwave** (https://dashboard.flutterwave.com):
- Sign up / Login
- Complete KYC verification
- Get Public Key
- Get Secret Key
- Get Encryption Key

### 2. Update .env File

```bash
# Stripe
STRIPE_PUBLIC_KEY=pk_test_your_key_here
STRIPE_SECRET_KEY=sk_test_your_key_here

# Flutterwave
FLUTTERWAVE_PUBLIC_KEY=FLWPUBK_TEST-your_key_here
FLUTTERWAVE_SECRET_KEY=FLWSECK_TEST-your_key_here
FLUTTERWAVE_ENCRYPTION_KEY=FLWSECK_TEST-your_encryption_key
```

### 3. Install/Update Dependencies

```bash
pip install -r requirements.txt
```

### 4. Run Migrations

```bash
python manage.py migrate
```

### 5. Test Payment Flow

1. Start server: `python manage.py runserver`
2. Register a test user
3. Select a subscription plan
4. Choose payment method:
   - **Card**: Use Stripe test card `4242 4242 4242 4242`
   - **Flutterwave**: Use test credentials from dashboard

## 💰 Subscription Plans (USD)

- **Monthly**: $20 USD (30 days)
- **Quarterly**: $50 USD (90 days)
- **Semi-Annual**: $95 USD (180 days)
- **Yearly**: $180 USD (365 days)

## 🌍 Currency Conversion

- Platform stores all prices in USD
- Stripe charges in USD
- Flutterwave automatically converts USD to local currency at checkout
- User pays in their local currency
- Platform records payment in USD

## 📚 Full Documentation

See `PAYMENT_INTEGRATION.md` for:
- Detailed setup instructions
- Webhook configuration
- Testing guide
- Production deployment
- Troubleshooting

## 🔐 Security Notes

- Never commit API keys to git
- Use test keys for development
- Switch to live keys only in production
- Always use HTTPS in production
- Webhooks verify signatures automatically

## ✅ Payment Features

- ✅ Stripe card payments (global)
- ✅ Flutterwave mobile money (M-Pesa, MTN, Airtel, etc.)
- ✅ Bank transfers
- ✅ USSD payments
- ✅ Automatic currency conversion
- ✅ Instant subscription activation
- ✅ Webhook payment confirmation
- ✅ Payment history tracking
- ✅ Admin payment management

## 🎯 Next Steps

1. Get API keys from Stripe and Flutterwave
2. Add to `.env` file
3. Test with test cards/accounts
4. Configure webhooks for production
5. Switch to live keys when ready to launch

---

**All payments are processed securely via Stripe and Flutterwave with automatic USD conversion.**
