FROM rstudio/r-base:4.2.3
WORKDIR /usr/src/app
COPY . /usr/src/app
RUN R -e "install.packages(c('targets','yaml','data.table','dplyr','arrow','readr','assertr','logger','rmarkdown'))"
CMD ["Rscript","run_monthly.R"]
