import streamlit as st
import pandas as pd

st.set_page_config(page_title="Web Scraper", layout="wide")
st.title("🕷️ MON APPLICATION DE SCRAPING")

menu = st.sidebar.radio("Menu", ["Accueil", "Scraping", "Dashboard", "Évaluation"])

if menu == "Accueil":
    st.header("Bienvenue !")
    st.write("Cette application permet de scraper des sites web.")
    
elif menu == "Scraping":
    st.header("Scraping Web")
    url = st.text_input("Entrez une URL", "https://example.com")
    
    if st.button("Lancer le scraping", type="primary"):
        with st.spinner("Scraping en cours..."):
            import time
            time.sleep(2)
            
            # Données exemple
            data = pd.DataFrame({
                'Produit': ['Livre A', 'Livre B', 'Livre C'],
                'Prix': [19.99, 29.99, 15.99],
                'Disponible': [True, False, True]
            })
            
            st.success(f"{len(data)} éléments trouvés !")
            st.dataframe(data)
            
            # Téléchargement
            csv = data.to_csv(index=False)
            st.download_button("📥 Télécharger", csv, "data.csv", "text/csv")

elif menu == "Dashboard":
    st.header("Dashboard")
    st.write("Visualisations à venir...")

elif menu == "Évaluation":
    st.header("Évaluez-nous")
    note = st.slider("Note", 1, 5, 3)
    if st.button("Envoyer"):
        st.success("Merci !")
        st.balloons()

st.caption("© 2024 - Version 1.0")
