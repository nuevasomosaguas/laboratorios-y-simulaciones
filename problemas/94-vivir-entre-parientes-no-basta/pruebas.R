falla(inicio)

# Errores en parentesco()
falla(cambia("cov(g_actor, g_pareja) / var(g_actor)", "mean(g_actor == g_pareja)"))
falla(cambia("cov(g_actor, g_pareja) / var(g_actor)", "cor(g_actor, g_pareja)"))
falla(cambia("cov(g_actor, g_pareja) / var(g_actor)", "cov(g_actor, g_pareja)"))
falla(cambia("cov(g_actor, g_pareja) / var(g_actor)", "cov(g_actor, g_pareja) / var(g_pareja)"))
falla(cambia("cov(g_actor, g_pareja) / var(g_actor)", "mean(g_actor * g_pareja)"))
falla(cambia("cov(g_actor, g_pareja) / var(g_actor)", "0.5"))

# Errores en parentesco_efectivo()
falla(cambia("(r - r_comp) / (1 - r_comp)", "r"))
falla(cambia("(r - r_comp) / (1 - r_comp)", "r - r_comp"))
falla(cambia("(r - r_comp) / (1 - r_comp)", "(r - r_comp) / (1 + r_comp)"))
falla(cambia("(r - r_comp) / (1 - r_comp)", "(r_comp - r) / (1 - r_comp)"))
falla(cambia("(r - r_comp) / (1 - r_comp)", "pmax(0, (r - r_comp) / (1 - r_comp))"))
falla(cambia("(r - r_comp) / (1 - r_comp)", "(r - r_comp) / r_comp"))

# Variantes válidas equivalentes y exploraciones de la tarea 4
pasa(cambia("cov(g_actor, g_pareja) / var(g_actor)",
            "unname(coef(lm(g_pareja ~ g_actor))[2])"))
pasa(cambia("cov(g_actor, g_pareja) / var(g_actor)",
            "sum((g_actor - mean(g_actor)) * (g_pareja - mean(g_pareja))) / sum((g_actor - mean(g_actor))^2)"))
pasa(cambia("cov(g_actor, g_pareja) / var(g_actor)",
            "cor(g_actor, g_pareja) * sd(g_pareja) / sd(g_actor)"))
pasa(cambia("(r - r_comp) / (1 - r_comp)", "1 - (1 - r) / (1 - r_comp)"))
pasa(cambia("(r - r_comp) / (1 - r_comp)", "(r_comp - r) / (r_comp - 1)"))
pasa(cambia("beneficio <- 0.15", "beneficio <- 0.25"))
pasa(cambia("beneficio <- 0.15", "beneficio <- 0.50"))
