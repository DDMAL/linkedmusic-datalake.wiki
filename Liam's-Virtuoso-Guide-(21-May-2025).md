# Virtuoso Staging Environments: Overview and Best Practices

This document summarizes our Virtuoso staging deployments, access methods, and best practices for querying and management. Written by Claude 3.7 Sonnet.

## Table of Contents
- [Overview](#overview)
- [Instances & Data Separation](#instances--data-separation)
- [Access Methods](#access-methods)
  - [Public Instance Conductor UI](#public-instance-conductor-ui)
  - [Private Instance Access](#private-instance-access)
- [Connecting via Conductor (Web UI)](#connecting-via-conductor-web-ui)
- [Command-Line Access with ISQL](#command-line-access-with-isql)
  - [Using the Web UI's Interactive SQL](#using-the-web-uis-interactive-sql)
  - [Secure Remote Access Setup](#secure-remote-access-setup)
- [Credentials & Users](#credentials--users)

## Overview

We maintain two separate Virtuoso staging environments:

1. **Public Instance**: A public-facing Virtuoso instance managed by the infrastructure team. Accessible via HTTPS (Conductor UI) and SPARQL endpoint.

2. **Private Instance**: A privately hosted Virtuoso container on an internal server. Accessible via secure methods with proper authorization.

These instances are independent—each has its own data store, user accounts, and configuration. Data or updates in one do not propagate automatically to the other.

## Instances & Data Separation

| Feature | Public Instance | Private Instance |
|---------|----------------|-----------------|
| Access | Conductor UI (HTTPS), SPARQL HTTP | Authorized access only |
| Data Store | Managed by infrastructure team | Managed by server team |
| User Accounts | Defined in that Virtuoso instance | Defined separately in private Virtuoso |

## Access Methods

### Public Instance Conductor UI

- **URL**: Contact the infrastructure team for the current access URL
- **Login**: Virtuoso DB users with credentials provided by the infrastructure team
- **Capabilities**:
  - Graph listing & SPARQL endpoint
  - System Admin → Interactive SQL (with proper permissions)
  - Namespace, Package, Permission management
  - Bulk data load via Conductor

### Private Instance Access

- **Access**: Contact Hanwen for current access methods
- **Authentication**: Requires proper credentials and authorization

## Connecting via Conductor (Web UI)

**Public Instance**:
1. Go to https://virtuoso.staging.simssa.ca/conductor
2. Log in with your authorized Virtuoso credentials. Contact Liam, Dylan, or Hanwen to get an account.

**Private Instance**:
- Conductor is possible to access for the private instance, but I (Liam) do not know who would have an account to log in.

## Command-Line Access with ISQL

### Using the Web UI's Interactive SQL

In Conductor → System Admin → Interactive SQL, you get the same SQL> prompt as the isql CLI.

Run SQL or SPARQL commands directly in your browser—no CLI needed.

### Secure Remote Access Setup

For secure remote access to the Private Instance, ask Hanwen

## Credentials & Users

The Public Instance users are entirely separate from Private Instance users.

Each instance has its own:
- Admin passwords
- Query-role users
- Custom accounts and permissions

To share a user across both environments, matching accounts must be created on each instance by an administrator.