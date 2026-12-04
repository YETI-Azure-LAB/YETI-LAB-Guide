# YETI Azure LAB – Code to Impress

**Software Startup in a Day – Microsoft Azure & Debian Linux**  
**Datum:** 05.12.2026  
**Umgebung:** Microsoft Azure | Debian GNU/Linux | SSH | Terminal

---

## 01 – Connect to Microsoft Azure

Verbindung zu zwei virtuellen Linux-Maschinen über SSH mit einem privaten Schlüssel. Die Befehle jeweils in einem separaten lokalen Terminal ausführen.

```bash
# Connect to Azure Virtual Machine 01
ssh -i /home/christian/Downloads/YETY-VM-2026_key.pem YETI00@20.52.244.69

# Connect to Azure Virtual Machine 02
ssh -i /home/christian/Downloads/YETY-VM-2026_key.pem YETI00@51.116.237.44
```

## 02 – Discover your Linux Environment

Ermitteln des Benutzers, Hostnamens, Betriebssystems und der Virtualisierungsumgebung.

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

Aktualisieren der verfügbaren Paketinformationen aus den Debian-Repositorys.

```bash
# Update Debian package repository information
sudo apt update
```

## 04 – Visualize your Linux System

Fastfetch visualisiert die technischen Eigenschaften der virtuellen Maschine direkt im Terminal.

```bash
# Install Fastfetch
sudo apt install fastfetch -y

# Display system information
fastfetch
```

## 05 – Discover your Microsoft Azure Infrastructure

Abrufen der Azure-spezifischen Metadaten über den Azure Instance Metadata Service (IMDS). Die VM kann damit ihre eigene Cloud-Umgebung identifizieren.

```bash
# Retrieve Azure Virtual Machine metadata
# Format the JSON response using Python
curl -s -H "Metadata: true" --noproxy "*" \
"http://169.254.169.254/metadata/instance/compute?api-version=2021-02-01" \
| python3 -m json.tool
```

Die Ausgabe enthält unter anderem Azure-Region, Subscription, Resource Group, VM-Größe und VM-ID. Voraussetzung: curl und Python 3 sind installiert.

## 06 – Real-Time Infrastructure Monitoring

Btop zeigt CPU, Arbeitsspeicher, Netzwerkverkehr, Festplattenaktivität und Prozesse in Echtzeit.

```bash
# Install the resource monitoring tool
sudo apt install btop -y

# Start real-time infrastructure monitoring
btop
```

**Exit:** `q`

## 07 – Explore the Linux File System

Midnight Commander ist ein interaktiver Dateiexplorer direkt im Terminal.

```bash
# Install Midnight Commander
sudo apt install mc -y

# Start the interactive file explorer
mc
```

**Exit:** `F10`

## 08 – Visualize the Linux Directory Structure

Darstellung der hierarchischen Verzeichnisstruktur des Linux-Betriebssystems.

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

Installation des KI-gestützten Coding Agents Pi direkt auf der Azure-VM.

```bash
# Download and install the Pi Coding Agent
curl -fsSL https://pi.dev/install.sh | sh
```

```bash
# Start the AI Coding Agent
pi
```

Gegebenenfalls muss ein unterstützter KI-Anbieter konfiguriert werden. Das Installationsskript vor der Ausführung prüfen. Der Installationsbefehl wurde hier nicht ausgeführt oder aktuell verifiziert.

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

> Sicherheit: Private SSH-Schlüssel niemals in GitHub hochladen. SSH-Zugriff auf autorisierte Quell-IP-Adressen beschränken. Die angegebenen IP-Adressen und der Dateiname `YETY-VM-2026_key.pem` wurden unverändert übernommen. Vor öffentlicher Weitergabe des LAB-Guides empfiehlt sich die Ersetzung der konkreten Zugangsdaten durch Platzhalter.
