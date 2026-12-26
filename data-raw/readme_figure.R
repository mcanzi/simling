devtools::load_all(".", quiet = TRUE)
library(ggplot2)

night <- c(floor = "#0b110e", mist = "#e3e8e1", muted = "#8e9e96", vine = "#24332c",
           pandan = "#72c699", hornbill = "#f2d45c")

p <- ggplot(pupil_noise, aes(time, pupil, colour = condition)) +
  geom_line(aes(group = trial_id), alpha = 0.08) +
  stat_summary(fun = mean, geom = "line", linewidth = 1.2) +
  scale_colour_manual(values = c(quiet = night[["pandan"]], noise = night[["hornbill"]])) +
  labs(x = "Time from stimulus onset (ms)",
       y = "Pupil size (baseline-corrected)") +
  theme_minimal() +
  theme(text = element_text(colour = night[["mist"]]),
        axis.text = element_text(colour = night[["muted"]]),
        panel.grid = element_line(colour = night[["vine"]]),
        plot.background = element_rect(fill = night[["floor"]], colour = NA))

ggsave("man/figures/README-pupil.png", p, width = 7, height = 4, dpi = 150)
