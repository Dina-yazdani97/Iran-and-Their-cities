library(sf)
library(ggplot2)
library(RColorBrewer)
library(extrafont)

cities_path <- "F:\\30DayMapChallenge\\Iran-Shpfile\\gadm41_IRN_2.shp"
provinces_path <- "F:\\30DayMapChallenge\\Iran-Shpfile\\gadm41_IRN_1.shp"

cities <- st_read(cities_path)
provinces <- st_read(provinces_path)


cities <- cities[!is.na(cities$NAME_2) & cities$NAME_2 != "01", ]

cities_proj <- st_transform(cities, crs = 3857)
provinces_proj <- st_transform(provinces, crs = 3857)


num_cities <- nrow(cities_proj)
colors <- colorRampPalette(brewer.pal(12, "Set3"))(num_cities)
map <- ggplot() +
  geom_sf(data = cities_proj, aes(fill = NAME_2), color = "white", size = 1.5) +
  geom_sf(data = provinces_proj, fill = NA, color = "#8B0A50", size = 2.5) +
  
  geom_sf_label(
    data = provinces_proj,
    aes(label = NAME_1),
    size = 8,
    color = "red3",
    fill = "white", 
    label.size = 0.5,
    family = "Times New Roman",
    fontface = "bold"
  ) +
  
  scale_fill_manual(values = colors) +
  theme_void() +
  theme(
    plot.background = element_rect(fill = "black", color = NA),
    panel.background = element_rect(fill = "black", color = NA),
    legend.position = "none",
    plot.title = element_text(
      hjust = 0.45, vjust = -5, color = "white",
      size = 45, face = "bold", family = "Times New Roman")
  ) +
  labs(title = "Iran Map with Provinces and Cities")

ggsave("Iran.png", map, width = 60, height = 55, units = "cm",
       bg = "black", device = "png")

 