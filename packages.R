project:
  title: "Medical R Analysis Template"
  language: "vi"
  data_file: "data/raw/sample_clinical_data.csv"

variables:
  id: "id"
  group: "group"
  primary_outcome: "vas_8w"
  baseline_outcome: "vas_baseline"
  repeated_outcomes: ["vas_baseline", "vas_4w", "vas_8w"]
  binary_outcome: "response"
  survival_time: "followup_days"
  survival_event: "event"
  covariates: ["age", "sex", "bmi", "biomarker_crp", "biomarker_alt"]
  cluster_variables: ["age", "bmi", "vas_baseline", "lanss", "biomarker_crp", "biomarker_alt"]

analysis_rules:
  alpha: 0.05
  normality_test: "shapiro"
  numeric_summary_normal: "mean_sd"
  numeric_summary_nonnormal: "median_iqr"
  categorical_summary: "n_percent"
  group_comparison:
    numeric_normal: "t_test"
    numeric_nonnormal: "wilcox"
    categorical: "chisq_or_fisher"
  paired_comparison:
    numeric_normal: "paired_t_test"
    numeric_nonnormal: "wilcox_signed_rank"
  regression:
    continuous: "linear"
    binary: "logistic"
    survival: "cox"
    repeated: "linear_mixed_model"
  reporting:
    include_confidence_interval: true
    ci_level: 0.95
    export_excel: true
    export_html_report: true
    export_dashboard: true
