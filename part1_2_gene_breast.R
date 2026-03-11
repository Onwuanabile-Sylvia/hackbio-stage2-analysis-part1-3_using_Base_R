# ============================================================
# HackBio Stage 2 – Part 1 & Part 2 Analysis
# Author: Sylvia Onwuanabile
# Medical Laboratory Scientist and Independent Researcher

# Description:
# - Part 1: Gene Expression Analysis (Heatmap & Volcano Plot)
#   a. Normalized counts for HBR vs UHR samples
#   b. Differential expression results (chromosome 22)
# - Part 2: Breast Cancer Data Exploration (Scatter, Correlation, Density)
#   c–f. Breast Cancer Wisconsin dataset

# Outputs:
#   - Individual figures saved in /figures/
#   - Combined panel: figure_part1_part2_panel.png
# ============================================================

# Part 1 and 2 Tasks (1a to 1f)

# ============================================================


# Install packages
# install.packages( "readxl", "pheatmap", "ggplotify", "grid", "gridExtra", "gridGraphics", "png")

#Load library
library(readxl)
library(pheatmap)
library(ggplotify)
library(gridExtra)
library(grid)
library(gridGraphics)
library(png)


# ============================================================
# Part 1 – Gene Expression Analysis (1a to 1b)
# ============================================================


# 1a. Heatmap (Normalized counts HBR vs UHR)
# Use the normalized gene expression dataset to plot a clustered heatmap of the top differentially expressed genes between HBR and UHR samples.
# Label both genes and samples.
# Use a color gradient (e.g., Blues) to indicate expression levels.
# -------------------------------

#SOLUTION

# Load the online normalized gene expression dataset (HBR vs UHR)

norml_gene_expr <- read.csv(
  "https://raw.githubusercontent.com/HackBio-Internship/2025_project_collection/refs/heads/main/Python/Dataset/hbr_uhr_top_deg_normalized_counts.csv",
  header = T,
  row.names = 1
)

# Convert to matrix for heatmap
norml_gene_expr_mat <- as.matrix(norml_gene_expr)

# Plot clustered heatmap
plot_1a <- pheatmap(mat = norml_gene_expr_mat,
                    border_color = "black",
                    legend = TRUE,
                    labels_row = rownames(norml_gene_expr_mat),
                    labels_col = colnames(norml_gene_expr_mat),
                    fontsize_row = 6,
                    fontsize_col = 8,
                    cluster_rows = TRUE,
                    cluster_cols = TRUE,
                    color = colorRampPalette(c("white", "lightskyblue", "skyblue", 
                                               "steelblue", "blue3", "midnightblue"))(50),
                    main = "Top Differentially Expressed Genes (HBR vs UHR)")


# -------------------------------
# 1b. Volcano Plot (DEG results chromosome 22)
# Plot log2FoldChange vs log10(Padj) from the DEG results.
# Color points by significance:
# Upregulated: green
# Downregulated: orange
# Not significant: grey
# Add dashed vertical lines at log2FoldChange = ±1.
# -------------------------------

# SOLUTION

# Load dataset 
deg_chrm_22 <- read.csv("https://raw.githubusercontent.com/HackBio-Internship/2025_project_collection/refs/heads/main/Python/Dataset/hbr_uhr_deg_chr22_with_significance.csv", 
                        header = TRUE, 
                        row.names = 1) 

# Add gene names
# Move row names into a new column called "gene" 
deg_chrm_22$gene <- rownames(deg_chrm_22)

#Define colours by significance
point_colors <- ifelse(deg_chrm_22$significance == "up", "green",
                       ifelse(deg_chrm_22$significance == "down", "orange", "grey"))

#Plot and save volcano
plot_1b <- as.ggplot(function() {
  plot(deg_chrm_22$log2FoldChange,
       -log10(deg_chrm_22$PAdj),
       col = point_colors,
       pch = 19,
       cex = 1.5,
       xlab = "log2 Fold Change",
       ylab = "-log10 Adjusted p-value",
       main = "Differential Expression (Chromosome 22)")
  
  #Add vertical cutoff lines at +1
  abline(v = -1, lty = 2, col = "black", lwd = 1.5)
  abline(v = 1, lty = 2, col = "black", lwd = 1.5)
  
  # Add horizontal cutoff line at p= 0.05
  abline(h = -log10(0.05), lty = 2, col = "black", lwd = 1.5)
  
  # Highlight specific gene (XBP1, PRAME, SHANK3)
  highlight_genes <- c("XBP1", "PRAME", "SHANK3")
  highlight_data <- deg_chrm_22[deg_chrm_22$gene %in% highlight_genes, ]
  
  text(highlight_data$log2FoldChange,
       -log10(highlight_data$PAdj),
       labels = highlight_data$gene,
       pos = 3, cex = 0.7, col = "black")
  
  # Legend inside panel
  legend("topright",
         legend = c("up", "down", "ns"),
         col = c("green", "orange", "gray"),
         #col = point_colors,
         pch= 19,
         bty= "o",
         inset = 0.02,
         box.lwd = 1.5,
         title = "Significance",
         title.adj = 0.5,
         cex = 0.9,
         text.width = 3.5)
  
  box(lwd = 2)
})

# To display
plot_1b


# ============================================================
# Part 2 – Breast Cancer Data Exploration (1c to f)
# ============================================================


# -------------------------------
# 1c. Scatter Plot (radius vs texture)
# Plot texture_mean vs radius_mean and color points by diagnosis (M = malignant, B = benign).
# -------------------------------

# SOLUTION

# Load the dataset
breast_cancer <- read.csv("https://raw.githubusercontent.com/HackBio-Internship/2025_project_collection/refs/heads/main/Python/Dataset/data-3.csv",
                          header = T, row.names = 1)

# Inspect the dataset and confirm the column names
breast_cancer$diagnosis
colnames(breast_cancer)

# Assign colours by diagnosis
diagn_col <- ifelse(breast_cancer$diagnosis == "M", "steelblue","darkorange")


# Scatter Plot
plot_1c <- as.ggplot(function(){
  plot(breast_cancer$radius_mean,
       breast_cancer$texture_mean,
       col  = diagn_col,
       pch  = 19,
       cex  = 1.5,
       xlab = "Radius_Mean",
       ylab = "Texture_Mean",
       main = "Scatter Plot: Radius vs Texture")
  
  # Legend
  legend("topright",
         legend = c("M", "B"),
         col = c("steelblue", "darkorange"),
         pch = 19,
         bty = "o",
         cex = 0.9,
         inset = 0.02,
         box.lwd = 1.5,
         title.adj = 0.5,
         text.width = 2.5,
         title = "diagnosis")
  
  # Panel border
  box(lwd = 2)
})

# To display
plot_1c


# -------------------------------
# 1d. Correlation Heatmap
# Compute the correlation matrix of six key features:
# radius_mean, texture_mean, perimeter_mean, area_mean, smoothness_mean, compactness_mean.
# Plot as a heatmap with correlation values annotated.
# -------------------------------

# SOLUTION

# Load  the dataset
breast_cancer <- read.csv("https://raw.githubusercontent.com/HackBio-Internship/2025_project_collection/refs/heads/main/Python/Dataset/data-3.csv",
                          header = T,
                          row.names = 1)

# inspect the dataset 
breast_cancer

#Select six key features
features <- breast_cancer[, 
                          c("radius_mean", "texture_mean", 
                            "perimeter_mean", "area_mean",
                            "smoothness_mean", "compactness_mean")]
# Compute correlation matrix
corr_matrix <- cor(features)

#Plot heatmap
plot_1d <- pheatmap(corr_matrix,
                    display_numbers = T,
                    color = colorRampPalette(c("white", "lightblue", "steelblue", "navyblue"))(50),
                    main = "Correlation heatmap of Key Features")



# -------------------------------
# 1e. Scatter Plot (smoothness vs compactness)
# Plot compactness_mean vs smoothness_mean colored by diagnosis.
# Include gridlines and clear axis labels.
# -------------------------------

#Load the dataset
breast_cancer <- read.csv("https://raw.githubusercontent.com/HackBio-Internship/2025_project_collection/refs/heads/main/Python/Dataset/data-3.csv",
                          header = T,
                          row.names = 1)

# Inspect the dataset and confirm the column names
breast_cancer$diagnosis
colnames(breast_cancer)

# Assign colours by diagnosis
diagn_col <- ifelse(breast_cancer$diagnosis == "M", "steelblue","darkorange")

# Scatter plot
plot_1e <- as.ggplot(function(){
  plot(breast_cancer$smoothness_mean,
       breast_cancer$compactness_mean,
       col  = diagn_col,
       pch  = 19,
       cex  = 1.5,
       xlab = "Smoothness_Mean",
       ylab = "Compactness_Mean",
       main = "Scatter Plot: Smoothness Vs Compactness",
       xlim = c(0.050, 0.150),
       ylim = c(0.000, 0.35),
       xaxt = "n",
       yaxt = "n")
  
  # Add custom x-axis ticks
  axis(1, 
       at = c(0.050, 0.075, 0.100, 0.125, 0.150),
       labels = c( "0.050", "0.075", "0.100", "0.125", "0.150"))
  
  # Add custom y-axis ticks
  axis(2, 
       at = c(0.05, 0.10, 0.15, 0.20, 0.25, 0.30, 0.35),
       labels = c("0.05", "0.10", "0.15", "0.20", "0.25", "0.30", "0.35"))
  
  
  # Add gridlines
  grid(col = "lightgray", lty = "dotted")
  
  # Add legend
  legend("topright",
         legend = c("M", "B"),
         col = c("steelblue", "darkorange"),
         pch = 19,
         bty  = "o",
         cex   = 0.9,
         box.lwd = 1.5,
         inset = 0.02,
         title.adj = 0.5,
         text.width = 0.012,
         title = "diagnosis")
  
  # Add Panel boder box
  box(lwd = 2)
})

# To display
plot_1e


# -------------------------------
# 1f. Density Plot (area distribution)
# Plot kernel density estimates (KDE) of area_mean for both M and B diagnoses on the same axis.
# Add legend and labeled axes.
# -------------------------------

#Solution

# Load and inspect dataset
breast_cancer <- read.csv("https://raw.githubusercontent.com/HackBio-Internship/2025_project_collection/refs/heads/main/Python/Dataset/data-3.csv",
                          header = T,
                          row.names = 1)
# inspect the dataset 
breast_cancer

# Split data by diagnosis
area_M <- breast_cancer$area_mean[breast_cancer$diagnosis == "M"]
area_B <- breast_cancer$area_mean[breast_cancer$diagnosis == "B"]

# Compute densities
dens_M <- density(breast_cancer$area_mean[breast_cancer$diagnosis == "M"])
dens_B <- density(breast_cancer$area_mean[breast_cancer$diagnosis == "B"])


# Plot malignant first
plot_1f <- as.ggplot(function(){
  plot(dens_M,
       col = "steelblue",
       lwd = 3,
       xlab = "Area_Mean",
       ylab = "Density",
       ylim = c(0.00000, 0.00300),
       xlim = c(0, 3000),
       main = "Density Plot of Area Mean by Diagnosis",
       cex.axis = 1.5,
       cex.lab = 1.5,
       xaxt = "n",
       yaxt = "n")
  
  # Add custom x-axis ticks
  axis(1, 
       at = c(0, 1000, 2000, 3000),
       labels = c("0", "1000", "2000", "3000"),
       cex.axis = 0.9)
  
  # Minor ticks (no labels, just dashes)
  axis(1,
       at = c(500, 1500, 2500),
       labels = FALSE, # suppress numbers
       tck    = -0.008) #length of tick mark (negative = inside plot)
  
  # Add custom y-axis ticks
  axis(2, 
       at = c(0.00000, 0.00100, 0.00200, 0.0030),
       labels = c("0.0000",  "0.001", "0.002", "0.003"),
       las = 2,
       cex.axis = 0.8)
  
  # Minor ticks (no labels, just dashes)
  axis(2, 
       at = c(0.00050, 0.00150, 0.00250),
       labels = FALSE,   # suppress numbers
       tck = -0.008)      # length of tick mark (negative = inside plot)
  
  
  # Add filled polygons
  polygon(dens_M, col = adjustcolor("steelblue", alpha.f = 0.4), border = NA )
  polygon(dens_B, col = adjustcolor("darkorange", alpha.f = 0.4), border = NA)
  
  # Redraw lines on top
  lines(dens_M, col = "steelblue", lwd = 2)
  lines(dens_B, col = "darkorange", lwd = 2)
  
  # Add legend with border
  legend("topright", 
         legend = c("M         ",  "B         "),
         fill = c(adjustcolor("steelblue", alpha.f = 0.4),
                    adjustcolor("darkorange", alpha.f = 0.4)),
         border = c("steelblue", "darkorange"), # border colors match lines
         cex = 0.8,
         pt.cex = 8,
         bty = "o",
         inset  = 0.05,
         title.adj = 0.5,
         box.lwd = 1.5,
         title = "diagnosis")
  
  # Add panel border
  box(lwd = 2)
})

# To display
plot_1f


# -------------------------------
# Task 8. Final assembly (mandatory)
# Arrange all panels into a single figure
# Ensure:
#   Consistent color usage
#   Readable labels
#   No clipping
# Export as publication-quality PDF or PNG that can be shared on LinkedIn
# -------------------------------

# SOLUTION

# Label plots safely (works for pheatmap and ggplot/as.ggplot)
label_plot <- function(plot_obj, label_text) {
  # If it's a pheatmap result, extract the gtable
  if (is.list(plot_obj) && !is.null(plot_obj$gtable)) {
    plot_obj <- plot_obj$gtable
  }
  
  arrangeGrob(
    plot_obj,
    top = textGrob(label_text,
                   x    = 0.02, just = "left",
                   gp   = gpar(fontsize = 14, fontface = "bold"))
  )
}

# ── Label Part 1 Plots ──
plot_1a_l <- label_plot(plot_1a, "a) Expression Heatmap")
plot_1b_l <- label_plot(plot_1b, "b) Volcano Plot")

# ── Label Part 2 Plots ──
plot_1c_l <- label_plot(plot_1c, "c) Radius vs Texture")
plot_1d_l <- label_plot(plot_1d, "d) Correlation Heatmap")
plot_1e_l <- label_plot(plot_1e, "e) Smoothness vs Compactness")
plot_1f_l <- label_plot(plot_1f, "f) Area Mean Density")

# ── Save Individual Part 1 Plots ──
png("part1_A_heatmap.png", width=2400, height=1800, res=300)
grid.newpage(); grid.draw(plot_1a_l); dev.off()

png("part1_B_volcano.png", width=2400, height=1800, res=300)
grid.newpage(); grid.draw(plot_1b_l); dev.off()

# ── Save Individual Part 2 Plots ──
png("part2_C_radius_texture.png", width=2400, height=1800, res=300)
grid.newpage(); grid.draw(plot_1c_l); dev.off()

png("part2_D_corr_heatmap.png", width=2400, height=1800, res=300)
grid.newpage(); grid.draw(plot_1d_l); dev.off()

png("part2_E_smoothness_compactness.png", width=2400, height=1800, res=300)
grid.newpage(); grid.draw(plot_1e_l); dev.off()

png("part2_F_area_density.png", width=2400, height=1800, res=300)
grid.newpage(); grid.draw(plot_1f_l); dev.off()

# ── Save Combined Part 1 + Part 2 Panel ──

# Define layout matrix: 3 in each row
layout_matrix <- rbind(
  c(1, 2, 3),   # Row 1 → plots 1, 2, 3
  c(4, 5, 6),  # Row 2 → plots 4, 5, 6
  )

# Arrange plot according to layout
png("figure_part1_part2_panel.png", width=4800, height=3200, res=300)
grid.arrange(plot_1a_l, plot_1b_l,
             plot_1c_l, plot_1d_l, plot_1e_l, plot_1f_l,
             ncol = 3)
dev.off()

getwd()
