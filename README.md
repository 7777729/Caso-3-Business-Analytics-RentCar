# Caso-3-Business-Analytics-RentCar
Caso 3 de Business Analytics - Marketing digital y demanda de alquiler de vehículos
1. Descripción del proyecto

Este repositorio contiene el desarrollo del Caso 3 de Business Analytics, enfocado en analizar la relación entre la inversión en marketing digital y la demanda de alquiler de vehículos de RentCar.

El análisis se desarrolló utilizando el lenguaje de programación *R*, mediante Visual Studio Code, integrando información comercial, inversión publicitaria y variables externas del entorno económico.

El objetivo es identificar relaciones estadísticas entre la inversión publicitaria y los indicadores de demanda, evaluar diferentes modelos de regresión y comparar su capacidad predictiva.

2. Objetivos

- Analizar el comportamiento semanal de las ventas y órdenes de alquiler.
- Consolidar la inversión publicitaria y las impresiones de Amazon DSP, Amazon Search y Amazon Sponsored.
- Integrar variables externas que permitan contextualizar la demanda.
- Realizar un análisis descriptivo y de correlaciones.
- Estimar modelos de regresión simple y múltiple.
- Incorporar transformaciones logarítmicas y efectos estacionales.
- Evaluar los modelos mediante métricas de error predictivo y pruebas de diagnóstico.

3. Herramientas utilizadas

- *R:* procesamiento, análisis estadístico y modelación.
- *Visual Studio Code:* desarrollo y ejecución del código.
- *GitHub:* almacenamiento, documentación y control de versiones.
- *Google Trends:* indicadores de interés de búsqueda.
- *FRED:* información económica externa.

## 4. Estructura del repositorio

text
Caso-3-Analisis-de-Negocios-AlquilerDeAutos/
│
├── 01_Datos/
│   ├── Base_datos_caso_3.csv
│   ├── Google_Trends_RentCar.csv
│   ├── FRED_ICSA.csv
│   └── FRED_GASREGW.csv
│
├── 02_Código_R/
│   └── Analisis_RentCar.R
│
├── 03_Resultados/
│   ├── Tablas de estadísticas descriptivas
│   ├── Matrices de correlación y covarianza
│   ├── Gráficos de series temporales
│   ├── Gráficos de dispersión
│   ├── Diagnósticos de residuos
│   └── Comparación de modelos
│
└── README.md


5. Preparación y procesamiento de los datos

Se trabajó con *135 observaciones semanales*, correspondientes al periodo comprendido entre el 7 de enero de 2024 y el 2 de agosto de 2026.

Durante la preparación de la información se realizaron las siguientes actividades:

- Revisión de fechas, tipos de variables y valores faltantes.
- Verificación de registros duplicados.
- Consolidación de costos e impresiones de Amazon en seis variables agregadas.
- Verificación manual de las agregaciones para dos semanas.
- Integración de cuatro indicadores externos.
- Construcción de una base consolidada para el análisis estadístico.

Las verificaciones realizadas confirmaron la coincidencia de las 12 agregaciones manuales examinadas.

6. Variables del análisis

*Variables dependientes:*

- Sales: valor de las ventas semanales.
- Orders: número de órdenes semanales.

*Variables publicitarias:*

- Inversión en Amazon DSP.
- Inversión en Amazon Search.
- Inversión en Amazon Sponsored.
- Impresiones de cada uno de los tres canales.

*Variables de control:*

- S&P 500.
- Weekly Economic Index (WEI).
- Google Trends: interés de búsqueda asociado con alquiler de vehículos.
- ICSA: solicitudes iniciales de subsidio por desempleo en Estados Unidos.
- GASREGW: precio semanal de la gasolina en Estados Unidos.

7. Metodología estadística

El análisis comprendió las siguientes etapas:

*Análisis exploratorio:* cálculo de estadísticas descriptivas, representación gráfica de las series temporales, diagramas de dispersión y matrices de correlación y covarianza.

*Regresiones simples:* estimación de la relación entre las ventas y la inversión de cada canal publicitario de Amazon.

*Regresiones múltiples:* incorporación simultánea de variables publicitarias y controles económicos para explicar las ventas y órdenes semanales.

*Modelación estacional:* incorporación de variables indicadoras de los meses del año y transformación logarítmica de las ventas.

*Evaluación predictiva:* división cronológica de los datos en 108 observaciones de entrenamiento y 27 observaciones de prueba, utilizando MAE y RMSE para comparar los modelos en la escala original de ventas.

*Diagnóstico estadístico:* evaluación de normalidad, heterocedasticidad y autocorrelación de los residuos.

8. Resultados principales

Las regresiones simples identificaron asociaciones positivas y estadísticamente significativas entre la inversión de cada canal publicitario de Amazon y las ventas.

En los modelos múltiples, la relación entre inversión y ventas varió al incorporar simultáneamente los demás canales, los controles económicos y los efectos estacionales.

La comparación predictiva produjo los siguientes resultados:

| Modelo | MAE | RMSE |
|---|---:|---:|
| Logarítmico | 586.876 | 750.556 |
| Estacional | 1.340.223 | 1.582.499 |
| Múltiple | 3.282.479 | 3.615.911 |

El *modelo logarítmico* presentó los menores errores de predicción en el conjunto de prueba.

Las pruebas de diagnóstico también identificaron evidencia de autocorrelación y heterocedasticidad en los residuos, aspectos que deben considerarse al interpretar la inferencia estadística.

9. Reproducción del análisis

Para reproducir el proyecto:

1. Descargar el repositorio completo desde GitHub.
2. Abrir la carpeta del proyecto en Visual Studio Code.
3. Instalar R y los paquetes requeridos por el script.
4. Mantener los archivos CSV originales en la carpeta 01_Datos.
5. Abrir 02_Código_R/Analisis_RentCar.R.
6. Configurar el directorio de trabajo en la carpeta raíz del proyecto, si es necesario.
7. Ejecutar el script en R y revisar los archivos generados en 03_Resultados.

*Nota:* para reproducir el análisis en otro computador, las rutas de lectura y escritura deben apuntar a las carpetas del repositorio y no a rutas personales de Windows.

10. Limitaciones

Los resultados corresponden a asociaciones estadísticas y no permiten establecer por sí solos relaciones causales entre la inversión publicitaria y las ventas.

Adicionalmente, deben considerarse la estacionalidad, la dependencia temporal, las características de los indicadores externos y los resultados de las pruebas de diagnóstico.

11. Fuentes de información

- Base de datos del Caso 3 de Business Analytics.
- Google Trends: https://trends.google.com/
- Federal Reserve Economic Data (FRED): https://fred.stlouisfed.org/
- Serie ICSA: https://fred.stlouisfed.org/series/ICSA
- Serie GASREGW: https://fred.stlouisfed.org/series/GASREGW

12. Contexto académico

*Asignatura:* Business Analytics  
*Universidad:* Pontificia Universidad Javeriana  
*Periodo académico:* 2026-3  
*Docente:* Juan Nicolás Velásquez Rey

Proyecto desarrollado con fines académicos.
