#' @title Simpson's dominance index
#'
#' @description Computes Simpson's dominance index.
#'
#' @param x Vector of dimension S (number of species) with the number of individuals observed in each species, or the distribution frequencies of species. NA values are allowed.
#'
#' @return Simpson's dominance index.
#'
#' @seealso \link{dominance}, \link{simpson_E}
#'
#' @references
#' Arnaud Barat, Andreu Sansó, Maite Arilla-Osuna, Ruth Blasco, Iñaki Pérez-Fernández, Gabriel Cifuentes-Alcobenda, Rubén Llorente, Daniel Vivar-Ríos, Ella Assaf, Ran Barkai, Avi Gopher, & Jordi Rosell-Ardèvol (2026) <doi:10.1007/s10816-026-09802-3>.
#'
#' @examples
#' data(Qesem_s)
#' simpson_D(Qesem_s$HU)
#'
#' @export
simpson_D <- function(x){
  x <- check_x(x)
  p <- x/sum(x)
  return(sum(p^2))
}
