#!/bin/bash

echo "=========================================="
echo "Production Deployment Script"
echo "=========================================="
echo ""

# Check if running as root
if [ "$EUID" -eq 0 ]; then 
    echo "❌ Do not run this script as root"
    exit 1
fi

# Activate virtual environment
if [ ! -d "venv" ]; then
    echo "❌ Virtual environment not found. Run setup.sh first."
    exit 1
fi

source venv/bin/activate

# Check environment
if [ ! -f ".env" ]; then
    echo "❌ .env file not found"
    exit 1
fi

echo "✓ Environment loaded"

# Check DEBUG is False
DEBUG_VALUE=$(grep "^DEBUG=" .env | cut -d '=' -f2)
if [ "$DEBUG_VALUE" = "True" ]; then
    echo "⚠️  WARNING: DEBUG is set to True in .env"
    read -p "Continue anyway? (y/n): " continue_deploy
    if [ "$continue_deploy" != "y" ]; then
        exit 1
    fi
fi

# Install/Update dependencies
echo ""
echo "Installing dependencies..."
pip install -r requirements.txt --quiet

# Collect static files
echo ""
echo "Collecting static files..."
python manage.py collectstatic --noinput

# Run migrations
echo ""
echo "Running database migrations..."
python manage.py migrate

# Check for issues
echo ""
echo "Running system checks..."
python manage.py check --deploy

# Create logs directory
mkdir -p logs

echo ""
echo "=========================================="
echo "✅ Deployment Complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Start Gunicorn:"
echo "   gunicorn config.wsgi:application --bind 0.0.0.0:8000 --workers 3"
echo ""
echo "2. Start Celery worker:"
echo "   celery -A config worker -l info"
echo ""
echo "3. Start Celery beat:"
echo "   celery -A config beat -l info"
echo ""
echo "4. Configure Nginx as reverse proxy"
echo ""
