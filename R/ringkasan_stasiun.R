#' Ringkasan Operasional per Stasiun
#'
#' @param data Data transaksi EV charging
#'
#' @return Ringkasan tiap stasiun
#'
#' @export

ringkasan_stasiun <- function(data){

  data |>
    dplyr::group_by(Station) |>
    dplyr::summarise(

      Total_Energi = sum(Energi),

      Total_Transaksi = dplyr::n(),

      .groups = "drop"

    )

}
