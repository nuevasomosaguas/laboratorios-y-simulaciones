falla(inicio)

# Errores en umbral_continuar()
falla(cambia("(ue[3] - ue[2]) / (ue[1] - ue[2])", "ue[3] / ue[1]"))
falla(cambia("(ue[3] - ue[2]) / (ue[1] - ue[2])", "(ue[2] - ue[3]) / (ue[1] - ue[2])"))
falla(cambia("(ue[3] - ue[2]) / (ue[1] - ue[2])", "(ue[3] - ue[2]) / (ue[1] - ue[3])"))
falla(cambia("(ue[3] - ue[2]) / (ue[1] - ue[2])", "(ue[1] - ue[3]) / (ue[1] - ue[2])"))
falla(cambia("(ue[3] - ue[2]) / (ue[1] - ue[2])", "pmax(0, (ue[3] - ue[2]) / (ue[1] - ue[2]))"))
falla(cambia("ue <- as.vector(M %*% u)\n  (ue[3] - ue[2]) / (ue[1] - ue[2])", "0.5"))

# Errores en descomponer_efectos()
falla(cambia("c(primario   = 0.5 * ((l_SW - l_WW) + (l_SS - l_WS)),\n    secundario = 0.5 * ((l_SS - l_SW) + (l_WS - l_WW)))",
             "c(primario   = 0.5 * ((l_SS - l_SW) + (l_WS - l_WW)),\n    secundario = 0.5 * ((l_SW - l_WW) + (l_SS - l_WS)))"))
falla(cambia("c(primario   = 0.5 * ((l_SW - l_WW) + (l_SS - l_WS)),\n    secundario = 0.5 * ((l_SS - l_SW) + (l_WS - l_WW)))",
             "c(primario   = (l_SW - l_WW) + (l_SS - l_WS),\n    secundario = (l_SS - l_SW) + (l_WS - l_WW))"))
falla(cambia("c(primario   = 0.5 * ((l_SW - l_WW) + (l_SS - l_WS)),\n    secundario = 0.5 * ((l_SS - l_SW) + (l_WS - l_WW)))",
             "c(primario = l_SW - l_WW, secundario = l_SS - l_SW)"))
falla(cambia("c(primario   = 0.5 * ((l_SW - l_WW) + (l_SS - l_WS)),\n    secundario = 0.5 * ((l_SS - l_SW) + (l_WS - l_WW)))",
             "c(primario = l_SS - l_WS, secundario = l_WS - l_WW)"))
falla(cambia("c(primario   = 0.5 * ((l_SW - l_WW) + (l_SS - l_WS)),\n    secundario = 0.5 * ((l_SS - l_SW) + (l_WS - l_WW)))",
             "c(primario   = 0.5 * ((p_SW - p_WW) + (p_SS - p_WS)),\n    secundario = 0.5 * ((p_SS - p_SW) + (p_WS - p_WW)))"))
falla(cambia("c(primario   = 0.5 * ((l_SW - l_WW) + (l_SS - l_WS)),\n    secundario = 0.5 * ((l_SS - l_SW) + (l_WS - l_WW)))",
             "c(0.5 * ((l_SW - l_WW) + (l_SS - l_WS)), 0.5 * ((l_SS - l_SW) + (l_WS - l_WW)))"))

# Variantes válidas equivalentes y exploraciones de la tarea 4
pasa(cambia("ue <- as.vector(M %*% u)\n  (ue[3] - ue[2]) / (ue[1] - ue[2])",
            "ue <- drop(M %*% u); 1 - (ue[1] - ue[3]) / (ue[1] - ue[2])"))
pasa(cambia("ue <- as.vector(M %*% u)",
            "ue <- rowSums(sweep(M, 2, u, \"*\"))"))
pasa(cambia("c(primario   = 0.5 * ((l_SW - l_WW) + (l_SS - l_WS)),\n    secundario = 0.5 * ((l_SS - l_SW) + (l_WS - l_WW)))",
            "c(secundario = 0.5 * ((l_SS - l_SW) + (l_WS - l_WW)), primario = 0.5 * ((l_SW - l_WW) + (l_SS - l_WS)))"))
pasa(cambia("c(primario   = 0.5 * ((l_SW - l_WW) + (l_SS - l_WS)),\n    secundario = 0.5 * ((l_SS - l_SW) + (l_WS - l_WW)))",
            "c(primario = 0.5 * (l_SS + l_SW - l_WS - l_WW), secundario = 0.5 * (l_SS + l_WS - l_SW - l_WW))"))
pasa(cambia("u_susp <- 0.40", "u_susp <- 0.60"))
pasa(cambia("u_susp <- 0.40", "u_susp <- 0.25"))
