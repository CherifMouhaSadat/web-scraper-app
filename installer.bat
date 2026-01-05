@echo off
echo Installation des dépendances...
echo.

python -m pip install --upgrade pip
python -m pip install streamlit pandas numpy requests beautifulsoup4

echo.
echo Installation terminée !
echo Lancez l''application avec lancer.bat
pause