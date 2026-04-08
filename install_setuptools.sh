#!/bin/bash

echo "Installing setuptools to fix pkg_resources..."
source venv/bin/activate

pip install --upgrade setuptools

echo ""
echo "Verifying pkg_resources..."
python -c "import pkg_resources; print('✅ pkg_resources working!')" || {
    echo "Installing setuptools with --force-reinstall..."
    pip install --force-reinstall setuptools
}

echo ""
echo "Final verification..."
python -c "import pkg_resources; print('✅ pkg_resources installed successfully!')"
