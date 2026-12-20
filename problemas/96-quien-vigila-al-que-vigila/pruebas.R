falla(inicio)

# Errores en pago_bien_comun()
falla(cambia(
  "c_ap + (r * c_ap * n_coop) / ncol(es_coop) - c_ap * es_coop",
  "(r * c_ap * n_coop) / ncol(es_coop) - c_ap * es_coop"
))
falla(cambia(
  "c_ap + (r * c_ap * n_coop) / ncol(es_coop) - c_ap * es_coop",
  "c_ap + (r * c_ap * n_coop) / ncol(es_coop)"
))
falla(cambia(
  "c_ap + (r * c_ap * n_coop) / ncol(es_coop) - c_ap * es_coop",
  "c_ap + (r * c_ap * n_coop) / ncol(es_coop) + c_ap * es_coop"
))
falla(cambia(
  "c_ap + (r * c_ap * n_coop) / ncol(es_coop) - c_ap * es_coop",
  "c_ap + (r * c_ap * n_coop) / nrow(es_coop) - c_ap * es_coop"
))
falla(cambia(
  "c_ap + (r * c_ap * n_coop) / ncol(es_coop) - c_ap * es_coop",
  "c_ap + (c_ap * n_coop) / ncol(es_coop) - c_ap * es_coop"
))
falla(cambia(
  "c_ap + (r * c_ap * n_coop) / ncol(es_coop) - c_ap * es_coop",
  "c_ap + (r * c_ap * sum(es_coop)) / ncol(es_coop) - c_ap * es_coop"
))

# Errores en sancion_institucion()
falla(cambia(
  "pago - es_P * cuota - es_D * (multa * n_P) - es_C * (multa_2 * n_P)",
  "pago - es_D * (multa * n_P) - es_C * (multa_2 * n_P)"
))
falla(cambia(
  "pago - es_P * cuota - es_D * (multa * n_P) - es_C * (multa_2 * n_P)",
  "pago - es_P * (cuota * rowSums(es_D)) - es_D * (multa * n_P) - es_C * (multa_2 * n_P)"
))
falla(cambia(
  "pago - es_P * cuota - es_D * (multa * n_P) - es_C * (multa_2 * n_P)",
  "pago - es_P * cuota - es_D * (multa * n_P)"
))
falla(cambia(
  "pago - es_P * cuota - es_D * (multa * n_P) - es_C * (multa_2 * n_P)",
  "pago - es_P * cuota - es_C * (multa_2 * n_P)"
))
falla(cambia(
  "pago - es_P * cuota - es_D * (multa * n_P) - es_C * (multa_2 * n_P)",
  "pago - es_P * cuota - es_D * (multa_2 * n_P) - es_C * (multa * n_P)"
))
falla(cambia(
  "pago - es_P * cuota - es_D * (multa * n_P) - es_C * (multa_2 * n_P)",
  "pago - es_P * cuota - es_D * multa - es_C * multa_2"
))
falla(cambia(
  "pago - es_P * cuota - es_D * (multa * n_P) - es_C * (multa_2 * n_P)",
  "pago + es_P * cuota + es_D * (multa * n_P) + es_C * (multa_2 * n_P)"
))

# Variantes válidas equivalentes y exploraciones de la tarea 4
pasa(cambia(
  "c_ap + (r * c_ap * n_coop) / ncol(es_coop) - c_ap * es_coop",
  "c_ap * (1 - es_coop) + r * c_ap * rowMeans(es_coop)"
))
pasa(cambia(
  "pago - es_P * cuota - es_D * (multa * n_P) - es_C * (multa_2 * n_P)",
  "pago - (es_P * cuota + (es_D * multa + es_C * multa_2) * n_P)"
))
pasa(cambia("multa <- 0.8", "multa <- 0.3"))
pasa(cambia("cuota <- 0.15", "cuota <- 0.60"))
