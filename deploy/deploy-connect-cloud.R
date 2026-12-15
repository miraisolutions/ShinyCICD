# deploy/deploy-shinyapps.R
# usethis::use_build_ignore("deploy")
if (!interactive()) {
  rsconnect::setAccountInfo(
    Sys.getenv("SHINYAPPS_ACCOUNT"),
    Sys.getenv("SHINYAPPS_TOKEN"),
    Sys.getenv("SHINYAPPS_SECRET")
  )
}
# Add here any additional files/directories the app needs
app_files <- c(
  "app.R",
  "DESCRIPTION",
  "NAMESPACE",
  "R/",
  "inst/"
)
rsconnect::deployApp(
  appName = "ShinyCICD",
  appFiles = app_files,
  forceUpdate = TRUE,
  # bypass renv.lock and let rsconnect lock runtime dependencies only
  # (at the versions currently installed, restored from the lockfile)
  dependencyResolution = "library"
)
