falla(inicio)

sol_p <- "w <- (descargas + 1)^s\n  w / sum(w)"
sol_u <- "mean(apply(M, 1, function(x) mean(dist(x, method = \"manhattan\"))))"

# Errores en prob_escucha()
falla(cambia(sol_p, "w <- descargas^s; w / sum(w)"))
falla(cambia(sol_p, "(descargas + 1)^s"))
falla(cambia(sol_p, "w <- descargas + 1; w / sum(w)"))
falla(cambia(sol_p, "w <- descargas^s + 1; w / sum(w)"))
falla(cambia(sol_p, "w <- exp(s * descargas); w / sum(w)"))
falla(cambia(sol_p, "w <- s * (descargas + 1); w / sum(w)"))

# Errores en imprevisibilidad()
falla(cambia(sol_u, "mean(apply(M, 1, sd))"))
falla(cambia(sol_u, "mean(apply(M, 2, function(x) mean(dist(x, method = \"manhattan\"))))"))
falla(cambia(sol_u, "sum(apply(M, 1, function(x) mean(dist(x, method = \"manhattan\"))))"))
falla(cambia(sol_u, "mean(apply(M, 1, function(x) sum(abs(outer(x, x, \"-\"))) / ncol(M)^2))"))
falla(cambia(sol_u, "mean(apply(M, 1, function(x) diff(range(x))))"))
falla(cambia(sol_u, "mean(dist(M, method = \"manhattan\"))"))

# Variantes válidas equivalentes y exploraciones de la tarea 4
pasa(cambia(sol_p, "prop.table((descargas + 1)^s)"))
pasa(cambia(sol_u, "W <- ncol(M); mean(apply(M, 1, function(x) sum(abs(outer(x, x, \"-\"))) / (W * (W - 1))))"))
pasa(cambia(sol_u, "mean(apply(M, 1, function(x) mean(combn(x, 2, function(p) abs(p[1] - p[2])))))"))
pasa(cambia("s_fuerte <- 1.0", "s_fuerte <- 0.25"))
pasa(cambia("s_fuerte <- 1.0", "s_fuerte <- 1.4"))
