# Comprueba los problemas sin navegador. En cada uno, la solución tiene que pasar su
# propia comprobación; y si hay un pruebas.R, los errores que describe tienen que fallar.
#
#   Rscript probar.R                       todos
#   Rscript probar.R problemas/02-granovetter

# Los bloques {webr} del ejercicio: el de partida, la solución y la comprobación
bloques <- function(qmd) {
  lineas <- readLines(qmd, encoding = "UTF-8")
  inicios <- grep("^```\\{webr\\}", lineas)
  finales <- grep("^```$", lineas)
  bloques <- lapply(inicios, function(i) lineas[(i + 1):(min(finales[finales > i]) - 1)])
  tipo <- vapply(bloques, function(b) {
    if ("#| solution: true" %in% b) "solucion" else if ("#| check: true" %in% b) "comprobacion" else "inicio"
  }, "")
  setNames(lapply(bloques, function(b) paste(b[!startsWith(b, "#|")], collapse = "\n")), tipo)
}

# Ejecuta el código como quarto-live: devuelve el último valor y el entorno
ejecutar <- function(codigo, entorno = new.env(parent = globalenv())) {
  con <- file(nullfile(), open = "wt")
  sink(con)
  on.exit({ sink(); close(con) }, add = TRUE)
  valor <- NULL
  for (expresion in parse(text = codigo, keep.source = FALSE)) valor <- eval(expresion, entorno)
  list(valor = valor, entorno = entorno)
}

# El comprobador por defecto de quarto-live (webr.exercise.checker): define .result y
# .envir_result, pero no .solution; la solución solo llega en los ..., como list(...)$solution.
comprobador <- function(check_code, envir_result, last_value, ...) {
  .envir_result <- envir_result
  .result <- last_value
  eval(parse(text = check_code))
}

evaluar_check <- function(b, ejecucion, solucion_valor) {
  tryCatch(
    comprobador(b$comprobacion, ejecucion$entorno, ejecucion$valor, solution = solucion_valor),
    error = function(e) list(correct = FALSE, message = paste("Error de R:", conditionMessage(e)))
  )
}

comprobar <- function(b, codigo, solucion_valor) {
  tryCatch({
    alumno <- ejecutar(codigo)
    evaluar_check(b, alumno, solucion_valor)
  }, error = function(e) list(correct = FALSE, message = paste("Error de R:", conditionMessage(e))))
}

probar <- function(carpeta) {
  pdf(NULL)
  on.exit(dev.off(), add = TRUE)

  b <- bloques(file.path(carpeta, "index.qmd"))
  salida <- basename(carpeta)
  fallos <- character()

  solucion <- tryCatch(ejecutar(b$solucion), error = identity)
  if (inherits(solucion, "error")) {
    msg <- paste("Error de R en la solución:", conditionMessage(solucion))
    salida <- c(salida, paste0("  falla ", msg))
    return(list(salida = salida, fallos = paste("debería pasar:", msg)))
  }
  solucion_valor <- solucion$valor

  r_sol <- evaluar_check(b, solucion, solucion_valor)
  salida <- c(salida, sprintf("  %s %s", if (isTRUE(r_sol$correct)) "pasa " else "falla", r_sol$message))
  if (!isTRUE(r_sol$correct)) fallos <- c(fallos, paste("debería pasar:", substr(b$solucion, 1, 60)))

  informar <- function(esperado, codigo, que) {
    force(codigo)  # un cambia() que no encuentra su texto detiene la prueba, no cuenta como «falla»
    r <- comprobar(b, codigo, solucion_valor)
    salida <<- c(salida, sprintf("  %s %s", if (isTRUE(r$correct)) "pasa " else "falla", r$message))
    if (!identical(isTRUE(r$correct), esperado)) fallos <<- c(fallos, que)
  }

  # Lo que pruebas.R tiene a mano
  entorno <- new.env(parent = globalenv())
  entorno$solucion <- b$solucion
  entorno$inicio <- b$inicio
  entorno$cambia <- function(de, a, codigo = b$solucion) {
    if (!grepl(de, codigo, fixed = TRUE)) stop("cambia(): no encuentro «", de, "»")
    sub(de, a, codigo, fixed = TRUE)
  }
  entorno$pasa <- function(codigo) informar(TRUE, codigo, paste("debería pasar:", substr(codigo, 1, 60)))
  entorno$falla <- function(codigo) informar(FALSE, codigo, paste("debería fallar:", substr(codigo, 1, 60)))

  pruebas <- file.path(carpeta, "pruebas.R")
  if (file.exists(pruebas)) {
    res <- tryCatch(sys.source(pruebas, entorno), error = identity)
    if (inherits(res, "error")) {
      msg <- paste("Error en pruebas.R:", conditionMessage(res))
      salida <- c(salida, paste0("  falla ", msg))
      fallos <- c(fallos, paste0(basename(carpeta), ": ", msg))
    }
  }
  list(salida = salida, fallos = fallos)
}

num_nucleos <- function(n_tareas) {
  env <- suppressWarnings(as.integer(Sys.getenv("PROBAR_CORES", "")))
  if (!is.na(env) && env >= 1L) return(min(n_tareas, env))
  if (.Platform$OS.type == "windows") return(1L)
  nc <- parallel::detectCores()
  if (is.na(nc) || nc < 1L) nc <- 1L
  min(n_tareas, min(nc, 8L))
}

carpetas <- commandArgs(trailingOnly = TRUE)
if (length(carpetas) == 0) carpetas <- list.dirs("problemas", recursive = FALSE)

nucleos <- num_nucleos(length(carpetas))
resultados <- if (nucleos > 1L) {
  parallel::mclapply(carpetas, probar, mc.cores = nucleos, mc.preschedule = FALSE)
} else {
  lapply(carpetas, probar)
}

fallos <- character()
for (i in seq_along(resultados)) {
  r <- resultados[[i]]
  if (is.null(r) || inherits(r, "try-error")) {
    msg <- paste("Error en trabajador para", basename(carpetas[[i]]))
    cat(basename(carpetas[[i]]), "\n  falla ", msg, "\n", sep = "")
    fallos <- c(fallos, msg)
  } else {
    cat(paste0(r$salida, "\n"), collapse = "")
    fallos <- c(fallos, r$fallos)
  }
}

if (length(fallos) > 0) {
  cat("\nFALLOS:\n", paste0("  ", fallos, "\n"))
  quit(status = 1)
}
cat("\nTodo en orden.\n")
