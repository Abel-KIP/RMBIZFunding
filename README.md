# RM Business Funding Solutions - Grant Intelligence Platform

A global, subscription-based grant intelligence platform connecting businesses to verified funding opportunities worldwide.

## Overview

This platform serves SMEs, startups, NGOs, and corporates seeking access to curated international funding opportunities through a premium, research-driven subscription service.

### Key Features

- **Subscription-Gated Access**: Public visitors see limited previews; subscribers unlock full grant details
- **Structured Grant Database**: Comprehensive fields including eligibility, funding amounts, deadlines, and application guidance
- **Global & Localized**: Multi-region support with timezone-aware deadlines and currency handling
- **Advanced Filtering**: Search by country, sector, organization type, and funding amount
- **User Dashboard**: Saved grants, recently viewed, personalized recommendations
- **Admin Panel**: Grant management, subscription control, analytics dashboard
- **Payment Integration**: Card, M-Pesa, and bank transfer support
- **Email Notifications**: Deadline alerts, new grant notifications, subscription reminders

## Technology Stack

- **Backend**: Django 4.2
- **Database**: PostgreSQL
- **Task Queue**: Celery + Redis
- **Frontend**: Bootstrap 5, vanilla JavaScript
- **Payments**: Stripe (cards), M-Pesa API, bank transfer

## Installation

### Prerequisites

- Python 3.10+
- PostgreSQL 12+
- Redis (for Celery)

### Setup Steps

1. **Clone and navigate to project**
```bash
cd /path/to/Grants
```

2. **Create virtual environment**
```bash
python3 -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

3. **Install dependencies**
```bash
pip install -r requirements.txt
```

4. **Configure environment**
```bash
cp .env.example .env
# Edit .env with your configuration
```

5. **Create PostgreSQL database**
```bash
sudo -u postgres psql
CREATE DATABASE grants_db;
CREATE USER grants_user WITH PASSWORD 'your_password';
GRANT ALL PRIVILEGES ON DATABASE grants_db TO grants_user;
\q
```

6. **Run migrations**
```bash
python manage.py makemigrations
python manage.py migrate
```

7. **Create superuser**
```bash
python manage.py createsuperuser
```

8. **Collect static files**
```bash
python manage.py collectstatic --noinput
```

9. **Run development server**
```bash
python manage.py runserver
```

Access the platform at `http://localhost:8000`
Admin panel at `http://localhost:8000/admin`

## Running Background Tasks

### Start Celery Worker
```bash
celery -A config worker -l info
```

### Start Celery Beat (Scheduler)
```bash
celery -A config beat -l info
```

## Subscription Plans

- **Monthly**: KES 2,000 (30 days)
- **Quarterly**: KES 5,000 (90 days)
- **Semi-Annual**: KES 10,000 (180 days)
- **Yearly**: KES 20,000 (365 days)

## Content Access Logic

### Guest Users (Non-Subscribers)
- View grant title
- See days until deadline
- View sector and region
- Cannot see: funding amounts, eligibility details, application links, required documents

### Subscribers (Active Subscription)
- Full grant details
- Funding amounts and ranges
- Complete eligibility criteria
- Application links and process
- Required documents list
- Save/bookmark grants
- Email notifications
- Personalized recommendations

## Admin Features

### Grant Management
- Add/edit/delete grants
- Publish/archive/verify grants
- Schedule publishing
- Bulk actions
- Analytics per grant

### Subscription Management
- View all subscribers
- Activate/deactivate subscriptions
- Manual subscription creation
- Payment tracking
- Renewal management

### Analytics Dashboard
- Total users and active subscribers
- Revenue tracking
- Most viewed grants
- Sector demand analytics
- Country-wise analytics
- Growth metrics

## Payment Integration

### Stripe (Card Payments)
Set in `.env`:
```
STRIPE_PUBLIC_KEY=pk_test_...
STRIPE_SECRET_KEY=sk_test_...
```

### M-Pesa
Set in `.env`:
```
MPESA_CONSUMER_KEY=your_key
MPESA_CONSUMER_SECRET=your_secret
MPESA_SHORTCODE=your_shortcode
MPESA_PASSKEY=your_passkey
```

### Bank Transfer
Configure bank details in `subscriptions/views.py` > `bank_transfer` function

## Localization

The platform is built with global support:
- Timezone-aware deadline handling
- Multi-currency support (via django-money)
- Country fields (via django-countries)
- Language framework ready (Django i18n)

To add translations:
```bash
python manage.py makemessages -l fr
python manage.py compilemessages
```

## Deployment

### Production Settings

1. Set `DEBUG=False` in `.env`
2. Configure `ALLOWED_HOSTS`
3. Set secure cookies and SSL redirect
4. Use production database credentials
5. Configure email backend (SMTP)
6. Set up Redis for Celery
7. Configure static/media file serving

### Recommended Stack
- **Server**: Ubuntu 20.04+
- **Web Server**: Nginx
- **WSGI**: Gunicorn
- **Process Manager**: Supervisor
- **SSL**: Let's Encrypt

### Example Gunicorn Command
```bash
gunicorn config.wsgi:application --bind 0.0.0.0:8000 --workers 3
```

### Nginx Configuration Example
```nginx
server {
    listen 80;
    server_name yourdomain.com;

    location /static/ {
        alias /path/to/Grants/staticfiles/;
    }

    location /media/ {
        alias /path/to/Grants/media/;
    }

    location / {
        proxy_pass http://127.0.0.1:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

## Management Commands

### Update Analytics
```bash
python manage.py update_analytics
```

## Security Features

- CSRF protection
- SQL injection prevention (Django ORM)
- XSS protection
- Secure password hashing
- Session security
- Content Security Policy ready
- Rate limiting ready (add django-ratelimit)

## Scaling Considerations

Current architecture supports 1,000+ users comfortably. For larger scale:

1. **Database**: Add read replicas, connection pooling
2. **Caching**: Implement Redis caching for queries
3. **CDN**: Use CloudFront/Cloudflare for static assets
4. **Search**: Add Elasticsearch for advanced search
5. **Queue**: Scale Celery workers horizontally
6. **Load Balancing**: Multiple Gunicorn instances behind load balancer

## API (Future Enhancement)

REST API structure is ready via Django REST Framework. To enable:
1. Create serializers in each app
2. Create API viewsets
3. Add API URLs
4. Implement token authentication

## Support & Maintenance

### Regular Tasks
- Daily: Monitor analytics, check payment processing
- Weekly: Review new grants, verify data quality
- Monthly: Analyze subscriber trends, update content strategy

### Backup Strategy
- Database: Daily automated backups
- Media files: Weekly backups
- Configuration: Version controlled

## License

Proprietary - RM Business Funding Solutions

## Contact

For technical support or inquiries:
- Email: info@rmfunding.com
- Website: [Your domain]

---

**Built for RM Business Funding Solutions** - Connecting businesses to global funding opportunities through premium intelligence.
# RMBIZFunding
