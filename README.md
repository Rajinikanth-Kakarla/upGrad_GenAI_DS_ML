# Generative AI, Data Science & Machine Learning — Learning Portfolio

[![Program](https://img.shields.io/badge/Program-upGrad%20GenAI%20%7C%20Data%20Science%20%7C%20ML-6C3CE9)](https://www.upgrad.com/)
[![Python](https://img.shields.io/badge/Python-Notebooks%20%26%20Projects-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![SQL](https://img.shields.io/badge/SQL-Analytics%20Practice-4479A1?logo=mysql&logoColor=white)](https://www.mysql.com/)
[![GitHub](https://img.shields.io/badge/GitHub-Learning%20Portfolio-181717?logo=github)](https://github.com/Rajinikanth-Kakarla/upGrad_GenAI_DS_ML)

A structured collection of my learning, hands-on exercises, notes, datasets, case studies, and projects completed during the **Generative AI-powered Data Science and Machine Learning program from upGrad**.

This repository documents my practical learning journey across the data lifecycle—from programming and data preparation to statistical analysis, machine learning, business intelligence, and Generative AI concepts. It is a working portfolio and reference that I will continue to refine as I learn and build.

---

## At a glance

| Learning area | What you will find |
|---|---|
| Python & EDA | Python fundamentals, NumPy, Pandas, visualization, data cleaning, and exploratory analysis |
| SQL | Query practice, joins, subqueries, CTEs, window functions, views, stored procedures, and case studies |
| Statistics | Descriptive and inferential statistics, distributions, hypothesis testing, and practical demonstrations |
| Machine Learning | Regression, classification, decision trees, clustering, feature engineering, PCA, and model evaluation |
| Generative AI | Prompt engineering, prompt evaluation, transformers, attention, and RAG learning material |
| Business Intelligence | Excel, Power BI, and Tableau notes, datasets, exercises, and project workspaces |
| Applied projects | Case studies and a credit-default modelling and explainability project |
| Aptitude | Quantitative aptitude, logical reasoning, and structured-thinking question banks |

## Repository structure

The repository is organized by learning area. Open a folder to browse its notebooks, datasets, reference material, and project files.

```text
upGrad_GenAI_DS_ML/
├── Aptitude/          # Quantitative aptitude and logical-reasoning question banks
├── AugProject/        # Credit-default model, explainability notebook, metrics, and app files
├── DataScience/       # Data science foundations and CRISP-DM study material
├── Excel/             # Excel notes, datasets, exercises, and project workspaces
├── GenAI/             # Generative AI, prompt engineering, transformers, and attention
├── Power_bi/          # Power BI notes, datasets, and project workspaces
├── Tableau/           # Tableau notes, datasets, and project workspaces
├── machinelearning/   # ML notebooks, theory notes, datasets, and case studies
├── project/           # Program project instructions and related material
├── python/            # Python, NumPy, Pandas, visualization, EDA, and exercises
├── sql/               # SQL scripts, datasets, assessments, and case studies
└── statistics/        # Statistics notes, notebooks, and visual learning aids
```

## Learning areas

### 1. Python, data analysis & exploratory data analysis

The `python/` folder contains foundational and applied Python learning material, including notebooks and datasets.

Topics represented:
- Python basics, functions, data structures, file handling, and object-oriented programming
- NumPy and Pandas for data manipulation
- Matplotlib and Seaborn for visualization
- Exploratory data analysis and practical case-study exercises

Explore: [Python materials](python/) · [EDA resources](python/eda/)

### 2. SQL & relational data analysis

The `sql/` folder contains SQL scripts, practice resources, assessments, and datasets for analytical problem-solving.

Topics represented:
- SELECT statements, filtering, sorting, and aggregation
- Joins, set operations, subqueries, and common table expressions (CTEs)
- CASE expressions, string/date functions, views, and indexes
- Window functions, including ranking and lead/lag analysis
- Stored procedures and user-defined functions
- Applied e-commerce, commodity-market, and supply-chain case studies

Explore: [SQL scripts and resources](sql/) · [SQL instruction files](sql/Instruction_files/) · [SQL datasets](sql/Data/)

### 3. Statistics

The `statistics/` folder brings together study material and practical demonstrations supporting data analysis and machine learning.

Topics represented include descriptive and inferential statistics, probability distributions, the Central Limit Theorem, hypothesis testing, and z-scores.

Explore: [Statistics](statistics/)

### 4. Machine Learning

The `machinelearning/` folder includes theory material, implementation notebooks, datasets, and case-study work.

Topics represented:
- Simple and multiple linear regression
- Logistic regression and classification
- Gradient descent and learning-rate concepts
- Decision trees and hyperparameter tuning
- Clustering and K-Means
- Principal Component Analysis (PCA)
- Feature engineering and model evaluation

Applied notebook examples include bike-sharing analysis, lead scoring, telecom churn, housing analysis, and clustering exercises.

Explore: [Machine-learning materials](machinelearning/) · [ML project notebooks](machinelearning/project/)

### 5. Generative AI

The `GenAI/` folder contains learning resources and implementation work related to Generative AI.

The material includes:
- Prompt engineering fundamentals and advanced prompting
- Prompt evaluation, risk awareness, and good practices
- Transformer implementation
- Transformer architecture and attention concepts
- Learning material on building a multi-turn KPI explanation chatbot with the Gemini API

Explore: [Generative AI resources](GenAI/)

### 6. Excel, Power BI & Tableau

These folders organize business-analysis and visualization learning material separately.

- [Excel](Excel/) — spreadsheet foundations, formulas, cell references, charts, pivot tables, and project resources.
- [Power BI](Power_bi/) — Power BI learning notes, DAX reference material, datasets, and project workspaces.
- [Tableau](Tableau/) — Tableau and data-storytelling notes, datasets, and project workspaces.

The project folders contain supporting datasets and solution/work files where available.

### 7. Data science foundations & aptitude

- [Data science](DataScience/) — introductory material and CRISP-DM notes.
- [Aptitude](Aptitude/) — question banks covering logical reasoning, quantitative aptitude, ratios, percentages, profit/loss, growth, and KPI-oriented problem solving.
- [Program project material](project/) — project instructions and related resources.

## Featured applied project: Credit Default Prediction & Explainability

The `AugProject/` folder contains an applied credit-default modelling project. The repository includes an explainability notebook, a saved XGBoost model, model-comparison and metric CSV files, application code, and an HTML interface.

Key files:
- `xai_defaultcredit.ipynb` — notebook for model explainability work
- `xgboost_credit_default_model.pkl` — saved XGBoost model artifact
- `model_comparison.csv` and `xgboost_metrics.csv` — model comparison and metric outputs
- `app.py`, `oldapp.py`, and `index.html` — application-related files
- `requirements.txt` — dependencies listed for the project

Explore: [Credit Default project](AugProject/)

## Tools & technologies represented

- **Programming & querying:** Python, SQL
- **Python data stack:** NumPy, Pandas, Matplotlib, Seaborn, Jupyter Notebooks
- **Machine learning:** scikit-learn concepts and XGBoost project artifacts
- **Business intelligence:** Microsoft Excel, Power BI, Tableau
- **Generative AI:** Prompt engineering, transformers, attention, Gemini API learning material, and Retrieval-Augmented Generation (RAG) concepts
- **Data work:** CSV datasets, analysis notebooks, model metrics, and visualizations

This list describes the technologies represented in the repository; individual folders and projects may use different subsets.

## Getting started

### 1. Clone the repository

```bash
git clone https://github.com/Rajinikanth-Kakarla/upGrad_GenAI_DS_ML.git
cd upGrad_GenAI_DS_ML
```

### 2. Create and activate a virtual environment (recommended)

```bash
python -m venv .venv
```

Windows:

```bash
.venv\Scripts\activate
```

macOS/Linux:

```bash
source .venv/bin/activate
```

### 3. Install common notebook and data-analysis packages

```bash
pip install jupyter numpy pandas matplotlib seaborn scikit-learn
```

### 4. Launch JupyterLab

```bash
jupyter lab
```

Open the relevant `.ipynb` file and run the cells in sequence.

**Project-specific setup:** Some folders have their own dependencies or data requirements. For the credit-default project, review [AugProject/requirements.txt](AugProject/requirements.txt) and install the listed packages in the environment you intend to use. Check individual notebooks for expected dataset paths and package versions before running them.

## Suggested learning path

1. Build foundations with Python, SQL, and statistics.
2. Practice data cleaning, manipulation, visualization, and exploratory analysis.
3. Study machine-learning algorithms and work through the implementation notebooks.
4. Explore Excel, Power BI, and Tableau for analysis and communication.
5. Review the Generative AI material, including prompting and transformer concepts.
6. Examine the applied projects and revisit the notebooks to understand the workflow end to end.

You can also browse directly by topic based on your current learning goal.

## Repository scope & learning disclaimer

This repository is a **personal learning archive** containing course-related notes, practice exercises, notebooks, datasets, project instructions, and implementation artifacts. It is not an official upGrad repository and is not presented as a production-ready software package.

Some files are learning references or course-provided resources; others are my practice and project work. Certain notebooks or projects may require additional setup, datasets, credentials, or environment-specific adjustments. Validate code and results before using any analysis or model for real-world decisions.

Please respect the original licenses, ownership, and usage terms of third-party and course-provided materials.

## Feedback & collaboration

Suggestions, corrections, and constructive feedback are welcome. Please use [GitHub Issues](https://github.com/Rajinikanth-Kakarla/upGrad_GenAI_DS_ML/issues) to report a problem or propose an improvement.

If you find this repository useful, consider giving it a ⭐.

## Connect

**Rajinikanth Kakarla**

- GitHub: [@Rajinikanth-Kakarla](https://github.com/Rajinikanth-Kakarla)
- Repository: [upGrad_GenAI_DS_ML](https://github.com/Rajinikanth-Kakarla/upGrad_GenAI_DS_ML)

---

*Learning continuously. Building with data. Exploring intelligent systems.*
