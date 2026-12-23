# Procesamiento Distribuido de Datos Retail en la Nube

**Arquitectura Big Data con Hadoop, Apache Hive y MapReduce sobre Google Cloud Dataproc**

Proyecto de ingeniería de datos diseñado para ingestar, transformar y consultar historiales masivos de comercio electrónico a escala distribuida, optimizando tiempos de respuesta y tráfico de red en clústeres cloud.

![Resumen Ejecutivo de Resultados](assets/resumen.png)

---

### Objetivo y Arquitectura Técnica

Ante volúmenes transaccionales que superan las herramientas locales de análisis, se implementó una solución escalable en la nube:

* **Infraestructura:** Clúster gestionado en Google Cloud Dataproc integrado con almacenamiento distribuido en HDFS y Cloud Storage.
* **Consultas Analíticas (Hive):** Modelado de tablas internas y externas en HiveQL para extraer evolución mensual, artículos líderes y mercados internacionales.
* **Procesamiento Paralelo (MapReduce):** Scripts propios en Python ejecutados mediante Hadoop Streaming para agregación distribuida.

---

### Fases de Implementación y Optimización

1. **Despliegue e Ingesta:** Configuración de permisos IAM en el entorno cloud y carga de los registros comerciales hacia HDFS.
2. **Análisis SQL y Python:** Ejecución paralela mediante sentencias HiveQL y rutinas de mapeo y reducción.
3. **Ajuste de Rendimiento:** Particionado lógico de tablas en Hive para evitar lecturas completas en disco e incorporación de pasos intermedios de pre-agregación (*Combiners*) para reducir la carga de red durante el intercambio de nodos.

---

### Organización del Repositorio

* `entregables/` — Consultas HiveQL (base y particionadas), scripts de procesamiento en Python y tablas agregadas en formato CSV.
* `docs/` — Memoria técnica completa en PDF y presentación ejecutiva de conclusiones.
* `data/` — Conjunto de datos transaccionales de origen.
* `assets/` — Capturas de despliegue, ejecución en consola y cuadro resumen de resultados.

---

### Stack Tecnológico

`Hadoop` · `HDFS` · `Apache Hive` · `MapReduce` · `Python 3` · `Google Cloud Dataproc` · `SQL`

---
*Autora: **Eva Plana Obispo** · Programa Odisea Data (BI y Big Data)*

## 📊 Resultados y Documentación
* 📄 **[Leer Documentación Técnica Completa (PDF)](./docs/Documentacion_Reto5_EvaPlanaObispo.pdf)**
* 📊 **[Ver Presentación Ejecutiva (PPTX)](./docs/Presentacion_Reto5_EvaPlanaObispo.pptx)**

![Resumen Ejecutivo de Resultados](./assets/resumen.png)

