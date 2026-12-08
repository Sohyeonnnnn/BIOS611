#!/bin/bash

docker build -t final_project . 

docker run -it -p 8787:8787 -v "${PWD}:/home/rstudio/workd/BIOS611/project" -e PASSWORD=abcd rocker/verse final_project . 