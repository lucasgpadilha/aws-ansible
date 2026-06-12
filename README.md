# 🔧 Portfolio Server Configuration

Ansible playbooks para configuração do servidor do portfólio na AWS.

## O que faz

- Instala e configura **Caddy** como web server
- Cria estrutura de diretórios para o site
- Configura updates automáticos de segurança
- Deploy do placeholder page

## Pré-requisitos

- [Ansible](https://docs.ansible.com/ansible/latest/installation_guide/) >= 2.14
- Acesso SSH ao servidor (key pair configurada no Terraform)

## Uso

```bash
# Configurar servidor completo
ansible-playbook playbooks/site.yml

# Testar conectividade
ansible portfolio -m ping
```

## Estrutura

```
.
├── ansible.cfg
├── inventory/
│   └── hosts
├── playbooks/
│   └── site.yml
└── README.md
```

## Relacionado

- [aws-terraform](https://github.com/lucasgpadilha/aws-terraform) — Provisionamento da infraestrutura
