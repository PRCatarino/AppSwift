#if canImport(SwiftUI)
import Nucleo
import SwiftUI

struct ContentView: View {
    // @State: quando `lista` muda, o SwiftUI redesenha a tela.
    @State private var lista = ListaDeEstudos.inicial
    @State private var novoTitulo = ""

    var body: some View {
        NavigationStack {
            List {
                Section("\(lista.concluidos) de \(lista.topicos.count) concluídos") {
                    ForEach(lista.topicos) { topico in
                        Button {
                            lista.alternar(id: topico.id)
                        } label: {
                            Label(
                                topico.titulo,
                                systemImage: topico.concluido ? "checkmark.circle.fill" : "circle"
                            )
                        }
                    }
                }

                Section("Novo tópico") {
                    TextField("O que estudar?", text: $novoTitulo)
                        .onSubmit(adicionar)
                    Button("Adicionar", action: adicionar)
                }
            }
            .navigationTitle("Aprendendo Swift")
        }
    }

    private func adicionar() {
        if lista.adicionar(novoTitulo) != nil {
            novoTitulo = ""
        }
    }
}
#endif
