@echo off
echo =========================================
echo    LANCEMENT APPLICATION STREAMLIT
echo =========================================
echo.
echo 1. Vérification de Python...
python --version
echo.
echo 2. Vérification de Streamlit...
python -c "import streamlit" 2>nul
if errorlevel 1 (
    echo Streamlit non installé, installation...
    python -m pip install streamlit
) else (
    echo Streamlit est déjà installé
)
echo.
echo 3. Lancement de l'application...
echo.
echo L'application va s'ouvrir dans votre navigateur...
echo Patientez quelques secondes...
echo.
echo Appuyez sur Ctrl+C dans cette fenêtre pour arrêter.
echo.
timeout /t 3 /nobreak >nul
python -m streamlit run app.py
echo.
echo =========================================
echo    APPLICATION FERMÉE
echo =========================================
pause