#!/bin/sh

#############################################################################################################################################################
#
# EZ-Iptables - Interactive iptables script for single & multihomed networks with: 
#
# Android support v1.3+
# WiFi support v1.3+
# Mobile Data support v1.3+
# Logging support.
# Basic DoS protection.
# Stateful packet inspection.
# Basic IP-spoofing prevention.
# NAT support (with port forwarding).
# Upstream traffic control (using the token bucket filter).
# Services support (for localhost and NAT forwarded services).
#
# Copyright (C) 04/15/2017 BlueMoon Design By: Matt A. Callihan 
# All rights reserved.
#
# Homepage: http://bluemoon.ipfox.com
# Version: 1.3 04/15/2017
vers="v1.3"
# Donate: https://www.paypal.com/xclick/business=callihn%40gmail.com&item_name=Donation&item_number=Donation&no_note=1&tax=0&currency_code=USD
#
#############################################################################################################################################################
#
# THE ACCOMPANYING PROGRAM IS PROVIDED UNDER THE TERMS OF THIS LICENSE ("AGREEMENT"). ANY USE, REPRODUCTION OR DISTRIBUTION OF THE PROGRAM CONSTITUTES
# RECIPIENT'S ACCEPTANCE OF THIS AGREEMENT.
#
# SALE AND OR COMMERCIAL DISTRIBUTION IN SOURCE OR BINARY FORM IS STRICTLY PROHIBITED WITHOUT PRIOR WRITTEN PERMISSION. OTHERWISE:
#
# Use and NON-COMMERCIAL DISTRIBUTION in source and binary forms, with or without modification, is permitted provided that the following conditions are met:
#
# 1. The source code must retain all copyright notices, this list of conditions and the following disclaimer.
#
# 2. Distributions in binary form must reproduce all copyright notices in the same location they are produced in the original version, this list of
#    conditions, the included LICENSE.txt, the included AuthorsID.txt.bfe and the following disclaimer in the documentation and/or other materials provided
#    with the distribution.
#
# 3. MODIFICATIONS WHICH REDUCE OR REMOVE THE ORIGINAL FUNCTIONALITY OR ABILITY OF THE ORIGINAL PROGRAM ARE STRICTLY PROHIBITED.
#
# 4. If you make any modifications to the program you must place your modifications in the public domain or otherwise make them available with out fee or
#    gratis within thirty (30) days of modification, such as by posting said modifications to usenet or an equivalent medium, or placing the modifications on
#    a major archive site such as ftp.uu.net, or by allowing the copyright holder to include your modifications in their version of the program. You must
#    also cause the modified files to carry prominent notices stating that you changed the files, the date of the change and the extent of change.
#
# 5. The end-user documentation included with the redistribution, if any, must include the following acknowledgment:
#
#    "This product includes software developed by BlueMoon Design (http://bluemoon.ipfox.com/)."
#
#    Alternately, this acknowledgment may appear in the program itself provided it is in a prominent location.
#
# 6. The name of the copyright holder must not be used to endorse or promote products derived from this program without prior written permission.
#
# 7. Products derived from this program may not be called "EZ-Iptables", nor may "Ez-Iptables" appear in their name, without prior written permission.
#
# 8. NO WARRANTY:
#    EXCEPT AS EXPRESSLY SET FORTH IN THIS AGREEMENT, THE PROGRAM IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, EITHER
#    EXPRESS OR IMPLIED INCLUDING, WITHOUT LIMITATION, ANY WARRANTIES OR CONDITIONS OF TITLE, NON-INFRINGEMENT, MERCHANTABILITY OR FITNESS FOR A
#    PARTICULAR PURPOSE. Each recipient is solely responsible for determining the appropriateness of using and distributing the program and assumes all risks
#    associated with its exercise of rights under this agreement, including but not limited to the risks and costs of program errors, compliance with
#    applicable laws, damage to or loss of data, programs or equipment, and unavailability or interruption of operations.
#
# 9. DISCLAIMER OF LIABILITY:
#    EXCEPT AS EXPRESSLY SET FORTH IN THIS AGREEMENT, NEITHER RECIPIENT NOR ANY CONTRIBUTORS SHALL HAVE ANY LIABILITY FOR ANY DIRECT, INDIRECT, INCIDENTAL,
#    SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING WITHOUT LIMITATION LOST PROFITS), HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
#    CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OR DISTRIBUTION OF THE PROGRAM OR THE EXERCISE
#    OF ANY RIGHTS GRANTED HEREUNDER, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGES. SOME JURISDICTIONS DO NOT ALLOW THE LIMITATION OF LIABILITY OF
#    INCIDENTAL OR CONSEQUENTIAL DAMAGES, SO THIS LIMITATION MAY NOT APPLY TO YOU. In such case you are not authorized or licensed to use this software.
#    In no event shall a contributors total liability to you for all damages (other than as may be required by applicable law) under this license exceed
#    five percent of the amount you paid contributor for the program.
#
# 10. U.S. GOVERNMENT END USERS:
#     The Covered Code is a "commercial item," as that term is defined in 48 C.F.R. 2.101 (Oct. 1995), consisting of "commercial computer software" and
#     "commercial computer software documentation,"../ as such terms are used in 48 C.F.R. 12.212 (Sept. 1995). Consistent with 48 C.F.R. 12.212 and
#     48 C.F.R. 227.7202-1 through 227.7202-4 (June 1995), all U.S. Government End Users acquire Covered Code with only those rights set forth herein. 
#
# 11. GENERAL:
#     If any provision of this Agreement is invalid or unenforceable under applicable law, it shall not affect the validity or enforceability of the
#     remainder of the terms of this Agreement, and without further action by the parties hereto, such provision shall be reformed to the minimum
#     extent necessary to make such provision valid and enforceable.
#
#     If recipient institutes patent litigation against a contributor with respect to a patent applicable to software (including a cross-claim or
#     counterclaim in a lawsuit), then any patent licenses granted by that contributor to such recipient under this agreement shall terminate as
#     of the date such litigation is filed. in addition, if recipient institutes patent litigation against any entity (including a cross-claim or
#     counterclaim in a lawsuit) alleging that the program itself (excluding combinations of the program with other software or hardware)
#     infringes such recipient's patent(s), then such recipient's rights granted under this license shall terminate as of the date such litigation
#     is filed.
#
#     All recipient's rights under this agreement shall terminate if recipient fails to comply with any of the material terms or conditions of this
#     agreement and does not cure such failure within thirty (30) days of becoming aware of such noncompliance. If all recipient's rights under this
#     agreement terminate, recipient agrees to cease use and distribution of the program immediately. However, recipient's obligations under this
#     agreement and any licenses granted by recipient relating to the program shall continue and survive in addition to any modifications to the
#     program made by the recipient.
#
# 12. JURISDICTION, VENUE AND GOVERNING LAW:
#     Any action or suit relating to this License may be brought only in the courts of a jurisdiction wherein the Licensor resides or in which
#     Licensor conducts its primary business, and under the laws of that jurisdiction excluding its conflict-of-law provisions. The application of
#     the United Nations Convention on Contracts for the International Sale of Goods is expressly excluded. Any use of the Original Work outside the
#     scope of this License or after its termination shall be subject to the requirements and penalties of the U.S. Copyright Act, 17 U.S.C. § 101 et
#     seq., the equivalent laws of other countries and international treaty. This section shall survive the termination of this License.
#
# 13. ATTORNEYS FEES:
#     In any action to enforce the terms of this License or seeking damages relating thereto, the prevailing party shall be entitled to recover its
#     costs and expenses, including, without limitation, reasonable attorneys' fees and costs incurred in connection with such action, including any
#     appeal of such action. This section shall survive the termination of this License.
# 
#############################################################################################################################################################

# CONFIGURATION AREA.  Hopefully you want need to do anything here.

# Location of the iptables binary.

# Linux:
#ipt="/sbin/iptables"

# Android:
ipt="/system/bin/iptables"
  
# Location of the tc binary. (OPTIONAL) Must be set correctly to enable upstream traffic control.

# Linux:
#  tcb="/sbin/tc"

# Andriod:
  tcb="/system/bin/tc"
  
# Location of the klogd binary. If you are using klogd then make sure this is correct. 

# Linux:
#  doklogd="/sbin/klogd"
  
# Andriod:
  doklogd="/system/xbin/klogd"
  
# Information needed to save rules.
# Only one method needs to be correct.
# This script will attempt both methods in order. 

## Method one.

  ### Location of the iptables init script.

      iptsave="/etc/init.d/iptables"

  ### Command used by the iptables init script.

      iptsavec="save"

## Method two.
 
  ### Location of the iptables-save binary.

      iptsavet="/sbin/iptables-save"
  
  ### Location of the iptables config file.
  
      iptables_config="/etc/sysconfig/iptables"

# What level do we log at?

  log_lvl="info"

#############################################################################################################################################################

# Block all ip addresses reserved by IANA (for the time being)
# this changes regulary, see http://www.iana.org/assignments/ipv4-address-space
# Last update check: Nov 28, 2002

  reservd="
  0.0.0.0/8 1.0.0.0/8 2.0.0.0/8 \
  5.0.0.0/8 \
  7.0.0.0/8 \
  10.0.0.0/8 \
  23.0.0.0/8 \
  27.0.0.0/8 \
  31.0.0.0/8 \
  36.0.0.0/8 37.0.0.0/8 \
  39.0.0.0/8 \
  41.0.0.0/8 42.0.0.0/8 \
  58.0.0.0/8 59.0.0.0/8 60.0.0.0/8 \
  70.0.0.0/8 71.0.0.0/8 72.0.0.0/8 73.0.0.0/8 \
  74.0.0.0/8 75.0.0.0/8 76.0.0.0/8 77.0.0.0/8 78.0.0.0/8 79.0.0.0/8 \
  83.0.0.0/8 84.0.0.0/8 85.0.0.0/8 86.0.0.0/8 87.0.0.0/8 \
  88.0.0.0/8 89.0.0.0/8 90.0.0.0/8 91.0.0.0/8 92.0.0.0/8 93.0.0.0/8 94.0.0.0/8 \
  95.0.0.0/8 96.0.0.0/8 97.0.0.0/8 98.0.0.0/8 99.0.0.0/8 100.0.0.0/8 101.0.0.0/8 \
  102.0.0.0/8 103.0.0.0/8 104.0.0.0/8 105.0.0.0/8 106.0.0.0/8 107.0.0.0/8 \
  108.0.0.0/8 109.0.0.0/8 110.0.0.0/8 111.0.0.0/8 112.0.0.0/8 113.0.0.0/8 \
  114.0.0.0/8 115.0.0.0/8 116.0.0.0/8 117.0.0.0/8 118.0.0.0/8 119.0.0.0/8 \
  120.0.0.0/8 121.0.0.0/8 122.0.0.0/8 123.0.0.0/8 124.0.0.0/8 125.0.0.0/8 \
  126.0.0.0/8 127.0.0.0/8\
  169.254.0.0/16 172.16.0.0/12 192.168.0.0/16 197.0.0.0/8 \
  219.0.0.0/8 220.0.0.0/8 222.0.0.0/8 223.0.0.0/8 \
  224.0.0.0/8 225.0.0.0/8 226.0.0.0/8 227.0.0.0/8 228.0.0.0/8 229.0.0.0/8 \
  230.0.0.0/8 231.0.0.0/8 232.0.0.0/8 233.0.0.0/8 234.0.0.0/8 235.0.0.0/8 \
  236.0.0.0/8 237.0.0.0/8 238.0.0.0/8 239.0.0.0/8 \
  240.0.0.0/8 241.0.0.0/8 242.0.0.0/8 243.0.0.0/8 244.0.0.0/8 245.0.0.0/8 \
  246.0.0.0/8 247.0.0.0/8 248.0.0.0/8 249.0.0.0/8 250.0.0.0/8 251.0.0.0/8 \
  252.0.0.0/8 253.0.0.0/8 254.0.0.0/8 255.0.0.0/8"

#############################################################################################################################################################

logo()
{
clear

	echo "#################################################################"
	echo "#                          EZ Iptables $vers                       #"
	echo "#                                                               #"
	echo "#    Copyright (C) 2017 BlueMoon Design By: Matt A. Callihan    #"
	echo "#################################################################"
}
logo

#############################################################################################################################################################

# Check to see if this script is going to work right.

# Check whether the iptables binary exists and if its executable.

if [ ! -x $ipt ]; then
	echo ""
	echo "ERROR: \"$ipt\" Does Not Exist Or Is Not Executable!"
	echo ""
	echo "Please, Make Sure That Iptables Is (Properly) Installed."
	echo ""
	exit 3
fi

# We dont need ipchains loaded, in fact we can't run iptables with it loaded.

if lsmod 2>/dev/null | grep -q ipchains; then
	echo ""
	echo "ERROR: Found Ipchains Module Loaded In The Kernel."
	echo ""
	echo "Please Unintstall Ipchains."
	echo ""
	exit 4
fi

#############################################################################################################################################################

# Flush All The Rules In The Filter, NAT And Mangle Tables.

  $ipt -F
  $ipt -t nat -F
  $ipt -t mangle -F
  $ipt -X
  $ipt -t nat -X
  $ipt -t mangle -X
  $ipt -Z
  $ipt -t nat -Z
  $ipt -t mangle -Z
  
#############################################################################################################################################################

whatwan="foo"
while [ "$whatwan" = "foo" ]; do
	echo ""
	echo "Which Interface Should Iptables Use For The WAN?"
	echo ""
	echo "(1) eth0 Ethernet 0"
	echo "(2) eth1 Ethernet 1"
	echo "(3) ppp0  Modem"
	echo "(4) wlan0 WiFi"
	echo "(5) rmnet_data0 Mobile Data"
	echo ""
read whatwan
case $whatwan in
	1)	wan="eth0";;
	2)	wan="eth1";;
	3)	wan="ppp0";;
	4)    wan="wlan0;;
	5)    wan="rmnet_data0"
	*)	whatwan=foo
		echo "===> Try again!";;
esac
done

#############################################################################################################################################################

# We need to have a working network device.

checkdev=`netcfg | grep $wan | awk '{print $1}'`  

if [ ! $checkdev ]; then
	echo ""
	echo "ERROR: $wan Is Not A Working Connection!"
	echo ""
	echo "Please Check Your Network Settings."
	echo ""
	exit 2
fi

#############################################################################################################################################################

# Clean existing qdiscs and hide errors.

if [ -x $tcb ]; then
  $tcb qdisc del dev $wan root 2> /dev/null > /dev/null
  $tcb qdisc del dev $wan ingress 2> /dev/null > /dev/null
fi

#############################################################################################################################################################

logo
dopack="foo"
while [ "$dopack" = "foo" ]; do
	echo ""
	echo "What Should Iptables Do With Unwanted Packets?"
	echo ""
	echo "(1) DROP [Recommended]" 
	echo "(2) REJECT"
	echo ""
read dopack
case $dopack in
	1)	resp="DROP";;
	2)	resp="REJECT";;
	*)	dopack=foo
		echo "===> Try again!";;
esac
done

#############################################################################################################################################################

logo
dolog="foo"
while [ "$dolog" = "foo" ]; do
	echo ""
	echo "Should Iptables Log Unwanted Packets? (Y/N)"
	echo ""
read dolog
case $dolog in
	[Yy])	log="1";;
	[Nn])	log="";;
	   *)	dolog=foo
		echo "===> Try again!";;
esac
done

#############################################################################################################################################################

# Allow everything on the loopback interface.

  $ipt -A INPUT -i lo -j ACCEPT

#############################################################################################################################################################

logo
weping="foo"
while [ "$weping" = "foo" ]; do
	echo ""
	echo "Should Iptables $resp ICMP Echo Requests From The WAN? (Y/N)"
	echo ""
read weping
case $weping in
	[Yy])	ping="";;
	[Nn])	ping="1";;
	   *)	weping=foo
		echo "===> Try again!";;
esac
done

#############################################################################################################################################################

logo
ismulti="foo"
while [ "$ismulti" = "foo" ]; do
	echo ""
	echo "Is This Machine Multihomed? (Y/N)"
	echo ""
read ismulti
case $ismulti in
	[Yy])	lan="1";;
	[Nn])	lan="";;
	   *)	ismulti=foo
		echo "===> Try again!";;
esac
done

#############################################################################################################################################################

logo
isnat="foo"
while [ "$isnat" = "foo" ]; do
	echo ""
	echo "Should Iptables Allow NAT On This Machine? (Y/N)"
	echo ""
read isnat
case $isnat in
	[Yy])	nat="1";;
	[Nn])	nat="";;
	   *)	isnat=foo
		echo "===> Try again!";;
esac
done

#############################################################################################################################################################

if [ $lan ] || [ $nat ]; then

logo
lanfig="foo"
while [ "$lanfig" = "foo" ]; do
	echo ""
	echo "Which Interface Should Iptables Use For The LAN?"
	echo ""
	echo "(1) ETH0"
	echo "(2) ETH1"
	echo ""
read lanfig
case $lanfig in
	1)	lan="eth0";;
	2)	lan="eth1";;
	*)	lanfig=foo
		echo "===> Try again!";;
esac
done
fi

#############################################################################################################################################################

# Accept all traffic from the LAN interface if specified and we are using NAT.

if [ $lan ] && [ $nat ]; then

	$ipt -A INPUT -i $lan -j ACCEPT
fi

#############################################################################################################################################################

# If we have a LAN interface but we are not using NAT decide if we will allow traffic from the LAN.

if [ $lan ] && [ ! $nat ]; then

logo
mulwan="foo"
while [ "$mulwan" = "foo" ]; do
	echo ""
	echo "Should Iptables Accept All Traffic From $lan? (Y/N)"
	echo ""
read mulwan
case $mulwan in
	[Yy])	muldo="ACCEPT";;
	[Nn])	muldo="$resp";;
	   *)	mulwan=foo
		echo "===> Try again!";;
esac
done
	$ipt -A INPUT -i $lan -j $muldo
fi

#############################################################################################################################################################

# If we don't have a LAN interface and we are not using NAT then decide if we are going to accept traffic from the LAN if one exists.

logo
if [ ! $lan ] && [ ! $nat ]; then
accwan="foo"
while [ "$accwan" = "foo" ]; do
	echo ""
	echo "Should Iptables Accept All Traffic From The LAN? (Y/N)"
	echo ""
read accwan
case $accwan in
	[Yy])	watdo="ACCEPT";;
	[Nn])	watdo="$resp";;
	   *)	accwan=foo
		echo "===> Try again!";;
esac
done

# If WAN is an ethernet device with a private address, assume the subnet in which it resides on is a LAN that should be trusted.

if [ `echo $wan | grep 'eth'` ]; then
	addr=`ifconfig $wan | grep 'inet addr' | awk '{print $2}' | cut -d : -f 2`
	mask=`ifconfig $wan | grep 'inet addr' | awk '{print $4}' | cut -d : -f 2`
	net="$addr/$mask"
if [ `echo $addr | grep '^192\.168\.\|^172\.16\.\|^10\.'` ]; then
	$ipt -A INPUT -s $net -j $watdo
fi
fi
fi

#################################################################################################################################################################################

# Handle return and related traffic

  $ipt -A INPUT -i $wan -m state --state ESTABLISHED,RELATED -j ACCEPT
  
#############################################################################################################################################################

logo
isfswan="foo"
while [ "$isfswan" = "foo" ]; do
	echo ""
	echo "Does This Machine Run FreeS/WAN? (Y/N)"
	echo ""
read isfswan
case $isfswan in
	[Yy])	fswan="1";;
	[Nn])	fswan="";;
	   *)	isfswan=foo
		echo "===> Try again!";;
esac
done

#############################################################################################################################################################

doagain="foo"
while [ "$doagain" = "foo" ]; do
if [ $servport ] || [ $pserv ]; then

logo
canserv="foo"
while [ "$canserv" = "foo" ]; do
	echo ""
	echo "Should Iptables Allow Access To Another Service? (Y/N)"
	echo ""
read canserv
case $canserv in
	[Yy])	serv="1";;
	[Nn])	serv="" doagain="";;
	   *)	canserv=foo
		echo "===> Try again!";;
esac
done

else

logo
doincon="foo"
while [ "$doincon" = "foo" ]; do
	echo ""
	echo "Should Iptables Allow Access To Services From The WAN? (Y/N)"
	echo ""
read doincon
case $doincon in
	[Yy])	serv="1";;
	[Nn])	serv="" doagain="";;
	   *)	doincon=foo
		echo "===> Try again!";;
esac
done
fi

#############################################################################################################################################################

if [ $serv ]; then

logo
doserv="foo"
while [ "$doserv" = "foo" ]; do
	echo ""
	echo "Which Service Should Iptables Allow Access To From The WAN?"
	echo ""
	echo "(1) DNS            (8) OTHER"
	echo "(2) FTP"
	echo "(3) HTTP"
	echo "(4) HTTPS"
	echo "(5) POP3"
	echo "(6) SMTP"
	echo "(7) SSH"
	echo ""
read doserv
case $doserv in
	1)	servport="53";;
	2)	servport="21";;
	3)	servport="80";;
	4)	servport="443";;
	5)	servport="110";;
	6)	servport="25";;
	7)	servport="22";;
	8)	servport="";;
	*)	doserv=foo
		echo "===> Try again!";;
esac
done

if [ $servport ]; then

if [ $servport == "53" ]; then
	$ipt -A INPUT -i $wan -p udp --dport $servport -m state --state NEW -j ACCEPT
	doagain="foo"
	$ipt -A INPUT -i $wan -p tcp --dport $servport -m state --state NEW -j ACCEPT
	doagain="foo"
else
	$ipt -A INPUT -i $wan -p tcp --dport $servport -m state --state NEW -j ACCEPT
	doagain="foo"
fi
fi

#############################################################################################################################################################

if [ $serv ] && [ ! $servport ]; then

logo
whoserv="foo"
while [ "$whoserv" = "foo" ]; do
	echo ""
	echo "Which Protocol Should Iptables Use For This Service?"
	echo ""
	echo "(1) TCP"
	echo "(2) UDP"
	echo ""
read whoserv
case $whoserv in
	1)	proto="tcp" nepo="1";;
	2)	proto="udp" nepo="1";;
	*)	whoserv=foo
		echo "===> Try again!";;
esac
done
fi

#############################################################################################################################################################

if [ $serv ] && [ $nepo ]; then

logo
pserv="foo"
while [ "$pserv" = "foo" ]; do
	echo ""
	echo "What Port Number Should Iptables Use For This Service?"
	echo ""
read pserv
if [ ! $pserv ]; then
	echo "===> Try again!"
	pserv="foo"
fi
done
if [ $pserv ]; then
	$ipt -A INPUT -i $wan -p $proto --dport $pserv -m state --state NEW -j ACCEPT
	doagain="foo"
fi
fi
fi
done

#############################################################################################################################################################

# NAT - This Will Enable NAT If You Have Set wan, LAN And NAT Properly.

if [ $nat ] && [ $lan ]; then

# Now we will setup MASQUERADE.

$ipt -t nat -A POSTROUTING -o $wan -j MASQUERADE

# Connection tracking doesn't handle multicast packets right now. 
# So we will go ahead and DROP them.

	$ipt -t mangle -I PREROUTING -j DROP -d 224.0.0.0/8

# IP forwarding is enabled by default on many systems. If you're not using this host as a gateway you can disable forwarding.

if [ -r /proc/sys/net/ipv4/ip_forward ]; then
	echo "1" > /proc/sys/net/ipv4/ip_forward
fi

# Allow detailed logging of all packets for which connection tracking was unable to determine conntrack information.
# And yes, you have to put the rule in the mangle table, because the packets get dropped by the NAT code before they reach the filter table.

if [ $log == "1" ]; then
	$ipt -t mangle -A PREROUTING -m state --state INVALID -j LOG --log-level $log_lvl --log-prefix "Invalid: " --log-tcp-options --log-ip-options
fi

else

if [ -r /proc/sys/net/ipv4/ip_forward ]; then
	echo "0" > /proc/sys/net/ipv4/ip_forward
fi
fi

#################################################################################################################################################################################

# Examples for port forwarding.
#
# If you have properly set up this computer as a NAT router, connections
# from WAN to LAN directly are not possible.
#
# If you wish to allow unsolicited TCP or UDP connections to the LAN you must
# forward the appropriate ports. Some examples are provided below.

# Forward tcp, port 22 from the WAN to 192.168.0.1 port 22 (SSH)

# $ipt -t nat -A PREROUTING -i $wan -p tcp --dport 22 -j DNAT --to-destination 192.168.0.1

# Forward tcp, port 80 from the WAN to 192.168.0.2 port 81 (WWW To 81)

# $ipt -t nat -A PREROUTING -i $wan -p tcp --dport 80 -j DNAT --to-destination 192.168.0.2:81

# NOTE: It is recommend that you only open exactly the ports you need, no more and no less. 
# Therefor the below methods are HIGHLY DISCOURAGED.

# Forward udp, ports 500-505 from the WAN to 192.168.0.3 (SEE NOTE ABOVE) 

# $ipt -t nat -A PREROUTING -i $wan -p udp --dport 500:505 -j DNAT --to-destination 192.168.0.3

# Forward all tcp to 192.168.0.4 (DMZ - SEE NOTE ABOVE)

# $ipt -t nat -A PREROUTING -i $wan -p tcp -j DNAT --to-destination 192.168.0.4

#################################################################################################################################################################################

if [ $nat ] && [ $lan ]; then
	foagain="foo"
while [ "$foagain" = "foo" ]; do
if [ $whserv ]; then

logo
lanserv="foo"
while [ "$lanserv" = "foo" ]; do
	echo ""
	echo "Should Iptables Forward Another Service To The LAN? (Y/N)"
	echo ""
read lanserv
case $lanserv in
	[Yy])	nserv="1";;
	[Nn])	nserv="" foagain="";;
	   *)	lanserv=foo
		echo "===> Try again!";;
esac
done

else

logo
foincon="foo"
while [ "$foincon" = "foo" ]; do
	echo ""
	echo "Should Iptables Forward Services To The LAN? (Y/N)"
	echo ""
read foincon
case $foincon in
	[Yy])	nserv="1";;
	[Nn])	nserv="" foagain="";;
	   *)	foincon=foo
		echo "===> Try again!";;
esac
done
fi

#################################################################################################################################################################################

if [ $nserv ] && [ $foagain ]; then

logo
whatnat="foo"
while [ "$whatnat" = "foo" ]; do
	echo ""
	echo "Which Protocol Should Iptables Use For This Service?"
	echo ""
	echo "(1) TCP"
	echo "(2) UDP"
	echo ""
read whatnat
case $whatnat in
	1)	froto="tcp" fepo="1";;
	2)	froto="udp" fepo="1";;
	*)	whatnat=foo
		echo "===> Try again!";;
esac
done
fi

#################################################################################################################################################################################

if [ $fepo ] && [ $foagain ]; then

logo
fserv="foo"
while [ "$fserv" = "foo" ]; do
	echo ""
	echo "What Port Number Should Iptables Use For This Service?"
	echo ""
read fserv
if [ ! $fserv ]; then
	echo "===> Try again!"
	fserv="foo"
fi
done
fi

#################################################################################################################################################################################

if [ $fserv ] && [ $foagain ]; then

logo
whserv="foo"
while [ "$whserv" = "foo" ]; do
	echo ""
	echo "What IP Address Should Iptables Forward This Service To?"
	echo ""
read whserv
if [ ! $whserv ]; then
	echo "===> Try again!"
	whserv="foo"
fi
done
if [ $whserv ]; then
	$ipt -t nat -A PREROUTING -i $wan -p $froto --dport $fserv -j DNAT --to-destination $whserv
	foagain="foo"
fi
fi
done
fi

#################################################################################################################################################################################

if [ $servport ] || [ $pserv ] || [ $fserv ] && [ -x $tcb ] && lsmod 2>/dev/null | grep -q sch_tbf; then

logo
shapecon="foo"
while [ "$shapecon" = "foo" ]; do
	echo ""
	echo "Should We Set A Limit On Upstream Bandwidth For $wan? (Y/N)"
	echo ""
read shapecon
case $shapecon in
	[Yy])	shape="1";;
	[Nn])	shape="";;
	   *)	shapecon=foo
		echo "===> Try again!";;
esac
done
fi

#################################################################################################################################################################################

if [ $shape ]; then

logo
shwidth="foo"
while [ "$shwidth" = "foo" ]; do
	echo ""
	echo "How Much Upstream Bandwidth Should We Allow (kbit)?"
	echo ""
	echo "Example: 384"
	echo ""
read shwidth
if [ ! $shwidth ]; then
	echo "===> Try again!"
	shwidth="foo"
fi
done
fi

#################################################################################################################################################################################

if [ $shwidth ]; then

# Now we are going to limit outgoing bandwidth using tc and the token bucket filter.

  kbit="kbit"
  kb="kb"
  burstup=`expr $shwidth / 16`
  
	$tcb qdisc add dev $wan root 2>/dev/null
	$tcb qdisc add dev $wan root tbf rate $shwidth$kbit latency 15ms burst $burstup$kb
fi

#################################################################################################################################################################################

logo
	echo ""

#################################################################################################################################################################################

# When you have compiled CONFIG_SYNCOOKIES in your kernel.
# You'll also be able to turn on or off the protection against SYN-flood attacks.

if [ -r /proc/sys/net/ipv4/tcp_syncookies ]; then
	echo "Enabled TCP_Syncookies"
	echo "1" > /proc/sys/net/ipv4/tcp_syncookies
fi
	echo ""

#################################################################################################################################################################################

# When a packet arrives on an interface and the host doesn't know any route to the source address.
# The packet is called a 'martian'. You can log these packets (that should never arrive in fact).

if [ -r /proc/sys/net/ipv4/conf/all/log_martians ] && [ $log == "1" ]; then
	echo "Enabled Logging Of Martians"
	echo "1" > /proc/sys/net/ipv4/conf/all/log_martians
else 
if [ -r /proc/sys/net/ipv4/conf/all/log_martians ] && [ $log == "0" ]; then
	echo "Disabled Logging Of Martians"
	echo "0" > /proc/sys/net/ipv4/conf/all/log_martians
fi
fi 
	echo ""

#################################################################################################################################################################################

# Other ICMP messages are for example route redirect messages. 
# If your host isn't acting as a router, disable them.

if [ -r /proc/sys/net/ipv4/conf/all/accept_redirects ] && [ $nat ]; then
	echo "Enabled ICMP Redirects"
	echo "1" > /proc/sys/net/ipv4/conf/all/accept_redirects
else
if [ -r /proc/sys/net/ipv4/conf/all/accept_redirects ]; then
	echo "Disabled ICMP Redirects"
	echo "0" > /proc/sys/net/ipv4/conf/all/accept_redirects
fi
fi
	echo ""

#################################################################################################################################################################################

# Normally you have no control on the route a packet follows. 
# IP Source Routing (SRR) is a method of specifying the exact path that a packet should take. 
# Enabling this is generally a bad idea. Disabling goes as follows :

if [ -r /proc/sys/net/ipv4/conf/all/accept_source_route ]; then 
	echo "Disabled Source Routing"
	echo "0" > /proc/sys/net/ipv4/conf/all/accept_source_route
fi
	echo ""

#################################################################################################################################################################################

# We want to ignore ICMP dead errors

if [ -r /proc/sys/net/ipv4/icmp_ignore_bogus_error_responses ]; then
	echo "Ignoring ICMP Dead Errors"
	echo "1" > /proc/sys/net/ipv4/icmp_ignore_bogus_error_responses
fi
	echo ""

#################################################################################################################################################################################

### We want to ignore ICMP broadcasts

if [ -r /proc/sys/net/ipv4/icmp_echo_ignore_broadcasts ]; then
	echo "Ignoring ICMP Broadcasts"
	echo "1" > /proc/sys/net/ipv4/icmp_echo_ignore_broadcasts
fi
	echo ""

#################################################################################################################################################################################

# If we are not running FreeS/WAN we enable rp_filter. This setting can prevent, in a minor way, IP-spoofing.

if [ -r /proc/sys/net/ipv4/conf/all/rp_filter ] && [ $fswan ]; then
	echo "0" > /proc/sys/net/ipv4/conf/all/rp_filter
else

if [ -r /proc/sys/net/ipv4/conf/all/rp_filter ]; then
	echo "1" > /proc/sys/net/ipv4/conf/all/rp_filter
fi
fi

#################################################################################################################################################################################

# Reduce DoS'ing ability by reducing timeouts.

    echo "10" > /proc/sys/net/ipv4/tcp_fin_timeout
    echo "1800" > /proc/sys/net/ipv4/tcp_keepalive_time
    echo "0" > /proc/sys/net/ipv4/tcp_window_scaling
    echo "0" > /proc/sys/net/ipv4/tcp_sack

#################################################################################################################################################################################

# Did we allow ICMP echo-requests?

if [ $ping ]; then
	$ipt -A INPUT -i $wan -p icmp --icmp-type echo-request -j ACCEPT
fi

#################################################################################################################################################################################

# Log and drop fragmented, invalid and unclean stuff.
# Include TCP and IP options in log.

  $ipt -N FRAGMENTED
  $ipt -N INVALID
  $ipt -N UNCLEAN
if [ $log ]; then
	$ipt -A FRAGMENTED -f -j LOG --log-level $log_lvl --log-prefix "Fragmented: " --log-tcp-options --log-ip-options 
	$ipt -A INVALID -m state --state INVALID -j LOG --log-level $log_lvl --log-prefix "Invalid: " --log-tcp-options --log-ip-options
	$ipt -A UNCLEAN -j LOG --log-level $log_lvl --log-prefix "Unclean: " --log-tcp-options --log-ip-options
fi
	$ipt -A INPUT -f -j FRAGMENTED
	$ipt -A FRAGMENTED -f -j DROP
	$ipt -A INPUT -m state --state INVALID -j INVALID
	$ipt -A INVALID -m state --state INVALID -j DROP
	$ipt -A INPUT -m unclean -j UNCLEAN 
	$ipt -A UNCLEAN -m unclean -j DROP

#################################################################################################################################################################################

# Reserved.
# Create a new chain to handle reserved source addresses.
# So that we can log them as such.

  $ipt -N RESERVED

if [ $log ]; then
	$ipt -A RESERVED -j LOG --log-level $log_lvl --log-prefix "Reserved Source: "
fi

# No point in sending a reply.

	$ipt -A RESERVED -j DROP
	
for FOO in $reservd; do
	$ipt -A INPUT -i $wan -s $FOO -j RESERVED
done

#################################################################################################################################################################################

# Drop And Log Everything Else Arriving From The WAN.

if [ $log == "1" ]; then
	$ipt -A INPUT -i $wan -j LOG --log-level $log_lvl --log-prefix "Default Deny: "
fi

if [ $resp == "DROP" ]; then
	$ipt -A INPUT -i $wan -j DROP
else
	$ipt -A INPUT -i $wan -p tcp -j REJECT --reject-with tcp-reset
	$ipt -A INPUT -i $wan -p udp -j REJECT
	$ipt -A INPUT -i $wan -j DROP
fi

#################################################################################################################################################################################

# RESTART KLOGD (So we dont get flooded by iptables to tty).

if [ -x $doklogd ]; then
  killall -9 $doklogd
  $doklogd -x -c 4
	echo "Kernel Log Daemon Restarted"
	echo ""
fi

#################################################################################################################################################################################

# Save iptables configuration so the rules will still be in effect the next time we boot.

initcheck=`grep $iptsavec')' < $iptsave | awk '{print $1}' | cut -d ')' -f 1`

if [ -x $iptsave ] && [ $initcheck == "save" ]; then
	$iptsave $iptsavec
	echo ""

elif [ -x $iptsavet ] && [ $iptables_config ]; then
	echo -e $"Saving current rules to $iptables_config:                  [  \033[2;32mOK\033[0m  ]"
	touch $iptables_config
	chmod 600 $iptables_config
	$iptsavet -c > $iptables_config 2>/dev/null &&
	echo ""
	
else
	echo "Please Save Your Rules Manually."
	echo ""
fi
