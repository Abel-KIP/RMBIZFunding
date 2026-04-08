# Troubleshooting Guide

## ✅ Issues Fixed

### Issue 1: Pillow Build Error (Python 3.13)
**Error**: `KeyError: '__version__'` when installing Pillow 10.1.0

**Solution**: Updated to Pillow 10.4.0 which is compatible with Python 3.13

### Issue 2: Dependencies Not Installing
**Solution**: Updated setup script to install packages in groups with better error handling

## 🔧 Common Issues & Solutions

### 1. Pillow Installation Fails

**Error**:
```
ERROR: Failed to build 'Pillow' when getting requirements to build wheel
```

**Solution**:
```bash
# Install system dependencies
sudo apt-get update
sudo apt-get install -y python3-dev libjpeg-dev zlib1g-dev

# Then install Pillow
source venv/bin/activate
pip install Pillow==10.4.0
```

### 2. psycopg2 Installation Fails

**Error**:
```
Error: pg_config executable not found
```

**Solution**:
```bash
# Install PostgreSQL development files
sudo apt-get install -y libpq-dev python3-dev

# Then install psycopg2
source venv/bin/activate
pip install psycopg2-binary==2.9.9
```

### 3. ModuleNotFoundError: No module named 'decouple'

**Error**:
```
ModuleNotFoundError: No module named 'decouple'
```

**Solution**:
```bash
# Make sure virtual environment is activated
source venv/bin/activate

# Install python-decouple
pip install python-decouple==3.8

# Verify installation
python -c "import decouple; print('OK')"
```

### 4. Virtual Environment Not Activating

**Problem**: Commands run but use system Python instead of venv

**Solution**:
```bash
# Delete old venv
rm -rf venv

# Create fresh venv
python3 -m venv venv

# Activate (you should see (venv) in prompt)
source venv/bin/activate

# Verify
which python  # Should show path with 'venv'
```

### 5. Database Connection Error

**Error**:
```
django.db.utils.OperationalError: could not connect to server
```

**Solution**:
```bash
# Check PostgreSQL is running
sudo systemctl status postgresql

# Start if not running
sudo systemctl start postgresql

# Create database
sudo -u postgres createdb grants_db

# Test connection
sudo -u postgres psql -d grants_db -c "SELECT 1;"
```

### 6. .env File Not Found

**Error**:
```
FileNotFoundError: .env file not found
```

**Solution**:
```bash
# Copy example file
cp .env.example .env

# Edit with your settings
nano .env
```

### 7. Static Files Not Loading

**Problem**: CSS/JS not loading in browser

**Solution**:
```bash
# Collect static files
python manage.py collectstatic --noinput

# Check DEBUG setting
# In .env, make sure: DEBUG=True (for development)
```

### 8. Migration Errors

**Error**:
```
django.db.migrations.exceptions.InconsistentMigrationHistory
```

**Solution**:
```bash
# Delete migration files (except __init__.py)
find . -path "*/migrations/*.py" -not -name "__init__.py" -delete
find . -path "*/migrations/*.pyc" -delete

# Recreate migrations
python manage.py makemigrations
python manage.py migrate
```

### 9. Port 8000 Already in Use

**Error**:
```
Error: That port is already in use
```

**Solution**:
```bash
# Find process using port 8000
lsof -i :8000

# Kill the process
kill -9 <PID>

# Or use different port
python manage.py runserver 8001
```

### 10. Permission Denied Errors

**Error**:
```
PermissionError: [Errno 13] Permission denied
```

**Solution**:
```bash
# Fix ownership
sudo chown -R $USER:$USER .

# Fix permissions
chmod +x setup.sh
chmod 755 manage.py
```

## 🚀 Clean Installation (Start Fresh)

If you have multiple issues, start completely fresh:

```bash
# 1. Delete everything
cd "/home/abel/Desktop/My Projects/Grants"
rm -rf venv
rm -f db.sqlite3
find . -path "*/migrations/*.py" -not -name "__init__.py" -delete
find . -path "*/migrations/*.pyc" -delete
find . -path "*/__pycache__" -delete

# 2. Install system dependencies
sudo apt-get update
sudo apt-get install -y python3-dev python3-venv libpq-dev libjpeg-dev zlib1g-dev postgresql

# 3. Create fresh virtual environment
python3 -m venv venv
source venv/bin/activate

# 4. Upgrade pip
pip install --upgrade pip

# 5. Install dependencies manually (see MANUAL_SETUP.md)
pip install Django==4.2.7
pip install python-decouple==3.8
pip install psycopg2-binary==2.9.9
pip install Pillow==10.4.0
# ... etc (see MANUAL_SETUP.md for full list)

# 6. Create .env
cp .env.example .env
nano .env  # Edit with your settings

# 7. Create database
sudo -u postgres createdb grants_db

# 8. Run migrations
python manage.py makemigrations
python manage.py migrate

# 9. Create superuser
python manage.py createsuperuser

# 10. Run server
python manage.py runserver
```

## 📋 Pre-Setup Checklist

Before running setup, ensure:

- [ ] Python 3.10+ installed (`python3 --version`)
- [ ] PostgreSQL installed (`psql --version`)
- [ ] System dependencies installed:
  ```bash
  sudo apt-get install -y python3-dev python3-venv libpq-dev libjpeg-dev zlib1g-dev
  ```
- [ ] PostgreSQL running (`sudo systemctl status postgresql`)
- [ ] Database created (`sudo -u postgres createdb grants_db`)
- [ ] .env file configured with database credentials

## 🔍 Debugging Commands

### Check Python Environment
```bash
which python
python --version
pip list
```

### Check Django Installation
```bash
python -c "import django; print(django.get_version())"
```

### Check Database Connection
```bash
python manage.py dbshell
# Should connect to PostgreSQL
```

### Check All Imports
```bash
python manage.py check
```

### View Detailed Errors
```bash
python manage.py runserver --traceback
```

## 📞 Still Having Issues?

1. **Check logs**: Look at error messages carefully
2. **Google the error**: Copy exact error message
3. **Check documentation**:
   - MANUAL_SETUP.md - Step-by-step manual installation
   - PESAPAL_SETUP.md - Payment setup
   - QUICK_REFERENCE.md - Common commands

4. **System info to provide when asking for help**:
   ```bash
   python3 --version
   pip --version
   psql --version
   cat /etc/os-release
   ```

## ✅ Success Indicators

You know setup worked when:

- [ ] `python manage.py runserver` starts without errors
- [ ] Can access http://localhost:8000
- [ ] Can login to http://localhost:8000/admin
- [ ] No import errors
- [ ] Database migrations complete
- [ ] Static files load correctly

---

**Most common issue**: Not activating virtual environment. Always run `source venv/bin/activate` first!
