
required_pkgs <- c(
  "tidyverse",   
  "tidycensus",
  "fredr",
  "lubridate",
  "janitor"
)

installed <- rownames(installed.packages())
to_install <- setdiff(required_pkgs, installed)

if (length(to_install) > 0) {
  install.packages(to_install)
}

invisible(lapply(required_pkgs, library, character.only = TRUE))

options(tigris_use_cache = TRUE)

tidycensus::census_api_key(Sys.getenv("c8dfd3ed170f3bd9dccdd370c9139946518de572"), install = FALSE)
fredr::fredr_set_key(Sys.getenv("c63fb9df06c786cc1ed9670571ff096c"))

