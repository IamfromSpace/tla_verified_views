---- MODULE twelve_hour_clock_implements_figure_eight ----

EXTENDS twelve_hour_clock_with_frame

FigureEight == INSTANCE figure_eight WITH hour <- obs_hour

ImplementsFigureEight == FigureEight!Spec

====
