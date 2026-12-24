<p align="center"><a href="https://mattsfreedomapps.com/linux/ez-iptables/"><img src="https://mattsfreedomapps.com/assets/ez-iptables-icon.png" alt="EZ-Iptables" width="180"></a></p>

<p align="center"><a href="https://mattsfreedomapps.com/linux/ez-iptables/"><img src="https://mattsfreedomapps.com/assets/download-button-v11.png" alt="Download EZ-Iptables free at MattsFreedomApps.com" width="320"></a></p>

# **EZ-Iptables**

*Created by Matthew Callihan.*

An interactive iptables firewall script for single and multihomed networks.

Version 1.3, April 15, 2017, by Matt A. Callihan. The README says it should work as intended in Debian, Mandrake, Redhat, Slackware and SuSe.

---

🛡️ Features

**Logging, basic DoS protection, stateful packet inspection and basic IP-spoofing prevention**

**NAT support with port forwarding**, plus services support for localhost and NAT-forwarded services

**Android, WiFi and mobile data support (v1.3+)** — the archive holds EZ_Iptables for Android and EZ_Iptables.sh for Linux

**Upstream traffic control** using the token bucket filter

---

📚 Installing

1. Read and agree to the LICENSE.txt file in the archive.
2. Check the Configuration Area in the script and make sure the paths to your programs match.
3. Place the script wherever you choose, for example `/bin/` or `/usr/local/bin/`.
4. Make it executable: `chmod +x EZ_Iptables`
5. Run it: `./EZ_Iptables`

If you plan to limit upstream bandwidth to services, the token bucket filter module `sch_tbf` must be loaded in the kernel and `tc` installed (the script defaults to `/sbin/tc`). Warning from the README: if you have compiled modules into the kernel, this script will not work as intended.

---

📦 Download:

**Current version: 1.3 (April 15, 2017)**

⬇️ **[Download EZ_Iptables.tar.gz from MattsFreedomApps.com](https://mattsfreedomapps.com/download/linux/EZ_Iptables.tar.gz)**

SHA-256: `879690bcb3f87eaab229b6b6dfa9707ccc7be6be9f55db333461a43e1ec0d03e`

Linux page: [MattsFreedomApps.com/Linux](https://mattsfreedomapps.com/linux/) · Support: [support@mattsfreedomapps.com](mailto:support@mattsfreedomapps.com?subject=EZ-Iptables%20support)

---

© 2026 Matthew L. A. Callihan — Matt's Freedom Apps. All rights reserved except as granted in LICENSE.txt.

Tux by Larry Ewing (lewing@isc.tamu.edu), created with The GIMP.
