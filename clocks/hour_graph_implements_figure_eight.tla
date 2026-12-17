---- MODULE hour_graph_implements_figure_eight ----

EXTENDS hour_graph_with_frame

FigureEight == INSTANCE figure_eight WITH hour <- obs_hour

ImplementsFigureEight == FigureEight!Spec

====
