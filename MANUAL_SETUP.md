# Quick Manual Setup (Fixes Python 3.13 Issues)

## Step 1: Delete Old Virtual Environment

```bash
cd "/home/abel/Desktop/My Projects/Grants"
rm -rf venv
```

## Step 2: Create Fresh Virtual Environment

```bash
python3 -m venv venv
source venv/bin/activate
```

## Step 3: Upgrade pip

```bash
pip install --upgrade pip
```

## Step 4: Install Dependencies One by One

```bash
# Core Django
pip install Django==4.2.7
pip install djangorestframework==3.14.0
pip install django-filter==23.3
pip install django-cors-headers==4.3.0

# Database
pip install psycopg2-binary==2.9.9

# Configuration
pip install python-decouple==3.8

# Image handling (Python 3.13 compatible)
pip install Pillow==10.4.0

# Forms
pip install django-crispy-forms==2.1
pip install crispy-bootstrap5==1.0.0

# Background tasks
pip install celery==5.3.4
pip install redis==5.0.1

# Utilities
pip install requests==2.31.0
pip install python-dateutil==2.8.2
pip install pytz==2023.3

# Django extensions
pip install django-countries==7.5.1
pip install django-money==3.4.0

# Production server
pip install gunicorn==21.2.0
pip install whitenoise==6.6.0
```

## Step 5: Create .env File

```bash
cp .env.example .env
```

Edit `.env` and add:
```bash
SECRET_KEY=your-secret-key-change-this-in-production
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1

DATABASE_NAME=grants_db
DATABASE_USER=postgres
DATABASE_PASSWORD=your-password
DATABASE_HOST=localhost
DATABASE_PORT=5432

PESAPAL_CONSUMER_KEY=your-pesapal-consumer-key
PESAPAL_CONSUMER_SECRET=your-pesapal-consumer-secret
PESAPAL_ENVIRONMENT=sandbox
```

## Step 6: Create PostgreSQL Database

```bash
sudo -u postgres createdb grants_db
```

Or:
```bash
sudo -u postgres psql
CREATE DATABASE grants_db;
CREATE USER grants_user WITH PASSWORD 'your_password';
GRANT ALL PRIVILEGES ON DATABASE grants_db TO grants_user;
\q
```

Update `.env` with your database credentials.

## Step 7: Run Migrations

```bash
python manage.py makemigrations
python manage.py migrate
```

## Step 8: Create Superuser

```bash
python manage.py createsuperuser
```

## Step 9: Create Directories

```bash
mkdir -p media logs staticfiles
```

## Step 10: Collect Static Files

```bash
python manage.py collectstatic --noinput
```

## Step 11: Load Sample Data (Optional)

```bash
python manage.py seed_data
```

## Step 12: Run Server

```bash
python manage.py runserver
```

Visit:
- Website: http://localhost:8000
- Admin: http://localhost:8000/admin

## ✅ Done!

Your platform is now running with Pesapal payment integration.

## If You Still Get Errors

### Error: "No module named 'decouple'"
```bash
source venv/bin/activate
pip install python-decouple
```

### Error: "No module named 'django'"
```bash
source venv/bin/activate
pip install Django==4.2.7
```

### Error: Pillow build fails
```bash
# Install system dependencies first
sudo apt-get update
sudo apt-get install -y python3-dev libjpeg-dev zlib1g-dev

# Then install Pillow
pip install Pillow==10.4.0
```

### Error: psycopg2 build fails
```bash
# Install PostgreSQL development files
sudo apt-get install -y libpq-dev

# Then install psycopg2
pip install psycopg2-binary==2.9.9
```

## Next Steps

1. Get Pesapal account and API keys
2. Add keys to `.env`
3. Test payment flow
4. See `PESAPAL_SETUP.md` for details
