# Payment Integration Guide - Stripe + Flutterwave

## Overview

The platform now uses **Stripe** for international card payments and **Flutterwave** for African mobile money, bank transfers, and local payment methods. All payments are processed in **USD** regardless of the payment method used.

## Payment Flow

```
User selects plan → Chooses payment method → Processes payment → Subscription activated
```

### Payment Methods

1. **Stripe (Card Payments)**
   - Visa, Mastercard, Amex
   - Global coverage
   - Instant activation

2. **Flutterwave (Multiple Options)**
   - Mobile Money (M-Pesa, MTN, Airtel, etc.)
   - Bank Transfer
   - USSD
   - Local cards
   - Converts USD to local currency automatically

## Setup Instructions

### 1. Get API Keys

#### Stripe
1. Go to https://dashboard.stripe.com/register
2. Complete registration
3. Navigate to Developers → API Keys
4. Copy:
   - **Publishable key** (starts with `pk_`)
   - **Secret key** (starts with `sk_`)
5. For webhooks: Developers → Webhooks → Add endpoint
   - URL: `https://yourdomain.com/subscriptions/webhooks/stripe/`
   - Events: `payment_intent.succeeded`
   - Copy **Webhook signing secret**

#### Flutterwave
1. Go to https://dashboard.flutterwave.com/signup
2. Complete registration and KYC
3. Navigate to Settings → API
4. Copy:
   - **Public Key**
   - **Secret Key**
   - **Encryption Key**
5. For webhooks: Settings → Webhooks
   - URL: `https://yourdomain.com/subscriptions/webhooks/flutterwave/`
   - Events: `charge.completed`

### 2. Configure Environment Variables

Edit your `.env` file:

```bash
# Stripe Configuration
STRIPE_PUBLIC_KEY=pk_test_xxxxxxxxxxxxx
STRIPE_SECRET_KEY=sk_test_xxxxxxxxxxxxx
STRIPE_WEBHOOK_SECRET=whsec_xxxxxxxxxxxxx

# Flutterwave Configuration
FLUTTERWAVE_PUBLIC_KEY=FLWPUBK_TEST-xxxxxxxxxxxxx
FLUTTERWAVE_SECRET_KEY=FLWSECK_TEST-xxxxxxxxxxxxx
FLUTTERWAVE_ENCRYPTION_KEY=FLWSECK_TESTxxxxxxxxxxxxx
```

**Important**: Use test keys for development, live keys for production.

### 3. Install Dependencies

```bash
pip install stripe==7.8.0
pip install flutterwave==1.0.8
```

Or reinstall all:
```bash
pip install -r requirements.txt
```

### 4. Test Payment Integration

#### Test Stripe (Development)

Use Stripe test cards:
- **Success**: 4242 4242 4242 4242
- **Decline**: 4000 0000 0000 0002
- **3D Secure**: 4000 0025 0000 3155
- Any future expiry date, any CVC

#### Test Flutterwave (Development)

Flutterwave provides test credentials and sandbox environment.

### 5. Database Migration

Run migration to update Payment model:

```bash
python manage.py makemigrations subscriptions
python manage.py migrate subscriptions
```

## Currency Conversion

### How It Works

1. **Platform stores prices in USD** (settings.py)
2. **Stripe**: Charges in USD directly
3. **Flutterwave**: 
   - Receives USD amount
   - Converts to user's local currency at checkout
   - Processes payment in local currency
   - Reports back in USD

### Example

- Plan: $20 USD
- User in Kenya selects Flutterwave
- Flutterwave converts: $20 → ~KES 2,600 (at current rate)
- User pays KES 2,600
- Platform records: $20 USD payment

## Webhook Configuration

### Why Webhooks?

Webhooks ensure payment confirmation even if user closes browser or loses connection.

### Stripe Webhook Setup

1. In Stripe Dashboard: Developers → Webhooks
2. Add endpoint: `https://yourdomain.com/subscriptions/webhooks/stripe/`
3. Select event: `payment_intent.succeeded`
4. Copy webhook signing secret to `.env`

### Flutterwave Webhook Setup

1. In Flutterwave Dashboard: Settings → Webhooks
2. Add URL: `https://yourdomain.com/subscriptions/webhooks/flutterwave/`
3. Select event: `charge.completed`
4. Save

### Testing Webhooks Locally

Use ngrok or similar:

```bash
# Install ngrok
brew install ngrok  # macOS
# or download from https://ngrok.com

# Start ngrok
ngrok http 8000

# Use the https URL for webhook endpoints
# Example: https://abc123.ngrok.io/subscriptions/webhooks/stripe/
```

## Payment Service Architecture

### Files Structure

```
subscriptions/
├── payment_service.py      # Payment gateway integration
├── views.py                # Payment flow views
├── models.py               # Payment & Subscription models
└── urls.py                 # Payment URLs + webhooks
```

### Payment Service Classes

#### StripePaymentService
- `create_payment_intent()` - Initialize payment
- `verify_payment()` - Confirm payment status

#### FlutterwavePaymentService
- `initiate_payment()` - Start payment flow
- `verify_payment()` - Verify transaction

## Testing Checklist

### Stripe Card Payment
- [ ] User can select card payment
- [ ] Stripe payment form loads
- [ ] Test card processes successfully
- [ ] Subscription activates immediately
- [ ] User redirected to dashboard
- [ ] Payment recorded in admin

### Flutterwave Payment
- [ ] User can select Flutterwave
- [ ] Payment options display (mobile money, bank, etc.)
- [ ] Redirects to Flutterwave page
- [ ] Test payment completes
- [ ] Callback returns to site
- [ ] Subscription activates
- [ ] Payment recorded in admin

### Webhooks
- [ ] Stripe webhook receives events
- [ ] Flutterwave webhook receives events
- [ ] Payments confirmed via webhook
- [ ] Subscriptions activated via webhook

## Production Deployment

### 1. Switch to Live Keys

Update `.env` with live keys:
```bash
STRIPE_PUBLIC_KEY=pk_live_xxxxxxxxxxxxx
STRIPE_SECRET_KEY=sk_live_xxxxxxxxxxxxx
FLUTTERWAVE_PUBLIC_KEY=FLWPUBK-xxxxxxxxxxxxx
FLUTTERWAVE_SECRET_KEY=FLWSECK-xxxxxxxxxxxxx
```

### 2. Update Webhook URLs

Point webhooks to production domain:
- Stripe: `https://yourdomain.com/subscriptions/webhooks/stripe/`
- Flutterwave: `https://yourdomain.com/subscriptions/webhooks/flutterwave/`

### 3. SSL Certificate

Ensure HTTPS is enabled (required for payment processing).

### 4. Test Live Payments

Make small test transactions with real payment methods.

## Monitoring & Logs

### Check Payment Logs

```bash
# Django logs
tail -f logs/django.log | grep payment

# Check specific payment
python manage.py shell
>>> from subscriptions.models import Payment
>>> Payment.objects.filter(status='pending')
```

### Stripe Dashboard

Monitor payments: https://dashboard.stripe.com/payments

### Flutterwave Dashboard

Monitor transactions: https://dashboard.flutterwave.com/transactions

## Troubleshooting

### Payment Not Completing

1. Check logs: `tail -f logs/django.log`
2. Verify API keys in `.env`
3. Check webhook delivery in dashboard
4. Verify payment status in gateway dashboard

### Webhook Not Receiving Events

1. Verify webhook URL is correct
2. Check webhook signing secret
3. Test webhook with dashboard tools
4. Check firewall/security settings

### Currency Conversion Issues

1. Flutterwave handles conversion automatically
2. Check Flutterwave dashboard for conversion rates
3. Verify USD amount is correct in database

## Security Best Practices

1. **Never commit API keys** to version control
2. **Use environment variables** for all secrets
3. **Verify webhook signatures** (already implemented)
4. **Use HTTPS** in production
5. **Validate payment amounts** server-side
6. **Log all transactions** for audit trail

## Support

### Stripe Support
- Docs: https://stripe.com/docs
- Support: https://support.stripe.com

### Flutterwave Support
- Docs: https://developer.flutterwave.com
- Support: support@flutterwavego.com

### Platform Issues
- Check `DOCUMENTATION.md`
- Review `QUICK_REFERENCE.md`
- Check Django logs

## Quick Commands

```bash
# Test payment service
python manage.py shell
>>> from subscriptions.payment_service import StripePaymentService
>>> result = StripePaymentService.create_payment_intent(20, 'test@example.com')
>>> print(result)

# Check pending payments
python manage.py shell
>>> from subscriptions.models import Payment
>>> Payment.objects.filter(status='pending').count()

# Manually complete payment (testing)
python manage.py shell
>>> payment = Payment.objects.get(id=1)
>>> payment.mark_completed()
```

## Next Steps

1. Get API keys from Stripe and Flutterwave
2. Add keys to `.env` file
3. Test with test cards/accounts
4. Configure webhooks
5. Test full payment flow
6. Switch to live keys for production
7. Monitor first real transactions

---

**All payments are now processed in USD with automatic currency conversion via Flutterwave for local payment methods.**
