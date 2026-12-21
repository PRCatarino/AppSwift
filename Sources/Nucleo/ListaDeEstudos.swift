/// Um assunto a estudar.
public struct Topico: Identifiable, Equatable, Sendable {
    public let id: Int
    public let titulo: String
    /// Arquivo do repositório do Swift onde o assunto aparece, se houver.
    public let referencia: String?
    public var concluido: Bool

    public init(id: Int, titulo: String, referencia: String? = nil, concluido: Bool = false) {
        self.id = id
        self.titulo = titulo
        self.referencia = referencia
        self.concluido = concluido
    }
}

/// A lista de tópicos e as regras para mexer nela.
public struct ListaDeEstudos: Equatable, Sendable {
    public private(set) var topicos: [Topico]

    public init(topicos: [Topico] = []) {
        self.topicos = topicos
    }

    public var concluidos: Int {
        topicos.filter(\.concluido).count
    }

    /// Adiciona um tópico. Devolve `nil` se o título estiver vazio.
    @discardableResult
    public mutating func adicionar(_ titulo: String) -> Topico? {
        guard titulo.contains(where: { !$0.isWhitespace }) else { return nil }
        let proximoId = (topicos.map(\.id).max() ?? 0) + 1
        let novo = Topico(id: proximoId, titulo: titulo)
        topicos.append(novo)
        return novo
    }

    /// Marca ou desmarca um tópico. Não faz nada se o id não existir.
    public mutating func alternar(id: Int) {
        guard let indice = topicos.firstIndex(where: { $0.id == id }) else { return }
        topicos[indice].concluido.toggle()
    }
}

extension ListaDeEstudos {
    public static let inicial = ListaDeEstudos(topicos: [
        Topico(id: 1, titulo: "Optional: valor que pode faltar", referencia: "stdlib/public/core/Optional.swift"),
        Topico(id: 2, titulo: "Array: listas", referencia: "stdlib/public/core/Array.swift"),
        Topico(id: 3, titulo: "Dictionary: chave e valor", referencia: "stdlib/public/core/Dictionary.swift"),
        Topico(id: 4, titulo: "Result: sucesso ou erro", referencia: "stdlib/public/core/Result.swift"),
        Topico(id: 5, titulo: "Codable: ler e gravar dados", referencia: "stdlib/public/core/Codable.swift"),
    ])
}
