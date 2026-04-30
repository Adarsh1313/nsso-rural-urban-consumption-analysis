# R package dependencies for the consumption analysis
# Run once: Rscript packages.R
packages <- c(
  "dplyr",      # data manipulation
  "readr",      # CSV reading
  "readxl",     # Excel reading (if needed)
  "tidyr",      # reshaping
  "ggplot2",    # boxplots and visual checks
  "BSDA",       # z.test() for the rural-vs-urban hypothesis test
  "glue"        # string interpolation in result messages
)
for (pkg in packages) {
  if (!require(pkg, character.only = TRUE)) {
    install.packages(pkg, dependencies = TRUE)
  }
}
