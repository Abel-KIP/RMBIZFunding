#!/bin/bash

echo "=========================================="
echo "RM Business Funding Solutions - Setup"
echo "=========================================="
echo ""

# Check Python version
PYTHON_VERSION=$(python3 --version 2>&1 | awk '{print $2}')
echo "Python version: $PYTHON_VERSION"
echo ""

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
else
    echo "Virtual environment already exists"
fi

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate

# Upgrade pip and setuptools
echo "Upgrading pip and setuptools..."
pip install --upgrade pip setuptools --quiet

# Install system dependencies message
echo ""
echo "Note: If installation fails, you may need system dependencies:"
echo "  sudo apt-get install -y python3-dev libjpeg-dev zlib1g-dev libpq-dev"
echo ""

# Install dependencies with better error handling
echo "Installing dependencies (this may take a few minutes)..."
echo ""

# Install in groups to handle failures better
echo "Installing Django and core packages..."
pip install Django==4.2.7 djangorestframework==3.14.0 django-filter==23.3 django-cors-headers==4.3.0 --quiet

echo "Installing database driver..."
pip install psycopg2-binary==2.9.10 --quiet

echo "Installing configuration and utilities..."
pip install python-decouple==3.8 requests==2.31.0 python-dateutil==2.8.2 pytz==2023.3 --quiet

echo "Installing Pillow (Python 3.13 compatible)..."
pip install Pillow==10.4.0 --quiet || {
    echo "⚠️  Pillow installation failed. Installing system dependencies..."
    sudo apt-get update && sudo apt-get install -y python3-dev libjpeg-dev zlib1g-dev
    pip install Pillow==10.4.0
}

echo "Installing forms and UI packages..."
pip install django-crispy-forms==2.3 crispy-bootstrap5==2026.3 --quiet

echo "Installing background task packages..."
pip install celery==5.3.4 redis==5.0.1 --quiet

echo "Installing Django extensions..."
pip install django-countries==7.6.1 django-money==3.4.0 --quiet

echo "Installing production server..."
pip install gunicorn==21.2.0 whitenoise==6.6.0 --quiet

echo ""
echo "✅ Dependencies installed successfully!"
echo ""

# Create .env file if it doesn't exist
if [ ! -f ".env" ]; then
    echo "Creating .env file from template..."
    cp .env.example .env
    echo "⚠️  Please edit .env file with your configuration before proceeding"
    echo ""
fi

# Create necessary directories
echo "Creating directories..."
mkdir -p media logs staticfiles

# Database setup
echo ""
echo "Database Setup"
echo "--------------"
read -p "Have you created the PostgreSQL database? (y/n): " db_created

if [ "$db_created" != "y" ]; then
    echo ""
    echo "Please create the database first:"
    echo "  sudo -u postgres createdb grants_db"
    echo ""
    echo "Or manually:"
    echo "  sudo -u postgres psql"
    echo "  CREATE DATABASE grants_db;"
    echo "  CREATE USER grants_user WITH PASSWORD 'your_password';"
    echo "  GRANT ALL PRIVILEGES ON DATABASE grants_db TO grants_user;"
    echo "  \q"
    echo ""
    echo "Then update .env with your database credentials and run this script again."
    exit 1
fi

# Run migrations
echo ""
echo "Running migrations..."
python manage.py makemigrations
python manage.py migrate

# Create superuser
echo ""
read -p "Create superuser account? (y/n): " create_super

if [ "$create_super" = "y" ]; then
    python manage.py createsuperuser
fi

# Seed sample data
echo ""
read -p "Load sample grant data? (y/n): " load_sample

if [ "$load_sample" = "y" ]; then
    python manage.py seed_data
fi

# Collect static files
echo ""
echo "Collecting static files..."
python manage.py collectstatic --noinput

echo ""
echo "=========================================="
echo "✅ Setup Complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo ""
echo "1. Get Pesapal API credentials:"
echo "   - Go to https://www.pesapal.com"
echo "   - Sign up and get approved"
echo "   - Get Consumer Key and Secret"
echo "   - Add to .env file"
echo ""
echo "2. Start the development server:"
echo "   python manage.py runserver"
echo ""
echo "3. Access the platform:"
echo "   Website: http://localhost:8000"
echo "   Admin: http://localhost:8000/admin"
echo ""
echo "4. For Celery background tasks:"
echo "   celery -A config worker -l info"
echo "   celery -A config beat -l info"
echo ""
echo "📚 Documentation:"
echo "   - PESAPAL_SETUP.md - Payment setup"
echo "   - MANUAL_SETUP.md - Manual installation"
echo "   - QUICK_REFERENCE.md - Common commands"
echo ""
echo "=========================================="
