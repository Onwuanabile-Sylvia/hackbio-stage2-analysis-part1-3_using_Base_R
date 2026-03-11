# HackBio Stage 2 Submission
**Author:** Sylvia Onwuanabile
Medical Laboratory Scientist and Independent Researcher 

---

## 📖 Introduction
This repository contains my full submission for **HackBio Stage 2**.  
The project integrates three major biological analyses:

1. **Part 1 – Gene Expression Analysis**  
   - Heatmap of normalized counts  
   - Volcano plot of differential expression  

2. **Part 2 – Breast Cancer Data Exploration**  
   - Scatter plots of tumor features  
   - Correlation heatmap  
   - Density plots of tumor area  

3. **Part 3 – Immune Cell Panels**  
   - Boxplots, scatter plots, heatmaps, bubble plots, stacked barplots, and directed networks  
   - Each panel corresponds to a figure in the source paper (panels a–g)  

Finally, all panels are merged into a **Grand Assembly Figure**, ensuring consistent HackBio color palettes, readable labels, and publication‑quality output.

# Overview

This project reproduces **Figure 2 (Panels a–g)** from the HackBio Stage 2 dataset using **R**: 

https://github.com/HackBio-Internship/2025_project_collection/raw/refs/heads/main/Figure3.pptx

The analysis explores:

- Gene expression differences
- Tumor diagnostic features
- Immune cell dynamics
- Pathway activity
- Gene kinetic regimes
- Cell–cell communication networks

The final result is a **multi-panel scientific figure** similar to those used in peer-reviewed biomedical publications.



## 🔑 Highlights
- HBR vs UHR samples show distinct clustering in gene expression.  
- Malignant tumors cluster at higher radius/texture values and have larger, more variable areas.  
- Plasma cells expand over time, while B cells decline, showing immune activation.  
- Directed network reveals dendritic cells as strong signal senders to T cells.  

---

## 📊 Part 1 – Gene Expression Analysis


### 1a) Heatmap
- **Conceptual Check:** Clustered heatmap reveals top differential genes/HBR and UHR samples similarity. 
Key design decisions:
- Row clustering groups genes with similar expression patterns
- Column clustering groups similar samples
- Blue gradient represents expression intensity 
- **Interpretation:** HBR and UHR samples cluster separately, indicating strong gene expression differences between the two conditions.  


![Heatmap](figures/part1_A_heatmap.png)

### 1b) Volcano Plot
- **Conceptual Check:** Volcano plots combine fold change and statistical confidence. 

- The plot displays:
 Log2 Fold Change
−log10 Adjusted P-value

- Thresholds were added:
log2FC ±1
p-adjusted = 0.05 
- **Interpretation:** PRAME and XBP1 are upregulated, SHANK3 is downregulated.
- These genes may be involved in immune response and stress signaling.

![Volcano](figures/part1_B_volcano.png)

---

## 🧬 Part 2 – Breast Cancer Data Exploration


### 1c) Scatter Plot (Radius vs Texture)
- **Conceptual Check:** Scatter plots show relationships between tumor (Radius mean and Texture mean) features.
- Color coding: Malignant = steelblue and Benign = darkorange
- **Interpretation:** Malignant tumors cluster at higher radius and rougher texture values, indicating diagnostic relevance.  
![Scatter](figures/part2_C_radius_texture.png)

### 1d) Correlation Heatmap
- **Conceptual Check:** Correlation heatmaps reveal redundant vs independent features.  
- **Interpretation:** Tumor size features are tightly correlated, texture is independent.  
- Strong correlations observed between: radius_mean, perimeter_mean, area_mean. These variables represent tumor size metrics.

  ![Correlation](figures/part2_D_corr_heatmap.png)

### 1e) Scatter Plot (Smoothness vs Compactness)
- **Conceptual Check:** Scatter plot showing relationship between tumor smoothness and compactness.
Gridlines improve readability of diagnostic features.  
- **Interpretation:** Malignant tumors tend to have higher compactness values, suggesting structural irregularities.  
![Scatter](figures/part2_E_smoothness_compactness.png)

### 1f) Density Plot (Area Distribution)
- **Conceptual Check:** Density plots show distributions across groups.
- **Interpretation:** Malignant tumors are larger and more variable in size.  
![Density](figures/part2_F_area_density.png)

---

## 🧩 Part 3 – Immune Cell Panels
### Task 0 – Orientation & Data Hygiene
- **Conceptual Check:** Data hygiene ensures we know what each sheet represents before plotting. Mislabeling would invalidate biological interpretation.  
- **Interpretation:** Each sheet corresponds to one figure panel (a–g), ensuring reproducibility.  

---

### 2a) Cell-type Ratio Distributions
- **Conceptual Check:** Boxplots compare distributions, highlight variability, and show outliers.  
- **Interpretation:** Some cell types show wide variability indicating dynamic immune responses, others are more consistent.  
![Panel 2a](figures/part3_A_celltype_ratio.png)


### 2b) Half-life vs Alpha Scatter
- **Conceptual Check:** Log2 compresses ranges makes differences easier to see.
Genes are classified into four kinetic regimes based on thresholds.  
- **Interpretation:** Most genes are weak/unstable; Ccr2 is fast but short-lived, Camp is slow but stable.
Notice outliers genes as Camp and Ccr2 show unique prodution and decay characteristics.
![Panel 2b](figures/part3_B_half_alpha.png)


### 2c) Temporal Heatmap
- **Conceptual Check:** Genes can be clustered by similarity, but time must remain ordered.  
- **Interpretation:** Genes cluster into co-regulated sets, while time remains ordered. 
- Biologically it means that it preseves temporal immune dynamics'

    ![Panel 2c](figures/part3_C_gene_heatmap.png)


### 2d) Pathway Enrichment Heatmap
- **Conceptual Check:** Pathways are predefined, so no clustering; diverging palette shows activation vs suppression.
- Colour Scale: 
Blue = enriched pathways, Red = suppressed pathways 
- **Interpretation:** Some pathways activate early, others are suppressed, showing dynamic immune regulation.  
![Panel 2d](figures/part3_D_pathway_heatmap.png)


### 2e) Bubble Plot of Kinetic Regimes
- **Conceptual Check:** Bubble size represents count, showing how many genes follow each regime.  
- **Interpretation:** At 6h, genes are fast but short-lived; at 72h, they are slower but more stable.  
![Panel 2e](figures/part3_E_bubble_plot.png)


### 2f) Stacked Proportions (B vs Plasma Cells)
- **Conceptual Check:** Stacked bars highlight relative contributions of each cell type.  
- **Interpretation:** At 0h, B and Plasma cells are balanced; by 72h, Plasma cells dominate, suggesting B-cell differentiation during immune activation .  
![Panel 2f](figures/part3_F_stacked_proportions.png)


### 2g) Directed Cell–Cell Interaction Network
- **Conceptual Check:** Communication is not symmetric; arrows capture directionality. Edge weight encodes strength. Nodes show immune cell types. 
- **Interpretation:** Dendritic cells strongly signal to T cells; Plasma and B cells interact, highlighting immune pathways.  
![Panel 2g](figures/part3_G_directed_network.png)

---

## ✅ Final Assembly
- **Part 1 + Part 2 Combined:**  
![Combined](figures/figure_part1_part2_panel_best.png)

- **Part 3 Combined:**  
![Combined](figures/figure_part3_panel_new.png)

- **Grand Figure (Part 1 + Part 2 + Part 3):**  
![Full Assembly](figures/figure_full_stage2.png)

---

## ⚙️ How to Reproduce

### 1. Install Required Packages
```r
install.packages(c(
  "readxl", "pheatmap", "ggplot2", "ggplotify", "png", "patchwork", "igraph", "RColorBrewer"
))

```

### 2. Load libraries

library(readxl)
library(pheatmap)
library(ggplot2)
library(ggplotify)
library(gridExtra)
library(grid)
library(gridGraphics)
library(png)
library(patchwork)
library(igraph)
library(RColorBrewer)

### 3. Data Sources
Part 1 – Gene Expression (Heatmap & Volcano Plot)
a. Normalized counts for HBR vs UHR samples : 
https://raw.githubusercontent.com/HackBio-Internship/2025_project_collection/refs/heads/main/Python/Dataset/hbr_uhr_top_deg_normalized_counts.csv

b. Differential expression results (chromosome 22):
https://raw.githubusercontent.com/HackBio-Internship/2025_project_collection/refs/heads/main/Python/Dataset/hbr_uhr_deg_chr22_with_significance.csv

Part 2 – Breast Cancer Wisconsin Dataset (Correlation & Scatter/Density Plots)
c–f. Breast Cancer Wisconsin dataset:
https://raw.githubusercontent.com/HackBio-Internship/2025_project_collection/refs/heads/main/Python/Dataset/data-3.csv

Part 3 – Immune Cell Panels: https://github.com/HackBio-Internship/2025_project_collection/raw/refs/heads/main/hb_stage_2.xlsx
hb_stage_2.xlsx (each sheet corresponds to one panel: a–g)

### 4. Run Scripts

- scripts/part1_2_gene_breast.R → generates Part 1 & 2 plots and combined panel

- scripts/part3_immune_panels.R → generates Part 3 plots and combined panel


### 5. Outputs
- Individual figures for each plot (saved in figures/)
- Combined panels for Part 1+2 and Part 3
- Final Grand Assembly Figure (figure_full_stage2.png)


### 📝 Usage Notes
- Scripts should be run **sequentially**:

1.  part1_2_gene_breast.R

2. part3_immune_panels.R


- Note: The **HackBio color palette (`hb_pal`) and transparency function** were applied in **Part 3 panels** to ensure visual cohesion across multiple immune plots. 

   - Transparency allows layering plots without losing readability.
   - The palette ensures all figures share a cohesive HackBio visual identity.

- In **Part 1 & 2**, conventional diagnostic colors (steelblue/orange for malignant vs benign, gradient blues for gene expression) were deliberately used for clarity and biological interpretability.


- Outputs are automatically saved in the figures/ folder:

   - Individual plots (e.g., part1_A_heatmap.png, part3_B_half_alpha.png)

   - Combined panels (figure_part1_part2_panel.png, figure_part3_panel_new.png)

   - Final Grand Assembly (figure_full_stage2.png)


- Each script begins with a **header comment** describing its purpose, inputs, and outputs.



### 📂 Repository Structure

HackBio-Stage2/
│
├── data/                            # Raw datasets

├── scripts/                         # R scripts for each part

├── figures/                         # Output figures

└── README.md                        # Documentation

## Key Biological Takeaways

1. Gene expression differences clearly separate HBR vs UHR samples

2. Tumor size features are highly correlated

3. Malignant tumors tend to be larger and more irregular

4. Immune gene expression changes dynamically over time

5. Cell–cell signaling networks reveal complex immune communication


## 🎯 Conclusion
- This project demonstrates how to integrate molecular, diagnostic, and immune system perspectives into one cohesive analysis.

- Conceptual checks justify visualization choices.

- Interpretations provide concise biological insights.

- Final assembly merges all panels into a publication‑quality figure.

- The repo is fully reproducible, organized, and ready for review.

## 🙏 Acknowledgements
- HackBio Internship for providing datasets and project framework.  
- Open-source R community for packages used in analysis.  
- Mentors and peers for constructive feedback during the project.  

## 📬 Contact
For questions, collaborations, or feedback, feel free to reach out:

- **Email:** onwuanabilesylvia@gmail.com  
- **LinkedIn:** [Sylvia Onwuanabile](www.linkedin.com/in/sylvia-onwuanabile-153b39261)  
