# RM Business Funding Solutions - Technical Documentation

## Architecture Overview

### System Design

```
┌─────────────────────────────────────────────────────────────┐
│                     Client Browser                          │
└────────────────────┬────────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────────┐
│                  Nginx (Web Server)                         │
│              SSL/TLS, Static Files, Proxy                   │
└────────────────────┬────────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────────┐
│              Gunicorn (WSGI Server)                         │
│                Django Application                            │
│  ┌──────────┬──────────┬──────────┬──────────┐            │
│  │  Grants  │  Users   │  Subs    │Analytics │            │
│  └──────────┴──────────┴──────────┴──────────┘            │
└────────┬────────────────────────────────┬──────────────────┘
         │                                │
         ▼                                ▼
┌─────────────────┐              ┌─────────────────┐
│   PostgreSQL    │              │  Redis + Celery │
│   (Database)    │              │  (Task Queue)   │
└─────────────────┘              └─────────────────┘
```

## Application Structure

```
Grants/
├── config/                 # Project configuration
│   ├── settings.py        # Django settings
│   ├── urls.py            # Root URL configuration
│   ├── wsgi.py            # WSGI entry point
│   ├── celery.py          # Celery configuration
│   └── context_processors.py
│
├── grants/                # Grant management app
│   ├── models.py          # Grant, Sector, BlogPost models
│   ├── views.py           # Grant views with access control
│   ├── admin.py           # Admin interface
│   ├── urls.py            # Grant URLs
│   ├── tasks.py           # Celery tasks
│   └── management/
│       └── commands/
│           └── seed_data.py
│
├── users/                 # User management app
│   ├── models.py          # User, SavedGrant, GrantView
│   ├── views.py           # Auth views
│   ├── forms.py           # User forms
│   ├── admin.py           # User admin
│   └── urls.py
│
├── subscriptions/         # Subscription & payment app
│   ├── models.py          # Subscription, Payment, Alert
│   ├── views.py           # Payment flow
│   ├── admin.py           # Subscription admin
│   ├── tasks.py           # Subscription tasks
│   └── urls.py
│
├── analytics/             # Analytics app
│   ├── models.py          # Platform, Sector, Country analytics
│   ├── admin.py           # Analytics dashboard
│   ├── tasks.py           # Analytics tasks
│   └── management/
│       └── commands/
│           └── update_analytics.py
│
├── templates/             # HTML templates
│   ├── base.html
│   ├── grants/
│   ├── users/
│   └── subscriptions/
│
├── static/                # Static assets
│   ├── css/
│   ├── js/
│   └── images/
│
├── media/                 # User uploads
├── requirements.txt       # Python dependencies
├── .env.example          # Environment template
├── README.md             # Project documentation
└── DEPLOYMENT.md         # Deployment guide
```

## Data Models

### Core Models

#### User (users.User)
- Custom user model extending AbstractUser
- Fields: email, organization_name, organization_type, country, sectors_of_interest
- Relationships: subscription (1-to-1), saved_grants (many-to-many)

#### Grant (grants.Grant)
- Core funding opportunity model
- Fields: title, funding_organization, sector, region, deadline, eligibility_criteria
- Premium fields: full_description, funding_amount, application_link, required_documents
- Status: draft, published, archived

#### Subscription (subscriptions.Subscription)
- User subscription tracking
- Plans: monthly, quarterly, semi_annual, yearly
- Status: active, expired, cancelled, pending
- Methods: is_active, activate(), cancel(), renew()

#### Payment (subscriptions.Payment)
- Payment transaction tracking
- Methods: card, mpesa, bank_transfer
- Status: pending, completed, failed, refunded

### Analytics Models

#### PlatformAnalytics
- Daily platform metrics
- Fields: total_users, active_subscribers, revenue, grants, views

#### SectorAnalytics
- Sector-wise demand tracking
- Fields: sector, grant_count, view_count, save_count

#### CountryAnalytics
- Geographic distribution
- Fields: country, user_count, subscriber_count, grant_count

## Access Control Logic

### Guest Users (Non-Authenticated)
```python
# Can view:
- Grant title
- Days until deadline
- Sector and region
- Featured badge

# Cannot view:
- Full description
- Funding amounts
- Eligibility details
- Application links
- Required documents
```

### Authenticated Non-Subscribers
```python
# Same as guest users
# Plus: Can register and view subscription plans
```

### Active Subscribers
```python
# Full access to:
- All grant details
- Save/bookmark grants
- Personalized dashboard
- Email notifications
- Recommended grants
```

### Implementation
```python
# In views.py
def grant_detail(request, slug):
    grant = get_object_or_404(Grant, slug=slug)
    has_access = request.user.is_authenticated and request.user.has_active_subscription
    
    context = {
        'grant': grant,
        'has_access': has_access,
    }
    return render(request, 'grants/grant_detail.html', context)

# In template
{% if has_access %}
    {{ grant.full_description }}
    {{ grant.funding_amount_display }}
{% else %}
    <div class="locked-content">
        Subscribe to unlock full details
    </div>
{% endif %}
```

## Payment Flow

### 1. Plan Selection
User selects subscription plan → Creates pending Subscription record

### 2. Payment Method
User chooses: Card / M-Pesa / Bank Transfer → Creates Payment record

### 3. Payment Processing
- **Card**: Stripe integration (to be implemented)
- **M-Pesa**: STK Push API (to be implemented)
- **Bank Transfer**: Manual verification by admin

### 4. Activation
Payment completed → Subscription.activate() → User gains access

## Background Tasks (Celery)

### Scheduled Tasks

#### Daily Analytics (00:00 UTC)
```python
@shared_task
def update_daily_analytics():
    # Updates PlatformAnalytics, SectorAnalytics, CountryAnalytics
```

#### Expiring Subscriptions (09:00 UTC)
```python
@shared_task
def check_expiring_subscriptions():
    # Sends email alerts for subscriptions expiring in 7 days
```

#### Grant Notifications (Mon/Wed/Fri 10:00 UTC)
```python
@shared_task
def send_grant_notifications():
    # Sends new grant notifications to subscribers
```

## API Endpoints (Future)

### Planned REST API
```
GET    /api/grants/              # List grants (filtered by subscription)
GET    /api/grants/{id}/         # Grant detail
POST   /api/grants/{id}/save/    # Save grant
GET    /api/subscriptions/plans/ # List plans
POST   /api/subscriptions/       # Create subscription
GET    /api/analytics/dashboard/ # Analytics data
```

## Security Measures

### Authentication & Authorization
- Django's built-in authentication
- Session-based auth
- CSRF protection
- Password hashing (PBKDF2)

### Content Protection
- Subscription-gated views
- Template-level access control
- Database-level filtering

### Data Security
- SQL injection prevention (ORM)
- XSS protection (template escaping)
- HTTPS enforcement (production)
- Secure cookies

### Payment Security
- PCI compliance (via Stripe)
- No card data storage
- Transaction logging
- Webhook verification

## Performance Considerations

### Database Optimization
- Indexes on frequently queried fields
- select_related() for foreign keys
- prefetch_related() for many-to-many
- Database connection pooling

### Caching Strategy (Future)
```python
# Cache grant list
@cache_page(60 * 15)  # 15 minutes
def grant_list(request):
    ...

# Cache grant detail for non-subscribers
if not has_access:
    cache.set(f'grant_preview_{grant.id}', preview_data, 3600)
```

### Static Files
- WhiteNoise for static file serving
- CDN integration ready
- Compressed assets
- Browser caching headers

## Localization & Internationalization

### Current Implementation
- Timezone-aware datetime handling
- Multi-currency support (django-money)
- Country fields (django-countries)
- Django i18n framework ready

### Adding Languages
```bash
# Generate translation files
python manage.py makemessages -l fr
python manage.py makemessages -l es

# Compile translations
python manage.py compilemessages
```

## Testing Strategy

### Unit Tests
```python
# Test subscription access
def test_subscriber_can_view_full_grant():
    user = create_user_with_subscription()
    grant = create_grant()
    response = self.client.get(f'/grants/{grant.slug}/')
    self.assertContains(response, grant.full_description)

# Test non-subscriber access
def test_guest_cannot_view_full_grant():
    grant = create_grant()
    response = self.client.get(f'/grants/{grant.slug}/')
    self.assertNotContains(response, grant.full_description)
```

### Integration Tests
- Payment flow testing
- Email notification testing
- Celery task testing

## Monitoring & Logging

### Application Logs
```python
# settings.py
LOGGING = {
    'version': 1,
    'handlers': {
        'file': {
            'class': 'logging.FileHandler',
            'filename': 'logs/django.log',
        },
    },
    'loggers': {
        'django': {
            'handlers': ['file'],
            'level': 'INFO',
        },
    },
}
```

### Metrics to Monitor
- Active subscriptions
- Daily revenue
- Grant views
- User registrations
- Payment success rate
- Email delivery rate

## Scaling Roadmap

### Phase 1 (Current): 0-1,000 users
- Single server deployment
- PostgreSQL on same server
- Basic Celery setup

### Phase 2: 1,000-10,000 users
- Separate database server
- Redis caching layer
- Multiple Celery workers
- CDN for static files

### Phase 3: 10,000+ users
- Load balancer
- Database read replicas
- Elasticsearch for search
- Microservices architecture
- Kubernetes deployment

## Maintenance Tasks

### Daily
- Monitor error logs
- Check payment processing
- Review new user registrations

### Weekly
- Update grant database
- Review analytics
- Check subscription renewals

### Monthly
- Database optimization
- Security updates
- Performance review
- Backup verification

## Contributing Guidelines

### Code Style
- Follow PEP 8
- Use Black for formatting
- Type hints where applicable
- Docstrings for functions

### Git Workflow
```bash
# Feature branch
git checkout -b feature/new-feature
git commit -m "Add: new feature description"
git push origin feature/new-feature
# Create pull request
```

### Commit Messages
- Add: New feature
- Fix: Bug fix
- Update: Existing feature modification
- Refactor: Code restructuring
- Docs: Documentation changes

## Support & Contact

**Technical Support**: tech@rmfunding.com
**Business Inquiries**: info@rmfunding.com
**Documentation**: https://docs.rmfunding.com (future)

---

**Version**: 1.0.0
**Last Updated**: 2024
**Maintained by**: RM Business Funding Solutions Team
