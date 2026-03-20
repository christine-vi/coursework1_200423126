#' ---
#' title: Time Series Coursework
#' author: Christine Viloria
#' ---

# 1. R Scratchpad ------------------------------------------------------------
library(prophet)
library(dplyr)
library(zoo)


?co2
?AirPassengers
plot(decompose(AirPassengers))
data("AirPassengers")
data.frame(
    ds = as.Date(as.yearmon(time(AirPassengers))),
    y = as.numeric(AirPassengers)
)
APdataframe <- data.frame(
    ds = as.Date(as.yearmon(time(AirPassengers))),
    y = as.numeric(AirPassengers)
)

m =prophet(APdataframe)
?prophet
f = make_future_dataframe(m, 120,freq = "month", include_history = TRUE)
?make_future_dataframe
p = predict(m, f)
plot(m, p)
prophet_plot_components(m,p)
dyplot.prophet(m, p)

f = make_future_dataframe(m, 600,freq = "month", include_history = TRUE)
p = predict(m, f)
plot(m, p)
!(images/1980onwards.png)
![](images/QMlogo.png)


# 2. Use Sectioning ----------------------------------------------------------
#   Comment lines start with #, they are not read by R
#   If you end comment lines with space and four minus signs -
#   they will be interpreted as section headings.
#   You can add more - to visually separate sections.
#   CTRL+SHIFT+R / ⌘+SHIFT+R creates a new section and adds the hyphens.
#
#   These sections are accessible in
#     - the drop-down list on the bottom left of the scripting area,
#       ALT+SHIFT+J / ⌘+SHIFT+J brings it up
#   and
#     - the outline section on the top-right corner of the scripting area
#       CTRL+SHIFT+O / ⌘+SHIFT+O brings it up

## 2.1 Subsection -----------------------------------
#   You can also have subsections
#   RStudio does not treat them differently from sections
#   but if you add a extra #, number or spaces they will look
#   different in the outline section.
#   This makes it easier to navigate your R file
#   I use less hyphens for subsections to help visually

### 2.1.1 Subsection -------------------
#   And sub-subsections,...

# 3. Folding sections -----------------------------------------------------
#   You can fold sections by clicking on the little grey down-arrow on the left
#   of the section heading. Or hitting ALT+L/⌘+ALT+L
#   This is useful to hide sections you are not working on
#   SHIFT+ALT+L / ⌘+SHIFT+⌥+L unfolds the section
#   ALT+O / ⌘+⌥+O folds all sections
#   SHIFT+ALT+O / ⌘+SHIFT+⌥+O unfolds all sections



