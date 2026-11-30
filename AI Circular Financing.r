library(tidyverse)
library(igraph)
library(visNetwork)
library(htmlwidgets)

edges_raw <- read.csv("/Users/ananyajoshi/Downloads/AI_Network_Edges.csv")
nodes_raw <- read.csv("/Users/ananyajoshi/Downloads/AI_Network_Nodes.csv")

#Creation of edges and nodes data frames
edges <- data.frame(
  from = as.character(edges_raw$from),
  to = as.character(edges_raw$to),
  arrows = "to",
  amount = edges_raw$amount_usd,
  role = edges_raw$role,
  year = as.character(edges_raw$year),
  deal = edges_raw$grouped_deal
)

nodes <- data.frame(
  id = as.character(nodes_raw$id),
  label = nodes_raw$label,
  market_cap = as.numeric(nodes_raw$market_cap_amt),
  group = as.character(nodes_raw$group)
)

#Coloring of Deals
deal_colors <- c(
  "Commercial Agreements and Deals" = "#A85EDE",
  "Equity, Debt and Hybrid Instruments" = "#695EDE",
  "Risk Backing and Real Estate" = "#E2755A",
  "Acquisitions and Team Buyouts" = "#341DD7"
)

#color for the arrows
edges$deal_colors <- deal_colors[edges$deal]
edges$color.color <- deal_colors[edges$deal]
edges$color.highlight <- edges$deal_colors
edges$color.hover <- edges$deal_colors

#colors for the circle
nodes$color.background <- "#efedef"
nodes$color.border <- "#202020"

#Sizing the circle
max_cap <- max(nodes$market_cap, na.rm = TRUE)

nodes$size <- pmax(
  20,
  90 * sqrt(nodes$market_cap/ max_cap)
)

#Mapping
map <- visNetwork(nodes, edges) |>
  visNodes(
    shape = "dot",
    borderWidth = 0.5,
    font = list(colour = "#FAFAFA", size = 20, face = "Times New Roman")
  ) |>
  visEdges(width = 1.6, arrows = "to") |>
  visInteraction(zoomView = TRUE) |>
  visOptions(
    highlightNearest = list(
      enabled = TRUE,
      degree = 1
    )
  ) |>
  visEvents(
    type = "once",
    stabilized = "function() {
      this.focus('Nvidia', {
        scale: 1.2,
        locked: false,
        animation: false
      });
    }"
  ) |>
  visPhysics(
    enabled = TRUE,
    solver = "repulsion",
    list(gravitationalCenter = 4.0,
    avoidOverlap = 3)
  )

visSave(
  map,
  file = "map.html",
  selfcontained = TRUE,
  background = "#FFFFFF"
)

map
