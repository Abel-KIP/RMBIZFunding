# Quick Reference Guide

## Common Commands

### Development Server
```bash
python manage.py runserver
# Access: http://localhost:8000
# Admin: http://localhost:8000/admin
```

### Database Operations
```bash
# Create migrations
python manage.py makemigrations

# Apply migrations
python manage.py migrate

# Create superuser
python manage.py createsuperuser

# Database shell
python manage.py dbshell
```

### Data Management
```bash
# Load sample data
python manage.py seed_data

# Update analytics
python manage.py update_analytics

# Django shell
python manage.py shell
```

### Static Files
```bash
# Collect static files
python manage.py collectstatic --noinput

# Clear collected static
rm -rf staticfiles/*
```

### Celery Tasks
```bash
# Start worker
celery -A config worker -l info

# Start beat scheduler
celery -A config beat -l info

# Both in one (development only)
celery -A config worker -B -l info
```

### Testing
```bash
# Run all tests
python manage.py test

# Run specific app tests
python manage.py test grants

# Run with coverage
coverage run --source='.' manage.py test
coverage report
```

## Quick Admin Tasks

### Add a New Grant
1. Login to admin: `/admin`
2. Navigate to Grants → Grants → Add Grant
3. Fill required fields:
   - Title
   - Funding organization
   - Sector
   - Deadline
   - Eligibility criteria
   - Full description
   - Application link
4. Set status to "Published"
5. Save

### Activate a Subscription Manually
1. Go to Subscriptions → Subscriptions
2. Find user's subscription
3. Click on it
4. Select "Activate selected subscriptions" from actions
5. Click "Go"

### View Platform Analytics
1. Go to Analytics → Platform Analytics
2. View daily metrics
3. Check Sector Analytics for demand
4. Check Country Analytics for distribution

## Common User Flows

### New User Registration
```
1. Visit /users/register/
2. Fill registration form
3. Submit → Auto-login
4. Redirect to /subscriptions/plans/
5. Select plan → Payment → Activation
```

### Browsing Grants (Non-Subscriber)
```
1. Visit /grants/
2. Apply filters (sector, country, etc.)
3. Click grant → See limited preview
4. See "Subscribe to unlock" message
5. Click "View Plans" → Subscribe
```

### Subscriber Experience
```
1. Login → Dashboard
2. View subscription status
3. Browse grants → Full access
4. Save interesting grants
5. Receive email notifications
```

## Environment Variables

### Required
```
SECRET_KEY=your-secret-key
DATABASE_NAME=grants_db
DATABASE_USER=grants_user
DATABASE_PASSWORD=your-password
```

### Optional (Development)
```
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1
```

### Production Required
```
DEBUG=False
ALLOWED_HOSTS=yourdomain.com
STRIPE_SECRET_KEY=sk_live_...
MPESA_CONSUMER_KEY=...
EMAIL_HOST_USER=...
EMAIL_HOST_PASSWORD=...
```

## Database Queries (Django Shell)

### Check Active Subscriptions
```python
from subscriptions.models import Subscription
active = Subscription.objects.filter(status='active').count()
print(f"Active subscriptions: {active}")
```

### List Recent Grants
```python
from grants.models import Grant
grants = Grant.objects.filter(status='published').order_by('-posted_date')[:5]
for g in grants:
    print(f"{g.title} - {g.days_until_deadline} days left")
```

### Find Users Without Subscriptions
```python
from users.models import User
users = User.objects.filter(subscription__isnull=True)
print(f"Users without subscription: {users.count()}")
```

### Revenue This Month
```python
from subscriptions.models import Payment
from django.utils import timezone
from datetime import timedelta

start = timezone.now().replace(day=1, hour=0, minute=0, second=0)
revenue = Payment.objects.filter(
    status='completed',
    completed_at__gte=start
).aggregate(total=Sum('amount'))
print(f"Revenue this month: KES {revenue['total']}")
```

## Troubleshooting

### "No module named 'config'"
```bash
# Make sure you're in the project root
cd /path/to/Grants
# Activate virtual environment
source venv/bin/activate
```

### Static files not loading
```bash
python manage.py collectstatic --noinput
# Check STATIC_ROOT in settings.py
```

### Database connection error
```bash
# Check PostgreSQL is running
sudo systemctl status postgresql
# Check credentials in .env
# Test connection
psql -U grants_user -d grants_db
```

### Celery tasks not running
```bash
# Check Redis is running
redis-cli ping
# Should return: PONG

# Check Celery worker is running
ps aux | grep celery
```

### Migration conflicts
```bash
# Reset migrations (CAUTION: Development only)
python manage.py migrate --fake app_name zero
python manage.py migrate app_name
```

## URLs Reference

### Public Pages
- Home: `/`
- Browse Grants: `/grants/`
- Grant Detail: `/grants/<slug>/`
- Pricing: `/subscriptions/plans/`
- About: `/about/`
- Contact: `/contact/`
- Blog: `/blog/`

### User Pages
- Register: `/users/register/`
- Login: `/users/login/`
- Logout: `/users/logout/`
- Profile: `/users/profile/`
- Dashboard: `/dashboard/`

### Subscription Pages
- Plans: `/subscriptions/plans/`
- Subscribe: `/subscriptions/subscribe/<plan>/`
- Payment: `/subscriptions/payment-method/<id>/`

### Admin
- Admin Panel: `/admin/`

## File Locations

### Templates
- Base: `templates/base.html`
- Grants: `templates/grants/`
- Users: `templates/users/`
- Subscriptions: `templates/subscriptions/`

### Static Files
- CSS: `static/css/style.css`
- JS: `static/js/`
- Images: `static/images/`

### Logs
- Django: `logs/django.log`
- Gunicorn: `logs/gunicorn_*.log`

### Configuration
- Settings: `config/settings.py`
- URLs: `config/urls.py`
- Environment: `.env`

## Backup & Restore

### Backup Database
```bash
pg_dump -U grants_user grants_db > backup_$(date +%Y%m%d).sql
```

### Restore Database
```bash
psql -U grants_user grants_db < backup_20240101.sql
```

### Backup Media Files
```bash
tar -czf media_backup_$(date +%Y%m%d).tar.gz media/
```

## Performance Tips

### Database Optimization
```python
# Use select_related for foreign keys
grants = Grant.objects.select_related('created_by').all()

# Use prefetch_related for many-to-many
users = User.objects.prefetch_related('saved_grants').all()

# Add indexes in models
class Meta:
    indexes = [
        models.Index(fields=['sector', 'deadline']),
    ]
```

### Query Optimization
```python
# Count without loading objects
count = Grant.objects.filter(status='published').count()

# Use exists() instead of count() for boolean checks
has_grants = Grant.objects.filter(sector='Technology').exists()

# Use values() for specific fields only
grants = Grant.objects.values('id', 'title', 'deadline')
```

## Security Checklist

- [ ] DEBUG=False in production
- [ ] Strong SECRET_KEY set
- [ ] ALLOWED_HOSTS configured
- [ ] HTTPS enabled
- [ ] Database password secured
- [ ] CSRF protection enabled
- [ ] XSS protection enabled
- [ ] Secure cookies enabled
- [ ] Regular backups configured
- [ ] Error monitoring setup

## Support Contacts

- **Technical Issues**: tech@rmfunding.com
- **Business Inquiries**: info@rmfunding.com
- **Documentation**: See README.md, DOCUMENTATION.md

---

**Quick Start**: Run `./setup.sh` for automated setup
**Full Docs**: See DOCUMENTATION.md
**Deployment**: See DEPLOYMENT.md
