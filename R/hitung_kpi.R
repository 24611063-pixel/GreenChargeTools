#' Menghitung KPI Operasional
#'
#' @param data Data transaksi EV charging
#'
#' @return Ringkasan KPI
#'
#' @export

hitung_kpi <- function(data){

  data.frame(

    Total_Energi = sum(data$Energi),

    Total_Pendapatan = sum(data$Pendapatan),

    Jumlah_Transaksi = nrow(data),

    Jumlah_Stasiun = dplyr::n_distinct(data$Station)

  )

}
