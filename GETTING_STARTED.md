# Getting Started with RM Business Funding Solutions Platform

## 🚀 Quick Start (5 Minutes)

### Prerequisites
- Python 3.10 or higher
- PostgreSQL 12 or higher
- Git (optional)

### Step 1: Navigate to Project
```bash
cd "/home/abel/Desktop/My Projects/Grants"
```

### Step 2: Run Setup Script
```bash
./setup.sh
```

The script will:
- Create virtual environment
- Install dependencies
- Create .env file
- Guide you through database setup
- Run migrations
- Create superuser
- Load sample data (optional)
- Collect static files

### Step 3: Start Development Server
```bash
python manage.py runserver
```

### Step 4: Access the Platform
- **Website**: http://localhost:8000
- **Admin Panel**: http://localhost:8000/admin

---

## 📋 Manual Setup (If Automated Setup Fails)

### 1. Create Virtual Environment
```bash
python3 -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

### 2. Install Dependencies
```bash
pip install --upgrade pip
pip install -r requirements.txt
```

### 3. Create Environment File
```bash
cp .env.example .env
```

Edit `.env` and set:
```
SECRET_KEY=your-secret-key-here-generate-a-long-random-string
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1

DATABASE_NAME=grants_db
DATABASE_USER=postgres
DATABASE_PASSWORD=your-postgres-password
DATABASE_HOST=localhost
DATABASE_PORT=5432
```

### 4. Create PostgreSQL Database
```bash
# Option A: Using createdb command
sudo -u postgres createdb grants_db

# Option B: Using psql
sudo -u postgres psql
CREATE DATABASE grants_db;
\q
```

### 5. Run Migrations
```bash
python manage.py makemigrations
python manage.py migrate
```

### 6. Create Superuser
```bash
python manage.py createsuperuser
```
Follow prompts to create admin account.

### 7. Load Sample Data (Optional)
```bash
python manage.py seed_data
```

### 8. Collect Static Files
```bash
python manage.py collectstatic --noinput
```

### 9. Start Server
```bash
python manage.py runserver
```

---

## 🎯 First Steps After Setup

### 1. Login to Admin Panel
1. Go to http://localhost:8000/admin
2. Login with superuser credentials
3. Explore the admin interface

### 2. Add Your First Grant
1. In admin, go to **Grants → Grants → Add Grant**
2. Fill in the required fields:
   - Title: "Sample Technology Grant"
   - Funding Organization: "Tech Foundation"
   - Sector: "Technology"
   - Region: "Global"
   - Deadline: (set a future date)
   - Eligibility Criteria: "Tech startups worldwide"
   - Full Description: "A grant for innovative tech startups..."
   - Application Link: "https://example.com/apply"
3. Set Status to "Published"
4. Check "Is Verified"
5. Save

### 3. Create a Test User
1. Go to http://localhost:8000/users/register/
2. Fill registration form
3. Login with new account
4. Browse grants (you'll see limited preview)

### 4. Test Subscription Flow
1. While logged in as test user
2. Go to http://localhost:8000/subscriptions/plans/
3. Select a plan
4. Choose payment method
5. For testing, you can manually activate subscription in admin:
   - Admin → Subscriptions → Subscriptions
   - Find the user's subscription
   - Select it and choose "Activate selected subscriptions"
   - Now the user has full access

### 5. Verify Full Access
1. Login as test user with active subscription
2. Browse grants
3. You should now see full grant details
4. Try saving a grant
5. Check your dashboard

---

## 🔧 Running Background Tasks (Optional for Development)

### Start Celery Worker
In a new terminal:
```bash
cd "/home/abel/Desktop/My Projects/Grants"
source venv/bin/activate
celery -A config worker -l info
```

### Start Celery Beat (Scheduler)
In another terminal:
```bash
cd "/home/abel/Desktop/My Projects/Grants"
source venv/bin/activate
celery -A config beat -l info
```

**Note**: For development, you can run both together:
```bash
celery -A config worker -B -l info
```

---

## 📱 Testing the Platform

### Test as Guest User
1. Open incognito/private browser window
2. Visit http://localhost:8000
3. Browse grants
4. Verify you only see title and deadline
5. Click on a grant
6. Verify full details are locked

### Test as Subscriber
1. Login with account that has active subscription
2. Browse grants
3. Verify you see full details
4. Save a grant
5. Check dashboard
6. Verify saved grant appears

### Test Admin Functions
1. Login to admin panel
2. Add a new grant
3. Publish it
4. Verify it appears on public site
5. Check analytics dashboard
6. View subscription list

---

## 🐛 Troubleshooting

### "ModuleNotFoundError: No module named 'X'"
```bash
# Make sure virtual environment is activated
source venv/bin/activate
# Reinstall dependencies
pip install -r requirements.txt
```

### "django.db.utils.OperationalError: could not connect to server"
```bash
# Check PostgreSQL is running
sudo systemctl status postgresql
# Start if not running
sudo systemctl start postgresql
# Check database exists
sudo -u postgres psql -l | grep grants_db
```

### "Static files not loading"
```bash
python manage.py collectstatic --noinput
# Check browser console for errors
# Make sure DEBUG=True in .env for development
```

### "CSRF verification failed"
```bash
# Clear browser cookies
# Make sure you're accessing via http://localhost:8000 (not 127.0.0.1)
# Check ALLOWED_HOSTS in .env includes localhost
```

### Port 8000 already in use
```bash
# Find process using port 8000
lsof -i :8000
# Kill the process
kill -9 <PID>
# Or use different port
python manage.py runserver 8001
```

---

## 📚 Next Steps

### Learn the Platform
1. Read `PLATFORM_OVERVIEW.md` for complete feature list
2. Read `DOCUMENTATION.md` for technical details
3. Read `QUICK_REFERENCE.md` for common commands

### Customize for Your Needs
1. Update company name in `.env`
2. Customize email templates
3. Adjust subscription prices in `config/settings.py`
4. Modify color scheme in `static/css/style.css`
5. Update footer contact information in `templates/base.html`

### Prepare for Production
1. Read `DEPLOYMENT.md` for production setup
2. Set up production database
3. Configure payment gateways (Stripe, M-Pesa)
4. Set up email service (SMTP)
5. Configure domain and SSL
6. Set DEBUG=False
7. Set strong SECRET_KEY

### Add Content
1. Add 50-100 real grants
2. Create sectors
3. Write blog posts
4. Update about page
5. Add contact information

---

## 🎓 Learning Resources

### Django
- Official Tutorial: https://docs.djangoproject.com/en/4.2/intro/tutorial01/
- Django Girls Tutorial: https://tutorial.djangogirls.org/

### PostgreSQL
- Official Docs: https://www.postgresql.org/docs/
- Tutorial: https://www.postgresqltutorial.com/

### Celery
- Official Docs: https://docs.celeryproject.org/
- Getting Started: https://docs.celeryproject.org/en/stable/getting-started/

### Bootstrap
- Official Docs: https://getbootstrap.com/docs/5.3/
- Examples: https://getbootstrap.com/docs/5.3/examples/

---

## 💡 Tips for Success

### Development
- Keep virtual environment activated
- Use `python manage.py shell` for testing queries
- Check logs in terminal for errors
- Use Django Debug Toolbar (optional) for query optimization

### Content Management
- Add grants regularly (weekly)
- Verify all information before publishing
- Use consistent formatting
- Tag grants appropriately

### User Management
- Monitor new registrations
- Respond to support requests promptly
- Track subscription renewals
- Send regular newsletters

### Performance
- Monitor database size
- Optimize slow queries
- Use caching for frequently accessed data
- Keep dependencies updated

---

## 📞 Getting Help

### Documentation
- `README.md` - Setup and installation
- `PLATFORM_OVERVIEW.md` - Complete feature overview
- `DOCUMENTATION.md` - Technical documentation
- `DEPLOYMENT.md` - Production deployment
- `QUICK_REFERENCE.md` - Command reference

### Support
- Technical Issues: Check troubleshooting section above
- Django Issues: https://docs.djangoproject.com/
- Community: Django Forum, Stack Overflow

---

## ✅ Checklist

Before considering setup complete:

- [ ] Virtual environment created and activated
- [ ] Dependencies installed
- [ ] .env file configured
- [ ] PostgreSQL database created
- [ ] Migrations run successfully
- [ ] Superuser created
- [ ] Sample data loaded (optional)
- [ ] Static files collected
- [ ] Development server running
- [ ] Admin panel accessible
- [ ] Can create and view grants
- [ ] Can register new users
- [ ] Subscription flow tested

---

## 🎉 You're Ready!

Your RM Business Funding Solutions platform is now set up and ready for development.

**Next**: Start adding real grant data and customize the platform for your needs.

**Questions?** Refer to the documentation files or check the troubleshooting section.

---

**Happy Building! 🚀**
