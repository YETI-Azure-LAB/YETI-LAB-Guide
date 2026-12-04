# YETI — Software Startup in a Day

**Build. Secure. Deploy. Operate. Pitch.**

## Mission

Build a software startup in a single day and publish a fully functional Progressive Web App on Microsoft Azure.

Six independent startups, each consisting of five team members, transform a business idea into a working cloud-based software product.

## Learning Objectives

- Understand Microsoft Azure as a global hyperscaler.
- Apply cloud computing models: IaaS, PaaS and SaaS.
- Compare CAPEX, OPEX and cloud operating costs.
- Design a secure three-tier cloud architecture.
- Use GitHub as the Single Source of Truth.
- Collaborate through Agile software development using Scrum.
- Develop and deploy a Progressive Web App.
- Practice entrepreneurship and concise product presentation.

## Workshop Parameters

| Parameter | Value |
|---|---|
| Startups | 6 |
| Team Members | 5 per startup |
| Participants | 30 |
| Sprint Duration | 1 day |
| Cloud Platform | Microsoft Azure |
| Development Platform | GitHub |
| Development Framework | Scrum |
| Deliverable | Published Progressive Web App |
| Final Pitch | 3 minutes |

## Target Architecture

```mermaid
flowchart TB
    Users[Internet Users and Smartphones] -->|HTTPS| PublicIP[Frontend Public IP]
    GitHub[GitHub<br/>Single Source of Truth] -->|Version control and deployment| Frontend
    subgraph RG[Azure Resource Group]
        Blob[Azure Blob Storage<br/>CSS, images and icons]
        NAT[NAT Gateway<br/>Outbound connectivity]
        subgraph VNet[Azure Virtual Network]
            subgraph FrontendSubnet[Frontend Subnet]
                FrontendNSG[Frontend NSG]
                Frontend[Linux Frontend VM<br/>NGINX / Progressive Web App]
            end
            subgraph BackendSubnet[Backend Subnet]
                BackendNSG[Backend NSG]
                Backend[Linux Backend VM<br/>REST API]
            end
            subgraph DatabaseSubnet[Database Subnet]
                DatabaseNSG[Database NSG]
                Database[Linux Database VM<br/>PostgreSQL]
            end
        end
    end
    PublicIP -->|HTTPS| Frontend
    Frontend -->|Static assets| Blob
    Frontend -->|Internal API communication| Backend
    Backend -->|Internal database communication| Database
    Frontend --> NAT
    Backend --> NAT
    Database --> NAT
```

Backend and database servers remain private and have no public IP addresses.

## Startup Directory

| Startup | Repository | GitHub Project |
|---|---|---|
| Team 01 | [YETI-StartUp-01](https://github.com/YETI-Azure-LAB/YETI-StartUp-01) | [YETI-StartUp-01 Project](https://github.com/orgs/YETI-Azure-LAB/projects/1) |
| Team 02 | [YETI-StartUp-02](https://github.com/YETI-Azure-LAB/YETI-StartUp-02) | [YETI-StartUp-02 Project](https://github.com/orgs/YETI-Azure-LAB/projects/2) |
| Team 03 | [YETI-StartUp-03](https://github.com/YETI-Azure-LAB/YETI-StartUp-03) | [YETI-StartUp-03 Project](https://github.com/orgs/YETI-Azure-LAB/projects/3) |
| Team 04 | [YETI-StartUp-04](https://github.com/YETI-Azure-LAB/YETI-StartUp-04) | [YETI-StartUp-04 Project](https://github.com/orgs/YETI-Azure-LAB/projects/4) |
| Team 05 | [YETI-StartUp-05](https://github.com/YETI-Azure-LAB/YETI-StartUp-05) | [YETI-StartUp-05 Project](https://github.com/orgs/YETI-Azure-LAB/projects/5) |
| Team 06 | [YETI-StartUp-06](https://github.com/YETI-Azure-LAB/YETI-StartUp-06) | [YETI-StartUp-06 Project](https://github.com/orgs/YETI-Azure-LAB/projects/6) |

## Minimal Full-Stack LAB Guides

The YETI minimal full-stack uses Debian 13, NGINX, Certbot, React, Vite, JavaScript, Node.js, Express, Prisma and PostgreSQL. Each guide applies to every startup and assumes the prepared base code.

| Guide | Server / Purpose |
|---|---|
| [React + Vite](react-vite.md) | Frontend development and production build |
| [Hello World](hello-world.md) | First static NGINX website on the frontend VM |
| [NGINX](nginx.md) | Frontend VM: React/Vite PWA and API reverse proxy |
| [Certbot](certbot.md) | Frontend VM: HTTPS certificates |
| [PostgreSQL](postgresql.md) | Private database VM |
| [Prisma](prisma.md) | Backend VM: ORM and migrations |
| [Express API](api.md) | Backend VM: REST API and Key Vault integration |
| [Initial password reset script (Bash)](set-yeti-initial-passwords.sh) | Instructor-only Bash/Azure CLI tool for workshop accounts |
| [SSH public key from PEM](ssh-key.md) | Derive and handle a public SSH key safely |
| [Infrastructure as Code VM](vm.md) | Manual Azure CLI commands for a Debian 13 VM |

**Secrets rule:** Do not use `.env` files. Store secret values only in Azure Key Vault; only the trusted backend may retrieve them.

## Development Workflow

```mermaid
flowchart LR
    A[Product Backlog] --> B[Sprint Planning] --> C[Feature Branch] --> D[Development] --> E[Pull Request] --> F[Review] --> G[Merge] --> H[Deployment] --> I[Working PWA] --> J[Sprint Review] --> K[Sprint Retrospective]
```

## Final Deliverable

Every startup must demonstrate a working PWA deployed on Microsoft Azure and present its business value in a three-minute startup pitch.

**One day. One team. One product.**
