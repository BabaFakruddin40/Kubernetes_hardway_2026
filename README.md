# Kubernetes Hardway 2026

This repository contains scripts and notes for building a Kubernetes cluster manually using Multipass.

## Prerequisites

- macOS
- Multipass
- OpenSSL
- SSH
- kubectl
- cfssl
- cfssljson

## Purpose

This repo is for learning and practicing:

- VM provisioning with Multipass
- SSH setup between nodes
- TLS certificate generation
- Manual Kubernetes cluster bootstrapping
- Control plane and worker node configuration

## Example Nodes

- `jumpstart`
- `controller`
- `worker-1`
- `worker-2`

## Files

- `ssh_set_up.sh` - prepares SSH access between instances
- `hosts.ini` - hostname entries used for `/etc/hosts`

## Usage

Make the setup script executable and run it:

````bash
chmod +x ssh_set_up.sh
ssh_set_up.sh