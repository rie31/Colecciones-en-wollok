object ejemplo {
  const lista=[]
  const listaNumerica=[3,1,4,2,7,6,9]
  const listaString= ["Hola", "Mundo"]
/*  MENSAJES SIN EFECTO (CONSULTAS) */
  // Para conocer el tamaño de una coleccion
  method mostrarLista() {
    return lista
  }
  method tamaño() {
    return lista.size()
  }
  // Para saber si esta vacia
  method estaVacia() {
    return lista.isEmpy()
  }
  // Para saber si un elemento esta incluido o no 
  method tieneElemento(elemento) {
    return lista.contains(elemento)
  }
  //Para convertir una lista conjunto o viceversa aunque se desconozca si es lista o conjunto
  method convertirAConjunto() {
    return lista.asSet() //Lista a conjunto
  }
  method convertirALista() {
        return lista.asList() //Conjunto a lista
    }
  //Devuelve la suma de todos los objetos de la coleccion, deben ser numericos
  method sumar(){
    return listaNumerica.sum()
  }
  //Aplica una transformacion a cada objeto de la coleccion y luego los suma
  method suma(){
    return listaString.sum({l => l.length()}) //Para saber la cantidad de caracteres totales de la coleccion
  }
  //Devuelve el minimo elemento de la lista
  method minimoElemento() {
    return listaNumerica.min()
  }
  //Transforma cada objeto y leugo calcula el minimo
  method minElemento() {
    return listaString.min({l => l.length()}) //Para saber la palabra mas corta de la coleccion
  }
  //Devuelve el maximo de los objetos los mismos deben ser comparables
  method maximoElemento() {
    return listaNumerica.max()
  }
  //Transforma cada objeto y leugo calcula el maximo
  method maxElemento() {
    return listaString.max({l => l.length()}) //Para saber la palabra mas larga de la coleccion
  }
  //Devuelve un objeto cualquiera contenido en la coleccion
  method unObjetoCualquiera() {
    return lista.anyOne()
  }
  //Devuelve la cantidad de objetos que cumplen una condicion
  method numerosMayoresADiez() {
    return listaNumerica.count({numero => numero>10})
  }
 //Busca un objeto y si no lo encuentra muestra otro
 method buscarUnObjeto(){
    return listaNumerica.findOrDefault({numero => numero>10}, 1)
 }
 method buscarOtroObjeto() {
   return listaNumerica.findOrElse({elemento => elemento>10}, {=> fideos.peso()})
 }
 
 //Devuelve cantidad de veces que esta el elemento en la coleccion
 method cantidadDeVecesElemento() {
   return lista.occurrencesOf(plancha)
 }
 //Concatenacion de colecciones
 method concatenacion(){
    return [6,7] + [8,9]
 }
 //Igualdad de colecciones
 method igualdad() {
   return [1,2] == [1,3]
 }
 //Para obtener una coleccion dentro de una coleccion
 method coleccionDentroColeccion(){
    const unaLista= [[10,22], [4,7]]
    return unaLista.flatten()
 }
 //Obtener un elemento en una posicion determinada
 method obtenerElementoEnPosicionIndicada() {
   return lista.get(0)
 }
 //Para acceder el primer (first) o ultimo elemento (last)
 method obtenerPrimerElemento() {
   return lista.first()
 } 
 method obtenerUltimoElemento() {
   return lista.last()
 }
 //Obtener una sublista con los elementos entre dos posiciones
 method obtenerElementosEntreDosPosiciones() {
   return listaNumerica.subList(2,5)
 }
 //Obtener los primeros n elementos de una lista
 method primerosElementos() {
   return listaNumerica.take(3)
 }
 //Obtener todos los elementos descartando los primeros n elementos
 method elementosDescartandoN(){
    return listaNumerica.drop(2)
 }
 //Mismos elementos pero en orden inverso
 method listaEnReversa(){
    return listaNumerica.reverse()
 }
/*  MENSAJES CON EFECTO (ORDENES) */
  //Agregar un elemento a una coleccion
  method agregarElemento(elemento) {
    lista.add(elemento)
   }
 //Agregar varios elementos a la vez 
   method agregarElementos(elementos) {
     lista.addAll(elementos)
   }
   //Para probarlo debo colocar ejemplo.agregarElemento([1,2,3])
  //Eliminar un elemento
  method eliminarElemento(elemento) {
    lista.remove(elemento)
  }
  //Eliminar varios elementos 
  method eliminarElementos(elementos) {
    lista.removeAll(elementos)
  }
  //Elimina todos los objetos de la coleccion
  method borrarTodosLosElementos() {
    lista.clear()
  }
  //Reordenar elementos de una lista
  method ordenarElementos(){
    listaNumerica.sortBy({a,b => a<b})
    return listaNumerica
  }
/* COMANDO  ForEACH*/

/*  CONDICIONES */
 //Para saber si un objeto de la coleccion cumple una condicion
 method hayArtefacto() {
   return lista.any({l => l.esArtefacto()})
 }
 //Todos cumplen la condicion
 method todosSonArtefactos() {
   return lista.all({l => l.esArtefacto()})
 }
    //Para obtener un objeto que cumpla una condicion
    method encontrarArtefacto() {
    return lista.find({l => l.esArtefacto()}) //Muestra el primer elemento que esta en la lista
    }
    //Obtener una lista o subconjunto de la coleccion que cumpla una condicion
    method listaDeArtefactos() {
    return lista.filter({l => l.esArtefacto()})
    }
/* TRANSFORMERS */
 //Se utilizan para obtener un objeto a partir de otro
 method listaDeNumeros() {
   return listaNumerica.map({unNum => unNum * 2}) //Convierte los numeros de la coleccion en su doble
 } 
}

object plancha {
  method esArtefacto() = true
  method esComida() = false 
  method peso() = 70 
}
object heladera {
  method esArtefacto() = true
  method esComida() = false 
  method peso() = 100
}
object fideos {
  method esArtefacto() = false
  method esComida() = true 
  method peso() = 20 
}
object carne {
  method esArtefacto() = false
  method esComida() = true  
  method peso() = 10
}