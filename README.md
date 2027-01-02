
# ☁️ Site Estático na AWS com Terraform e GitHub Actions

![AWS](https://img.shields.io/badge/AWS-Cloud-orange?logo=amazonaws)
![Amazon S3](https://img.shields.io/badge/Amazon_S3-Storage-red?logo=amazons3)
![CloudFront](https://img.shields.io/badge/CloudFront-CDN-blue?logo=amazonaws)
![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-CI%2FCD-2088FF?logo=githubactions)

## 📌 Sobre o Projeto

Este é meu primeiro projeto prático utilizando serviços da Amazon Web Services (AWS), com o objetivo de aplicar os conhecimentos adquiridos durante meus estudos em computação em nuvem.

A proposta é desenvolver e hospedar um site estático utilizando Amazon S3 e CloudFront, provisionando a infraestrutura com Terraform e implementando um processo de CI/CD com GitHub Actions.

O projeto faz parte da minha jornada de aprendizado em Cloud Computing, buscando desenvolver habilidades práticas com serviços AWS, infraestrutura como código e automação.

## 🏗️ Arquitetura

A arquitetura utiliza serviços da AWS para armazenamento, distribuição e disponibilização de um site estático, com provisionamento da infraestrutura por meio do Terraform.

### Diagrama da Arquitetura

![Diagrama da Arquitetura AWS](docs/architecture.png)

### Componentes da Arquitetura

- **Amazon S3:** armazenamento dos arquivos do site estático e do estado remoto do Terraform.
- **Amazon CloudFront:** distribuição de conteúdo e entrega do site aos usuários por HTTPS.
- **Origin Access Control (OAC):** controle de acesso seguro entre CloudFront e S3.
- **Terraform:** provisionamento e gerenciamento da infraestrutura como código (IaC).
- **GitHub Actions:** automação da execução do Terraform por meio de workflows.
- **GitHub Repository:** armazenamento dos arquivos do projeto e dos workflows de automação.
- **GitHub Secrets:** armazenamento seguro das credenciais AWS utilizadas pelo GitHub Actions.
- **Usuário:** visitante que acessa o site por meio do navegador.

## 🛠️ Tecnologias Utilizadas

| Tecnologia | Finalidade |
|---|---|
| Amazon S3 | Armazenamento dos arquivos do site |
| Amazon CloudFront | Distribuição de conteúdo |
| AWS IAM | Gerenciamento de permissões |
| Origin Access Control | Acesso seguro do CloudFront ao S3 |
| Terraform | Infraestrutura como código (IaC) |
| GitHub Actions | Automação de CI/CD |
| Git e GitHub | Versionamento e gerenciamento do código |

## ⚙️ Fluxo de Funcionamento

O fluxo de funcionamento do projeto segue as seguintes etapas:

1. Desenvolvimento ou atualização dos arquivos do site.
2. Envio das alterações para o repositório no GitHub.
3. GitHub Actions inicia automaticamente o workflow configurado.
4. O processo de deploy publica os arquivos no Amazon S3.
5. Amazon CloudFront distribui o conteúdo aos usuários.
6. Os usuários acessam o site por meio do endereço disponibilizado pelo CloudFront.

## 📂 Estrutura do Projeto

```text
aws-static-website-terraform/
│
├── .github/
│   └── workflows/
│       └── deploy.yml
│
├── docs/
│   ├── architecture.png
│   └── screenshots/
│       ├── s3-bucket.png
│       ├── cloudfront.png
│       ├── terraform-apply.png
│       ├── github-actions.png
│       ├── website.png
│       └── security-oac.png
│
├── terraform/
│   ├── cloudfront.tf
│   ├── locals.tf
│   ├── outputs.tf
│   ├── provider.tf
│   ├── s3.tf
│   ├── variables.tf
│   └── versions.tf
│
├── website/
│   ├── index.html
│   ├── style.css
│
├── .gitignore
└── README.md
```

*Estrutura ilustrativa, que será atualizada conforme a implementação final.*

## 🚀 Como Executar

### Pré-requisitos

- Conta na AWS.
- AWS CLI instalada e configurada.
- Terraform instalado.
- Git instalado.
- Conta no GitHub.

### 1. Clonar o repositório

```bash
git clone https://github.com/igabrielaurelio/aws-static-website-terraform.git

cd aws-static-website-terraform
```

### 2. Acessar o diretório do Terraform

```bash
cd terraform
```

### 3. Inicializar o Terraform

```bash
terraform init
```

### 4. Validar a configuração

```bash
terraform validate
```

### 5. Visualizar o plano de execução

```bash
terraform plan
```

### 6. Provisionar a infraestrutura

```bash
terraform apply
```

Após a confirmação, o Terraform executará as operações necessárias para provisionar os recursos definidos nos arquivos de configuração.

**Observação:** os comandos e caminhos poderão ser ajustados conforme a implementação final. A execução pode gerar custos na AWS.

## 🔄 CI/CD com GitHub Actions

O projeto prevê a utilização do GitHub Actions para automatizar o processo de publicação do site.

O fluxo de automação contempla:

1. Identificação de alterações no repositório.
2. Execução do workflow configurado.
3. Autenticação com a AWS.
4. Envio dos arquivos do site para o Amazon S3.
5. Invalidação do cache do CloudFront, quando configurada.

O objetivo é facilitar futuras atualizações do site sem a necessidade de realizar manualmente todas as etapas de publicação.

## 📸 Evidências do Projeto

Esta seção apresenta registros visuais da implementação e do funcionamento dos recursos utilizados.

### Amazon S3

Bucket responsável pelo armazenamento dos arquivos do site.

![Amazon S3](docs/screenshots/s3-bucket.png)

### Amazon CloudFront

Distribuição responsável pela entrega do conteúdo aos usuários.

![Amazon CloudFront](docs/screenshots/cloudfront.png)

### Terraform

Registro do provisionamento da infraestrutura por meio do Terraform.

![Terraform Apply](docs/screenshots/terraform-apply.png)

### GitHub Actions

Execução do workflow de automação e publicação do site.

![GitHub Actions](docs/screenshots/github-actions.png)

### Site publicado

Resultado final do projeto, com o site acessível por meio do CloudFront.

![Site publicado](docs/screenshots/website.png)

### Segurança e controle de acesso

Configurações de segurança, incluindo o acesso do CloudFront ao bucket S3 por meio do OAC.

![Segurança e OAC](docs/screenshots/security-oac.png)

## 📚 Dificuldades e Aprendizados

Durante o desenvolvimento deste projeto, serão explorados conceitos e práticas relacionados a:

- Criação e configuração de recursos na AWS.
- Armazenamento de arquivos utilizando Amazon S3.
- Distribuição de conteúdo com Amazon CloudFront.
- Configuração de acesso privado ao bucket S3.
- Gerenciamento de permissões utilizando AWS IAM.
- Organização e reutilização de configurações Terraform.
- Provisionamento de infraestrutura como código (IaC).
- Automação de processos com GitHub Actions.
- Integração entre GitHub e serviços AWS.
- Identificação e resolução de problemas na infraestrutura.

## 🎓 Certificações AWS

- AWS Certified Cloud Practitioner (CLF-C02).
- AWS Certified AI Practitioner (AIF-C01).

## 👨‍💻 Autor

**Gabriel**

Bacharel em Sistemas de Informação, AWS Certified e interessado em computação em nuvem, infraestrutura de TI e automação.

- [LinkedIn](https://linkedin.com/in/igabrielaurelio)
- [GitHub](https://github.com/igabrielaurelio)
