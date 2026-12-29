// Bases de datos: relacional o no relacional
// Entrada: https://www.maquinasvirtuales.eu/pizarra/bases-de-datos/01-relacional-vs-no-relacional.html
// Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.

// mongosh: un pedido con el cliente y las líneas dentro
db.pedidos.insertOne({
  cliente: { id: 1, nombre: "Ana", ciudad: "Madrid" },
  lineas: [ { producto: "teclado", unidades: 1 } ],
  total: 29.9
})

db.pedidos.find({ "cliente.ciudad": "Madrid" })
