falla(inicio)

# Errores en invertir_confusion()
falla(cambia("(p_hat - f0) / (s1 - f0)", "p_hat / s1"))
falla(cambia("(p_hat - f0) / (s1 - f0)", "(p_hat - f0) / s1"))
falla(cambia("(p_hat - f0) / (s1 - f0)", "(p_hat - f0) / (s1 + f0)"))
falla(cambia("(p_hat - f0) / (s1 - f0)", "pmin(1, pmax(0, (p_hat - f0) / (s1 - f0)))"))
falla(cambia("(p_hat - f0) / (s1 - f0)", "p_hat"))

# Errores en estimar_grupo_ppi()
falla(cambia("mean(y_val) + lambda * (mean(yhat_todo) - mean(yhat_val))",
             "mean(yhat_todo) + lambda * (mean(y_val) - mean(yhat_val))"))
falla(cambia("mean(y_val) + lambda * (mean(yhat_todo) - mean(yhat_val))",
             "mean(y_val) + (mean(yhat_todo) - mean(yhat_val))"))
falla(cambia("mean(y_val) + lambda * (mean(yhat_todo) - mean(yhat_val))",
             "mean(y_val) - lambda * (mean(yhat_todo) - mean(yhat_val))"))
falla(cambia("mean(y_val) + lambda * (mean(yhat_todo) - mean(yhat_val))",
             "mean(y_val)"))
falla(cambia("mean(y_val) + lambda * (mean(yhat_todo) - mean(yhat_val))",
             "mean(yhat_todo)"))
falla(cambia("mean(y_val) + lambda * (mean(yhat_todo) - mean(yhat_val))",
             "mean(yhat_val) + lambda * (mean(yhat_todo) - mean(y_val))"))

# Variantes válidas equivalentes
pasa(cambia("(p_hat - f0) / (s1 - f0)",
            "(p_hat + (1 - f0) - 1) / (s1 + (1 - f0) - 1)"))
pasa(cambia("mean(y_val) + lambda * (mean(yhat_todo) - mean(yhat_val))",
            "mean(y_val) - lambda * (mean(yhat_val) - mean(yhat_todo))"))
pasa(cambia("mean(y_val) + lambda * (mean(yhat_todo) - mean(yhat_val))",
            "(1 - lambda) * mean(y_val) + lambda * (mean(yhat_todo) + mean(y_val - yhat_val))"))
pasa(cambia("n_val_grupo <- 200L", "n_val_grupo <- 50L"))
pasa(cambia("n_val_grupo <- 200L", "n_val_grupo <- 800L"))
