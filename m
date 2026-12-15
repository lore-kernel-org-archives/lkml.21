Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320478;
	b=sxc7OEW5pQ0DyLNSX4fEwAu3MrDMZH74XmjuqRuSNUPkqk0JVXyz1QkalDus/LuOk0aO
	 Ebv4uLyOKSYWKPbSzbARyeAViV/XMs9S3bzPYOjjxz8Mx8bSDDmVdwXT4AnAdcPPL0mkw
	 AnbAOWf4/6DkeTytJU31N4IsoFC0ptTfGX6BQrGUX+y5I39bB/TVJmu0Lv/BzTzVGG6Vp
	 eM3XfDoTpswwMM1+fb9E3g3N5NbyFMPDJzN52p3W9x01JUM561GEGBIYgJmUlQPjUsiQL
	 85XJkPs5IPkLzE7VftWUG0sdDN6YxtW88Uj/emGNmRhmtKyMZPt4WEJ/wyNCHZdwSzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GCIh1LuGiIxz2MyTbUOSDg9enX2dy6j5qFlOYozdUP8=;
	b=kDITlvzyUG9bggLfAuPNiUY5DIo47Bj7eu/ovh5qgy0M6koRcTszDnccUqez5V5xzWJ7
	 lhtGx3Wwq6UM/UtAKKfWkqagAQKzyWap2XKzGFVtSmvPVR07Vd3NDIO64bBCT+aTKckzZ
	 oDQVHoEkIIzRjiReWxe0skft16vvHDtkvXkEGQnXxFuzTKhn1Wyb1Pq9DtH4Ocw/ZWgwJ
	 1+STNZNLS4v1r9TiqObjIKRhWokh6KlBuaH0Kh2mcXAMYaKU1FIpLnHH1wNJ1h8zX3O22
	 azms7e8Q8oeuvZRxTGUqUamHYpU4lIUQcc4Qdi3CeD3nLxHMboEEgUGShbeGixHV4Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ud17CzvT;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC1F606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC1F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ud17CzvT
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e09aa5264so263168f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797320476; x=1797925276; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GCIh1LuGiIxz2MyTbUOSDg9enX2dy6j5qFlOYozdUP8=;
        b=ud17CzvTEL9OFqSKo3pPAT5N2lTkJmwaKZsFBPwbVUrgXIjLPLx8IRuEfmU84GIX6T
         JRninzPzLWoPTB18/KTB5FGsy0n/7C051V6ycXde9uXVasswIHBppAQJhH6uuG/7Zxvk
         yjYWdJLF6KFhX16pvc2Z4Gj3hsO5QUB/aPAKFIJoOzz4syZV7kBpxPQ59g2VcZ7Kk5BS
         rRa9/0I8Z3n/WCLJeXeeUFWHXgXKoYihyXXKd+rqmP4FcRoCZqxLkiEg0KOx0fMJjc26
         4EAMOOlsX9uXP2OLTDmxLdm9PV8Iq0D8vw6wqSxWdIzcs5EnHakOhyeUUYRiIB6ZEJFd
         pRGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320476; x=1797925276;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCIh1LuGiIxz2MyTbUOSDg9enX2dy6j5qFlOYozdUP8=;
        b=tNOh90QPNyu+XBdNnuS/pcCERat9jUgZ3nig+btKRcfN+8J1+BNh2NPXLkzJUTfzNp
         NJN4LJs46vCfopkVPqSecypKHN1y0RrenSjmkM9bN18CdRxQVWjNgLasyHlNWo743A8L
         Q9/60FSfHW6Bc91Wk9Qa8aoH05ZuZYzwkmeflDv94fTShdGlwz7e5+kY+9ll3NWZGR+F
         SOqBWPh8YSFeMbISIFLuirCfGLqjvRAnfnL/BYSFD5IMMg/WSOXqJI0W8t+tbY27OXvH
         xYUd1ObPEhAb+e0qYYQylWrgI8JUXUsbXvc5P+qa4nWU4SkGWN71Qh/SGJb3z5x/j1Fu
         BzJQ==
X-Forwarded-Encrypted: i=1; AL+hErEcso5hN9fG1cH1/iQpgo4MxmwtgOpeunQvlT3c71nQ6CM/WR27Gu664pvXECqiMadQh92IsbXPQaL7/T4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SNpIOwLtemje+SLDfhO2UXrKmcOO4xt8SYin6iHHSXmHKtxU3
	zdzP0v0eoaYReKBLkaFPsuUfXAszgZ+jMeaG80PM+ttsZmh6Op0w8Eao
X-Gm-Gg: AZFdTZdjUzshVD37N/FN6x4Ft9CLbc+++4IP4Xl5iVBJkVMRrvZNoEpoph5e+CyAZY9
	/RlE9TUkRWN/MZE4sO8WKGBuB3T2TwHhgoEzM8v2m056of1RWpAAjmK4MO8hQ0bZVbu41hlWwfS
	mA+SSJcw0vIJZcjyahk2MVvJ77NB7lMPqZ6dgXFJQbFA8wnEYOBwgbdLSZZdwHn8LM0ckvxN7wv
	09TETReVHppA3qwG9+Ca01wlrTSKjBijYG/G+filO/qwgKbsObrJcoVGVnnGYpcMyasD4kjLDjH
	C8BU3R68tQTwL/2PspgAouPUlTjbqqOWQG7RgXJebchpaaJvTXgCz2/Z8FHNJ/rDuVEB+nRNr5W
	3qR1LpHnS9hsbhKL+e4+124CeMTH6iSmQs7W614bTIGhJpDcOt6TOI/+DAg4+zYNYQ0ecIWy575
	Ua0iP30ezsjPQVLrhbEo7ebYzTFBauwsS9BHmkpKjuTPi7QP/WT475kvuAp660YA4uDX9eyBr2U
	DWxe1qk4MWG41dMb2MLbyoNhur+/LfiuOGhn+bmzEG0Zp/RmEbYeQwb3qHjSvx5tbx1eeTnupH3
	tOVRe4WMHLyiP+q7ilpLxnLd+qziPJZaFpILTzKI+MHyU6BYtly46XYHNl1Pt25AU8h70nrEeeT
	3UqlvIm6uOrCOjkZVfH3PIP59k0g7dqqj9H740FUa6jRIZ3JzLTwEXWiiwo+JkpCY6gr7crz9Z0
	aoLVfGSvMSHF274/i4
X-Received: by 2002:a05:600c:3511:b0:4bb:fb24:c500 with SMTP id 5b1f17b1804b1-4bc368c4387mr163463155e9.20.1797320475940;
        Mon, 14 Dec 2026 23:41:15 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm375530635e9.3.2026.12.14.23.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:41:15 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Junyang Han <han.junyang@zte.com.cn>,
	=?UTF-8?q?Stefan=20D=C3=B6singer?= <stefandoesinger@gmail.com>,
	Felix Fietkau <nbd@nbd.name>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/5] net: ethernet: zte: zx279128s: offload flows to and from WLAN interfaces
Date: Tue, 15 Dec 2026 07:41:11 +0000
Message-ID: <20261215074111.741074-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111144426.1321237-1-isasmendi.agus@gmail.com>
References: <20261111144426.1321237-1-isasmendi.agus@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Agustin,

I read all five patches and ran them on my unit. The results come
first, then the code comments.

The short version: it works on my H3600 too, after one small fix for a
setup you probably did not test. The fix is at the end of this mail.

My test tree is v2 with the device tree changes I promised for v3 and
your traffic manager and BMU fixes, on v7.4-rc1 with the L2 cache off,
booted from RAM, plus your five patches and Felix's nf_tables patch.
The client is a PC Wi-Fi card on the 5 GHz AP (80 MHz, about -67 dBm),
the server is the same PC on lan4, the router does NAT, and the
flowtable has lan4 and the AP interface.

My first runs stalled after a few frames, in both directions. My test
puts the AP on its own routed network (10.20.0.0/24 on the AP
interface) instead of making it a port of br-lan. A station then sends
its routed frames to the AP interface's own address, which here is
08:aa:89:4a:54:0b, while the switch ports have :08.
zx_update_mac_tables() only puts the ports' addresses in the ONU MAC
table, so the fabric does not treat the injected frames as routed. They
never reach the classifier entry, and they are not trapped to the CPU
either: wlan_state counts them as injected with trapped=0, the CPU ring
gets nothing extra, and lan4's MAC counter only counts what the CPU
sends itself. The other direction works, but without the station's
ACKs every TCP flow stops. With the AP as a port of br-lan the stations
send to br-lan's address, which is in the table, and your patches work
as they are. I guess that is how you tested.

The fix adds the address of every AP interface bound to a WLAN port to
the ONU MAC table (not to the trap table), and updates the table when a
port is bound or released and when the interface changes its address.
It applies on top of your patch 4, feel free to fold it in.

With the fix, 20 s TCP transfers:

                          towards the client   from the client
  CPU path, no flowtable  146-148 Mbit/s       173-176 Mbit/s
  hw, AP routed           162-163 Mbit/s       281-301 Mbit/s
  hw, AP in br-lan        192-194 Mbit/s       281-290 Mbit/s

64 MiB transfers have matching SHA-256 sums both ways in both setups,
a 5 minute soak (32 runs with 16 MiB hash checks) had no failure, and
the kernel log stays clean. Taking the AP down and up tears the flows
down, and they go back to the hardware about 2 s after the station has
reconnected.

I also compared three ways to forward on the same kernel with iperf3,
AP routed, 15 s per run: cpu is no flowtable, sw is the flowtable
without "flags offload" (what the OpenWrt driver does with Wi-Fi flows
today, it declines them for the hardware), and hw is your patches.

                               cpu    sw     hw
  TCP to the client, 1 stream  150    151    162 Mbit/s
  TCP from the client, 1       155    258    270 Mbit/s
  TCP to the client, 4         135    147    160 Mbit/s
  TCP from the client, 4       173    268    298 Mbit/s

Router CPU load at a fixed UDP rate, both cores added up (200% is all
of it), three runs each for sw and hw:

                               cpu     sw         hw
  130 Mbit/s to the client     133%    79-85%     81-88%
  200 Mbit/s from the client   127%*   96-100%    66-75%
  * with 9% loss

So from the client the hardware path saves about a third of a core.
Towards the client it saves nothing I can measure: delivering from the
ring to the AP seems to cost about what the software flowtable costs,
and in hw mode most of it is on CPU0 (59-72% against 14-24% on CPU1).
I have not looked into why yet.

One more thing: in hw mode TCP from the client had 25 retransmissions
in 15 s with one stream and 100 with four, against none in sw mode.
Maybe reordering when a flow moves from the CPU to the fabric, I have
not checked.

Your coherent setup works here too. With the L2 cache off the CPU path
gets 144 to 159 Mbit/s towards the client (130 to 145 without it) and
170 to 180 from it (165 to 171). The MT7915 firmware loads with the
coherent DMA ops, and the 64 MiB transfers match both ways.

As I wrote before, this will go on top of my netdev series. These are
the parts that will move under you there:

- The switch binding will use ethernet-switch.yaml and ethernet-port
  like Rob asked, so your patches 1 and 2 need to follow that.
- Your traffic manager reset and your BMU fix will be folded into the
  driver patch.
- There is a new zx_sw_init_vlans() that fills the VLAN table of the
  bridge block (see below).
- zx_eth_probe() will look different, the DMA is started at the end of
  the probe and the error paths changed, so the hunks there will not
  apply.

On the code, mostly patch 3.

zx_wlan_port_of_egress() and zx_wlan_port_of_ingress() look up the
interface under rcu_read_lock() and then use the pointer after
rcu_read_unlock(). The reference is only taken later in
zx_wlan_port_get(). The flow offload work does not hold RTNL, so the
interface can go away in between. I think the reference has to be
taken inside the RCU section, and netdev_hold() with a tracker would
be nicer than dev_hold().

zx_wlan_is_ap() reads dev->ieee80211_ptr, which only exists with
CONFIG_CFG80211, so a COMPILE_TEST build without cfg80211 breaks. The
ingress hook also needs CONFIG_NETFILTER_INGRESS, without it
nf_register_net_hook() returns -EOPNOTSUPP, and the Kconfig only asks
for NETFILTER. Maybe the WLAN part should get its own Kconfig symbol
that depends on CFG80211 and NETFILTER_INGRESS, with stubs when it is
off. Then the plain switch driver does not need netfilter at all.

The marker in skb->cb[40]. mac80211 clears the cb before it hands the
frame up, but then the frame can go through GRO, and GRO keeps its own
control block in the cb. So a frame from the radio can reach the hook
with any byte in that place. As far as I can see the worst case is
that such a frame stays on the CPU path, so nothing breaks, but I
expect questions about private bytes in the cb that have to survive
other layers.

zx_wlan_rx_deliver() calls ip_fast_csum(iph, iph->ihl) with the ihl
from the frame. It only checks that 20 bytes are there, not that ihl
is at least 5 and that the whole header is inside the frame.

zx_wlan_trap_rx() finds the start of the frame by trying offsets 0 and
2 and looking for a valid ethertype. The comment talks about two other
layouts but there is only one other offset. Is there a bit in the
descriptor that says which layout it is? Guessing from the ethertype
can match by accident.

Two small ones in zx_eth_rx(). The 15 in "port >= 15" and "port - 15"
took me a moment, it is ZX_WLAN_PORT(0) - 1 because port is the
hardware ingress number minus one. A named constant or ZX_WLAN_PORT()
there would make that clear. And zx_wlan_trap_rx() reads the buffer
before the dma_rmb() that the normal path has in front of its memcpy.

zx_wlan_flow_held() walks all 128 flow slots for every TCP or UDP
frame the interface receives. That is fine for an RFC, a small hash
table would do later.

About VLANs. The VLAN table fix I sent you writes VIDs 2 to 4094 with
only the five switch ports as members, not the WLAN ports. Your hook
only injects untagged frames as far as I can see, so it should not
matter, but did you ever see a tagged frame go through the ring?

On the design question I cannot speak for netdev. From the driver's
side I am fine with this living in the switch driver.

When you have a version on top of the new series I will test it again
on my unit.

As with my series, I used an AI coding assistant for the debugging and
for the fix below. I checked the result and tested it on my unit as
described above.

Best regards,
Navid

-- >8 --
Subject: [PATCH] net: ethernet: zte: zx279128s: list bound AP addresses as routed MACs

A station sends its routed frames to the address of the AP interface it
is associated with. When the AP interface has an IP network of its own
instead of being a bridge port, that address is not one of the switch
ports' addresses, and the fabric does not treat the injected frames as
routed: they never reach the classifier entry and are lost, without a
trap to the CPU. Offloaded flows from such a station stall after their
first frames.

List the address of every AP interface bound to a WLAN port in the ONU
MAC table, next to the ports' own addresses, and update the table when a
port is bound or released and when the interface changes its address.
The trap table keeps only the ports' addresses.

Signed-off-by: Navid Ghahremani <ghahramani.navid@gmail.com>
---
 drivers/net/ethernet/zte/zx279128s-ppe.c  | 56 ++++++++++++++++-------
 drivers/net/ethernet/zte/zx279128s-wlan.c | 10 +++-
 2 files changed, 49 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/zte/zx279128s-ppe.c b/drivers/net/ethernet/zte/zx279128s-ppe.c
index e02d6bfbddd9..c4aaf15ce6d6 100644
--- a/drivers/net/ethernet/zte/zx279128s-ppe.c
+++ b/drivers/net/ethernet/zte/zx279128s-ppe.c
@@ -652,35 +652,59 @@ void zx_update_traps(struct zx_eth_adapter *adapter)
 	spin_unlock(&adapter->trap_lock);
 }
 
+/* Add @addr to @addrs unless it is there already; returns the new count */
+static int zx_mac_list_add(const u8 **addrs, int n, int max, const u8 *addr)
+{
+	int j;
+
+	for (j = 0; j < n; j++)
+		if (ether_addr_equal(addrs[j], addr))
+			return n;
+	if (n < max)
+		addrs[n++] = addr;
+	return n;
+}
+
 /*
  * Frames to the ports' own addresses reach the CPU through the trap table,
  * or with flow offload active, through the ONU MAC table, which marks them
  * as routed so that the classifier sees them first.  Addresses beyond the
- * trap table still reach the CPU as unknown unicast.  Called with ppe_lock
- * held, after an address or the offload state changed.
+ * trap table still reach the CPU as unknown unicast.
+ *
+ * The ONU MAC table also lists the addresses of the AP interfaces bound to
+ * WLAN ports.  A station sends its routed frames to the AP interface's own
+ * address when the interface has its own IP network (not a bridge port), and
+ * the fabric drops an injected frame to an address it does not know as
+ * routed, without a classifier lookup and without trapping it.
+ *
+ * Called with ppe_lock held, after an address, a WLAN port binding or the
+ * offload state changed.
  */
 void zx_update_mac_tables(struct zx_eth_adapter *adapter)
 {
 	static const u8 none[ETH_ALEN];
 	void __iomem *base = adapter->base;
-	const u8 *addrs[ZX_NUM_PORTS];
-	int i, j, n = 0;
+	const u8 *addrs[ZX_SPA_ONU_MAC_NUM];
+	int i, n = 0, nports;
 	u32 w[2];
 
 	lockdep_assert_held(&adapter->ppe_lock);
 
 	/* each distinct port address once */
-	for (i = 0; i < ZX_NUM_PORTS; i++) {
-		struct net_device *dev = adapter->ports[i];
-
-		if (!dev)
-			continue;
-		for (j = 0; j < n; j++)
-			if (ether_addr_equal(addrs[j], dev->dev_addr))
-				break;
-		if (j == n)
-			addrs[n++] = dev->dev_addr;
-	}
+	for (i = 0; i < ZX_NUM_PORTS; i++)
+		if (adapter->ports[i])
+			n = zx_mac_list_add(addrs, n, ZX_SPA_ONU_MAC_NUM,
+					    adapter->ports[i]->dev_addr);
+	nports = n;
+	/* then the bound AP interfaces, for the ONU MAC table only */
+	if (adapter->wlan)
+		for (i = 0; i < ZX_WLAN_PORTS; i++) {
+			struct net_device *vif = adapter->wlan->ports[i].vif;
+
+			if (vif)
+				n = zx_mac_list_add(addrs, n, ZX_SPA_ONU_MAC_NUM,
+						    vif->dev_addr);
+		}
 
 	for (i = 0; i < ZX_SPA_ONU_MAC_NUM; i++) {
 		zx_mac_words(adapter->ppe_active && i < n ? addrs[i] : none, w);
@@ -689,7 +713,7 @@ void zx_update_mac_tables(struct zx_eth_adapter *adapter)
 	}
 	for (i = 0; i < ZX_SPA_TRAP_DMAC_NUM; i++)
 		zx_set_trap_dmac(adapter, i,
-				 !adapter->ppe_active && i < n ? addrs[i] : none);
+				 !adapter->ppe_active && i < nports ? addrs[i] : none);
 }
 
 /*
diff --git a/drivers/net/ethernet/zte/zx279128s-wlan.c b/drivers/net/ethernet/zte/zx279128s-wlan.c
index 29970db47a41..47ce44e1755d 100644
--- a/drivers/net/ethernet/zte/zx279128s-wlan.c
+++ b/drivers/net/ethernet/zte/zx279128s-wlan.c
@@ -594,6 +594,8 @@ static int zx_wlan_port_get(struct zx_wlan *w, struct net_device *vif)
 		netdev_warn(vif, "no ingress hook: flows from this interface stay in software\n");
 	dev_hold(vif);
 	WRITE_ONCE(port->vif, vif);
+	/* its stations send routed frames to its own address */
+	zx_update_mac_tables(w->adapter);
 	dev_dbg(w->adapter->dev, "%s bound to WLAN port %#x\n", vif->name,
 		ZX_WLAN_PORT(free));
 	return free;
@@ -608,6 +610,7 @@ static void zx_wlan_port_put(struct zx_wlan *w, int slot)
 	if (!vif)
 		return;
 	WRITE_ONCE(port->vif, NULL);
+	zx_update_mac_tables(w->adapter);
 	for (i = 1; i < ZX_PPE_FLOWS; i++)
 		if (w->flow_key[i] && w->flow_port[i] == slot)
 			zx_wlan_flow_set(w->adapter, i, 0, 0);
@@ -705,12 +708,17 @@ static int zx_wlan_netdev_event(struct notifier_block *nb, unsigned long event,
 	struct net_device *dev = netdev_notifier_info_to_dev(ptr);
 	int i;
 
-	if (event != NETDEV_UNREGISTER || !zx_wlan_is_ap(dev))
+	if ((event != NETDEV_UNREGISTER && event != NETDEV_CHANGEADDR) ||
+	    !zx_wlan_is_ap(dev))
 		return NOTIFY_DONE;
 	mutex_lock(&w->adapter->ppe_lock);
 	for (i = 0; i < ZX_WLAN_PORTS; i++) {
 		if (w->ports[i].vif != dev)
 			continue;
+		if (event == NETDEV_CHANGEADDR) {
+			zx_update_mac_tables(w->adapter);
+			continue;
+		}
 		zx_ppe_wlan_flush(w->adapter, i);
 		zx_wlan_port_put(w, i);
 	}
