falla(inicio)

# Errores en paso_contagio()
falla(cambia("activos | (as.vector(A %*% activos) >= umbral)",
             "as.vector(A %*% activos) >= umbral"))
falla(cambia("activos | (as.vector(A %*% activos) >= umbral)",
             "activos | (as.vector(A %*% activos) > umbral)"))
falla(cambia("activos | (as.vector(A %*% activos) >= umbral)",
             "activos & (as.vector(A %*% activos) >= umbral)"))
falla(cambia("activos | (as.vector(A %*% activos) >= umbral)",
             "activos | (sum(activos) >= umbral)"))
falla(cambia("activos | (as.vector(A %*% activos) >= umbral)",
             "activos | (as.vector(A %*% activos) >= 1)"))
falla(cambia("activos | (as.vector(A %*% activos) >= umbral)",
             "activos"))

# Errores en recablear()
falla(cambia("A[u, y] <- A[y, u] <- 1; A[v, x] <- A[x, v] <- 1",
             "A[u, y] <- 1; A[v, x] <- 1"))
falla(cambia("A[u, y] <- A[y, u] <- 1; A[v, x] <- A[x, v] <- 1",
             "A[u, y] <- A[y, u] <- 1"))
falla(cambia("A[u, y] <- A[y, u] <- 1; A[v, x] <- A[x, v] <- 1",
             "A[u, v] <- A[v, u] <- 1; A[x, y] <- A[y, x] <- 1"))
falla(cambia("A[u, y] <- A[y, u] <- 1; A[v, x] <- A[x, v] <- 1",
             "A[u, x] <- A[x, u] <- 1; A[u, y] <- A[y, u] <- 1"))
falla(cambia("A[u, y] <- A[y, u] <- 1; A[v, x] <- A[x, v] <- 1",
             "A[u, x] <- A[x, u] <- 1; A[v, y] <- A[y, v] <- 1"))

# Variantes válidas equivalentes
pasa(cambia("activos | (as.vector(A %*% activos) >= umbral)",
            "activos | (A %*% activos >= umbral)"))
pasa(cambia("activos | (as.vector(A %*% activos) >= umbral)",
            "activos | (rowSums(A[, activos, drop = FALSE]) >= umbral)"))
pasa(cambia("activos | (as.vector(A %*% activos) >= umbral)",
            "activos | (drop(A %*% as.numeric(activos)) >= umbral)"))
pasa(cambia("A[u, y] <- A[y, u] <- 1; A[v, x] <- A[x, v] <- 1",
            "A[rbind(c(u, y), c(y, u), c(v, x), c(x, v))] <- 1"))
pasa(cambia("A[u, y] <- A[y, u] <- 1; A[v, x] <- A[x, v] <- 1",
            "A[v, x] <- 1; A[x, v] <- 1; A[u, y] <- 1; A[y, u] <- 1"))
pasa(cambia("semilla <- 1:3", "semilla <- c(1, 101, 201)"))
