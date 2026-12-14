falla(inicio)

# Errores en sigma_factor()
falla(cambia("psi * tcrossprod(lambda) + diag(theta)",
             "psi * tcrossprod(lambda)"))
falla(cambia("psi * tcrossprod(lambda) + diag(theta)",
             "psi * tcrossprod(lambda) + theta"))
falla(cambia("psi * tcrossprod(lambda) + diag(theta)",
             "psi * diag(lambda^2) + diag(theta)"))
falla(cambia("psi * tcrossprod(lambda) + diag(theta)",
             "psi * tcrossprod(lambda) + diag(theta^2)"))
falla(cambia("psi * tcrossprod(lambda) + diag(theta)",
             "tcrossprod(lambda) + diag(theta)"))
falla(cambia("psi * tcrossprod(lambda) + diag(theta)",
             "psi * (tcrossprod(lambda) + diag(theta))"))
falla(cambia("psi * tcrossprod(lambda) + diag(theta)",
             "psi * as.numeric(crossprod(lambda)) + diag(theta)"))

# Errores en salto_escalar()
falla(cambia("kappa <- sum(w * l * y) / sum(w * l^2)",
             "kappa <- sum(l * y) / sum(l^2)"))
falla(cambia("kappa <- sum(w * l * y) / sum(w * l^2)",
             "kappa <- mean(y)"))
falla(cambia("kappa <- sum(w * l * y) / sum(w * l^2)",
             "kappa <- unname(coef(lm(y ~ l, weights = w))[2])"))
falla(cambia("kappa <- sum(w * l * y) / sum(w * l^2)",
             "kappa <- sum(w * l * y) / sum(w * l)"))
falla(cambia("kappa <- sum(w * l * y) / sum(w * l^2)\n  Q <- sum(w * (y - kappa * l)^2)",
             "kappa <- sum((1 / d) * lambda * dy) / sum((1 / d) * lambda^2)\n  Q <- sum((1 / d) * (dy - kappa * lambda)^2)"))
falla(cambia("Q <- sum(w * (y - kappa * l)^2)",
             "Q <- sum((y - kappa * l)^2)"))
falla(cambia("Q <- sum(w * (y - kappa * l)^2)",
             "Q <- sum(w * abs(y - kappa * l))"))
falla(cambia("c(kappa = kappa, Q = Q)",
             "c(kappa, Q)"))

# Variantes válidas equivalentes
pasa(cambia("psi * tcrossprod(lambda) + diag(theta)",
            "psi * outer(lambda, lambda) + diag(theta)"))
pasa(cambia("psi * tcrossprod(lambda) + diag(theta)",
            "diag(theta) + psi * (lambda %*% t(lambda))"))
pasa(cambia("c(kappa = kappa, Q = Q)",
            "c(Q = Q, kappa = kappa)"))
pasa(cambia("kappa <- sum(w * l * y) / sum(w * l^2)\n  Q <- sum(w * (y - kappa * l)^2)",
            "m <- lm(y ~ 0 + l, weights = w)\n  kappa <- unname(coef(m)[1])\n  Q <- sum(w * resid(m)^2)"))
pasa(cambia("kappa <- sum(w * l * y) / sum(w * l^2)",
            "kappa <- as.numeric(crossprod(l, w * y) / crossprod(l, w * l))"))
