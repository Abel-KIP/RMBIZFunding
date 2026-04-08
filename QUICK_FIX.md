# Quick Fix for Setup Issues

## Issues Fixed

1. **psycopg2-binary**: Updated from 2.9.9 to 2.9.10 (Python 3.13 compatible)
2. **crispy-bootstrap5**: Updated from 1.0.0 to 2026.3 (correct version)
3. **setup.sh**: Updated to use correct package versions

## Run Setup Again

```bash
# Clean install (recommended)
rm -rf venv
./setup.sh
```

## Or Manual Fix (if venv exists)

```bash
# Activate virtual environment
source venv/bin/activate

# Install missing/updated packages
pip install psycopg2-binary==2.9.10
pip install django-crispy-forms==2.1 crispy-bootstrap5==2026.3
pip install python-decouple==3.8

# Verify installation
python -c "import django; import psycopg2; import crispy_forms; print('All packages OK')"

# Run migrations
python manage.py makemigrations
python manage.py migrate

# Create superuser
python manage.py createsuperuser

# Run server
python manage.py runserver
```

## What Changed

### requirements.txt
- `psycopg2-binary==2.9.9` → `psycopg2-binary==2.9.10`
- `crispy-bootstrap5==1.0.0` → `crispy-bootstrap5==2026.3`

### setup.sh
- Updated to install correct package versions
- Now installs psycopg2-binary 2.9.10 and crispy-bootstrap5 2026.3

## Why These Changes

- **psycopg2-binary 2.9.9** has Python 3.13 compatibility issues with `_PyInterpreterState_Get` function
- **psycopg2-binary 2.9.10** includes Python 3.13 fixes
- **crispy-bootstrap5 1.0.0** doesn't exist; latest is 2026.3
