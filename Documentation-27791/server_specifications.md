#Host/ Server Specifications — Student-Services Management System

This document records the hardware (host machine) and database server
specifications used during the development of the Student-Services
Management System database, as required.

## Host Machine Specifications

The database server (MariaDB) runs locally on the following machine,
captured using the `neofetch` command:

- **OS:** Ubuntu 24.04.4 LTS x86_64
- **Host:** HP EliteBook 745 G6 SBKPFV3
- **Kernel:** 6.17.0-14-generic
- **CPU:** AMD Ryzen 7 PRO 3700U w/ Radeon Vega Mobile Gfx
- **GPU:** AMD ATI Radeon Vega Series / Radeon Vega Mobile
- **Memory:** 30876 MiB total (approx. 30.5 GB)
- **Shell:** bash 5.2.21
- **Terminal:** WezTerm

## Database Server Specifications
The following details were captured using MariaDB built-in
`STATUS;`command

- **Server software:** MariaDB
- **Server version:** 10.11.14-MariaDB-0ubuntu0.24.04.1 Ubuntu 24.04
- **Protocol version:** 10
- **Connection type:** Localhost via UNIX socket
- **Socket path:** /run/mysqld/mysqld.sock
- **Server character set:** utf8mb4
- **Database character set:** utf8mb4
- **Client character set:** utf8mb3
- **Uptime at time of capture:** 1 day, 14 hours, 21 minutes, 26 seconds

## Notes
The database server and the development client(mysql) both run on the same
physical machine for this assessment, which is standard practice for
local development.
