falla(inicio)

sol_se  <- "100 * (exp(beta) - 1)"
sol_glm <- "glm(form, data = datos, family = poisson(), offset = log(e_mod))"
sol_did <- 'unname((i_temp["8"] - i_temp["6"]) - (i_tard["8"] - i_tard["6"]))'

# Errores en semi_elasticidad()
falla(cambia(sol_se, "100 * beta"))
falla(cambia(sol_se, "exp(beta) - 1"))
falla(cambia(sol_se, "100 * exp(beta)"))
falla(cambia(sol_se, "100 * (1 - exp(beta))"))

# Errores en ajustar_poisson()
falla(cambia(sol_glm, "glm(form, data = datos, family = poisson())"))
falla(cambia(sol_glm, "glm(form, data = datos, family = poisson(), offset = e_mod)"))
falla(cambia(sol_glm, "glm(form, data = datos, family = gaussian(), offset = log(e_mod))"))
falla(cambia(sol_glm, "lm(form, data = datos)"))

# Errores en brecha_calendario()
falla(cambia(sol_did, 'unname((i_tard["8"] - i_tard["6"]) - (i_temp["8"] - i_temp["6"]))'))
falla(cambia(sol_did, 'unname(i_temp["8"] - i_tard["8"])'))
falla(cambia('unname(i_temp["8"] - i_temp["6"])', 'unname(i_temp["6"] - i_temp["8"])'))
falla(cambia('unname(i_tard["8"] - i_tard["6"])', 'unname(i_tard["8"] - i_tard["7"])'))

# Variantes válidas equivalentes y exploraciones de la tarea 4
pasa(cambia(sol_se, "100 * expm1(beta)"))
pasa(cambia(sol_glm, "glm(update(form, . ~ . + offset(log(e_mod))), data = datos, family = poisson())"))
pasa(cambia("efecto_pantallas <- 0", "efecto_pantallas <- 0.30"))
pasa(cambia("efecto_pantallas <- 0", "efecto_pantallas <- -0.20"))
