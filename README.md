# ConectaSertão
**Aplicativo educativo sobre internet, conectividade e segurança digital.**

## Sobre o projeto
O ConectaSertão é um aplicativo desenvolvido em Flutter com o objetivo de facilitar o acesso a informações sobre internet, conectividade e cidadania digital.

A proposta é apresentar conhecimentos sobre tecnologia de maneira simples e acessível, contribuindo para que os usuários compreendam melhor os recursos digitais e utilizem a internet com mais autonomia e segurança.

## Funcionalidades
O aplicativo conta com cinco áreas principais:

- **Início:** apresenta o aplicativo, seus recursos e o acompanhamento do progresso.
- **Aprender:** disponibiliza conteúdos educativos sobre internet, Wi-Fi, redes comunitárias, roteadores e fibra óptica.
- **Segurança Digital:** reúne orientações sobre proteção de dados, senhas, links suspeitos, atualizações e uso de redes públicas.
- **Quiz:** permite revisar os conhecimentos por meio de perguntas e respostas.
- **Glossário:** apresenta termos relacionados à internet e à conectividade, com suas respectivas definições.

## Tecnologias utilizadas
- Flutter
- Dart
- Material Design
- Visual Studio Code

## Identidade visual
A identidade visual utiliza azul-marinho, laranja e verde, com elementos inspirados na conectividade e no contexto do Sertão.

## Como executar o projeto
É necessário ter o Flutter instalado e configurado no computador.

1. Clone este repositório:
   ```bash
   git clone https://github.com/BiaOli10100/conecta-sertao.git
   ```

2. Acesse a pasta do projeto:
   ```bash
   cd conecta_sertao
   ```

3. Instale as dependências:
   ```bash
   flutter pub get
   ```

4. Execute o aplicativo:
   ```bash
   flutter run
   ```

## Gerar o APK
Para gerar a versão instalável do aplicativo para Android, execute:

```bash
flutter build apk --release
```

O arquivo será gerado em:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Organização do projeto
lib/
├── main.dart
├── app.dart
├── widgets.dart
├── dados/
│   ├── conteudos.dart
│   ├── dicas.dart
│   ├── quiz.dart
│   └── termos.dart
└── telas/
    ├── tela_principal.dart
    ├── tela_inicio.dart
    ├── tela_aprender.dart
    ├── tela_seguranca-digital.dart
    ├── tela_quiz.dart
    └── tela_busca_termo.dart

assets/
└── sertaoazul.png
```

## Objetivo
Contribuir para a inclusão e a educação digital por meio de conteúdos introdutórios que aproximem os usuários dos conhecimentos sobre internet, conectividade e uso seguro das tecnologias.