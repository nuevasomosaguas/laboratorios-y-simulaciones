falla(inicio)

# Errores en actualizar_bm()
falla(cambia("p_si_B <- ifelse(premio, (1 - a) * p, p + b * (1 - p))",
             "p_si_B <- p"))
falla(cambia("p_si_B <- ifelse(premio, (1 - a) * p, p + b * (1 - p))",
             "p_si_B <- ifelse(premio, p + a * (1 - p), (1 - b) * p)"))
falla(cambia("p_si_B <- ifelse(premio, (1 - a) * p, p + b * (1 - p))",
             "p_si_B <- ifelse(premio, (1 - a) * p, (1 - b) * p)"))
falla(cambia("p_si_B <- ifelse(premio, (1 - a) * p, p + b * (1 - p))",
             "p_si_B <- ifelse(premio, p - a * p, p + b * p)"))
falla(cambia("p_si_B <- ifelse(premio, (1 - a) * p, p + b * (1 - p))",
             "p_si_B <- ifelse(premio, 1 - (p + a * (1 - p)), 1 - (1 - b) * p)"))
falla(cambia("p_si_B <- ifelse(premio, (1 - a) * p, p + b * (1 - p))",
             "p_si_B <- if (premio) (1 - a) * p else p + b * (1 - p)"))

# Errores en equilibrio_bm()
falla(cambia("(1 - pi_B) / ((1 - pi_A) + (1 - pi_B))",
             "(1 - pi_A) / ((1 - pi_A) + (1 - pi_B))"))
falla(cambia("(1 - pi_B) / ((1 - pi_A) + (1 - pi_B))",
             "pi_A / (pi_A + pi_B)"))
falla(cambia("(1 - pi_B) / ((1 - pi_A) + (1 - pi_B))",
             "0.5"))

# Soluciones válidas equivalentes
pasa(cambia("p_si_B <- ifelse(premio, (1 - a) * p, p + b * (1 - p))",
            "p_si_B <- ifelse(premio, p - a * p, p + b * (1 - p))"))
pasa(cambia("p_si_B <- ifelse(premio, (1 - a) * p, p + b * (1 - p))",
            "p_si_B <- ifelse(premio, (1 - a) * p, 1 - (1 - b) * (1 - p))"))
pasa(cambia("(1 - pi_B) / ((1 - pi_A) + (1 - pi_B))",
            "(1 - pi_B) / (2 - pi_A - pi_B)"))
