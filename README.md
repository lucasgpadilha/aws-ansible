# 🔧 Portfolio Server Configuration

Ansible playbooks para configuração do servidor do portfólio na AWS.

## O que faz

- Instala e configura **Caddy** como web server
- **HTTPS automático** com Let's Encrypt (lucaspadilha.com + www)
- Cria estrutura de diretórios para o site
- Configura updates automáticos de segurança
- Deploy do placeholder page

## Pré-requisitos

- [Ansible](https://docs.ansible.com/ansible/latest/installation_guide/) >= 2.14
- Acesso SSH ao servidor (key pair configurada no Terraform)

## Uso

```bash
# Gerar inventory dinâmico a partir do Terraform
./scripts/generate-inventory.sh ../aws-terraform

# Configurar servidor completo
ansible-playbook playbooks/site.yml

# Testar conectividade
ansible portfolio -m ping
```

## CI/CD

O playbook é executado automaticamente via GitHub Actions em push na `main`.

| Secrets | Descrição |
|---------|-----------|
| `AWS_ACCESS_KEY_ID` | AWS access key |
| `AWS_SECRET_ACCESS_KEY` | AWS secret key |
| `SSH_PRIVATE_KEY` | Chave privada SSH |

## Estrutura

```
.
├── .github/workflows/ansible.yml
├── ansible.cfg
├── inventory/
│   └── hosts
├── playbooks/
│   └── site.yml
├── scripts/
│   └── generate-inventory.sh
└── README.md
```

## Relacionado

- [aws-terraform](https://github.com/lucasgpadilha/aws-terraform) — Provisionamento da infraestrutura
- [lucaspadilhacom](https://github.com/lucasgpadilha/lucaspadilhacom) — Site Astro
