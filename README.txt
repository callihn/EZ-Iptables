
EZ-Iptables - Interactive iptables script for single & multihomed networks with: 

Android support v1.3+
WiFi support v1.3+
Mobile Data support v1.3+
Logging support.
Basic DoS protection.
Stateful packet inspection.
Basic IP-spoofing prevention.
NAT support (with port forwarding).
Upstream traffic control (using the token bucket filter).
Services support (for localhost and NAT forwarded services).

Copyright (C) 04/15/2017 BlueMoon Design By: Matt A. Callihan 
All rights reserved.

Homepage: http://bluemoon.ipfox.com
Version: 1.3 04/15/2017
Donate: https://www.paypal.com/xclick/business=callihn%40gmail.com&item_name=Donation&item_number=Donation&no_note=1&tax=0&currency_code=USD

This Script should work as intended in Debian, Mandrake, Redhat, Slackware and SuSe.


INSTALLATION:

1. READ AND AGREE TO THE LICENSE.txt file.

2. Check the "Configuration Area" in the script and make sure the paths to your programs match the paths set in 
the "Configuration Area".

3. Place the EZ_Iptables script wherever you chose to, for example /bin/ or /usr/local/bin/

4. Make the script executable
chmod +x EZ_Iptables

5. Run the script
./EZ_Iptables


IF YOU HAVE ANY PROBLEMS:

Check the "Configuration Area" in the script and make sure the paths to your programs match the paths set in 
the "Configuration Area".

If you are unsure of a programs location then you can use the following example to find the location:

whereis iptables

Would list the location of the iptables binary.


NOTE: IF YOU PLAN TO LIMIT UPSTREAM BANDWIDTH TO SERVICES THEN YOU WILL NEED TO HAVE THE TOKEN BUCKET FILTER
MODULE "SCH_TBF" LOADED IN THE KERNEL AND YOU WILL NEED TO HAVE TC INSTALLED (THE SCRIPT DEFAULTS TO /SBIN/TC).


WARNING: IF YOU HAVE COMPILED MODULES INTO THE KERNEL THIS SCRIPT WILL NOT WORK AS INTENDED.


If you find this script helpful and can afford to donate, please do, every little bit helps, thanks:

https://www.paypal.com/xclick/business=callihn%40hotmail.com&item_name=Donation&item_number=Donation&no_note=1&tax=0&currency_code=USD


SPECIAL THANKS TO:

Arno van Amersfoort
DA OH
mbcx8nlp
Skryking
Stephen J. Friedl

If I missed anyone, I am truly sorry.
