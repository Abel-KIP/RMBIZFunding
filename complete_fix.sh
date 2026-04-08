#!/bin/bash

echo "=========================================="
echo "Complete Fix - Installing All Packages"
echo "=========================================="
echo ""

source venv/bin/activate

echo "Step 1: Upgrading pip..."
pip install --upgrade pip --quiet

echo "Step 2: Installing setuptools (for pkg_resources)..."
pip install --upgrade setuptools --quiet

echo "Step 3: Installing python-decouple..."
pip install python-decouple==3.8 --quiet

echo "Step 4: Installing crispy-forms packages..."
pip install django-crispy-forms==2.3 crispy-bootstrap5==2026.3 --quiet

echo ""
echo "=========================================="
echo "Verification"
echo "=========================================="

echo -n "Checking Django... "
python -c "import django; print('✅')" 2>/dev/null || echo "❌"

echo -n "Checking psycopg2... "
python -c "import psycopg2; print('✅')" 2>/dev/null || echo "❌"

echo -n "Checking crispy_forms... "
python -c "import crispy_forms; print('✅')" 2>/dev/null || echo "❌"

echo -n "Checking decouple... "
python -c "from decouple import config; print('✅')" 2>/dev/null || echo "❌"

echo -n "Checking pkg_resources... "
python -c "import pkg_resources; print('✅')" 2>/dev/null || echo "❌"

echo ""
echo "=========================================="
echo "Next Steps"
echo "=========================================="
echo ""
echo "If all checks show ✅, run:"
echo "  python manage.py migrate"
echo "  python manage.py createsuperuser"
echo "  python manage.py runserver"
echo ""
