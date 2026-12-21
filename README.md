# 🐘 Reto 5: Análisis de Grandes Volúmenes de Datos con Hadoop (Hive & MapReduce)

Proyecto de **Big Data** desarrollado en **Google Cloud Dataproc** para procesar, optimizar y analizar transacciones históricas de comercio minorista (*Online Retail*), extrayendo patrones de demanda, evolución mensual y rendimiento por mercados internacionales.

---

## 🎯 Problema de Negocio y Objetivo
Ante el crecimiento masivo de registros comerciales en el sector retail, las herramientas tradicionales resultan insuficientes. El objetivo de este proyecto es desplegar una arquitectura distribuida con **Hadoop** para:
* Ingestar y almacenar grandes volúmenes de datos en **HDFS**.
* Procesar la información mediante consultas SQL en **Apache Hive** y scripts distribuidos **MapReduce en Python**.
* Aplicar técnicas de optimización (particionado de tablas y uso de *Combiners*) para reducir tiempos de ejecución y consumo de red.

---

## 🛠 Stack Tecnológico y Arquitectura
* **Infraestructura Cloud:** Google Cloud Platform (GCP) – **Dataproc** & **Cloud Storage (GCS)**.
* **Almacenamiento Distribuido:** HDFS (Hadoop Distributed File System).
* **Procesamiento de Datos:** Apache Hive (HiveQL) y Hadoop Streaming con **Python** (`mapper.py`, `reducer.py`).
* **Visualización y Reporting:** Excel / Power BI / Presentación Ejecutiva.

---

## 📂 Estructura del Repositorio
* `assets/` — Capturas de evidencia del despliegue del clúster, IAM, carga en HDFS, ejecuciones y comparativas de rendimiento.
* `data/` — Dataset utilizado (`Online Retail.xlsx`).
* `docs/` — Documentación técnica completa (`Documentacion_Reto5_EvaPlanaObispo.pdf`), presentación ejecutiva (`Presentacion_Reto5_EvaPlanaObispo.pptx`) y reportes visuales de resultados.
* `entregables/` — Código fuente y resultados exportados:
  * `analisis_hive_base.sql` y `analisis_hive_opt.sql` (consultas base y particionadas).
  * `mapper.py` y `reducer.py` (procesamiento MapReduce).
  * `evolucion_mensual.csv`, `top_paises.csv`, `top_productos.csv` (datasets agregados).

---

## 🚀 Fases del Proyecto y Optimización
1. **Despliegue y Seguridad:** Configuración de clúster en Google Cloud Dataproc y gestión de permisos IAM.
2. **Ingesta en HDFS:** Preparación del dataset e importación al sistema de archivos distribuido.
3. **Procesamiento Dual:**
   * **Apache Hive:** Creación de tablas externas/internas y consultas de agregación para ventas mensuales, top productos y mercados internacionales.
   * **MapReduce (Python):** Desarrollo de scripts *Mapper* y *Reducer* ejecutados mediante *Hadoop Streaming*.
4. **Optimización de Rendimiento:**
   * Implementación de **particionado en Hive** para evitar escaneos completos (*Full Table Scans*).
   * Uso de **Combiners en MapReduce** para pre-agregar datos en los nodos y minimizar el tráfico de red en la fase *Shuffle*.

---

## 📊 Resultados y Documentación
* 📄 **[Leer Documentación Técnica Completa (PDF)](./docs/Documentacion_Reto5_EvaPlanaObispo.pdf)**
* 📊 **[Ver Presentación Ejecutiva (PPTX)](./docs/Presentacion_Reto5_EvaPlanaObispo.pptx)**

![Resumen Ejecutivo de Resultados](./assets/https://github.com/efri1610-rgb/reto-5-bigdata-hadoop-retail/blob/main/assets/resumen.png)
