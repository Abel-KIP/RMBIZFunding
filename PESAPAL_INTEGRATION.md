# Pesapal Payment Integration Guide

## ✅ Perfect Choice for Kenya!

Pesapal is the **BEST payment gateway for Kenya-based businesses**. It's trusted, reliable, and specifically designed for East Africa.

## 🎯 What Pesapal Offers

### Payment Methods
- ✅ **M-Pesa** (Best M-Pesa integration in Kenya)
- ✅ **Airtel Money**
- ✅ **Credit/Debit Cards** (Visa, Mastercard, Amex)
- ✅ **Bank Transfers**
- ✅ **International Cards**

### Features
- ✅ Multi-currency support (USD, KES, etc.)
- ✅ Automatic currency conversion
- ✅ Real-time payment notifications (IPN)
- ✅ Secure OAuth2 authentication
- ✅ PCI DSS compliant
- ✅ Mobile-optimized checkout
- ✅ Excellent uptime

### Coverage
- ✅ Kenya (primary)
- ✅ Uganda
- ✅ Tanzania
- ✅ Rwanda
- ✅ International cards accepted

## 🚀 Setup Instructions

### Step 1: Create Pesapal Account

1. Go to https://www.pesapal.com
2. Click "Sign Up" or "Get Started"
3. Choose "Business Account"
4. Fill in your business details:
   - Business name: RM Business Funding Solutions
   - Business type: Online Services
   - Country: Kenya
   - Email and phone
5. Complete KYC verification:
   - Upload business registration documents
   - ID/Passport
   - KRA PIN certificate
6. Wait for approval (usually 1-2 business days)

### Step 2: Get API Credentials

Once approved:

1. Login to Pesapal Dashboard
2. Go to **Settings** → **API Keys**
3. You'll see two environments:
   - **Sandbox** (for testing)
   - **Live** (for production)

#### For Testing (Sandbox):
- Copy **Consumer Key**
- Copy **Consumer Secret**
- Set environment to `sandbox`

#### For Production (Live):
- Copy **Consumer Key**
- Copy **Consumer Secret**
- Set environment to `live`

### Step 3: Configure Environment Variables

Edit your `.env` file:

```bash
# Pesapal Configuration
PESAPAL_CONSUMER_KEY=your-consumer-key-here
PESAPAL_CONSUMER_SECRET=your-consumer-secret-here
PESAPAL_ENVIRONMENT=sandbox  # Change to 'live' for production
```

**Important**: 
- Use **sandbox** credentials for testing
- Use **live** credentials for production
- Never commit credentials to git

### Step 4: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 5: Run Migrations

```bash
python manage.py migrate
```

### Step 6: Register IPN URL (Important!)

The IPN (Instant Payment Notification) URL must be registered with Pesapal.

#### Option A: Via Django Shell (Recommended)

```bash
python manage.py shell
```

Then run:

```python
from subscriptions.payment_service import PesapalPaymentService

pesapal = PesapalPaymentService()

# Replace with your actual domain
ipn_url = "https://yourdomain.com/subscriptions/ipn/pesapal/"

result = pesapal.register_ipn_url(ipn_url)
print(result)

# Save the IPN ID
if result.get('success'):
    ipn_id = result.get('ipn_id')
    print(f"IPN ID: {ipn_id}")
    # Add this to your settings.py: PESAPAL_IPN_ID = '{ipn_id}'
```

#### Option B: Via Pesapal Dashboard

1. Login to Pesapal Dashboard
2. Go to **Settings** → **IPN Settings**
3. Add IPN URL: `https://yourdomain.com/subscriptions/ipn/pesapal/`
4. Select notification type: **GET**
5. Save

### Step 7: Test Payment Flow

1. Start server: `python manage.py runserver`
2. Register a test user
3. Select a subscription plan
4. You'll be redirected to Pesapal
5. Use test credentials:

#### Pesapal Test Cards (Sandbox):
- **Success**: Card number `4111111111111111`
- **Expiry**: Any future date
- **CVV**: Any 3 digits

#### Test M-Pesa (Sandbox):
- Use any phone number
- You'll get a simulated STK push
- Approve the payment

## 💰 Subscription Plans (USD)

All plans are in USD and automatically converted to KES at checkout:

- **Monthly**: $20 USD (~KES 2,600)
- **Quarterly**: $50 USD (~KES 6,500)
- **Semi-Annual**: $95 USD (~KES 12,350)
- **Yearly**: $180 USD (~KES 23,400)

*Exchange rates are handled by Pesapal in real-time*

## 🔄 Payment Flow

### User Journey

```
1. User selects subscription plan
   ↓
2. System creates payment record
   ↓
3. User redirected to Pesapal
   ↓
4. User selects payment method (M-Pesa, Card, etc.)
   ↓
5. User completes payment
   ↓
6. Pesapal sends IPN notification
   ↓
7. System verifies payment
   ↓
8. Subscription activated
   ↓
9. User gets full access
```

### Technical Flow

```
subscribe() → pesapal_payment() → Pesapal API
                                        ↓
                                   User pays
                                        ↓
pesapal_callback() ← Pesapal redirect
        ↓
verify_payment()
        ↓
mark_completed()
        ↓
Subscription activated
```

## 🔐 Security Features

### OAuth2 Authentication
- Access tokens are cached for 5 minutes
- Automatic token refresh
- Secure API communication

### Payment Verification
- Double verification (callback + IPN)
- Transaction status checking
- Fraud prevention

### Data Protection
- No card data stored
- PCI DSS compliant
- Encrypted communication

## 📊 Admin Features

### View Payments
1. Login to `/admin`
2. Go to **Subscriptions** → **Payments**
3. See all transactions with status

### Manual Verification
If payment is stuck:

```bash
python manage.py shell
```

```python
from subscriptions.models import Payment
from subscriptions.payment_service import PesapalPaymentService

# Get payment
payment = Payment.objects.get(id=1)

# Check status
pesapal = PesapalPaymentService()
result = pesapal.get_transaction_status(payment.transaction_id)
print(result)

# If paid, complete manually
if result.get('paid'):
    payment.mark_completed()
```

## 🧪 Testing Checklist

- [ ] Sandbox credentials configured
- [ ] IPN URL registered
- [ ] User can select plan
- [ ] Redirects to Pesapal
- [ ] Test card payment works
- [ ] Test M-Pesa works (if available)
- [ ] Callback returns to site
- [ ] Payment verified
- [ ] Subscription activated
- [ ] User gets full access
- [ ] Payment recorded in admin
- [ ] IPN notification received

## 🚀 Production Deployment

### Before Going Live

1. **Switch to Live Credentials**
   ```bash
   PESAPAL_CONSUMER_KEY=your-live-consumer-key
   PESAPAL_CONSUMER_SECRET=your-live-consumer-secret
   PESAPAL_ENVIRONMENT=live
   ```

2. **Register Live IPN URL**
   - Use production domain
   - Register via dashboard or API
   - Save IPN ID to settings

3. **Test with Real Payment**
   - Make small test transaction
   - Verify it completes
   - Check admin panel
   - Verify IPN received

4. **Enable HTTPS**
   - Pesapal requires HTTPS in production
   - Use Let's Encrypt or similar
   - Update IPN URL to https://

5. **Monitor First Transactions**
   - Watch logs closely
   - Check Pesapal dashboard
   - Verify subscriptions activate

### Production URLs

```
IPN URL: https://yourdomain.com/subscriptions/ipn/pesapal/
Callback URL: https://yourdomain.com/subscriptions/pesapal-callback/{payment_id}/
```

## 📈 Monitoring

### Check Payment Status

```bash
# View recent payments
python manage.py shell
>>> from subscriptions.models import Payment
>>> Payment.objects.filter(status='pending').count()
>>> Payment.objects.filter(status='completed').count()
```

### Pesapal Dashboard

Monitor all transactions:
- https://www.pesapal.com/dashboard (Live)
- https://demo.pesapal.com/dashboard (Sandbox)

### Logs

```bash
tail -f logs/django.log | grep -i pesapal
```

## 🔧 Troubleshooting

### Payment Not Completing

1. Check Pesapal dashboard for transaction
2. Verify IPN URL is registered
3. Check logs for errors
4. Manually verify payment status

### IPN Not Received

1. Verify IPN URL is correct
2. Check it's accessible (not behind firewall)
3. Ensure HTTPS in production
4. Test IPN URL manually

### Authentication Failed

1. Verify consumer key and secret
2. Check environment setting (sandbox/live)
3. Ensure credentials match environment
4. Check Pesapal dashboard for API status

### Currency Conversion Issues

- Pesapal handles conversion automatically
- Check Pesapal dashboard for rates
- Verify USD amount is correct
- Customer sees KES amount at checkout

## 💡 Best Practices

1. **Always use sandbox for testing**
2. **Register IPN URL before going live**
3. **Monitor first transactions closely**
4. **Keep credentials secure**
5. **Log all payment attempts**
6. **Verify payments server-side**
7. **Handle failed payments gracefully**
8. **Provide clear error messages**

## 📞 Support

### Pesapal Support
- **Email**: support@pesapal.com
- **Phone**: +254 709 906 000
- **Docs**: https://developer.pesapal.com
- **Dashboard**: https://www.pesapal.com

### Platform Issues
- Check `DOCUMENTATION.md`
- Review `QUICK_REFERENCE.md`
- Check Django logs

## ✅ Summary

Pesapal integration is complete with:
- ✅ M-Pesa, Cards, Airtel Money, Bank transfers
- ✅ USD payments with automatic KES conversion
- ✅ Secure OAuth2 authentication
- ✅ Real-time IPN notifications
- ✅ Payment verification
- ✅ Admin management
- ✅ Production-ready

**Next Steps:**
1. Get Pesapal account approved
2. Add credentials to `.env`
3. Register IPN URL
4. Test with sandbox
5. Go live!

---

**Pesapal is the perfect payment solution for your Kenya-based grant intelligence platform!**
