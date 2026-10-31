library(tidyverse)
library(ggplot2)
rentcar <- read.csv("01_Datos/Base_datos_caso_3.csv")
head(rentcar)
tail(rentcar)
names(rentcar)
str(rentcar)
dim(rentcar)
summary(rentcar)
sum(is.na(rentcar))
colSums(is.na(rentcar))
rentcar <- rentcar %>%
  mutate(
    Amazon_DSP_Cost = DSP...Evergreen.Cost +
                      DSP...Seasonal.Cost
  )

head(rentcar$Amazon_DSP_Cost)
names(rentcar)
rentcar <- rentcar %>%
  mutate(
    Amazon_DSP_Impressions =
      DSP...Evergreen.Impression +
      DSP...Seasonal.Impression
  )
head(rentcar$Amazon_DSP_Impressions)
dim(rentcar)
rentcar <- rentcar %>%
  mutate(
    Amazon_Search_Cost =
      Search...Men...Brand.Cost +
      Search...Men...Non.Brand.Cost +
      Search...Women...Brand.Cost +
      Search...Women...Non.Brand.Cost
  )
head(rentcar$Amazon_Search_Cost)
dim(rentcar)
rentcar <- rentcar %>%
  mutate(
    Amazon_Search_Impressions =
      Search...Men...Brand.Impression +
      Search...Men...Non.Brand.Impression +
      Search...Women...Brand.Impression +
      Search...Women...Non.Brand.Impression
  )
head(rentcar$Amazon_Search_Impressions)
dim(rentcar)
rentcar <- rentcar %>%
  mutate(
    Amazon_Sponsored_Cost =
      Sponsored.Brands.Paid.Search.Cost +
      Sponsored.Display.Non.Brand.Cost +
      Sponsored.Products.Brand.Search.Cost +
      Sponsored.Products.NonBrand.Search.Cost
  )
head(rentcar$Amazon_Sponsored_Cost)
dim(rentcar)
rentcar <- rentcar %>%
  mutate(
    Amazon_Sponsored_Impressions =
      Sponsored.Brands.Paid.Search.Impression +
      Sponsored.Display.Non.Brand.Impression +
      Sponsored.Products.Brand.Search.Impression +
      Sponsored.Products.NonBrand.Search.Impression
  )
head(rentcar$Amazon_Sponsored_Impressions)
dim(rentcar)

rentcar %>%
  select(
    Week,
    Sales,
    Amazon_DSP_Cost,
    Amazon_DSP_Impressions,
    Amazon_Search_Cost,
    Amazon_Search_Impressions,
    Amazon_Sponsored_Cost,
    Amazon_Sponsored_Impressions
  ) %>%
  head()
write.csv(
  rentcar,
  "03_Resultados/RentCar_Base_Preparada.csv",
  row.names = FALSE
)
dim(rentcar)

google_trends <- read.csv(
  "01_Datos/Google_Trends_RentCar.csv",
  skip = 1
)
head(google_trends)
names(google_trends)
dim(google_trends)
str(google_trends)

google_trends <- google_trends %>%
  select(
    Semana,
    Brand = Enterprise.Rent.A.Car...Estados.Unidos.,
    NonBrand = car.rental...Estados.Unidos.
  )
names(google_trends)
head(google_trends)
dim(google_trends)

rentcar <- rentcar %>%
  left_join(
    google_trends,
    by = c("Week" = "Semana")
  )
dim(rentcar)
rentcar %>%
  select(Week, Sales, Brand, NonBrand) %>%
  head()
sum(is.na(rentcar$Brand))
sum(is.na(rentcar$NonBrand))

dim(rentcar)
sum(duplicated(rentcar$Week))
summary(rentcar$Brand)
summary(rentcar$NonBrand)

dim(rentcar)
sum(duplicated(rentcar$Week))
summary(rentcar$Brand)
summary(rentcar$NonBrand)

fred_icsa <- read.csv("01_Datos/FRED_ICSA.csv")
head(fred_icsa)
names(fred_icsa)
dim(fred_icsa)
str(fred_icsa)

fred_icsa$observation_date <- as.Date(fred_icsa$observation_date)
fred_icsa <- fred_icsa %>%
  mutate(Week = observation_date + 8)
fred_icsa %>%
  select(observation_date, Week, ICSA) %>%
  head()

rentcar$Week <- as.Date(rentcar$Week)
rentcar <- rentcar %>%
  left_join(
    fred_icsa %>% select(Week, ICSA),
    by = "Week"
  )
dim(rentcar)
rentcar %>%
  select(Week, Sales, Brand, NonBrand, ICSA) %>%
  head()
sum(is.na(rentcar$ICSA))
sum(duplicated(rentcar$Week))

fred_gas <- read.csv("01_Datos/FRED_GASREGW.csv")
head(fred_gas)
names(fred_gas)
dim(fred_gas)
str(fred_gas)

fred_gas$observation_date <- as.Date(fred_gas$observation_date)
fred_gas <- fred_gas %>%
  mutate(Week = observation_date + 6)
fred_gas %>%
  select(observation_date, Week, GASREGW) %>%
  head()
dim(fred_gas)


rentcar <- rentcar %>%
  left_join(
    fred_gas %>% select(Week, GASREGW),
    by = "Week"
  )
dim(rentcar)
rentcar %>%
  select(Week, Sales, Brand, NonBrand, ICSA, GASREGW) %>%
  head()
sum(is.na(rentcar$GASREGW))
sum(duplicated(rentcar$Week))

write.csv(
  rentcar,
  "03_Resultados/RentCar_Base_Completa.csv",
  row.names = FALSE
)
dim(rentcar)
colSums(is.na(
  rentcar %>% select(Brand, NonBrand, ICSA, GASREGW)
))

sum(is.na(rentcar))
sum(duplicated(rentcar$Week))
range(rentcar$Week)
names(rentcar)

summary(rentcar$Sales)
summary(rentcar$Orders)
sd(rentcar$Sales)
sd(rentcar$Orders)
length(rentcar$Sales)
length(rentcar$Orders)

amazon <- rentcar %>%
  select(
    Amazon_DSP_Cost,
    Amazon_DSP_Impressions,
    Amazon_Search_Cost,
    Amazon_Search_Impressions,
    Amazon_Sponsored_Cost,
    Amazon_Sponsored_Impressions
  )
summary(amazon)
sapply(amazon, sd)

controles <- rentcar %>%
  select(
    SP500,
    WEI,
    Brand,
    NonBrand,
    ICSA,
    GASREGW
  )
summary(controles)
sapply(controles, sd)

variables_analisis <- rentcar %>%
  select(
    Sales,
    Orders,
    Amazon_DSP_Cost,
    Amazon_DSP_Impressions,
    Amazon_Search_Cost,
    Amazon_Search_Impressions,
    Amazon_Sponsored_Cost,
    Amazon_Sponsored_Impressions,
    SP500,
    WEI,
    Brand,
    NonBrand,
    ICSA,
    GASREGW
  )
tabla_descriptiva <- data.frame(
  Variable = names(variables_analisis),
  N = sapply(variables_analisis, length),
  Promedio = sapply(variables_analisis, mean),
  Desviacion = sapply(variables_analisis, sd),
  Minimo = sapply(variables_analisis, min),
  Maximo = sapply(variables_analisis, max)
)
print(tabla_descriptiva)

write.csv(
  tabla_descriptiva,
  "03_Resultados/Tabla_Descriptiva_RentCar.csv",
  row.names = FALSE
)

ggplot(rentcar, aes(x = Week, y = Sales)) +
  geom_line(color = "blue") +
  labs(
    title = "Evolucion semanal de ventas",
    x = "Semana",
    y = "Ventas"
  )
ggplot(rentcar, aes(x = Week, y = Orders)) +
  geom_line(color = "darkgreen") +
  labs(
    title = "Evolucion semanal de ordenes",
    x = "Semana",
    y = "Ordenes"
  )

grafico_ventas <- ggplot(rentcar, aes(x = Week, y = Sales)) +
  geom_line(color = "blue") +
  labs(
    title = "Evolucion semanal de ventas",
    x = "Semana",
    y = "Ventas"
  )
ggsave(
  "03_Resultados/Grafico_Ventas.png",
  plot = grafico_ventas,
  width = 10,
  height = 6
)

grafico_ordenes <- ggplot(rentcar, aes(x = Week, y = Orders)) +
  geom_line(color = "darkgreen") +
  labs(
    title = "Evolucion semanal de ordenes",
    x = "Semana",
    y = "Ordenes"
  )

ggsave(
  "03_Resultados/Grafico_Ordenes.png",
  plot = grafico_ordenes,
  width = 10,
  height = 6
)

grafico_amazon <- ggplot(rentcar, aes(x = Week)) +
  geom_line(aes(y = Amazon_DSP_Cost, color = "DSP")) +
  geom_line(aes(y = Amazon_Search_Cost, color = "Search")) +
  geom_line(aes(y = Amazon_Sponsored_Cost, color = "Sponsored")) +
  labs(
    title = "Inversion semanal en publicidad de Amazon",
    x = "Semana",
    y = "Inversion publicitaria",
    color = "Canal"
  )
print(grafico_amazon)

ggsave(
  "03_Resultados/Grafico_Inversion_Amazon.png",
  plot = grafico_amazon,
  width = 10,
  height = 6
)

grafico_impresiones <- ggplot(rentcar, aes(x = Week)) +
  geom_line(aes(y = Amazon_DSP_Impressions, color = "DSP")) +
  geom_line(aes(y = Amazon_Search_Impressions, color = "Search")) +
  geom_line(aes(y = Amazon_Sponsored_Impressions, color = "Sponsored")) +
  labs(
    title = "Impresiones semanales de Amazon",
    x = "Semana",
    y = "Numero de impresiones",
    color = "Canal"
  )
print(grafico_impresiones)

ggsave(
  "03_Resultados/Grafico_Impresiones_Amazon.png",
  plot = grafico_impresiones,
  width = 10,
  height = 6
)

grafico_dsp <- ggplot(rentcar,
                     aes(x = Amazon_DSP_Cost, y = Sales)) +
  geom_point(color = "blue") +
  labs(
    title = "Ventas vs inversion en Amazon DSP",
    x = "Costo DSP",
    y = "Ventas"
  )

grafico_search <- ggplot(rentcar,
                        aes(x = Amazon_Search_Cost, y = Sales)) +
  geom_point(color = "darkgreen") +
  labs(
    title = "Ventas vs inversion en Amazon Search",
    x = "Costo Search",
    y = "Ventas"
  )

grafico_sponsored <- ggplot(rentcar,
                           aes(x = Amazon_Sponsored_Cost, y = Sales)) +
  geom_point(color = "purple") +
  labs(
    title = "Ventas vs inversion en Amazon Sponsored",
    x = "Costo Sponsored",
    y = "Ventas"
  )

ggsave("03_Resultados/Dispersion_DSP.png",
       plot = grafico_dsp, width = 10, height = 6)

ggsave("03_Resultados/Dispersion_Search.png",
       plot = grafico_search, width = 10, height = 6)

ggsave("03_Resultados/Dispersion_Sponsored.png",
       plot = grafico_sponsored, width = 10, height = 6)

print(grafico_dsp)
print(grafico_search)
print(grafico_sponsored)

covarianzas <- sapply(
  variables_analisis,
  function(x) cov(rentcar$Sales, x)
)

print(covarianzas)

matriz_correlaciones <- cor(variables_analisis)
print(round(matriz_correlaciones, 3))

write.csv(
  data.frame(
    Variable = names(covarianzas),
    Covarianza = as.numeric(covarianzas)
  ),
  "03_Resultados/Covarianzas_RentCar.csv",
  row.names = FALSE
)

write.csv(
  round(matriz_correlaciones, 3),
  "03_Resultados/Matriz_Correlaciones_RentCar.csv"
)

correlaciones_ventas <- cor(
  variables_analisis,
  rentcar$Sales
)
print(round(correlaciones_ventas, 3))

modelo_dsp <- lm(Sales ~ Amazon_DSP_Cost, data = rentcar)
modelo_search <- lm(Sales ~ Amazon_Search_Cost, data = rentcar)
modelo_sponsored <- lm(Sales ~ Amazon_Sponsored_Cost, data = rentcar)

summary(modelo_dsp)
summary(modelo_search)
summary(modelo_sponsored)

modelo_multiple_ventas <- lm(
  Sales ~ Amazon_DSP_Cost +
    Amazon_Search_Cost +
    Amazon_Sponsored_Cost +
    SP500 + WEI + NonBrand + ICSA + GASREGW,
  data = rentcar
)

modelo_multiple_ordenes <- lm(
  Orders ~ Amazon_DSP_Cost +
    Amazon_Search_Cost +
    Amazon_Sponsored_Cost +
    SP500 + WEI + NonBrand + ICSA + GASREGW,
  data = rentcar
)

summary(modelo_multiple_ventas)
summary(modelo_multiple_ordenes)

confint(modelo_multiple_ventas)
confint(modelo_multiple_ordenes)

cor(rentcar$Sales, rentcar$Orders)
summary(rentcar$Sales / rentcar$Orders)
head(
  data.frame(
    Sales = rentcar$Sales,
    Orders = rentcar$Orders,
    Venta_por_orden = rentcar$Sales / rentcar$Orders
  )
)

rentcar$Log_Sales <- log(rentcar$Sales)
rentcar$Mes <- factor(
  format(rentcar$Week, "%m")
)
head(
  rentcar[, c("Week", "Sales", "Log_Sales", "Mes")]
)
table(rentcar$Mes)

modelo_estacional <- lm(
  Sales ~ Amazon_DSP_Cost +
    Amazon_Search_Cost +
    Amazon_Sponsored_Cost +
    SP500 + WEI + NonBrand + ICSA + GASREGW +
    Mes,
  data = rentcar
)

summary(modelo_estacional)

comparacion_r2 <- data.frame(
  Modelo = c("Multiple", "Con estacionalidad"),
  R2 = c(
    summary(modelo_multiple_ventas)$r.squared,
    summary(modelo_estacional)$r.squared
  ),
  R2_Ajustado = c(
    summary(modelo_multiple_ventas)$adj.r.squared,
    summary(modelo_estacional)$adj.r.squared
  )
)

print(comparacion_r2)

modelo_logaritmico <- lm(
  Log_Sales ~ Amazon_DSP_Cost +
    Amazon_Search_Cost +
    Amazon_Sponsored_Cost +
    SP500 + WEI + NonBrand + ICSA + GASREGW +
    Mes,
  data = rentcar
)

summary(modelo_logaritmico)
confint(modelo_logaritmico)

rentcar <- rentcar[order(rentcar$Week), ]
n_entrenamiento <- floor(nrow(rentcar) * 0.80)
datos_entrenamiento <- rentcar[
  1:n_entrenamiento, 
]

datos_prueba <- rentcar[
  (n_entrenamiento + 1):nrow(rentcar),
]

cat("Semanas de entrenamiento:",
    nrow(datos_entrenamiento), "\n")

cat("Semanas de prueba:",
    nrow(datos_prueba), "\n")

range(datos_entrenamiento$Week)
range(datos_prueba$Week)

modelo_train_multiple <- lm(
  Sales ~ Amazon_DSP_Cost + Amazon_Search_Cost +
    Amazon_Sponsored_Cost + SP500 + WEI +
    NonBrand + ICSA + GASREGW,
  data = datos_entrenamiento
)

modelo_train_estacional <- lm(
  Sales ~ Amazon_DSP_Cost + Amazon_Search_Cost +
    Amazon_Sponsored_Cost + SP500 + WEI +
    NonBrand + ICSA + GASREGW + Mes,
  data = datos_entrenamiento
)

modelo_train_log <- lm(
  Log_Sales ~ Amazon_DSP_Cost + Amazon_Search_Cost +
    Amazon_Sponsored_Cost + SP500 + WEI +
    NonBrand + ICSA + GASREGW + Mes,
  data = datos_entrenamiento
)

pred_multiple <- predict(
  modelo_train_multiple, newdata = datos_prueba
)

pred_estacional <- predict(
  modelo_train_estacional, newdata = datos_prueba
)

factor_correccion <- mean(
  exp(residuals(modelo_train_log))
)

pred_log <- exp(
  predict(modelo_train_log, newdata = datos_prueba)
) * factor_correccion

MAE <- function(real, predicho) {
  mean(abs(real - predicho))
}

RMSE <- function(real, predicho) {
  sqrt(mean((real - predicho)^2))
}

comparacion_modelos <- data.frame(
  Modelo = c("Multiple", "Estacional", "Logaritmico"),
  MAE = c(
    MAE(datos_prueba$Sales, pred_multiple),
    MAE(datos_prueba$Sales, pred_estacional),
    MAE(datos_prueba$Sales, pred_log)
  ),
  RMSE = c(
    RMSE(datos_prueba$Sales, pred_multiple),
    RMSE(datos_prueba$Sales, pred_estacional),
    RMSE(datos_prueba$Sales, pred_log)
  )
)

comparacion_modelos <- comparacion_modelos[
  order(comparacion_modelos$RMSE),
]

print(comparacion_modelos)

write.csv(
  comparacion_modelos,
  "03_Resultados/Comparacion_Modelos.csv",
  row.names = FALSE
)

residuos_log <- residuals(modelo_train_log)

ajustados_log <- fitted(modelo_train_log)

grafico_residuos <- ggplot(
  data.frame(
    Ajustados = ajustados_log,
    Residuos = residuos_log
  ),
  aes(x = Ajustados, y = Residuos)
) +
  geom_point(color = "blue") +
  geom_hline(yintercept = 0, linetype = "dashed") +
  labs(
    title = "Residuos vs valores ajustados",
    x = "Valores ajustados",
    y = "Residuos"
  )

grafico_histograma <- ggplot(
  data.frame(Residuos = residuos_log),
  aes(x = Residuos)
) +
  geom_histogram(
    bins = 20,
    fill = "purple",
    color = "white"
  ) +
  labs(
    title = "Distribucion de residuos",
    x = "Residuos",
    y = "Frecuencia"
  )

grafico_residuos_tiempo <- ggplot(
  data.frame(
    Week = datos_entrenamiento$Week,
    Residuos = residuos_log
  ),
  aes(x = Week, y = Residuos)
) +
  geom_line(color = "darkgreen") +
  geom_hline(yintercept = 0, linetype = "dashed") +
  labs(
    title = "Residuos a lo largo del tiempo",
    x = "Semana",
    y = "Residuos"
  )


ggsave(
  "03_Resultados/Residuos_Ajustados.png",
  plot = grafico_residuos,
  width = 10,
  height = 6
)

ggsave(
  "03_Resultados/Histograma_Residuos.png",
  plot = grafico_histograma,
  width = 10,
  height = 6
)

ggsave(
  "03_Resultados/Residuos_Tiempo.png",
  plot = grafico_residuos_tiempo,
  width = 10,
  height = 6
)


shapiro.test(residuos_log)
cor(
  residuos_log[-1],
  residuos_log[-length(residuos_log)]
)

semanas_verificacion <- rentcar[1:2, ]
names(rentcar)
print(
  semanas_verificacion[, c(
    "Week",
    "Amazon_DSP_Cost",
    "Amazon_DSP_Impressions",
    "Amazon_Search_Cost",
    "Amazon_Search_Impressions",
    "Amazon_Sponsored_Cost",
    "Amazon_Sponsored_Impressions"
  )]
)
print(
  semanas_verificacion[
    ,
    grepl(
      "^DSP|^Search|^Sponsored",
      names(semanas_verificacion)
    )
  ]
)

verificacion_agregaciones <- data.frame(
  Semana = rep(as.character(rentcar$Week[1:2]), each = 6),
  Variable = rep(c(
    "DSP_Cost",
    "DSP_Impressions",
    "Search_Cost",
    "Search_Impressions",
    "Sponsored_Cost",
    "Sponsored_Impressions"
  ), times = 2),
  Total_Original = c(
    80543.02, 30593041, 0, 0, 65394.32, 78047304,
    82000.48, 30577570, 0, 0, 71658.45, 85349079
  ),
  Total_Agregado = c(
    as.numeric(rentcar[1, c(
      "Amazon_DSP_Cost", "Amazon_DSP_Impressions",
      "Amazon_Search_Cost", "Amazon_Search_Impressions",
      "Amazon_Sponsored_Cost", "Amazon_Sponsored_Impressions"
    )]),
    as.numeric(rentcar[2, c(
      "Amazon_DSP_Cost", "Amazon_DSP_Impressions",
      "Amazon_Search_Cost", "Amazon_Search_Impressions",
      "Amazon_Sponsored_Cost", "Amazon_Sponsored_Impressions"
    )])
  )
)

verificacion_agregaciones$Coincide <- with(
  verificacion_agregaciones,
  abs(Total_Original - Total_Agregado) < 0.01
)

print(verificacion_agregaciones)

write.csv(
  verificacion_agregaciones,
  "03_Resultados/Verificacion_Agregaciones.csv",
  row.names = FALSE
)

install.packages("lmtest")
library(lmtest)

dwtest(modelo_train_log)
bptest(modelo_train_log)
all(verificacion_agregaciones$Coincide)
sum(is.na(rentcar))
nrow(rentcar)
all(verificacion_agregaciones$Coincide)
print(comparacion_modelos)