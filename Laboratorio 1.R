# Cargar los siguientes vectores y formar un data.frame llamado “Datos”:
Alumno=c("Juan","Pedro","Maria","Lucia","Tomas","Agustin","Martin","Clara","Carlos","Paula")
Nota_1=c(10,8,9,7,8,5,7,8,4,9)
Nota_2=c(9,8,10,7,7,7,6,5,8,9)
Nota_3=c(10,9,8,8,6,7,8,6,5,8)

Datos = data.frame(Alumno, Nota_1, Nota_2, Nota_3)

Datos

# Calcular el promedio de las notas para todos los alumnos.

nota_promedio = mean(cbind(Nota_1, Nota_2, Nota_3)) # cbind une arrays

sprintf("El promedio de notas es: {}", nota_promedio)

"""
Investigar que hacen las siguientes funcione y aplicarlas sobre el conjunto de datos:
- dim() - class()
- nrow() - str()
- ncol() - head()
- View() - unique()
"""
# dim muestra la dimension del data set
dim(Datos) # Ej: 10 4. Significa que hay 10 filas y 4 columnas

# class retorna la clase que es x
class(Datos)          # data.frame
class(Datos$Alumno)   # character
class(Datos$Nota_1)   # numeric

# nrow devuelve la cantidad de filas
nrow(Datos)

# ncol devuelve la cantidad de columnas
ncol(Datos)

# View muestra la tabla y muestra los histogramas de las variables cuantitativas
View(Datos)

# str
str(Datos) # Muestra como cadena la información

# head devuelve los n registros primeros
head(Datos) # Muestra todos
head(Datos, 1) # El 1°
head(Datos, 4) # El 1°, 2°, 3°, 4°

?head

# unique muestra las filas unicas o no repetidas
unique(Datos)

### ------------------------- PARTE 2 ------------
# Crear la siguiente lista:
Lista_1<-list(c(1:10),c("a","b","c"),Datos)

# Mostrar el primer elemento de la lista y calcular cuantos registros tiene.
# Extraer directamente el contenido del primer elemento
primero <- Lista_1[[1]]

# Imprimir todo formateado y limpio en consola
cat(sprintf("El primer elemento es: %s\nQue tiene: %d registros\n", 
            paste(primero, collapse = ", "), 
            length(primero)))

# Que tiene el tercer elemento de la lista?
sprintf("El tercer elemento es: %d", primero[3])

# Guardar el tercer elemento de la lista en un dataframe llamado Datos_2.
Datos_2 = Lista_1[[3]]

# Crear una columna llamada Total, que sea las sumas de cada nota.
Datos_2$Total <- Datos_2$Nota_1 + Datos_2$Nota_2 + Datos_2$Nota_3
Datos_2

# Correr la siguiente sintaxis
Datos_iris=iris
Datos_iris

# Visualizar los 10 primeros registros
head(Datos_iris, 10)

# Cuantos registros tiene el conjunto Datos_iris? Y columnas?
sprintf("El conjunto tiene %d registros y %d columnas", nrow(Datos_iris), ncol(Datos_iris))

# Cuantos valores distintos toma la columna “Species”?
length(unique(Datos_iris$Species))

Datos_iris
# Calcular el promedio de las 4 primeras columnas
sprintf("Promedio de las primeras columnas: %f", mean(cbind(
  Datos_iris$Sepal.Length,
  Datos_iris$Sepal.Width,
  Datos_iris$Petal.Length,
  Datos_iris$Petal.Width
)))
