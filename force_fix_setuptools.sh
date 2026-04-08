#!/bin/bash

echo "Force fixing pkg_resources issue..."
source venv/bin/activate

echo "Uninstalling setuptools..."
pip uninstall setuptools -y

echo "Reinstalling setuptools..."
pip install setuptools

echo ""
echo "Testing pkg_resources..."
python -c "import pkg_resources; print('✅ pkg_resources works!')"

echo ""
echo "If still failing, checking Python path..."
python -c "import sys; print('Python executable:', sys.executable)"
python -c "import sys; print('Python path:', sys.path)"
