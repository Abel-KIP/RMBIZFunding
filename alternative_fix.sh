#!/bin/bash

echo "=========================================="
echo "Alternative Fix - Skip pkg_resources"
echo "=========================================="
echo ""

source venv/bin/activate

echo "Installing all required packages..."
pip install --upgrade pip setuptools wheel
pip install Django==4.2.7
pip install psycopg2-binary==2.9.10
pip install python-decouple==3.8
pip install django-crispy-forms==2.3 crispy-bootstrap5==2026.3
pip install django-countries==7.6.1
pip install django-money==3.4.0
pip install celery==5.3.4 redis==5.0.1
pip install requests==2.31.0 python-dateutil==2.8.2 pytz==2023.3
pip install Pillow==10.4.0
pip install gunicorn==21.2.0 whitenoise==6.6.0
pip install djangorestframework==3.14.0 django-filter==23.3 django-cors-headers==4.3.0

echo ""
echo "=========================================="
echo "Testing Django startup..."
echo "=========================================="

python manage.py check --deploy 2>&1 | head -20

echo ""
echo "If you see database errors above, that's OK - it means packages are working!"
echo "If you see import errors, there's still a problem."
echo ""
echo "Next: Run migrations"
echo "  python manage.py migrate"
