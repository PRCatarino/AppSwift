import Nucleo

// `let` não muda; `var` muda.
var lista = ListaDeEstudos.inicial

lista.alternar(id: 1)
lista.adicionar("Minha primeira tela em SwiftUI")

for topico in lista.topicos {
    let marca = topico.concluido ? "x" : " "
    print("[\(marca)] \(topico.titulo)")

    // `referencia` é um Optional: só entra no `if` quando existe valor.
    if let arquivo = topico.referencia {
        print("     ref/swift/\(arquivo)")
    }
}

print("\(lista.concluidos) de \(lista.topicos.count) concluídos")

// Exercício: crie em ListaDeEstudos uma função `remover(id:)` e chame-a aqui.
