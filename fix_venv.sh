#!/bin/bash

echo "Fixing virtual environment packages..."
source venv/bin/activate

echo "Upgrading pip and setuptools..."
pip install --upgrade pip setuptools

echo "Installing missing packages..."
pip install python-decouple==3.8
pip install django-crispy-forms==2.3 crispy-bootstrap5==2026.3

echo ""
echo "Verifying installation..."
python -c "import django; import psycopg2; import crispy_forms; from decouple import config; import pkg_resources; print('✅ All packages installed successfully!')"

echo ""
echo "Ready to run migrations:"
echo "  python manage.py migrate"
echo "  python manage.py createsuperuser"
echo "  python manage.py runserver"
