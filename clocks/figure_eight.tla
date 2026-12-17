---- MODULE figure_eight ----

EXTENDS Naturals

CONSTANT ThreeOrNine

VARIABLE hour

Init == hour \in (1..12 \ { 3, 9 }) \cup { ThreeOrNine }

Next ==
    CASE hour = ThreeOrNine -> hour' \in { 4, 10 }
      [] hour \in { 2, 8 } -> hour' = ThreeOrNine
      [] OTHER -> hour' = (hour % 12) + 1

Spec == Init /\ [][Next]_hour

SpuriousTrace == <<1, 2, ThreeOrNine, 10>>

====
