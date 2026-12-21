import Testing
@testable import Nucleo

@Test func adicionaComIdNovo() {
    var lista = ListaDeEstudos.inicial
    let novo = lista.adicionar("SwiftUI")
    #expect(novo?.id == 6)
    #expect(lista.topicos.count == 6)
}

@Test func recusaTituloVazio() {
    var lista = ListaDeEstudos()
    #expect(lista.adicionar("   ") == nil)
    #expect(lista.topicos.isEmpty)
}

@Test func alternaConclusao() {
    var lista = ListaDeEstudos.inicial
    lista.alternar(id: 1)
    #expect(lista.concluidos == 1)
    lista.alternar(id: 1)
    #expect(lista.concluidos == 0)
}
