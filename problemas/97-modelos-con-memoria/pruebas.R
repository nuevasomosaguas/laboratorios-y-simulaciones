falla(inicio)

sol_z <- "dbinom(s, size = n, prob = plogis(a_bar + sigma * z), log = TRUE) +\n    dnorm(z, mean = 0, sd = 1, log = TRUE)"
sol_h <- "sum(dbinom(s, size = n, prob = plogis(a_bar + sigma * z), log = TRUE)) +\n    dnorm(a_bar, mean = 0, sd = sd_prior, log = TRUE) +\n    dexp(sigma, rate = tasa_prior, log = TRUE) + u"

# Errores en log_post_z()
falla(cambia(sol_z, "dbinom(s, size = n, prob = plogis(a_bar + sigma * z), log = TRUE)"))
falla(cambia(sol_z, "dbinom(s, size = n, prob = plogis(a_bar + sigma * z)) + dnorm(z, 0, 1)"))
falla(cambia(sol_z, "dbinom(s, size = n, prob = plogis(a_bar + z), log = TRUE) + dnorm(z, 0, 1, log = TRUE)"))
falla(cambia(sol_z, "dbinom(s, size = n, prob = plogis(a_bar + sigma * z), log = TRUE) + dnorm(z, a_bar, sigma, log = TRUE)"))
falla(cambia(sol_z, "sum(dbinom(s, size = n, prob = plogis(a_bar + sigma * z), log = TRUE) + dnorm(z, 0, 1, log = TRUE))"))
falla(cambia(sol_z, "dbinom(s, size = n, prob = a_bar + sigma * z, log = TRUE) + dnorm(z, 0, 1, log = TRUE)"))

# Errores en log_post_hiper()
falla(cambia(sol_h, "sum(dbinom(s, size = n, prob = plogis(a_bar + sigma * z), log = TRUE)) + dnorm(a_bar, mean = 0, sd = sd_prior, log = TRUE) + dexp(sigma, rate = tasa_prior, log = TRUE)"))
falla(cambia(sol_h, "sum(dbinom(s, size = n, prob = plogis(a_bar + sigma * z), log = TRUE)) + dnorm(a_bar, mean = 0, sd = sd_prior, log = TRUE) + dexp(sigma, rate = tasa_prior, log = TRUE) - u"))
falla(cambia(sol_h, "sum(dbinom(s, size = n, prob = plogis(a_bar + sigma * z), log = TRUE)) + dnorm(a_bar, mean = 0, sd = sd_prior, log = TRUE) + u"))
falla(cambia(sol_h, "sum(dbinom(s, size = n, prob = plogis(a_bar + sigma * z), log = TRUE)) + dexp(sigma, rate = tasa_prior, log = TRUE) + u"))
falla(cambia(sol_h, "dbinom(s, size = n, prob = plogis(a_bar + sigma * z), log = TRUE) + dnorm(a_bar, mean = 0, sd = sd_prior, log = TRUE) + dexp(sigma, rate = tasa_prior, log = TRUE) + u"))
falla(cambia(sol_h, "dnorm(a_bar, mean = 0, sd = sd_prior, log = TRUE) + dexp(sigma, rate = tasa_prior, log = TRUE) + u"))
falla(cambia(sol_h, "sum(dbinom(s, size = n, prob = plogis(a_bar + u * z), log = TRUE)) + dnorm(a_bar, mean = 0, sd = sd_prior, log = TRUE) + dexp(sigma, rate = tasa_prior, log = TRUE) + u"))

# Variantes válidas equivalentes y exploraciones de la tarea 4
pasa(cambia(sol_z, "dbinom(s, n, 1 / (1 + exp(-(a_bar + sigma * z))), log = TRUE) - 0.5 * z^2"))
pasa(cambia(sol_h, "sum(dbinom(s, n, plogis(a_bar + sigma * z), log = TRUE)) - 0.5 * (a_bar / sd_prior)^2 - tasa_prior * sigma + u"))
pasa(cambia("sigma_real <- 0.8", "sigma_real <- 0.1"))
pasa(cambia("sigma_real <- 0.8", "sigma_real <- 2.0"))
