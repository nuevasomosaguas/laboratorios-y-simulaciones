falla(inicio)

sol_ps  <- "sum(N_celda[ok] * p_celda[ok]) / sum(N_celda[ok])"
sol_nlp <- "-sum(dbinom(y, size = n, prob = p, log = TRUE)) + 0.5 * sum(pen * par^2)"

# Errores en postestratificar()
falla(cambia(sol_ps, "mean(p_celda[ok])"))
falla(cambia(sol_ps, "sum(N_celda * p_celda) / sum(N_celda)"))
falla(cambia(sol_ps, "sum(N_celda[ok] * p_celda[ok]) / sum(N_celda)"))
falla(cambia(sol_ps, "sum(N_celda[ok] * p_celda[ok])"))
falla(cambia(sol_ps, "sum(p_celda[ok] / N_celda[ok]) / sum(1 / N_celda[ok])"))

# Errores en neg_log_post_mrp()
falla(cambia(sol_nlp, "sum(dbinom(y, size = n, prob = p, log = TRUE)) + 0.5 * sum(pen * par^2)"))
falla(cambia(sol_nlp, "-sum(dbinom(y, size = n, prob = p, log = TRUE)) - 0.5 * sum(pen * par^2)"))
falla(cambia(sol_nlp, "-sum(dbinom(y, size = n, prob = p, log = TRUE))"))
falla(cambia(sol_nlp, "-sum(dbinom(y, size = n, prob = p, log = TRUE)) + sum(pen * par^2)"))
falla(cambia(sol_nlp, "-sum(dbinom(y, size = n, prob = p, log = TRUE)) + 0.5 * sum(par^2)"))
falla(cambia(sol_nlp, "-sum(dbinom(y, size = n, prob = p, log = TRUE)) + 0.5 * sum(pen * abs(par))"))
falla(cambia(sol_nlp, "-sum(dbinom(y, size = n, prob = p)) + 0.5 * sum(pen * par^2)"))

# Variantes válidas equivalentes y exploraciones de la tarea 4
pasa(cambia(sol_ps, "weighted.mean(p_celda[ok], N_celda[ok])"))
pasa(cambia(sol_nlp, "-sum(y * log(p) + (n - y) * log(1 - p)) + 0.5 * sum(pen * par^2)"))
pasa(cambia("n_sesg <- 2000L", "n_sesg <- 10000L"))
pasa(cambia("sesgo_no_obs <- 0.0", "sesgo_no_obs <- -0.6"))
