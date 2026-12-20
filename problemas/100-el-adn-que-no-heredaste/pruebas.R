falla(inicio)

sol_tr   <- "rbinom(length(g), 1, g / 2)"
sol_gnt  <- "gm + gp - g"
sol_trio <- 'unname(b[["g"]] - b[["g_nt"]])'
sol_hnos <- "lm(dy ~ dg - 1)"

# Errores en transmitir()
falla(cambia(sol_tr, "g / 2"))
falla(cambia(sol_tr, "rbinom(length(g), 2, g / 2)"))
falla(cambia(sol_tr, "rbinom(length(g), 1, 0.5)"))
falla(cambia(sol_tr, "rbinom(length(g), 1, 1 - g / 2)"))
falla(cambia(sol_tr, "rep(0, length(g))"))

# Errores en estimar_trio()
falla(cambia(sol_gnt, "gm + gp"))
falla(cambia(sol_gnt, "g - gm - gp"))
falla(cambia(sol_gnt, "(gm + gp) / 2"))
falla(cambia("lm(y ~ g + g_nt + pc1)", "lm(y ~ g + g_nt)"))
falla(cambia(sol_trio, 'unname(b[["g"]])'))
falla(cambia(sol_trio, 'unname(b[["g"]] + b[["g_nt"]])'))

# Errores en estimar_hermanos()
falla(cambia(sol_hnos, "lm(y1 ~ g1)"))
falla(cambia(sol_hnos, "lm(dy ~ g1 - 1)"))
falla(cambia("dg <- g1 - g2", "dg <- g2 - g1"))
falla(cambia('unname(s["dg", "Std. Error"])', 'unname(s["dg", "Std. Error"])^2'))

# Variantes válidas equivalentes y exploraciones de la tarea 4
pasa(cambia(sol_tr, "as.integer(runif(length(g)) < g / 2)"))
pasa(cambia(sol_hnos, "lm(dy ~ dg)"))
pasa(cambia("dy <- y1 - y2\n  dg <- g1 - g2", "dy <- y2 - y1\n  dg <- g2 - g1"))
pasa(cambia("theta_hno <- 0", "theta_hno <- 0.15"))
pasa(cambia("theta_hno <- 0", "theta_hno <- -0.15"))
