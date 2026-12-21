# AppSwift

App de iPhone para aprender Swift: uma lista de tópicos de estudo.

| Pasta | O que é |
|---|---|
| `Sources/AppSwift` | Telas em SwiftUI (só iPhone/Mac) |
| `Sources/Nucleo` | Regras do app em Swift puro (roda no Windows) |
| `Sources/aula01` | Primeira aula, no terminal |
| `Tests/NucleoTests` | Testes das regras |
| `project.yml` | Receita do projeto do Xcode |
| `ref/swift` | Partes do repositório swiftlang/swift, versão 6.4.4, só para leitura |

`ref/swift` é o código do compilador e da biblioteca padrão. O app não depende dele.
SwiftUI não está lá: é da Apple e vem com o Xcode.

## Etapa 1: aprender a linguagem no Windows

1. Ative o Modo de Desenvolvedor nas configurações do Windows.
2. Instale as ferramentas C++ e o Swift ([instruções oficiais](https://www.swift.org/install/windows/winget/)):

```powershell
winget install --id Microsoft.VisualStudio.2022.Community --exact --force --custom "--add Microsoft.VisualStudio.Component.Windows11SDK.22621 --add Microsoft.VisualStudio.Component.VC.Tools.x86.x64 --add Microsoft.VisualStudio.Component.VC.Tools.ARM64" --source winget
winget install --id Swift.Toolchain -e --source winget
```

3. Em um terminal novo, dentro desta pasta:

```powershell
swift run aula01
swift test
```

## Etapa 2: colocar no iPhone, sem Mac

O GitHub empresta um Mac para compilar. A receita está em `.github/workflows/gerar-ipa.yml`.

1. No GitHub, abra **Actions > Gerar app do iPhone > Run workflow**.
2. Quando terminar, baixe `AppSwift-ipa` na página da execução e extraia o `AppSwift.ipa`.
3. No Windows, instale o [Sideloadly](https://sideloadly.io/). Ele pede o iTunes e o iCloud
   baixados do site da Apple, não os da Microsoft Store.
4. Ligue o iPhone no cabo, arraste o `.ipa` para o Sideloadly e entre com seu Apple ID.
5. No iPhone, confie no seu Apple ID em **Ajustes > Geral > VPN e Gerenciamento de Dispositivo**
   e ative o Modo de Desenvolvedor em **Ajustes > Privacidade e Segurança**.

Com Apple ID gratuito, o app vale 7 dias e depois precisa ser instalado de novo.

Alternativa: [xtool](https://github.com/xtool-org/xtool) no WSL (`xtool.yml` já está pronto).
