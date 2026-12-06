# Teil 1

# Eingabedaten einlesen und direkt in einen Character-Vektor zerlegen
# Das vorher eingefügte 'r' legt den Startpunkt für alle Wege fest
way_chars   <- c('r', strsplit(readLines("day02/input.txt"), "")[[1]])

# "Farb"-Vektor in eine Character-Vektor zerlegen
color_chars <- strsplit("roygbv", "")[[1]]

# Indizes der einzelnen Buchstaben aus dem "Weg" in den "Farben" ermitteln
indizes     <- match(way_chars, color_chars)

# Differenz der Indizes berechnen
# Die Differenz wird um 1 dekrementiert und der Modulo-Wert abschließend
# wieder um 1 inkrementiert, um die Differenzwerte zwischen 1 und 6 
# einzugrenzen.
steps <- (diff(indizes) - 1L) %% length(color_chars) + 1L

# Summe der Schritte berechnen
sum(steps)

# Teil 2
way_order <- strsplit("rvbgyo", "")[[1]]
way_chars <- way_chars[order(match(way_chars, way_order))]

# Indizes der einzelnen Buchstaben aus dem "Weg" in den "Farben" ermitteln
indizes     <- match(way_chars, color_chars)

# Differenz der Indizes berechnen
# Die Differenz wird um 1 dekrementiert und der Modulo-Wert abschließend
# wieder um 1 inkrementiert, um die Differenzwerte zwischen 1 und 6 
# einzugrenzen.
steps <- (diff(indizes) - 1L) %% length(color_chars) + 1L

# Summe der Schritte berechnen
sum(steps)
