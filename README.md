# Desenvolvimento para Web - Cadastro de Clientes

## Descrição do projeto

Projeto simples em HTML, CSS e JSP para a disciplina de Desenvolvimento para Web.

O objetivo foi fornecer um formulário de cadastro de clientes e gravar esses dados em um banco de dados MySQL usando JSP e Tomcat.

### Arquivos do projeto

- `cadastro.html`
  - Página HTML com formulário para cadastro de clientes.
  - Contém campos: `nome`, `senha`, `email`, `telefone`.
  - Envia os dados via `POST` para `cadastro.jsp`.

- `style.css`
  - Estilos CSS usados por `cadastro.html`.
  - Define layout, cores e espaçamento do formulário.

- `cadastro.jsp`
  - Página JSP que recebe os parâmetros enviados pelo formulário.
  - Abre conexão JDBC com MySQL.
  - Insere os dados na tabela `clientes` do banco `loja`.

## Contexto do desenvolvimento

A proposta da atividade era:

1. Criar uma página HTML com formulário de cadastro de clientes e formatá-la com CSS.
2. Criar uma página JSP com formulário de cadastro de clientes (código, nome, senha, email, telefone) e submeter os dados a gravação em MySQL.

Neste projeto, o front-end é `cadastro.html` e o processamento de inserção do cliente é feito em `cadastro.jsp`.

### Funcionamento atual

- `cadastro.html` exibe o formulário de cadastro.
- Quando o usuário clica em "Cadastrar", os dados são enviados para `cadastro.jsp`.
- `cadastro.jsp` lê os parâmetros:
  - `nome`
  - `senha`
  - `email`
  - `telefone`
- O JSP usa JDBC para conectar ao banco e executar o INSERT:
  - `INSERT INTO clientes(nome, senha, email, telefone) VALUES (?, ?, ?, ?)`
- Em caso de sucesso, exibe a mensagem: `Cliente cadastrado com sucesso!`
- Em caso de erro, exibe a mensagem de exceção.

> Observação: o projeto atual não inclui o campo `codigo` no formulário HTML/JSP. Para atender integralmente ao enunciado, basta adicionar o campo `codigo` no formulário e na tabela, e ajustar o SQL e o JSP.

## Estrutura do banco de dados

O projeto espera:

- Banco: `loja`
- Tabela: `clientes`
- Colunas usadas no JSP:
  - `nome`
  - `senha`
  - `email`
  - `telefone`

### Criação de banco e tabela MySQL

```sql
CREATE DATABASE loja;
USE loja;

CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    senha VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    telefone VARCHAR(20) NOT NULL
);
```

### Usuário MySQL usado no projeto

O JSP está configurado para conectar com:

- usuário: `webuser`
- senha: `""` (vazio)

Criação do usuário:

```sql
CREATE USER 'webuser'@'localhost' IDENTIFIED BY '';
GRANT ALL PRIVILEGES ON loja.* TO 'webuser'@'localhost';
FLUSH PRIVILEGES;
```

## Dependências necessárias

- Java JDK 8 ou superior
- Apache Tomcat (9, 10 ou equivalente)
- MySQL
- Driver JDBC do MySQL (`mysql-connector-java-x.x.x.jar`)

O driver JDBC deve ser copiado para a pasta `lib` do Tomcat.

## Configuração no Windows

1. Instalar JDK:
   - Baixar e instalar o Java JDK 8, 11 ou superior.
   - Configurar `JAVA_HOME` para o diretório do JDK.
   - Adicionar `%JAVA_HOME%\bin` ao `PATH`.

2. Instalar Tomcat:
   - Baixar Apache Tomcat em https://tomcat.apache.org/
   - Extrair o Tomcat em uma pasta, por exemplo `C:\apache-tomcat-9.0.x`.

3. Instalar MySQL:
   - Baixar MySQL Community Server em https://dev.mysql.com/downloads/mysql/
   - Instalar e configurar senha de root.

4. Configurar banco de dados:
   - Abra o MySQL Workbench ou use o terminal MySQL.
   - Execute os comandos SQL para criar o banco `loja`, a tabela `clientes` e o usuário `webuser`.

5. Configurar driver JDBC:
   - Baixar `mysql-connector-java` do site oficial ou Maven.
   - Copiar o arquivo JAR para `C:\apache-tomcat-9.0.x\lib\`.

6. Copiar os arquivos do projeto para o Tomcat:
   - Crie uma pasta de aplicação, por exemplo:
     `C:\apache-tomcat-9.0.x\webapps\cadastroClientes\`
   - Copie `cadastro.html`, `cadastro.jsp` e `style.css` para essa pasta.

7. Iniciar o Tomcat:
   - Execute `startup.bat` em `C:\apache-tomcat-9.0.x\bin`.

8. Acessar a aplicação:
   - Abra o navegador e acesse:
     `http://localhost:8080/cadastroClientes/cadastro.html`

## Configuração no macOS

1. Instalar JDK:
   - Instale via Homebrew:
     `brew install openjdk@17`
   - Configure o `JAVA_HOME` em `~/.zshrc` ou `~/.bash_profile`:
     `export JAVA_HOME="/usr/local/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home"`

2. Instalar Tomcat:
   - Instale via Homebrew ou baixe a versão oficial.
     `brew install tomcat`
   - Se usar o Tomcat do Homebrew, a pasta estará em `/usr/local/Cellar/tomcat/<versão>/libexec`.

3. Instalar MySQL:
   - Instale via Homebrew:
     `brew install mysql`
   - Inicie o serviço:
     `brew services start mysql`

4. Configurar banco de dados:
   - Execute `mysql -u root` e crie o banco e tabela com os comandos acima.
   - Crie o usuário `webuser` com senha vazia ou ajuste o JSP para usar outra conta.

5. Configurar driver JDBC:
   - Baixe `mysql-connector-java` e copie o JAR para o diretório `lib` do Tomcat.
   - Exemplo Homebrew Tomcat: `/usr/local/Cellar/tomcat/<versão>/libexec/lib/`

6. Copiar os arquivos do projeto para o Tomcat:
   - Copie `cadastro.html`, `cadastro.jsp` e `style.css` para o diretório da aplicação, por exemplo:
     `/usr/local/Cellar/tomcat/<versão>/libexec/webapps/cadastroClientes/`

7. Iniciar Tomcat:
   - Use o script `catalina.sh` dentro de `bin`:
     `/usr/local/Cellar/tomcat/<versão>/libexec/bin/catalina.sh start`

8. Acessar a aplicação:
   - Navegue em:
     `http://localhost:8080/cadastroClientes/cadastro.html`

## Notas importantes

- Se o MySQL usar senha no usuário, atualize `senhaBanco` em `cadastro.jsp`.
- Se o banco estiver em outra porta ou host, atualize a URL JDBC:
  - `jdbc:mysql://localhost:3306/loja`
- Mantenha o `mysql-connector-java` compatível com a versão do MySQL.
- Se o Tomcat não iniciar, verifique os logs em `logs/catalina.out`.

## Como testar

1. Acesse `cadastro.html` no navegador.
2. Preencha `Nome`, `Senha`, `Email`, `Telefone`.
3. Clique em `Cadastrar`.
4. Se tudo estiver correto, verá a mensagem de sucesso.
5. Verifique os registros no MySQL:

```sql
SELECT * FROM clientes;
```
