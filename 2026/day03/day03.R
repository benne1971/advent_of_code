# Datei zeilenweise einlesen
zeilen <-
  
  readLines(
    con = "2026/day03/input.txt",
    warn = FALSE
  )

# Daten in Matrix umwandeln
M <- do.call(rbind, strsplit(zeilen, ""))
n <- nrow(M)
m <- ncol(M)

# Quadrate suchen, von oben links nach unten rechts
H <- M == "#"                             # TRUE, wo ein "#" steht
max_k <- min(n, m) - 1                    # größter möglicher Eckenabstand
anzahl <- integer(max(max_k, 0))          # Zähler je Größe

# Zeilen durchlaufen
for (i in seq_len(n - 1)) {

  # Spalten durchlaufen
  for (j in seq_len(m - 1)) {

    # aktuelle Position enthält kein "#"-Zeichen,
    # also weiter zum nächsten Element
    if (!H[i, j]) next

    # Alle möglichen Kantenlängen
    # ab der aktuellen Position
    k <- seq_len(min(n - i, m - j))
    treffer <-
      k[
        H[i, j + k] &            # Ecke oben rechts
        H[i + k, j] &            # Ecke unten links
        H[cbind(i + k, j + k)]   # Ecke unten rechts
      ]

    anzahl[treffer] <- anzahl[treffer] + 1L
  }
}

# Ausgabe
cat("Matrix:", n, "x", m, "\n")
cat("Quadrate insgesamt:", sum(anzahl), "\n\n")

ergebnis <- data.frame(
  abstand      = seq_along(anzahl),        # 1 = Ecken direkt nebeneinander
  seitenlaenge = seq_along(anzahl) + 1,   # in Zeichen
  anzahl       = anzahl
)
print(ergebnis[ergebnis$anzahl > 0, ], row.names = FALSE)
