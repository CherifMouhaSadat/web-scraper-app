@echo off
echo === TEST SYSTEME ===
echo.
echo 1. Python:
python --version
echo.
echo 2. Pip:
python -m pip --version
echo.
echo 3. Modules installés:
python -c "try: import streamlit; print('✓ Streamlit:', streamlit.__version__); except: print('✗ Streamlit non installé')"
python -c "try: import pandas; print('✓ Pandas:', pandas.__version__); except: print('✗ Pandas non installé')"
echo.
pause