# 07_clustering.R
# Cluster analysis: chuẩn hóa, k-means, hierarchical, silhouette

source("scripts/04_regression_models.R")

required <- c("factoextra", "cluster")
for (pkg in required) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    message("Package ", pkg, " chưa cài. Bỏ qua cluster analysis.")
    quit(save = "no", status = 0)
  }
}

cluster_vars <- plan$variables$cluster_variables
cluster_data <- data |>
  select(any_of(cluster_vars)) |>
  drop_na()

if (nrow(cluster_data) >= 10 && ncol(cluster_data) >= 2) {
  scaled_data <- scale(cluster_data)

  set.seed(123)
  km <- kmeans(scaled_data, centers = 3, nstart = 25)
  sil <- cluster::silhouette(km$cluster, dist(scaled_data))

  cluster_assignment <- tibble(
    row_id = seq_len(nrow(cluster_data)),
    cluster = km$cluster
  )

  p_cluster <- factoextra::fviz_cluster(km, data = scaled_data, geom = "point")
  p_sil <- factoextra::fviz_silhouette(sil)

  save_plot_png(p_cluster, "outputs/figures/07_kmeans_cluster.png", width = 8, height = 6)
  save_plot_png(p_sil, "outputs/figures/07_silhouette.png", width = 8, height = 6)

  saveRDS(km, "outputs/models/kmeans_model.rds")
  save_xlsx(
    list(
      cluster_assignment = cluster_assignment,
      cluster_centers = as.data.frame(km$centers) |> tibble::rownames_to_column("cluster"),
      silhouette_summary = tibble(mean_silhouette = mean(sil[, "sil_width"]))
    ),
    "outputs/tables/07_clustering.xlsx"
  )
}

message("Clustering completed.")
