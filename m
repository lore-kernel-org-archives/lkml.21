Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750547;
	b=I8dBxsGwHkd38HqlpmuBuy+W1jVoJ2gjP5W3KBoMh+fPLf6VvaEP46iep9YO8EqKatBV
	 NMKmKZzUBBcGzwVBVKY6yE2VSvRH2kuMKvYVLhU4fk52xTGu8zn4eSA+b19g8ydGzfSRZ
	 G1OyIDoNWrv5jwaCaVIR7xoPpfhe7BiH6+hbGQVVZG4emB1rMnyqpN9a1kaJ+8/K8SGlc
	 kxitUQdOy12+v/xcFJQ/6O1vnZof+k3GSDIQN0bJ6WMcgccYnERqjXndiJIckAG86bQ2r
	 URRVr/lGIMhogC/999/sEW4/GoE8hCqzXqMHw7ZmLS1FX3NodWwsnjUnRhPeJ6pDOfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lbr7J/bZmwdtI8gSQ2pdKPKn+Rc4vfduKqhzutbd4Qk=;
	b=hlOMkSghgvWWJqrIQWbhlLTrxYBZqIqhfD/ySzKy90w044TcC1rW9Ujc8wYoCN2fAPhT
	 xc5O4Q3oqdaTxUy46CKLVWLWAgRMqQOpY18H5RA31TVXvF18SfNIlcJd60iu2XXQPaeEF
	 xAgD1G365danUwb7XNUM9jiAWdeckjzUcWwP6/9MN2BCmoeAhSJozm5h6yqp0yf/tr3vn
	 Y+1ZWfpe9QZlyYu/FaOyG46lQqQC0WgtLjT45tHCYyQGNS0WrRA1ZMVqONsZNnXBMmT//
	 YZJ6jtFprlQCEfUiz7uyEPrxRfVlOr/NpqLvLv6LcO/xvKzO0+6Tn2pnCt5RrzUFLDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O50P32Wy;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC67060A2603
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC67060A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O50P32Wy
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d1f92f073so4879336eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750546; x=1799355346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lbr7J/bZmwdtI8gSQ2pdKPKn+Rc4vfduKqhzutbd4Qk=;
        b=O50P32WyV7uQce//zNGfwLRHOHsugnfRY1NgfoDrReFOzUal35kna0Y0Tb9IweptQO
         vN2YEP9JekBZPILqUs8y/5OZVNiYLPWJPegnu35Uga3ltAVo+X7SYy8ilP4kkU9pNodg
         0nbyTkWrwjurizeHXGKMFq2mppWdwfqVyYOL3aj1fnOtMO+K+LVjwVlIlXzDDUxh8jOu
         H2DMBoUhCHIvcycs2NTGxi1loGGucxxcYhxLZ6+QAolCiqjQxoeGnbdk3Snc/i/Tnugv
         V6Hsqkw1mV9YQGAAkBY0TBzvfEFpIo8bRNE/LOB2IF3IP9o743YLiPrlnkmIRgezvusy
         gL/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750546; x=1799355346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lbr7J/bZmwdtI8gSQ2pdKPKn+Rc4vfduKqhzutbd4Qk=;
        b=AiLXetmqZtAHeXIPZ9/Jva3wRJ9aXgSfAA6KgRT224mMCQjOmEWFiP50JnguKUHKwU
         IY69LEX/+94xgpr//kBFueZFWFCiLWcairVZ9m7RmPdQ28K2eU0ayPctv2onIVbgTwCg
         B3C6YK9u2yO722WNDLTYm/KJj69v9PXYZxCPlZ1Rf9q4+PAbniEcpXrATMg1TGDVJx01
         o3hI6iaCWIJJ/+AHLnkarIeud2oViBaRIAoaPt1OeUVUCLvlNX5gSlyBku/e4KFTBOnY
         M+uA8dOtayH6tXk/HzC42HTx3H6GdK9ppeQ0Yf2I3kFQ/ergZ7dm068WHiBzV/9tIAzs
         tT6g==
X-Forwarded-Encrypted: i=1; AL+hErEHz/XfO407gzlaB6/VyNEI3B98xdYUZH+EJgOUwVNzeXmIURZfh0cmn5HSt2OM8OpPFGJPUYCsVH7LDIk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFF1MApN1e6EiZ1n4wXYUETtT6v+Lb3C0s720uH8awVcNgJ3W6Y
	kNK5bWUB/cQcd+XsIjQLnf9HZ34FmrfJ6EK3DPQP5TV/UkyvsqBGdZ9T
X-Gm-Gg: AZFdTZdiDxvUv2h42+RXt3y88eSsKxnq2IZdQLyn5KM3zTfza8WRe96+7OifGqPqOOA
	ifzZJCUxLFVBSk0fHJqpWI7Cc7QARSjXazIBcl8LfFup1jS+CvPZbc5lQVuOBs+p7Yu0VkJOxmV
	St/6MkmPY6YGhinJjdwLXM5Bol+IX3sXM0WOlngPPnh8G0da7zovYbkGflylBOa7a9UzYYCb2dE
	9jlhoo0nxchMceA9j0rpEewXCGK10jrw1mP4wHsTt++9IYiv/GIf9wN9qS5onp30iWg6QR4so8H
	kMla/I1UfkccMwhB3d6gNjyS58NJ0Qm7ur9psiUozNE6AWH1KJerru8dPDNIbBIPH5vYgYNDTTC
	EtACVhg9/2Nl53GO0h5vcictMaAntsrRN1YTN+iv9JszXmu6qDHe45VIRvxyha3+QwH4K6P9mrU
	LGd0/tWCbg7f+1yqphAvNwphBRZjKr6XQY4CinUo+awA5XYW1cQ8GXULpzhd7brnHXB94yt45/9
	dzPRNvpvn/ScjXjpbqIoNQp2z9/Ug2LFA39gY9FLVWAhVDvVDVVAsIVUxGBa3KdmK8N4c289nie
	7oQbdFWPcxvT0RORG+rfeV/tHQLe0OZ3i8tgcdkxxX6qrg5dO2lT
X-Received: by 2002:a05:7300:115f:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38ad4a4aeedmr32479079eec.5.1798750545845;
        Thu, 31 Dec 2026 12:55:45 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:44 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 07/15] net: au1000: restore receive filtering before enabling RX
Date: Thu, 31 Dec 2026 12:55:11 -0800
Message-ID: <20261231205519.1376908-8-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

MAC initialization overwrites the receive mode, dropping promiscuous and
multicast settings after a watchdog reset without notifying the network
stack. Restore the requested filtering before the control write that
enables RX, avoiding a window with the wrong filter.

Factor receive-mode programming into a helper shared by initialization
and the receive-mode callback. Hold the address-list lock before the
device lock through initialization so the filter snapshot stays current.
Protect callback control-register updates with the device lock as well.

The core can still call the receive-mode callback while IFF_UP is
set on close, after the driver has gated the MAC clock. Check
mac_enabled under the same lock before accessing the control or hash
registers. The next open restores the filter from the address list.

Keep the all-multicast message at debug level. Both initialization
and the subsequent receive-mode callback program the filter on open,
and watchdog recovery also replays it.

Sashiko AI review identified the close race and repeated messages.
A host test reproduced both with simulated registers. OpenAI Codex
assisted with these changes and testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 28 ++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 286be05220f2..f72b4af3aaf3 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -692,6 +692,8 @@ static const struct ethtool_ops au1000_ethtool_ops = {
 	.set_link_ksettings = phy_ethtool_set_link_ksettings,
 };
 
+static u32 au1000_rx_mode(struct net_device *dev, u32 reg);
+
 /* MDIO may already have enabled the MAC. Force a reset on every start. */
 static void au1000_init(struct net_device *dev, bool restart)
 {
@@ -742,6 +744,8 @@ static void au1000_init(struct net_device *dev, bool restart)
 		control |= MAC_FULL_DUPLEX;
 	}
 
+	control = au1000_rx_mode(dev, control);
+
 	writel(control, &aup->mac->control);
 	writel(0x8100, &aup->mac->vlan1_tag); /* activate vlan support */
 	wmb(); /* drain writebuffer */
@@ -1049,20 +1053,19 @@ static void au1000_work(struct net_device *dev, unsigned long events)
 	enable_irq(dev->irq);
 }
 
-static void au1000_multicast_list(struct net_device *dev)
+/* Caller holds the address-list lock and aup->lock. */
+static u32 au1000_rx_mode(struct net_device *dev, u32 reg)
 {
 	struct au1000_private *aup = netdev_priv(dev);
-	u32 reg;
 
 	netif_dbg(aup, drv, dev, "%s: flags=%x\n", __func__, dev->flags);
-	reg = readl(&aup->mac->control);
 	if (dev->flags & IFF_PROMISC) {			/* Set promiscuous. */
 		reg |= MAC_PROMISCUOUS;
 	} else if ((dev->flags & IFF_ALLMULTI)  ||
 			   netdev_mc_count(dev) > MULTICAST_FILTER_LIMIT) {
 		reg |= MAC_PASS_ALL_MULTI;
 		reg &= ~MAC_PROMISCUOUS;
-		netdev_info(dev, "Pass all multicast\n");
+		netif_dbg(aup, drv, dev, "Pass all multicast\n");
 	} else {
 		struct netdev_hw_addr *ha;
 		u32 mc_filter[2];	/* Multicast hash filter */
@@ -1076,7 +1079,22 @@ static void au1000_multicast_list(struct net_device *dev)
 		reg &= ~(MAC_PROMISCUOUS | MAC_PASS_ALL_MULTI);
 		reg |= MAC_HASH_MODE;
 	}
-	writel(reg, &aup->mac->control);
+	return reg;
+}
+
+static void au1000_multicast_list(struct net_device *dev)
+{
+	struct au1000_private *aup = netdev_priv(dev);
+	unsigned long flags;
+	u32 reg;
+
+	spin_lock_irqsave(&aup->lock, flags);
+	/* IFF_UP can outlive the MAC clock during close. */
+	if (aup->mac_enabled) {
+		reg = au1000_rx_mode(dev, readl(&aup->mac->control));
+		writel(reg, &aup->mac->control);
+	}
+	spin_unlock_irqrestore(&aup->lock, flags);
 }
 
 static const struct net_device_ops au1000_netdev_ops = {
-- 
2.53.0

