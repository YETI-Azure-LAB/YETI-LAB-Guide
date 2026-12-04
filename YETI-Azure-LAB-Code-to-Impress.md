# YETI Azure LAB – Code to Impress

**Software Startup in a Day – Microsoft Azure & Debian Linux**  
**Date:** 5 December 2026  
**Environment:** Microsoft Azure | Debian GNU/Linux | SSH | Terminal

---

## 01 – Connect to Microsoft Azure

Connect to two Linux virtual machines via SSH using a private key. Run each command in a separate local terminal.

```bash
# Connect to Azure Virtual Machine 01
ssh -i /home/christian/Downloads/YETY-VM-2026_key.pem YETI00@20.52.244.69

# Connect to Azure Virtual Machine 02
ssh -i /home/christian/Downloads/YETY-VM-2026_key.pem YETI00@51.116.237.44
```

## 02 – Discover your Linux Environment

Identify the current user, hostname, operating system, and virtualization environment.

```bash
# Display the current user
whoami

# Display the hostname
hostname

# Display operating system and virtualization information
hostnamectl

# Display network interfaces and IP addresses
ip -br a
```

## 03 – Update the Package Repository

Update the available package information from the Debian repositories.

```bash
# Update Debian package repository information
sudo apt update
```

## 04 – Visualize your Linux System

Fastfetch visualizes the technical specifications of the virtual machine directly in the terminal.

```bash
# Install Fastfetch
sudo apt install fastfetch -y

# Display system information
fastfetch
```

## 05 – Discover your Microsoft Azure Infrastructure

Retrieve Azure-specific metadata through the Azure Instance Metadata Service (IMDS). This allows the VM to identify its own cloud environment.

```bash
# Retrieve Azure Virtual Machine metadata
# Format the JSON response using Python
curl -s -H "Metadata: true" --noproxy "*" \
"http://169.254.169.254/metadata/instance/compute?api-version=2021-02-01" \
| python3 -m json.tool
```

The output includes the Azure region, subscription, resource group, VM size, and VM ID. Prerequisite: curl and Python 3 must be installed.

## 06 – Real-Time Infrastructure Monitoring

Btop displays CPU usage, memory usage, network traffic, disk activity, and processes in real time.

```bash
# Install the resource monitoring tool
sudo apt install btop -y

# Start real-time infrastructure monitoring
btop
```

**Exit:** `q`

## 07 – Explore the Linux File System

Midnight Commander is an interactive file manager that runs directly in the terminal.

```bash
# Install Midnight Commander
sudo apt install mc -y

# Start the interactive file explorer
mc
```

**Exit:** `F10`

## 08 – Visualize the Linux Directory Structure

Visualize the hierarchical directory structure of the Linux operating system.

```bash
# Install the directory visualization tool
sudo apt install tree -y

# Display the Linux root directory structure
tree -L 1 /

# Display the system configuration directory
tree -L 2 /etc

# Display the current user's home directory
tree -L 2 ~
```

## 09 – From Cloud Infrastructure to Agentic Development

Install the AI-powered Pi Coding Agent directly on the Azure VM.

```bash
# Download and install the Pi Coding Agent
curl -fsSL https://pi.dev/install.sh | sh
```

```bash
# Start the AI Coding Agent
pi
```

A supported AI provider may need to be configured. Review the installation script before executing it. The installation command has not been executed or independently verified for this guide.

---

## From Zero to Cloud Developer

| Technology | Purpose |
|---|---|
| Microsoft Azure | Cloud Infrastructure |
| SSH | Secure Remote Access |
| Debian Linux | Operating System |
| APT | Package Management |
| Fastfetch | System Discovery |
| Azure IMDS | Cloud Metadata |
| Btop | Real-Time Monitoring |
| Midnight Commander | File Management |
| Tree | Directory Visualization |
| Pi | Agentic Software Development |

**From an empty Virtual Machine to an AI-powered development environment.**

> Security: Never upload private SSH keys to GitHub. Restrict SSH access to authorized source IP addresses. The supplied IP addresses and the filename `YETY-VM-2026_key.pem` have been preserved exactly as provided. Before sharing this lab guide publicly, replace the specific connection details with placeholders.
