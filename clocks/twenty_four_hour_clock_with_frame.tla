---- MODULE twenty_four_hour_clock_with_frame ----

EXTENDS twenty_four_hour_clock

VARIABLE graphed_hour

\* Equivalence can't tell this from hour \div 2 + 1, a hand that turns once a day.
GraphedHour == IF hour % 12 = 0 THEN 12 ELSE hour % 12

FramedSpec ==
    /\ Init /\ graphed_hour = GraphedHour
    /\ [][Next /\ graphed_hour' = GraphedHour']_<<hour, graphed_hour>>

====
