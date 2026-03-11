# ============================================================
# HackBio Stage 2 – Part 3 Analysis
# Author: Sylvia Onwuanabile
# Medical Laboratory Scientist and Independent Researcher

# Description:
#   - Task 0: Orientation & Data Hygiene
#   - Task 1: Panel 2a – Cell-type ratio distributions
#   - Task 2: Panel 2b – Half-life vs Alpha scatter
#   - Task 3: Panel 2c – Temporal gene expression heatmap
#   - Task 4. Reproduce panel 2d: Pathway enrichment heatmap
#   - Task 5. Reproduce panel 2e: Bubble plot of kinetic regimes
#   - Task 6. Reproduce panel 2f: Stacked proportions
#   - Task 7. Reproduce panel 2g: Directed cell–cell interaction network
#   - Task 8. Final assembly (mandatory)

# Outputs:
#   - Individual figures saved in /figures/
#   - Combined Part 3 panel

# ============================================================

# Part 3: Task 0 to 8 (2a to 2g)

# ============================================================


#Given: HackBio color pallete

#use this function to create transparent colors
transparent_color <- function(color, percent = 50, name = NULL) {
  #      color = color name
  #    percent = % transparency
  #       name = an optional name for the color
  
  # Get RGB values for named color
  rgb.val <- col2rgb(color)
  
  # Make new color using input color as base and alpha set by transparency
  t.col <- rgb(rgb.val[1], rgb.val[2], rgb.val[3],
               max = 255,
               alpha = (100 - percent) * 255 / 100,
               names = name)
  # Save the color
  invisible(t.col)
}

hb_pal <- c("#4e79a7", "#8cd17d",  "#e15759", "#fabfd2", "#a0cbe8",  
            "#59a14f", "#b07aa1",  "#ff9d9a", "#f28e2b", "#f1ce63",
            "#79706e", "#d4a6c8",  "#e9e9e9", "#ffbe7d", "#bab0ac", 
            "#9d7660", "#d37295",  "#86bcb6", "#362a39", "#cd9942")

#test the color pallete
plot(1:length(hb_pal), 1:length(hb_pal), col = hb_pal, pch = 19)

# 🔹 Conceptual Checks
# Transparency function → ensures flexibility when layering plots.
# Pallete consistency → makes all HackBio plots visually cohesive.
# Testing plot → confirms colors are distinct and visually appealing. 

# -------------------------------

# Task 0. Orientation & Data Hygiene
# -------------------------------

# Download paper → Identify Figure 2 panels (a–g).
# Inspect Excel file → Each sheet corresponds to one panel.

# Install packages:
# install.packages( "readxl", "pheatmap", "ggplot2", "ggplotify", "RColorBrewer", 
#                   patchwork", "igraph", "png")

#Load library
library(readxl); library(pheatmap); library(ggplot2); library(ggplotify)
library(patchwork); library(igraph); library(gridExtra); library(grid)
library(gridGraphics); library(png); library(RColorBrewer)

# Load excel file
file <- "C:/Users/HP/Documents/HackBio/Stage2/hb_stage_2.xlsx"
excel_sheets(file) # confirm sheet names

# Sheet a = panel a, sheet b = panel b, sheet c = panel c, sheet d_1 = panel d_1,
# sheet e = panel e, sheet f = panel f, sheet g = panel g


# Conceptual check: Data hygiene ensures we know what each sheet represents before plotting. 
# This avoids mislabeling and keeps figures consistent with the source paper.
# If sheets are misaligned, biological interpretation becomes invalid.

# -------------------------------
# Task 1. Panel 2a – Cell-type ratio distributions
# Goal: Compare distributions across immune cell types.

# Requirements:
# Read sheet a
# Produce a boxplot of new_ratio grouped by cell_type
# Match:
#   Orientation (rotated labels)
#   Relative scaling
#   Outlier visibility
# -------------------------------

#SOLUTION
# Panel 2a


# sheet a is same as panel a
# Load and inspect sheet "a"
df_sheet_a <- read_excel(file, sheet = "a")
head(df_sheet_a)
colnames(df_sheet_a)
df_sheet_a$cell_type

# Panel 2a – Boxplots with colored boxes

# Convert cell_type into a categories (factor)
df_sheet_a$cell_type <- as.factor(df_sheet_a$cell_type)
levels(df_sheet_a$cell_type) #list all cell types (B, T, NK, etc.)

# Assign color for the box using the color palette
boxcol = hb_pal[1:length(levels(df_sheet_a$cell_type))]

# Boxplot
plot_2a <- as.ggplot(function() {
  par(mar = c(8, 4, 4, 2), mgp = c(2.5, 1, 0))  # bottom, left, top, right
  boxplot(new_ratio ~ cell_type,
          data = df_sheet_a,
          col = boxcol,
          ylab = "New_Ratio",
          xlab = "",
          main = "Distribution of New_Ratio grouped by Immune Cell_Type",
          las = 2,
          cex.axis = 0.9,
          cex.lab  = 1.5)
  box(lwd = 2)
})

# To display
plot_2a

# Conceptual Checks    
# I use a boxplot because:
# • I want to compare distributions, not just averages
# • Median is robust to extreme values (outliers)
# • Outliers are biologically meaningful
# • I can visually compare spread across immune compartments


# -------------------------------
# Task 2. Reproduce panel 2b: Half-life vs alpha-life scatter
# Goal: Identify kinetic regimes.

# Requirements:
#   Read sheet b
#   Plot log2(half_life) vs log2(alpha)
# Add:
#   Vertical and horizontal cutoffs
#   Color-coded subsets based on thresholds
#   Labeled exemplar genes (Camp, Ccr2)

# Conceptual checks:
#   Why log2?
#   What do the four quadrants mean?
# -------------------------------

# SOLUTION
# panel 2b

# sheet b is the same thing as panel b
# load and read sheet b
df_sheet_b <- read_excel(file, sheet = "b")
head(df_sheet_b)
colnames(df_sheet_b)
rownames(df_sheet_b)
df_sheet_b$half_life
df_sheet_b$cell
df_sheet_b$alpha

# For each cell type, we have two numbers:
# half_life → how long something lasts
# alpha → how fast it is produced

#Transform to log2 to compressed huge variation and easier to compare.
x <- log2(df_sheet_b$half_life)
y <- log2(df_sheet_b$alpha)
# 👉 “How many doubling steps?”


# Defined fixed cutoffs
v_cutoff <- 2.5
h_cutoff <- -3.6
# Median splits data into high and low cutoff

#  Assign color by quadrant
quad <- ifelse(x > v_cutoff & y >= h_cutoff, "Q1",                # top-right
               ifelse(x <= v_cutoff & y >= h_cutoff, "Q2",         # top-left
                      ifelse(x <= v_cutoff & y <  h_cutoff, "Q3",  # bottom-left
                             "Q4")))                               # bottom-right

quad_col <- c(Q1 ="#e15759", 
              Q2 ="#8cd17d", 
              Q3 ="#79706e", 
              Q4 = "#4e79a7")

#Scatter plot
plot_2b <- as.ggplot(function(){
  par(mar = c(8, 4, 4, 2), mgp = c(2.5, 1, 0))
  plot(x, y,
       ylim = c(-10, 0),
       col = quad_col[quad],
       pch = 19,
       xlab = "log2 (Half_life)",
       ylab = "log2 (Alpha)",
       main = "Kinetic Regime: Half_life Vs Alpha Scatter Plot",
       cex = 0.8,
       cex.axis = 1.5,
       cex.lab = 1.5)
  
  # Vertical and Horizontal Cutoff
  abline(v = v_cutoff, lty = 2, lwd = 1.5)
  abline(h = h_cutoff, lty = 2,  lwd = 1.5)
  
  #Labeled exemplar (specific) genes (Camp, Ccr2) 
  idx <- df_sheet_b$cell %in% c("Ccr2", "Camp")
  text(x[idx],
       y[idx],
       labels = df_sheet_b$cell[idx],
       pos = 3,
       font = 2)
  
  # Add panel
  box(lwd = 2)
})

# To display
plot_2b

# Check counts
table(quad)


# 🔹 Conceptual Checks
# Why log2? → Compresses large ranges, makes differences easier to see.

# Quadrants meaning:

#   Q1 (top right): High alpha + Long half-life → produced fast and lasts long.
# 
#   Q2 (top left): High alpha + Short half-life → produced fast but decays quickly.
# 
#   Q3 (bottom left): Low alpha + Short half-life → weak and unstable.
# 
#   Q4 (bottom right): Low alpha + Long half-life → slow production but stable.


# -------------------------------
# Task 3. Reproduce panel 2c: Heatmap across cell types and time
# Goal: Visualize temporal structure across immune compartments.

# Requirements:
# Read sheet c
# Convert to matrix correctly
# Build column annotations for:
# Cell-Type
# Time
# Cluster rows only, not columns

# Key thinking check:
# Why cluster genes but not time?
# -------------------------------

# SOLUTION
#Panel 2c – Gene Expression Heatmap across cell-types and time

# read and inspect sheet 2c
excel_sheets(file)
df_sheet_c <- read_excel(file, sheet = "c")
head(df_sheet_c)
colnames(df_sheet_c)
rownames(df_sheet_c)
df_sheet_c$genes

# Extract gene names (first column). Needed for row labels (though hidden in final plot).
gene_names <- df_sheet_c[[1]]
gene_names

df_sheet_c <- read_excel(file, sheet = "c")

# Convert to numeric matrix because pheatmap requires a numerical matrix
# Take all rows But only columns 2 to 50 
# Because column 1 = Gene names, Columns 2–50 = Expression values
data_SheetC_mat <- as.matrix(df_sheet_c[, 2:50])
mode(data_SheetC_mat) <- "numeric" # This forces everything inside to be numbers.

# Scale rows (IMPORTANT) Row scaling (Z-score)
data_sheetC_scaled <- t(scale(t(data_SheetC_mat))) #Scale each gene across time.

# Build column annotations
annotation_col <- data.frame(
  
  # Extract time: take last 3 character
  Time = substr(colnames(data_sheetC_scaled),
                nchar(colnames(data_sheetC_scaled)) - 2,
                nchar(colnames(data_sheetC_scaled))),
  
  # Extract cell_type: Take everything except the last 4 character
  CellType = substr(colnames(data_sheetC_scaled),
                    1,
                    nchar(colnames(data_sheetC_scaled)) - 4),
  
  row.names = colnames(data_sheetC_scaled)
)

# Plot
plot_2c <- as.ggplot(function() {
  pheatmap(data_sheetC_scaled,
           cluster_cols   = FALSE,   
           cluster_rows   = TRUE,    
           color          = colorRampPalette(brewer.pal(9, "Blues"))(200),
           main           = "Gene Expression Heatmap across cell-types and time",
           show_colnames  = FALSE,
           show_rownames  = FALSE,
           annotation_col = annotation_col,
           fontsize       = 12,
           border_color   = NA)      
  box(lwd = 2)                      
})


# 🔹 Conceptual Checks
# Why cluster genes but not time?

# Genes can be grouped by similarity (helps find co-regulated sets).
# Time must remain in chronological order to preserve biological meaning.
# Row scaling (Z-score) → ensures fair comparison across genes.
# Annotations → help interpret which cell type and time point each column represents.

# -------------------------------
# Task 4. Reproduce panel 2d: Pathway enrichment heatmap
# Goal: Compare pathway-level responses across timepoints.

# Requirements:
#   
#   Read sheet d_1
# Use pathway names as rownames
# No clustering
# Diverging color scale centered at zero
# Conceptual check:
#   
#   Why no clustering here?
#   Why a diverging palette?
# -------------------------------

#SOLUTION
# Task 4. Panel 2d – Pathway Enrichment Heatmap

# read and inspect sheet d_1
df_sheet_d <- read_excel(file, sheet = "d_1")
head(df_sheet_d)
colnames(df_sheet_d)
rownames(df_sheet_d)

#Convert to matrix
mat_d <- as.matrix(df_sheet_d[,-1])
rownames(mat_d) <- df_sheet_d$pathway

#Heatmap plot
plot_2d <- pheatmap(mat_d,
                    cluster_rows = FALSE,
                    cluster_cols = FALSE,
                    color = colorRampPalette(c( "#e15759","white","blue"))(50),
                    main = "Pathway Enrichment Across Timepoints",
                    fontsize_row = 10,
                    show_rownames = TRUE,
                    show_colnames = TRUE)


# 🔹 Conceptual Checks

# Why no clustering?
# Pathways are biologically meaningful categories. 
# Rearranging them would confuse interpretation.
# Keeping them in order ensures consistency with the paper.

# Why a diverging palette?
# Pathway enrichment can be positive (activated) or negative (suppressed).
# A diverging scale centered at zero makes it easy to see direction of change.

# -------------------------------
# Task 5. Reproduce panel 2e: Bubble plot of kinetic regimes
# Goal: Show count-weighted kinetic behavior.

# Requirements:
# Read sheet e
# Scatter plot: x = half_life, y = alpha, color = stage, size = count
# Two legends:
# stage (color) and count (size)

# Conceptual Question (Important)
# Why is bubble size representing count?
# -------------------------------

# SOLUTION

# Read and inspect the sheet_e
df_sheet_e <- read_excel(file, sheet = "e")
head(df_sheet_e)
colnames(df_sheet_e)
rownames(df_sheet_e)

# Convert stage to factor; this allow us assign colors per stage
# Treats stage (6h, 72h) as categories for coloring.
df_sheet_e$stage <- as.factor(df_sheet_e$stage)

# Assign colors to stage
bub_cols <- c("6h" = "#4e79a7",
              "72h" =  "#59a14f")

# Scale bubble size safely (proportional scaling)
size_scale <- df_sheet_e$count / max(df_sheet_e$count) * 6

# Bubble Plot
plot_2e <- as.ggplot(function(){
  par(mar = c(12, 5, 4, 2), mgp = c(3, 1, 0))
  plot(df_sheet_e$half_life,
       df_sheet_e$alpha,
       col = bub_cols[df_sheet_e$stage],
       pch = 19,
       cex = size_scale,
       xlab = "Half_life",
       ylab =  "Alpha",
       cex.axis = 1.5,
       cex.lab = 1.5,
       main = "Kinetic Regimes (Count-Weighted)")
  mtext("Half_life", side = 1, line = 3, cex = 1.5)
  
  
  # Stage Legend 
  legend("topright",
         legend =  names(bub_cols),
         col = bub_cols,
         pch =  19,
         #cex = 1.3, Use this but make bty = "n"
         bty = "o",
         box.lwd = 1.5,
         title = "Stage")
  
  # Count legend (size)
  # size_vals <- c(min(df_sheet_e$count),
  #                median(df_sheet_e$count),
  #                max(df_sheet_e$count))
  # This pulls real data values from your dataset.
  
  #Define desired legend values manually
  size_vals <- c(10, 20, 30)
  
  legend("bottomright",
         legend =  round(size_vals, 1),
         pt.cex = size_vals/max(df_sheet_e$count)* 3,
         pch = 19,
         #cex = 1.5, #Use this to notice 72h outlier, bty = "n"
         bty = "o",
         box.lwd = 2.5,
         title = "Count")
  #Panel
  box(lwd = 2)
  
})
# To display
plot_2e


# Conceptual Question (Important)
# Why is bubble size representing count?

# Because this is not just showing:
# Half-life
# Alpha
# It is showing:
# How many genes behave with that kinetic regime.
# So the bigger the bubble → the more genes follow that behavior.
# That is why this panel is called count-weighted kinetic behavior.

# -------------------------------
# Task 6. Reproduce panel 2f: Stacked proportions
# Goal: Compare B vs Plasma cell proportions over time.
# 
# Requirements:
# Read sheet f
# Subset to s00h and s72h
# Stacked barplot of proportions
# Fixed y-axis (0–0.3)
# Conceptual check:
# Why stacked instead of side-by-side?
# -------------------------------

# SOLUTION

# Read and inspect the sheet f
df_sheet_f <- read_excel(file, sheet = "f")
head(df_sheet_f)
colnames(df_sheet_f)
rownames(df_sheet_f)

# Subset only s00h and s72h
df_sheet_f <- df_sheet_f[
  df_sheet_f$stage %in% c("s00h", "s72h"), ]
# From the full dataset, keep only rows where stage is s00h or s72h

# Create matrix using tapply
freq_sheetf <- tapply(df_sheet_f$proportion, 
                      list(df_sheet_f$cell_type,
                           df_sheet_f$stage),sum)
# Because barplot needs matrix, so we group proportion values by cell_type and stage, then add them
# Use columns inside this dataset without writing data$ every time.

# Creating Stacked Barplot
plot_2f <- as.ggplot(function(){
  par(mar = c(5, 4, 4, 2), mgp = c(2.5, 1, 0))
  bp <- barplot(freq_sheetf,
                col        = c( "#fabfd2", "steelblue4"),
                ylim       = c(0, 0.35),
                ylab       = "Proportion",
                xlab       = "B vs Plasma cells",
                cex.axis   = 1.2,
                cex.lab    = 1.5,
                cex.names  = 1.3,
                main       = "Stacked proportions: B vs Plasma cell proportions over time",
                border     = "#362a39")
  
  # Add legends
  legend("topright",
         legend    = rownames(freq_sheetf),
         fill      = c("#fabfd2", "steelblue4"),
         cex       = 1.3,
         bty       = "o",
         title     = "Cell Type",
         bg        = "white",
         box.lwd   = 1.5)
  
})

# To display
plot_2f

# 🔹 Conceptual Checks
# Why stacked instead of side-by-side?
# Stacked bars show relative contribution of each cell type to the total proportion.
# Easier to see how the balance shifts between B and Plasma cells over time.
# Side-by-side would show absolute values but not the combined proportion. 

# -------------------------------
# Task 7. Reproduce panel 2g: Directed cell–cell interaction network
# Goal: Visualize directional communication changes.

# Requirements:
#   Read sheet g
# Convert to adjacency matrix
# Build directed graph
# Remove zero-weight edges
# Edge arrow size proportional to weight
# Force-directed layout

# Conceptual check:
#   Why directed?
#   What does edge weight encode biologically?
# -------------------------------

# SOLUTION
# Task 7. Panel 2g - Directed Network

# Load, read and inspect the data
df_sheet_g <- read_excel(file, sheet = "g")
head(df_sheet_g)
colnames(df_sheet_g)
rownames(df_sheet_g)

# Extract row names from first column (labels not numbers) of the table
rownames_sheetg <- df_sheet_g[[1]]

# Remove first column(take all columns except column1 and convert it into a numeric matrix)
df_sheet_g.mat <- as.matrix(df_sheet_g[, -1])

# Assign row names 
rownames(df_sheet_g.mat) <-rownames_sheetg
# matrix has: Rows = sender, Columns = receiver. ie a perfect adjacent matrix

# Build Directed Weighted Graph from adjacent matrix
g <- graph_from_adjacency_matrix(
  df_sheet_g.mat,
  mode     = "directed", # Arrows
  weighted = TRUE,      # Use values as weights
  diag     = FALSE)     # Remove self-communication

# Remove self-loops and unconnected edges ie Zero Edges
g <- delete.edges(g, E(g)[weight == 0])
# This removes Edges with weight = 0, because zero means no communication

# Plot Panel 2g – Directed Network

# Plot and individual saving:
png("part3_G_directed_network.png", width = 2400, height = 1800, res = 300)
plot(g,
     edge.width = E(g)$weight * 8,
     edge.arrow.size  = 0.8,  
     vertex.size = 22,
     vertex.color = "#fabfd2",
     vertex.label.cex = 1.3,
     main = "g) Directed cell–cell interaction network",
     #set.seed(123),
     main = "g) Directed cell–cell interaction network",
     layout = layout_with_fr(g))

dev.off()


# For combine saving:
plot_2g_l <- {
  grid.echo(function() {
    plot(g,
         edge.width = E(g)$weight * 8,
         edge.arrow.size = 0.8,
         vertex.size = 22,
         vertex.color = "#fabfd2",
         vertex.label.cex = 1.3,
         main = "Directed cell–cell interaction network",
         layout = layout_with_fr(g))
  }, newpage = FALSE)
  label_plot(grid.grab(), "g) Directed Cell–Cell Interaction Network")
}

dev.off()

# 🔹 Conceptual Checks
# Why directed?
#   Communication is not symmetric. One cell sends signals, another receives.
#   Arrows capture this directionality.

# What does edge weight encode biologically?
#   Strength of interaction (e.g., how much signaling occurs).
#   Thicker arrows = stronger communication.


# -------------------------------
# Task 8. Final assembly (mandatory)
# Arrange all panels into a single figure
# Ensure:
#   Consistent color usage
# Readable labels
# No clipping
# Export as publication-quality PDF or PNG that can be shared on LinkedIn
# -------------------------------


# SOLUTION

# Label plots safely (works for pheatmap and ggplot/as.ggplot)
label_plot <- function(plot_obj, label_text) {
  #if it is a pheatmap result, extract the gtable
  if (is.list(plot_obj) && ! is.null(plot_obj$gtable)) {
    plot_obj <- plot_obj$gtable
  }
  
  # If it is a function (base plot), capture it as grob
  if (is.function(plot_obj)) {
    grid.echo(plot_obj, newpage = FALSE)
    plot_obj <- grid.grab()
    
  }
  arrangeGrob(
    plot_obj,
    top = textGrob(label_text,
                   x = 0.2, just = "left",
                   gp = gpar(fontsize = 14, fontface = "bold"))
  )
}


# Label Part 3 plots (panels a–g) for reproducibility


# Task 1 → Panel 2a: Cell-type ratio distributions
plot_2a_l <- label_plot(plot_2a, "a) Cell-type Ratio Distributions")

# Task 2 → Panel 2b: Half-life vs alpha-life scatter
plot_2b_l <- label_plot(plot_2b, "b) Half-life vs Alpha Scatter")

# Task 3 → Panel 2c: Gene expression heatmap across cell types and time
plot_2c_l <- label_plot(plot_2c, "c) Gene Expression Heatmap")

# Task 4 → Panel 2d: Pathway enrichment heatmap
plot_2d_l <- label_plot(plot_2d, "d) Pathway Enrichment Heatmap")

# Task 5 → Panel 2e: Bubble plot of kinetic regimes
plot_2e_l <- label_plot(plot_2e, "e) Bubble Plot of Kinetic Regimes")


# Task 6 → Panel 2f: Stacked proportions (B vs Plasma cells)
plot_2f_l <- label_plot(plot_2f, "f) Stacked Proportions: B vs Plasma Cells")

# Task 7 → Panel 2g: Directed Network cell-cell interaction network
# Done at Plot and individual saving above


# Save Individual Plots
png("part3_A_celltype_ratio.png", width = 2400, height = 1800, res = 300)
grid.newpage(); grid.draw(plot_2a_l); dev.off()

png("part3_B_half_alpha.png", width = 2400, height = 1800, res = 300)
grid.newpage(); grid.draw(plot_2b_l); dev.off()

png("part3_C_gene_heatmap.png", width = 2400, height = 1800, res = 300)
grid.newpage(); grid.draw(plot_2c_l); dev.off()

png("part3_D_pathway_heatmap.png", width = 2400, height = 1800, res = 300)
grid.newpage(); grid.draw(plot_2d_l); dev.off()

png("part3_E_bubble_plot.png", width = 2400, height = 1800, res = 300)
grid.newpage(); grid.draw(plot_2e_l); dev.off()

png("part3_F_stacked_proportions.png", width = 2400, height = 1800, res=300)
grid.newpage(); grid.draw(plot_2f_l); dev.off()

# For Task 7 → Panel 2g: Directed Network cell-cell interaction network
# Done at Plot and individual saving above


# ── Save Combined Part 3 Panel ──

# Define layout matrix: 2 in first row, 3 in second, 2 in third
layout_matrix <- rbind(
  c(3, NA, 4),   # Row 1 → plots 3,4
  c(1, 2, 5),  # Row 2 → plots 1,2,5 (empty cell at middle)
  c(6, NA, 7)   # Row 3 → plots 6,7 (empty cell at middle)
)

# Arrange plots according to layout
png("figure_part3_panel_new.png", width = 6800, height = 6200, res = 300)
grid.arrange(plot_2c_l, plot_2d_l,
             plot_2a_l, plot_2b_l, plot_2e_l,
             plot_2f_l, plot_2g_l,
             layout_matrix = layout_matrix)
dev.off()

getwd()







