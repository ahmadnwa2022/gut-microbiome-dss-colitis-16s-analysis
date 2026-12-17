library(phyloseq)
library(vegan)
library(ggplot2)
library(tidyverse)
library(pheatmap)
library(ape)

project_dir <- "D:/Microbiome/Projects/PRJNA911642"

knitr::opts_knit$set(root.dir = project_dir)

asv_counts <- read.delim(
  file.path(project_dir, "Results/R_Input/asv-count-table.tsv"),
  skip = 1,
  row.names = 1,
  check.names = FALSE,
  comment.char = ""
)

taxonomy <- read.delim(
  file.path(project_dir, "Results/Taxonomy/taxonomy.tsv"),
  row.names = 1,
  check.names = FALSE,
  comment.char = ""
)

dim(asv_counts)
dim(taxonomy)
sum(asv_counts)

metadata <- read.delim(
  file.path(project_dir, "Metadata/sample-metadata.tsv"),
  row.names = 1,
  check.names = FALSE,
  comment.char = ""
)

# Remove QIIME 2 metadata type declarations, if present
metadata <- metadata[
  rownames(metadata) != "#q2:types", ,
  drop = FALSE
]

# Examine sample metadata
dim(metadata)
head(metadata)

# Count samples in each experimental group
table(metadata$group)

# Verify matching sample identifiers
setequal(colnames(asv_counts), rownames(metadata))


# Verify sample groups and identifiers
table(metadata$group)
setequal(colnames(asv_counts), rownames(metadata))

# Import phylogenetic tree
phy_tree <- ape::read.tree(
  file.path(project_dir, "Results/Phylogenetic_Tree/tree.nwk")
)

# Check tree structure
Ntip(phy_tree)
is.rooted(phy_tree)

# Verify matching ASV identifiers
setequal(phy_tree$tip.label, rownames(asv_counts))



# Separate SILVA 144 taxonomic ranks
tax_parts <- strsplit(taxonomy$Taxon, ";")

ranks <- c("Domain", "Kingdom", "Phylum",
           "Class", "Order", "Family", "Genus")

prefixes <- c("d__", "k__", "p__",
              "c__", "o__", "f__", "g__")

tax_matrix <- sapply(prefixes, function(prefix) {
  vapply(tax_parts, function(x) {
    match_rank <- x[startsWith(trimws(x), prefix)]
    if (length(match_rank) == 0) {
      return(NA_character_)
    }
    substring(trimws(match_rank[1]), 4)
  }, character(1))
})

colnames(tax_matrix) <- ranks
rownames(tax_matrix) <- rownames(taxonomy)

# Verify taxonomy identifiers
stopifnot(setequal(rownames(tax_matrix),
                   rownames(asv_counts)))

# Combine all four datasets
ps <- phyloseq(
  otu_table(as.matrix(asv_counts), taxa_are_rows = TRUE),
  tax_table(tax_matrix),
  sample_data(metadata),
  phy_tree(phy_tree)
)

# Examine the integrated dataset
ps

sum(sample_sums(ps))


depth_data <- data.frame(
  Sample = sample_names(ps),
  Reads = as.numeric(sample_sums(ps)),
  Group = as.character(sample_data(ps)$group)
)

depth_data$Group <- factor(
  depth_data$Group,
  levels = c("NC", "CON", "BU")
)

ggplot(depth_data, aes(x = Sample, y = Reads, fill = Group)) +
  geom_col() +
  geom_hline(yintercept = 13210, linetype = "dashed") +
  scale_fill_manual(values = c(
    "NC" = "#22966B",
    "CON" = "#D9534F",
    "BU" = "#4477AA"
  )) +
  labs(
    title = "Sequencing depth across biological samples",
    x = "Sample ID",
    y = "Sequence counts"
  ) +
  theme_classic() +
  theme(
    axis.text.x = element_text(angle = 90, hjust = 1),
    legend.position = "top"
  )


ggsave(
  filename = file.path(project_dir, "Figures/Figure_01_Sequencing_Depth.png"),
  plot = last_plot(),
  width = 10,
  height = 5,
  dpi = 600
)


metrics <- c("observed_features", "shannon",
             "faith_pd", "evenness")

alpha_data <- bind_rows(lapply(metrics, function(m) {

  x <- read.delim(
    file.path(project_dir,
              "Results/Diversity_Exports/Alpha",
              m, "alpha-diversity.tsv"),
    check.names = FALSE
  )

  colnames(x) <- c("Sample", "Value")
  x$Metric <- m
  x$Group <- metadata[x$Sample, "group"]

  x
}))

alpha_data$Group <- factor(
  alpha_data$Group,
  levels = c("NC", "CON", "BU")
)

alpha_data$Metric <- factor(
  alpha_data$Metric,
  levels = metrics,
  labels = c("Observed ASVs", "Shannon",
             "Faith's PD", "Pielou's evenness")
)

p_alpha <- ggplot(
  alpha_data,
  aes(x = Group, y = Value, fill = Group)
) +
  geom_boxplot(alpha = 0.65, outlier.shape = NA) +
  geom_jitter(width = 0.12, size = 2) +
  facet_wrap(~Metric, scales = "free_y", ncol = 2) +
  scale_fill_manual(values = c(
    "NC" = "#22966B",
    "CON" = "#D9534F",
    "BU" = "#4477AA"
  )) +
  labs(x = NULL, y = "Alpha diversity") +
  theme_classic() +
  theme(legend.position = "none")

p_alpha



alpha_stats <- bind_rows(lapply(
  levels(alpha_data$Metric), function(m) {

    d <- subset(alpha_data, Metric == m)

    pairs <- combn(c("NC", "CON", "BU"),
                   2, simplify = FALSE)

    results <- bind_rows(lapply(pairs, function(g) {

      test_data <- subset(d, Group %in% g)

      data.frame(
        Metric = m,
        Group1 = g[1],
        Group2 = g[2],
        p = kruskal.test(Value ~ Group,
                         data = test_data)$p.value,
        ymax = max(d$Value),
        span = diff(range(d$Value))
      )
    }))

    results$q <- p.adjust(results$p, method = "BH")
    results
}))

significant <- alpha_stats %>%
  filter(q < 0.05) %>%
  group_by(Metric) %>%
  mutate(
    x1 = match(Group1, c("NC", "CON", "BU")),
    x2 = match(Group2, c("NC", "CON", "BU")),
    y = ymax + row_number() * span * 0.15,
    label = ifelse(q < 0.01, "**", "*")
  ) %>%
  ungroup()

p_alpha_final <- p_alpha +
  geom_segment(
    data = significant,
    aes(x = x1, xend = x2, y = y, yend = y),
    inherit.aes = FALSE
  ) +
  geom_text(
    data = significant,
    aes(x = (x1 + x2)/2, y = y, label = label),
    vjust = -0.3,
    size = 5,
    inherit.aes = FALSE
  ) +
  labs(caption = "* q < 0.05; ** q < 0.01")



beta_metrics <- c(
  "bray_curtis",
  "jaccard",
  "weighted_unifrac",
  "unweighted_unifrac"
)

beta_labels <- c(
  "Bray-Curtis",
  "Jaccard",
  "Weighted UniFrac",
  "Unweighted UniFrac"
)

group_colors <- c(
  NC = "#22966B",
  CON = "#D9534F",
  BU = "#4477AA"
)

beta_data <- bind_rows(lapply(
  seq_along(beta_metrics),
  function(i) {

    d <- read.delim(
      file.path(
        project_dir,
        "Results/Diversity_Exports/Beta",
        paste0(beta_metrics[i], "_distance"),
        "distance-matrix.tsv"
      ),
      row.names = 1,
      check.names = FALSE
    )

    ord <- cmdscale(as.dist(d), k = 2, eig = TRUE)

    variance <- 100 * ord$eig[1:2] /
      sum(ord$eig[ord$eig > 0])

    data.frame(
      Sample = rownames(ord$points),
      PC1 = ord$points[, 1],
      PC2 = ord$points[, 2],
      Group = metadata[rownames(ord$points), "group"],
      Metric = sprintf(
        "%s (%.1f%%, %.1f%%)",
        beta_labels[i],
        variance[1],
        variance[2]
      )
    )
  }
))

beta_data$Group <- factor(
  beta_data$Group,
  levels = c("NC", "CON", "BU")
)

beta_data$Metric <- factor(
  beta_data$Metric,
  levels = unique(beta_data$Metric)
)

p_beta <- ggplot(
  beta_data,
  aes(PC1, PC2, color = Group)
) +
  stat_ellipse(level = 0.95, type = "norm") +
  geom_point(size = 3) +
  facet_wrap(~Metric, scales = "free", ncol = 2) +
  scale_color_manual(values = group_colors) +
  labs(x = "PCoA 1", y = "PCoA 2") +
  theme_classic(base_size = 12) +
  theme(legend.position = "top")

bray_dist <- read.delim(
  file.path(
    project_dir,
    "Results/Diversity_Exports/Beta",
    "bray_curtis_distance/distance-matrix.tsv"
  ),
  row.names = 1,
  check.names = FALSE
)

bray_meta <- metadata[rownames(bray_dist), , drop = FALSE]

set.seed(123)

bray_fit <- vegan::adonis2(
  as.dist(bray_dist) ~ group,
  data = bray_meta,
  permutations = 999
)

bray_data <- beta_data[
  grepl("^Bray-Curtis", beta_data$Metric), ]

bray_ord <- cmdscale(as.dist(bray_dist), k = 2, eig = TRUE)

bray_variance <- 100 * bray_ord$eig[1:2] /
  sum(bray_ord$eig[bray_ord$eig > 0])

p_bray_final <- ggplot(
  bray_data,
  aes(PC1, PC2, color = Group)
) +
  stat_ellipse(level = 0.95, type = "norm") +
  geom_point(size = 3.5) +
  scale_color_manual(values = group_colors) +
  labs(
    title = "Bray-Curtis PCoA",
    subtitle = sprintf(
      "PERMANOVA: R2 = %.3f, p = %.3f",
      bray_fit$R2[1],
      bray_fit$`Pr(>F)`[1]
    ),
    x = sprintf("PCoA 1 (%.2f%%)", bray_variance[1]),
    y = sprintf("PCoA 2 (%.2f%%)", bray_variance[2])
  ) +
  theme_classic(base_size = 13) +
  theme(legend.position = "top")

print(p_beta)
ggsave(
  file.path(project_dir, "Figures/Figure_04_Combined_PCoA.png"),
  plot = p_beta,
  width = 10,
  height = 8,
  dpi = 600
)

ggsave(
  file.path(project_dir, "Figures/Figure_04_Combined_PCoA.pdf"),
  plot = p_beta,
  width = 10,
  height = 8
)
set.seed(123)

beta_stats <- bind_rows(lapply(seq_along(beta_metrics), function(i) {

  d <- read.delim(
    file.path(project_dir, "Results/Diversity_Exports/Beta",
              paste0(beta_metrics[i], "_distance"),
              "distance-matrix.tsv"),
    row.names = 1,
    check.names = FALSE
  )

  meta <- metadata[rownames(d), , drop = FALSE]

  fit <- vegan::adonis2(
    as.dist(d) ~ group,
    data = meta,
    permutations = 999
  )

  disp <- vegan::betadisper(as.dist(d), meta$group)
  test <- vegan::permutest(disp, permutations = 999)

  data.frame(
    Metric = beta_labels[i],
    R2 = round(fit$R2[1], 4),
    PERMANOVA_p = fit$`Pr(>F)`[1],
    PERMDISP_p = test$tab[1, "Pr(>F)"]
  )
}))

print(beta_stats)
# Phylum-level taxonomic composition

phylum <- tax_matrix[rownames(asv_counts), "Phylum"]

stopifnot(any(!is.na(phylum) & phylum != ""))

phylum[is.na(phylum) | phylum == ""] <- "Unclassified"

phylum_counts <- rowsum(
  as.matrix(asv_counts),
  group = phylum
)

phylum_rel <- sweep(
  phylum_counts, 2,
  colSums(phylum_counts), "/"
) * 100

top_phyla <- head(
  names(sort(rowMeans(phylum_rel), decreasing = TRUE)),
  8
)

phylum_data <- as.data.frame(
  as.table(phylum_rel),
  stringsAsFactors = FALSE
)

colnames(phylum_data) <- c("Phylum", "Sample", "Abundance")

phylum_data$Group <- metadata[phylum_data$Sample, "group"]

phylum_data$Group <- factor(
  phylum_data$Group,
  levels = c("NC", "CON", "BU")
)

phylum_data$Phylum <- ifelse(
  phylum_data$Phylum %in% top_phyla,
  phylum_data$Phylum,
  "Other"
)

p_phylum <- ggplot(
  phylum_data,
  aes(Sample, Abundance, fill = Phylum)
) +
  geom_col() +
  facet_grid(~Group, scales = "free_x", space = "free_x") +
  scale_fill_brewer(palette = "Set3") +
  labs(
    title = "Gut microbiome composition at phylum level",
    x = "Sample",
    y = "Relative abundance (%)"
  ) +
  theme_classic() +
  theme(
    axis.text.x = element_text(angle = 90, hjust = 1)
  )

print(p_phylum)

print(p_phylum)

ggsave(
  file.path(project_dir, "Figures/Figure_05_Phylum_Composition.png"),
  plot = p_phylum,
  width = 12,
  height = 6,
  dpi = 600
)

ggsave(
  file.path(project_dir, "Figures/Figure_05_Phylum_Composition.pdf"),
  plot = p_phylum,
  width = 12,
  height = 6
)


genus <- tax_matrix[rownames(asv_counts), "Genus"]
family <- tax_matrix[rownames(asv_counts), "Family"]

missing_genus <- is.na(genus) | genus == ""

family[is.na(family) | family == ""] <- "Unknown family"

genus[missing_genus] <- paste(
  "Unclassified", family[missing_genus]
)

genus_counts <- rowsum(
  as.matrix(asv_counts),
  group = genus
)

genus_rel <- sweep(
  genus_counts, 2,
  colSums(genus_counts), "/"
) * 100

top_genera <- head(
  names(sort(rowMeans(genus_rel), decreasing = TRUE)),
  15
)

genus_data <- as.data.frame(
  as.table(genus_rel),
  stringsAsFactors = FALSE
)

colnames(genus_data) <- c("Genus", "Sample", "Abundance")

genus_data$Group <- factor(
  metadata[genus_data$Sample, "group"],
  levels = c("NC", "CON", "BU")
)

genus_data$Genus <- ifelse(
  genus_data$Genus %in% top_genera,
  genus_data$Genus,
  "Other"
)

p_genus <- ggplot(
  genus_data,
  aes(Sample, Abundance, fill = Genus)
) +
  geom_col() +
  facet_grid(~Group, scales = "free_x", space = "free_x") +
  scale_fill_manual(
    values = hcl.colors(
      length(unique(genus_data$Genus)),
      palette = "Dynamic"
    )
  ) +
  labs(
    title = "Gut microbiome composition at genus level",
    x = "Sample",
    y = "Relative abundance (%)"
  ) +
  theme_classic() +
  theme(
    axis.text.x = element_text(angle = 90, hjust = 1)
  )
p_genus <- p_genus +
  theme(
    legend.title = element_text(size = 11, face = "bold"),
    legend.text = element_text(size = 9),
    legend.key.height = grid::unit(0.38, "cm"),
    legend.position = "right",
    plot.margin = margin(15, 15, 15, 15)
  )
print(p_genus)

ggsave(
  file.path(project_dir, "Figures/Figure_06_Genus_Composition.png"),
  plot = p_genus,
  width = 14,
  height = 7,
  dpi = 600
)

ggsave(
  file.path(project_dir, "Figures/Figure_06_Genus_Composition.pdf"),
  plot = p_genus,
  width = 14,
  height = 7
)

top25 <- head(
  names(sort(rowMeans(genus_rel), decreasing = TRUE)),
  25
)

heatmap_matrix <- genus_rel[top25, , drop = FALSE]

annotation_col <- data.frame(
  Group = factor(
    metadata[colnames(heatmap_matrix), "group"],
    levels = c("NC", "CON", "BU")
  )
)

rownames(annotation_col) <- colnames(heatmap_matrix)

sample_order <- order(annotation_col$Group)

heatmap_matrix <- heatmap_matrix[, sample_order]

annotation_col <- annotation_col[
  colnames(heatmap_matrix), , drop = FALSE
]

p_heatmap <- pheatmap::pheatmap(
  log10(heatmap_matrix + 0.01),
  scale = "row",
  cluster_rows = TRUE,
  cluster_cols = FALSE,
  annotation_col = annotation_col,
  annotation_colors = list(
    Group = c(
      NC = "#22966B",
      CON = "#D9534F",
      BU = "#4477AA"
    )
  ),
  gaps_col = c(8, 16),
  color = colorRampPalette(
    c("#2166AC", "white", "#B2182B")
  )(100),
  fontsize_row = 9,
  fontsize_col = 8,
  border_color = NA,
  main = "Genus-level microbial abundance heatmap"
)

ggsave(
  file.path(project_dir, "Figures/Figure_07_Genus_Heatmap.png"),
  plot = p_heatmap$gtable,
  width = 12,
  height = 9,
  dpi = 600
)

ggsave(
  file.path(project_dir, "Figures/Figure_07_Genus_Heatmap.pdf"),
  plot = p_heatmap$gtable,
  width = 12,
  height = 9
)
da_genus <- read.delim(
  file.path(
    project_dir,
    "Results/Differential_Abundance/Combined_Results",
    "Genus_All_Results.tsv"
  ),
  check.names = FALSE
)

dim(da_genus)

colnames(da_genus)

table(da_genus$contrast)

head(da_genus)

volcano_data <- da_genus %>%
  filter(
    is.finite(lfc),
    is.finite(q_across_contrasts)
  ) %>%
  mutate(
    Significance = case_when(
      robust_across_contrasts == "True" & lfc > 0 ~ "Increased",
      robust_across_contrasts == "True" & lfc < 0 ~ "Decreased",
      q < 0.05 ~ "Not robustness-verified",
      TRUE ~ "Not significant"
    ),
    neglog10q = -log10(
      pmax(q_across_contrasts, 1e-300)
    ),
    contrast = factor(
      contrast,
      levels = c("CON_vs_NC", "BU_vs_CON", "BU_vs_NC"),
      labels = c("CON vs NC", "BU vs CON", "BU vs NC")
    )
  )

p_volcano <- ggplot(
  volcano_data,
  aes(lfc, neglog10q, color = Significance)
) +
  geom_point(size = 2.5, alpha = 0.8) +
  geom_hline(
    yintercept = -log10(0.05),
    linetype = "dashed"
  ) +
  geom_vline(
    xintercept = 0,
    linetype = "dashed"
  ) +
  facet_wrap(~contrast, nrow = 1) +
  scale_color_manual(
    values = c(
      "Increased" = "#D73027",
      "Decreased" = "#2166AC",
      "Not robustness-verified" = "#E6AB02",
      "Not significant" = "grey70"
    )
  ) +
  labs(
    title = "ANCOM-BC2 differential abundance analysis",
    x = "Log fold change",
    y = "-log10 (FDR across contrasts)",
    color = NULL
  ) +
  theme_classic() +
  theme(
    legend.position = "bottom",
    strip.text = element_text(face = "bold"),
    plot.margin = margin(15, 15, 15, 15)
  )
p_volcano <- p_volcano +
  scale_color_manual(
    values = c(
      "Increased" = "#D73027",
      "Decreased" = "#2166AC",
      "Not robustness-verified" = "#E6AB02",
      "Not significant" = "grey70"
    ),
    labels = c(
      "Increased" = "Robust increase",
      "Decreased" = "Robust decrease",
      "Not robustness-verified" = "Other significant candidates",
      "Not significant" = "Not significant"
    )
  ) +
  theme(
    legend.text = element_text(size = 9),
    panel.spacing = grid::unit(0.8, "cm")
  )
print(p_volcano)

ggsave(
  file.path(project_dir, "Figures/Figure_08_Volcano_Plots.png"),
  plot = p_volcano,
  width = 13,
  height = 6,
  dpi = 600
)

ggsave(
  file.path(project_dir, "Figures/Figure_08_Volcano_Plots.pdf"),
  plot = p_volcano,
  width = 13,
  height = 6
)
# Robust differential abundance effect sizes

forest_data <- da_genus %>%
  filter(
    robust_across_contrasts == "True",
    is.finite(lfc),
    is.finite(se)
  ) %>%
  mutate(
    Lower_CI = lfc - 1.96 * se,
    Upper_CI = lfc + 1.96 * se,
    Direction = ifelse(lfc > 0, "Increased", "Decreased"),
    Taxon = vapply(
      strsplit(as.character(taxonomy), ";"),
      function(x) {
        x <- trimws(x)
        x <- sub("^[a-zA-Z]__", "", x)
        x <- x[nzchar(x)]
        if (length(x) == 0) return("Unclassified")
        tail(x, 1)
      },
      character(1)
    ),
    contrast = factor(
      contrast,
      levels = c("CON_vs_NC", "BU_vs_CON", "BU_vs_NC"),
      labels = c("CON vs NC", "BU vs CON", "BU vs NC")
    )
  )

p_forest <- ggplot(
  forest_data,
  aes(lfc, reorder(Taxon, lfc), color = Direction)
) +
  geom_vline(
    xintercept = 0,
    linetype = "dashed"
  ) +
  geom_segment(
    aes(
      x = Lower_CI,
      xend = Upper_CI,
      yend = reorder(Taxon, lfc)
    ),
    linewidth = 0.8
  ) +
  geom_point(size = 3.5) +
  facet_wrap(
    ~contrast,
    scales = "free_y",
    ncol = 1
  ) +
  scale_color_manual(
    values = c(
      "Increased" = "#D73027",
      "Decreased" = "#2166AC"
    )
  ) +
  labs(
    title = "Robust differentially abundant microbial taxa",
    x = "Log fold change (95% confidence interval)",
    y = NULL,
    color = NULL,
    caption = "No robustness-verified taxa in BU vs CON"
  ) +
  theme_classic() +
  theme(
    legend.position = "bottom",
    strip.text = element_text(face = "bold"),
    plot.margin = margin(15, 15, 15, 15)
  )

print(p_forest)

cat(
  paste(
    forest_data$contrast,
    forest_data$Taxon,
    forest_data$taxonomy,
    sep = " | "
  ),
  sep = "\n"
)



# ============================================================
# LESSON 10: FINAL ANALYSIS AND EXPORT
# ============================================================

# 1. Correct taxonomic labels for the forest plot

get_taxon_name <- function(taxonomy) {
  parts <- trimws(strsplit(taxonomy, ";", fixed = TRUE)[[1]])
  ranks <- sub("^([a-zA-Z])__.*$", "\\1", parts)
  names <- trimws(sub("^[a-zA-Z]__", "", parts))

  valid <- !grepl("^[[:space:]_-]*$", names) &
    !tolower(names) %in% c(
      "unclassified", "uncultured", "unknown", "unassigned"
    )

  if (!any(valid)) return("Unclassified")

  i <- tail(which(valid), 1)

  if (ranks[i] == "g") {
    return(names[i])
  }

  paste("Unclassified", names[i])
}

forest_data <- da_genus %>%
  filter(
    robust_across_contrasts == "True",
    is.finite(lfc),
    is.finite(se)
  ) %>%
  mutate(
    Taxon = vapply(
      as.character(taxonomy),
      get_taxon_name,
      character(1)
    ),
    Lower_CI = lfc - 1.96 * se,
    Upper_CI = lfc + 1.96 * se,
    Direction = ifelse(lfc > 0, "Increased", "Decreased"),
    contrast = factor(
      contrast,
      levels = c("CON_vs_NC", "BU_vs_CON", "BU_vs_NC"),
      labels = c("CON vs NC", "BU vs CON", "BU vs NC")
    )
  ) %>%
  group_by(contrast) %>%
  mutate(Taxon = make.unique(Taxon, sep = " #")) %>%
  ungroup()

p_forest <- ggplot(
  forest_data,
  aes(lfc, reorder(Taxon, lfc), color = Direction)
) +
  geom_vline(xintercept = 0, linetype = "dashed") +
  geom_segment(
    aes(
      x = Lower_CI,
      xend = Upper_CI,
      yend = reorder(Taxon, lfc)
    ),
    linewidth = 0.9
  ) +
  geom_point(size = 3.5) +
  facet_wrap(~contrast, scales = "free_y", ncol = 1) +
  scale_color_manual(
    values = c(
      Increased = "#D73027",
      Decreased = "#2166AC"
    )
  ) +
  labs(
    title = "Robust differentially abundant microbial taxa",
    x = "Log fold change (95% Wald confidence interval)",
    y = NULL,
    color = NULL,
    caption = "No robustness-verified taxa in BU vs CON"
  ) +
  theme_classic(base_size = 12) +
  theme(
    legend.position = "bottom",
    strip.text = element_text(face = "bold"),
    plot.margin = margin(15, 15, 15, 15)
  )

print(p_forest)


# 2. Reconstruct beta diversity plots reproducibly



# 3. Reconstruct sequencing depth plot

depth_data <- data.frame(
  Sample = sample_names(ps),
  Reads = as.numeric(sample_sums(ps)),
  Group = factor(
    as.character(sample_data(ps)$group),
    levels = c("NC", "CON", "BU")
  )
)

p_depth <- ggplot(
  depth_data,
  aes(Sample, Reads, fill = Group)
) +
  geom_col() +
  geom_hline(yintercept = 13210, linetype = "dashed") +
  scale_fill_manual(values = group_colors) +
  labs(
    title = "Sequencing depth across biological samples",
    x = "Sample ID",
    y = "Sequence counts"
  ) +
  theme_classic() +
  theme(
    axis.text.x = element_text(angle = 90, hjust = 1),
    legend.position = "top"
  )

p_alpha_final <- p_alpha_final +
  scale_y_continuous(
    expand = expansion(mult = c(0.05, 0.25))
  )


# 4. Save all nine figures in PNG and PDF formats

fig_dir <- file.path(project_dir, "Figures")

dir.create(fig_dir, showWarnings = FALSE, recursive = TRUE)

plots <- list(
  Figure_01_Sequencing_Depth = p_depth,
  Figure_02_Alpha_Diversity = p_alpha_final,
  Figure_03_Bray_Curtis_PCoA = p_bray_final,
  Figure_04_Combined_PCoA = p_beta,
  Figure_05_Phylum_Composition = p_phylum,
  Figure_06_Genus_Composition = p_genus,
  Figure_07_Genus_Heatmap = p_heatmap$gtable,
  Figure_08_Volcano_Plots = p_volcano,
  Figure_09_Effect_Size = p_forest
)

widths <- c(10, 8, 8, 10, 12, 14, 12, 13, 12)
heights <- c(5, 7, 6, 8, 6, 7, 9, 6, 7)

for (i in seq_along(plots)) {

  ggsave(
    file.path(fig_dir, paste0(names(plots)[i], ".png")),
    plot = plots[[i]],
    width = widths[i],
    height = heights[i],
    dpi = 600
  )

  ggsave(
    file.path(fig_dir, paste0(names(plots)[i], ".pdf")),
    plot = plots[[i]],
    width = widths[i],
    height = heights[i]
  )

  cat("Saved:", names(plots)[i], "\n")
}


# 5. Export statistical results and session information

out_dir <- file.path(project_dir, "Results/R_Analysis")

dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

write.table(
  beta_stats,
  file.path(out_dir, "Beta_Diversity_Statistics.tsv"),
  sep = "\t", row.names = FALSE, quote = FALSE
)

write.table(
  alpha_stats,
  file.path(out_dir, "Alpha_Diversity_Statistics.tsv"),
  sep = "\t", row.names = FALSE, quote = FALSE
)

write.table(
  forest_data,
  file.path(out_dir, "Robust_Genus_Effect_Sizes.tsv"),
  sep = "\t", row.names = FALSE, quote = FALSE
)

write.table(
  phylum_rel,
  file.path(out_dir, "Phylum_Relative_Abundance.tsv"),
  sep = "\t", quote = FALSE, col.names = NA
)

write.table(
  genus_rel,
  file.path(out_dir, "Genus_Relative_Abundance.tsv"),
  sep = "\t", quote = FALSE, col.names = NA
)

writeLines(
  capture.output(sessionInfo()),
  file.path(out_dir, "R_Session_Info.txt")
)


# 6. Verify all exported figures

expected_files <- file.path(
  fig_dir,
  c(
    paste0(names(plots), ".png"),
    paste0(names(plots), ".pdf")
  )
)

verification <- data.frame(
  File = basename(expected_files),
  Exists = file.exists(expected_files),
  Size_KB = round(file.info(expected_files)$size / 1024, 1)
)

print(verification)

write.table(
  verification,
  file.path(out_dir, "Figure_Verification.tsv"),
  sep = "\t", row.names = FALSE, quote = FALSE
)

cat(
  "\nVerified figure files:",
  sum(verification$Exists),
  "of",
  nrow(verification),
  "\n"
)


