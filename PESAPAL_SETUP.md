# Pesapal Quick Setup Guide

## ✅ Why Pesapal?

**Perfect for Kenya!** Pesapal is Kenya's leading payment gateway with:
- ✅ M-Pesa (best integration)
- ✅ Airtel Money
- ✅ Cards (Visa, Mastercard, Amex)
- ✅ Bank transfers
- ✅ International payments
- ✅ USD support with auto-conversion to KES

## 🚀 5-Minute Setup

### 1. Get Pesapal Account (5 min)

1. Go to https://www.pesapal.com
2. Click "Sign Up" → Business Account
3. Fill business details
4. Upload KYC documents (business registration, ID, KRA PIN)
5. Wait for approval (1-2 days)

### 2. Get API Keys (2 min)

Once approved:
1. Login to Pesapal Dashboard
2. Settings → API Keys
3. Copy **Consumer Key**
4. Copy **Consumer Secret**

### 3. Configure .env (1 min)

```bash
PESAPAL_CONSUMER_KEY=your-consumer-key
PESAPAL_CONSUMER_SECRET=your-consumer-secret
PESAPAL_ENVIRONMENT=sandbox  # Use 'live' for production
```

### 4. Install & Migrate (2 min)

```bash
pip install -r requirements.txt
python manage.py migrate
```

### 5. Register IPN URL (2 min)

```bash
python manage.py shell
```

```python
from subscriptions.payment_service import PesapalPaymentService

pesapal = PesapalPaymentService()
result = pesapal.register_ipn_url("https://yourdomain.com/subscriptions/ipn/pesapal/")
print(result)
```

### 6. Test (5 min)

```bash
python manage.py runserver
```

1. Register test user
2. Select subscription plan
3. Redirected to Pesapal
4. Use test card: `4111111111111111`
5. Complete payment
6. Subscription activated!

## 💰 Pricing (USD → KES)

All plans in USD, converted to KES at checkout:

- **Monthly**: $20 (~KES 2,600)
- **Quarterly**: $50 (~KES 6,500)
- **Semi-Annual**: $95 (~KES 12,350)
- **Yearly**: $180 (~KES 23,400)

## 🧪 Test Credentials

### Sandbox Test Card
- **Card**: 4111111111111111
- **Expiry**: Any future date
- **CVV**: Any 3 digits

### Test M-Pesa
- Use any phone number in sandbox
- Simulated STK push

## 🚀 Go Live

1. Switch to live credentials in `.env`
2. Change `PESAPAL_ENVIRONMENT=live`
3. Register live IPN URL
4. Enable HTTPS
5. Test with small real payment
6. Launch!

## 📞 Support

- **Pesapal**: support@pesapal.com | +254 709 906 000
- **Docs**: https://developer.pesapal.com
- **Dashboard**: https://www.pesapal.com

## ✅ What's Included

- ✅ M-Pesa integration
- ✅ Card payments
- ✅ Airtel Money
- ✅ Bank transfers
- ✅ USD → KES conversion
- ✅ Real-time notifications
- ✅ Payment verification
- ✅ Admin dashboard
- ✅ Production-ready

---

**See `PESAPAL_INTEGRATION.md` for complete documentation**
