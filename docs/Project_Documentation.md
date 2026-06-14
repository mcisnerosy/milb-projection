# Project Documentation: Minor-to-Major Data Progression

## 🎯 Project Goal

The primary goal of this project is to build a data pipeline that takes raw player performance statistics from the Minor League Baseball (MiLB) and Major League Baseball (MLB) data repositories, processes them into a unified dataset, and models player progression from the minor leagues to the majors.

## 📂 Project Structure & File Management

To maintain data integrity and follow a standard ETL workflow, the project uses a specific directory structure:

- **`data/raw/`**: This is the **Input Directory**. It holds untouched, original source files downloaded from external repositories (e.g., `mib_batting.csv`, `mlb_stats.csv`). These files should _never_ be modified here.
- **`data/processed/`**: This is the **Output Directory**. It holds the final, cleaned, combined, and versioned data products that are ready for analysis or modeling.
- **`notebooks/`**: This is the **Analysis & Testing Directory**. It contains Jupyter Notebook files where the ETL scripts and exploratory data analysis take place.
- **`scripts/`**: This holds executable code (e.g., Python ETL scripts, R download scripts) that runs the analysis and generation tasks.
- **`notes/`**: This directory holds documentation, reports, and project planning artifacts.

---

## 🛠️ Tooling Stack & Workflow

The project utilizes a polyglot approach (multiple languages) to handle different stages of the pipeline:

| Tool / Language               | Primary Role                     | Key Task                                                                                                                                                        |
| :---------------------------- | :------------------------------- | :-------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **R**                         | Data Extraction/Downloading      | Responsible for interfacing with external sources (like `baseballr`) to download raw CSV files and placing them in `data/raw/`.                                 |
| **Python (Pandas)**           | Data Transformation / Analysis   | Responsible for the core ETL: reading from `data/raw/`, cleaning, filtering (e.g., to 'AAA' level), merging, and writing the clean output to `data/processed/`. |
| **Makefiles / Shell Scripts** | Orchestration                    | Used to manage the build process, ensuring scripts run in the correct sequence (`setupvenv` -> `enter`).                                                        |
| **Neovim / Lua**              | Advanced Development Environment | Serves as the advanced IDE for coding, providing powerful LSP (Language Server Protocol) support for efficient development.                                     |
| **opencode/gemma-e4b**        | local llm setup                  | Basic AI settup for small coding tasks documentation and surface leval research.                                                                                |

---

## 🔍 Technical Challenges Overcome (Context Notes)

### 1. Data Sourcing & Access

- **Fangraphs Limitation:** Direct API access to Fangraphs is limited and typically requires paid membership.
- **Solution:** Use specialized community projects like `baseballr` to serve as a reliable, high-level downloader that retrieves the data in machine-readable formats (CSV) and places it into your `data/raw` folder.

### 2. Python Environment Management

- **Goal:** To make project imports clean (e.g., `import data`).
- **Best Practice:** The cleanest approach is running the Jupyter notebook server from the **absolute project root directory**, allowing relative paths to function reliably without needing to manipulate `sys.path` constantly.

### 3. Advanced Development Environment Setup (The Neovim/R Deep Dive)

- **The Goal:** Achieving RStudio-like functionality within Neovim.
- **Solution:** Successfully configuring `R.nvim` (the modern successor to Nvim-R) combined with `nvim-treesitter` allows for full syntax highlighting and code intelligence.
- **The Bottleneck:** The main technical hurdle involved ensuring `nvim-treesitter` correctly found and compiled the necessary R parser (`:TSInstall! r`) via the `tree-sitter-cli` executable, which resolved the ENOTFOUND error.

---

**_End of Document: Project Overview_**

