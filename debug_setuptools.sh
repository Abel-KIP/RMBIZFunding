#!/bin/bash

source venv/bin/activate

echo "Checking setuptools installation..."
pip show setuptools

echo ""
echo "Checking if setuptools is in site-packages..."
python -c "import sys; import os; print([p for p in sys.path if 'site-packages' in p])"

echo ""
echo "Trying to find pkg_resources..."
python -c "import sys; import os; sp = [p for p in sys.path if 'site-packages' in p][0]; print('Site-packages:', sp); print('Contents:', os.listdir(sp)[:20])"

echo ""
echo "Installing setuptools with verbose output..."
pip install --force-reinstall setuptools -v
