# Spotify Streaming Audit

## Descripción del proyecto

Spotify Streaming Audit es un proyecto de analítica de datos desarrollado para evaluar un catálogo musical y definir qué canciones tienen mayor potencial para formar parte de playlists premium.

El análisis transforma un catálogo cercano a 2.000 canciones en un sistema de priorización basado en datos, combinando Popularity Score, segmentos de rendimiento, géneros, décadas, historial Grammy, modelos predictivos y clustering musical.

## Problema de negocio

Una plataforma de streaming cuenta con un catálogo amplio, pero no tiene un criterio claro para decidir qué canciones deberían formar parte de playlists premium.

El desafío consiste en identificar canciones con alto potencial, detectar canciones en zona crítica y proponer criterios accionables para construir playlists más coherentes, atractivas y respaldadas por datos.

## Objetivo

Diseñar una auditoría de catálogo que permita responder:

¿Qué canciones deberían priorizarse para playlists premium y por qué?

Para responder esta pregunta, el proyecto combina análisis exploratorio, SQL, machine learning, clustering y visualización en Tableau.

## Mi rol en el proyecto

Proyecto desarrollado en equipo durante el challenge Spotify Streaming Audit.

Mi rol principal fue DA Ingeniería & SQL, con foco en:

- Limpieza y validación de datos.
- Preparación de datasets procesados.
- Consultas SQL con DuckDB.
- Análisis exploratorio orientado a negocio.
- Revisión de reproducibilidad del notebook final.
- Documentación técnica del proyecto.
- Apoyo en la definición de KPIs y criterios de priorización.

Este repositorio corresponde a una versión de portafolio personal, organizada y documentada a partir del proyecto grupal original.

Repositorio grupal original:  
https://github.com/isaacnhf-oss/Spotify-Streaming-Audit-

## Equipo

- Isbeth Hernández — Visualización / Tableau.
- Isaac Isai Noh Flores — Data Science / Modelado / GitHub.
- Mónica Ibarra — Data Analytics / EDA.
- Maria Paz Munita Vidal — DA Ingeniería & SQL.

## Datasets utilizados

El proyecto utiliza dos fuentes principales:

- Spotify-2000.csv: dataset principal con canciones, artistas, géneros, años, Popularity Score y atributos acústicos.
- Grammy Awards: dataset complementario utilizado como señal externa de prestigio musical.

## Metodología

El proyecto se desarrolló en las siguientes etapas:

1. Limpieza del dataset de Spotify.
2. Limpieza del dataset Grammy Awards.
3. Integración de ambas fuentes de datos.
4. Análisis exploratorio del catálogo musical.
5. Segmentación por Popularity Score.
6. Análisis por cuartiles, género y década.
7. Consultas SQL con DuckDB para KPIs y preguntas de negocio.
8. Modelo predictivo para estimar Popularity.
9. Clustering K-Means para identificar vibes musicales.
10. Exportación de insumos para dashboard en Tableau.
11. Recomendación ejecutiva para playlists premium.

## Segmentación del catálogo

El catálogo fue dividido en tres segmentos principales usando Popularity Score:

- Zona crítica: canciones con Popularity menor o igual a 49.
- Rendimiento medio: canciones con Popularity entre 50 y 71.
- Potencial premium: canciones con Popularity mayor o igual a 72.

Esta segmentación permite priorizar canciones con mayor valor para playlists premium y revisar canciones con menor desempeño.

## Resultados clave

- Se analizaron 1.994 canciones.
- 458 canciones fueron identificadas con potencial premium, equivalentes al 23,0% del catálogo.
- 499 canciones quedaron en zona crítica, equivalentes al 25,0% del catálogo.
- El segmento de rendimiento medio representa aproximadamente el 52,0% del catálogo.
- El cuartil superior alcanzó una Popularity promedio cercana a 76,59.
- Los artistas con historial Grammy mostraron mayor Popularity promedio que los artistas sin historial Grammy.
- El clustering permitió organizar el catálogo en perfiles musicales o vibes.
- El modelo Random Forest fue el mejor modelo predictivo, aunque con bajo R², lo que confirma que la Popularity no depende únicamente de atributos acústicos.

## Recomendación ejecutiva

La selección de canciones premium no debe depender de una sola métrica.

Se recomienda priorizar canciones que combinen:

- Popularity Score alto.
- Pertenencia al cuartil superior.
- Género con buen rendimiento y volumen suficiente.
- Década alineada con la estrategia editorial.
- Cluster musical interpretable.
- Historial Grammy como señal secundaria de prestigio.

Con esta matriz de criterios, la selección premium deja de ser una decisión intuitiva y se convierte en una decisión respaldada por datos.

## Dashboard Tableau

El proyecto cuenta con un dashboard desarrollado en Tableau Public.

Dashboard público:  
https://public.tableau.com/app/profile/isbeth.hernandez/viz/SpotifyStreamingListo/DashboardFinal?publish=yes


## Limitaciones

- `Popularity` representa una foto del momento y puede cambiar con el tiempo.
- No se contó con métricas reales de comportamiento de usuarios, como skips, likes, tiempo de escucha o retención.
- El cruce con Grammy se realizó principalmente a nivel artista, por lo que debe interpretarse como una señal complementaria de prestigio y no como causalidad directa canción por canción.
- La relación entre atributos acústicos, clusters y Popularity no implica causalidad.
- El sistema ayuda a priorizar canciones para playlists premium, pero debe validarse con datos reales de uso y pruebas A/B antes de una implementación definitiva.

## Estructura del repositorio

spotify-streaming-audit/
├── README.md
├── requirements.txt
├── .gitignore
├── data/
│   ├── raw/
│   ├── processed/
│   └── dashboard/
├── notebooks/
├── sql/
├── dashboard/
├── visualizations/
└── models/

## Archivos principales

notebooks/Spotify_Hackathon_proyecto_final.ipynb  
notebooks/limpieza_spotify.ipynb  
notebooks/limpieza_grammy_awards.ipynb  
sql/business_queries.sql  
sql/kpis.sql  
dashboard/tableau_dashboard.md  

Si GitHub no renderiza correctamente los notebooks, se recomienda revisar las versiones HTML incluidas en la carpeta notebooks.

## Tecnologías utilizadas

- Python.
- pandas.
- numpy.
- matplotlib.
- seaborn.
- scikit-learn.
- DuckDB.
- joblib.
- Tableau.
- GitHub.

## Cómo ejecutar el proyecto

1. Clonar el repositorio:

git clone https://github.com/mmunitavidal/spotify-streaming-audit.git

2. Entrar a la carpeta del proyecto:

cd spotify-streaming-audit

3. Instalar dependencias:

pip install -r requirements.txt

4. Abrir el notebook principal:

notebooks/Spotify_Hackathon_proyecto_final.ipynb

## Nota sobre el modelo

El modelo predictivo fue trabajado dentro del notebook final del proyecto. Por esta razón, la carpeta models/ se conserva como parte de la estructura profesional del repositorio, pero el modelo puede regenerarse ejecutando el notebook principal.

## Conclusión

El proyecto transforma un catálogo musical disperso en un mapa de decisiones. La selección de playlists premium se apoya en Popularity, género, década, clusters musicales e historial Grammy, permitiendo pasar de una curaduría intuitiva a una priorización basada en datos.
