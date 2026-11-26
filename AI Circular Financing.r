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
  deal = edges_raw$deal
)


nodes <- data.frame(
  id = as.character(nodes_raw$id),
  label = nodes_raw$label,
  market_cap = nodes_raw$market_cap_amt,
  group = as.character(nodes_raw$group)
)

print(unique(edges$role))
role_color <- c(
  "Manufacturing" = "#7851A9",
  "Frontier Lab" = "black"
)

map <- visNetwork(nodes, edges) |>
  visNodes(
    shape = "dot",
    borderWidth = 1,
    font = list(colour = "#FAFAFA", size = 20, face = "Times New Roman")
  ) |>
  visEdges(width = 1.6, arrows = "to") |>
  visInteraction(zoomView = TRUE)

map