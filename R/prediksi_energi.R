#' Prediksi Kebutuhan Energi
#'
#' @param data Data konsumsi energi harian
#'
#' @return Prediksi energi hari berikutnya
#'
#' @export

prediksi_energi <- function(data){

  data$Hari <- 1:nrow(data)

  model <- lm(Energi ~ Hari, data = data)

  predict(

    model,

    newdata = data.frame(

      Hari = max(data$Hari)+1

    )

  )

}
