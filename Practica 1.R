# Primer ejemplo
Vector_1=c(12,21,25,1,6,86,23,42)

"""
# Aplicar las siguientes funciones:
- sum()
- min()
- max()
- mean()
- length()
"""

sprintf("La suma es %d", sum(Vector_1))
sprintf("El minimo es %d", min(Vector_1))
sprintf("El máximo es %d", max(Vector_1))
sprintf("El promedio es %d", mean(Vector_1))
sprintf("El largo es %d", length(Vector_1))

"""
que hacen las siguientes funciones y dar dos ejemplos de cada uno
- seq()
- rep()
"""

?seq


seq(1, 20, 1) # Seq retorna un vector con inicio, fin, salto

seq(2) # Seq fin

seq(10, 20) # Seq inicio, fin

seq(7, 100, 7) # Seq inicio, fin, salto

seq(0, 1, length.out = 5) # Define el salto como tamaño fijo

seq_along(along.with = Vector_1) # Seq inicio = 1 hasta fin = len(v)

?rep

rep(max(Vector_1), 2) # repetimos 2 veces el máx del vector

