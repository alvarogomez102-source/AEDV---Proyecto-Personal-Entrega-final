# 07_dashboards - codigo extraido de https://lalvarezmat.github.io/AEDV-libro/cuadros-de-mando-dashboards.html
# NO EDITAR: se regenera con extraer_referencias.R

#### [L07-001] Instalación y carga de librerías
if (!require(shiny)) install.packages('shiny')
library(shiny)         # modelo reactivo, apps web
if (!require(flexdashboard)) install.packages('flexdashboard')
library(flexdashboard) # estructura del cuadro de mando
if (!require(plotly)) install.packages('plotly')
library(plotly)        # gráficos interactivos
if (!require(ggplot2)) install.packages('ggplot2')
library(ggplot2)       # gramática de gráficos
if (!require(tidyverse)) install.packages('tidyverse')
library(tidyverse)     # manipulación y visualización de datos
theme_set(theme_bw()) # tema de los gráficos, igual en todo el libro

