falla(inicio)

# Errores en simular_gemelos()
falla(cambia("sqrt(vA) * A + sqrt(vD) * D + sqrt(vC) * C + sqrt(vE) * E",
             "vA * A + vD * D + vC * C + vE * E"))
falla(cambia("sqrt(vA) * A + sqrt(vD) * D + sqrt(vC) * C + sqrt(vE) * E",
             "sqrt(vA) * A + sqrt(vC) * C + sqrt(vE) * E"))
falla(cambia("sqrt(vA) * A + sqrt(vD) * D + sqrt(vC) * C + sqrt(vE) * E",
             "sqrt(vA) * A + sqrt(vD) * D + sqrt(vE) * E"))
falla(cambia("sqrt(vA) * A + sqrt(vD) * D + sqrt(vC) * C + sqrt(vE) * E",
             "sqrt(vA) * A + sqrt(vD) * D + sqrt(vC) * C"))
falla(cambia("sqrt(vA) * A + sqrt(vD) * D + sqrt(vC) * C + sqrt(vE) * E",
             "sqrt(vA) * C + sqrt(vD) * D + sqrt(vC) * A + sqrt(vE) * E"))
falla(cambia("sqrt(vA) * A + sqrt(vD) * D + sqrt(vC) * C + sqrt(vE) * E",
             "(sqrt(vA) * A + sqrt(vD) * D + sqrt(vC) * C + sqrt(vE) * E) / sqrt(vA + vD + vC + vE)"))
falla(cambia("sqrt(vA) * A + sqrt(vD) * D + sqrt(vC) * C + sqrt(vE) * E",
             "rowSums(sqrt(vA) * A + sqrt(vD) * D + sqrt(vC) * C + sqrt(vE) * E)"))

# Errores en descomponer_ace()
falla(cambia("c(A = 2 * (r_mz - r_dz), C = 2 * r_dz - r_mz, E = 1 - r_mz)",
             "c(A = r_mz - r_dz, C = 2 * r_dz - r_mz, E = 1 - r_mz)"))
falla(cambia("c(A = 2 * (r_mz - r_dz), C = 2 * r_dz - r_mz, E = 1 - r_mz)",
             "c(A = 2 * (r_mz - r_dz), C = r_mz - r_dz, E = 1 - r_mz)"))
falla(cambia("c(A = 2 * (r_mz - r_dz), C = 2 * r_dz - r_mz, E = 1 - r_mz)",
             "c(A = 2 * (r_mz - r_dz), C = 2 * r_dz - r_mz, E = 1 - r_dz)"))
falla(cambia("c(A = 2 * (r_mz - r_dz), C = 2 * r_dz - r_mz, E = 1 - r_mz)",
             "c(A = 2 * (r_mz - r_dz), C = max(0, 2 * r_dz - r_mz), E = 1 - r_mz)"))
falla(cambia("c(A = 2 * (r_mz - r_dz), C = 2 * r_dz - r_mz, E = 1 - r_mz)",
             "c(2 * (r_mz - r_dz), 2 * r_dz - r_mz, 1 - r_mz)"))
falla(cambia("c(A = 2 * (r_mz - r_dz), C = 2 * r_dz - r_mz, E = 1 - r_mz)",
             "c(A = 0.4, C = 0.4, E = 0.2)"))

# Variantes válidas equivalentes
pasa(cambia("sqrt(vA) * A + sqrt(vD) * D + sqrt(vC) * C + sqrt(vE) * E",
            "sqrt(vE) * E + sqrt(vC) * C + sqrt(vA) * A + sqrt(vD) * D"))
pasa(cambia("sqrt(vA) * A + sqrt(vD) * D + sqrt(vC) * C + sqrt(vE) * E",
            "vA^0.5 * A + vD^0.5 * D + vC^0.5 * C + vE^0.5 * E"))
pasa(cambia("c(A = 2 * (r_mz - r_dz), C = 2 * r_dz - r_mz, E = 1 - r_mz)",
            "{ A <- 2 * (r_mz - r_dz); C <- r_mz - A; c(A = A, C = C, E = 1 - A - C) }"))
pasa(cambia("c(A = 2 * (r_mz - r_dz), C = 2 * r_dz - r_mz, E = 1 - r_mz)",
            "c(E = 1 - r_mz, C = 2 * r_dz - r_mz, A = 2 * (r_mz - r_dz))"))
