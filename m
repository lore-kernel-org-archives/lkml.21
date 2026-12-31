Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750541;
	b=TirbOIxKM/Oxjd1I9tiOedSITMW0Qb+gBOlEGzNTfSh6jufGVbqpllyHhJ53PxWsNwte
	 9R2wttKc/V8br43shBW+IN8vcy8UDPOd4KnS6AFG7Hj8A0KGz3Pu79BJEK4+xZ8ukcGAS
	 5zYEAixMGvBikIpEcpjHeGymvck/s65IGfLP/GYfKUSYqB4iRJjVbRXvHPLTjM7PMdGwC
	 WJuMP1NZTgU4vj7W3QVkO2Cln4Dyy826Y65Lokets3A0DzKO3uwton8kqBnub5aNK/1vO
	 V+VsRyw3fqZyb2NIJddI2AGKKAcsAge+VDcMW+YCutry9h9By53GbBLn0ItR3TmDvIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wEJKro2HMbbhpFl9nSmDORWa7zwwguST9VT1b9e/hrw=;
	b=EWHRJVI096EiJEq63yetbNlnjfu44ZBkgHnqU6pOsQxazDWZHY9qJmlYp4lK7ZwxtYlQ
	 YO/lE8h0EMQY1JOiInjf3G1KKqRNM7HtiiqA6z+LBCLtJyhgobff6cGczGHAZohQUkjTw
	 eJF42a6qAw+qA2XkuyqXbIepcNsO6ZvayKANIrofKM0JnkzY/ut5WkqyYdOGbF/0lwCWc
	 JhvN2iJAY37aM4bVyBlL/FAHAp4b3tX0yUJ4DHYmCRuFd234g0/Hr3fF4OfVM0dIEU3YD
	 vBa3MZH4e0vfD8xpnCSx+/7eoygh6TPzXfvErtD0GU4t/ZmgjR9zU8avJzJhKox9IfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ey0DvNyB;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A1F60A261A
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A1F60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ey0DvNyB
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab8092b33so12595213eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750540; x=1799355340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wEJKro2HMbbhpFl9nSmDORWa7zwwguST9VT1b9e/hrw=;
        b=ey0DvNyB0GFpr7k+rHKZ6vxRir3hWqThsR+fOFRsGJGBPMPwj22z6KQ4KxkI5fdbUn
         tlfgu3MSBhwKdFxlHkj/2/7IxfwkqCz99+bRSzu5HB5h95VTt+CUp4U6JHb/gbOhZ1ji
         sg1OMBHw9HdDHHWOJWiovaKeZILVmyhB8qUEGiDoddX/6b3ndo7DZmxvV2WRx4JlHRY6
         Kf9SzUsYWJxJWhIloC8sKdpMfIVlRSdo4tkdyW9KFmHkr/p9Thg2lyvpO+8UsyV2fYXs
         LewlUcm4RbbenFQQuuu/vsi17o4IzZMDplwU+SgYYmWTlhZctlR8qY3zgM5KG3tXPUw9
         GzIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750540; x=1799355340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wEJKro2HMbbhpFl9nSmDORWa7zwwguST9VT1b9e/hrw=;
        b=jNoE2tXvFk3m6AJBRd+kM5IbsZDTT/+vqCcZaRXjpTcJtIzH/HcrE+TmDePJEfds/W
         l2hhJ454eL87g0FLmNHAIGPdyUEL2EuWenoEoaJdn2nTLsqUPXAg0Iudkbwg2JSRNEs9
         jEOu4DAn8CYfFdKo2rGBZIVgGjG8kX7RvjcUbhau6nbv2Tr4ukyL9lYKm9OsiUITgnZJ
         7pFF/itERCs1WVK9yVaruyZ/5mE1Jm666h/0rrgj45QkCyb9weMAFvQklglhlPwFdUt+
         XlFC7hYWa5cPfWLXQsF+xNaOyYSQGlG43msL0pWSzygAWQfjWArVUNOHQmDYUYnQ0Ma5
         8WEQ==
X-Forwarded-Encrypted: i=1; AL+hErEqfJj8sS2kWx6HaEzy+DFb9+SIMixfxw5LDv4KliBm7GY0I6jCoJZRTmgiGtxDTo6NgloNvcfW+F7Katg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi3aYfQixH8FgX84kxwbD5oxPNjyB/Dm7AXTFyQa1g2vfVRkWc
	SDalYVbNou6IjZkhm7Ovs20iFREivc0FKP6gp2LsBscZawlS09MUfePt
X-Gm-Gg: AZFdTZchFDdpqzJ2xQ0EFVRKZdFnFzZPv4GLkTtXM+ENel3nFtqSPmKtSgP9ktiCNsu
	G0sBd8PV9y3qeJVI/7pCSf5UO6p2jZD0nXVy0hBCG8HSTKJnZpTwamvPyQzBoqvISqbHFuIKZGP
	uiJMyySNFhKXBqKYIrXrYWMfcK3G7wqx/FKuDEjDvwRsnYBSC6Lx8TQBHoClHhqJJQn+cL8hcg8
	JdiTt99Wu8N2wPN0mWiWSj5OEvDSpDPHZbtnjeaHvpGWpO+oQRnvRFiWf7WyKL1FAfDloPl4gYn
	hl7eHE6kLmL7Hi9okRgjMxQvQjrbtmW+PArml6E2gsLMlcfaVt+OkjLKl/8n10XA7vdXWkfaU65
	hlXHeX+J7Nm8mh86hsfXFZBQ2vVdVV7TQd/Kh4oQbeYEvB+phveIZvQVF51YnTFwlW9nlYIEHK4
	JwUaMrfgCMKaPpa07B2V0vkSyHbEc0OEsKXIk8ajq2/Wl4y/E2FULc3TrTphMKGgQQRGep/BYDz
	w1z3RyLxN8mWyG2q7mH6bhcPOR3YSI0cV6sgz3gepKGmLjb3IPpwjuLkQo+KN6ImZGipYSUClAm
	X0kcTkC7voi+0uvCK6xGPj+d4Q9Ltw==
X-Received: by 2002:a05:7300:dc05:b0:38a:c38a:aa84 with SMTP id 5a478bee46e88-38b278e3df9mr36787564eec.24.1798750540005;
        Thu, 31 Dec 2026 12:55:40 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:39 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 04/15] net: au1000: serialize MAC resets with MDIO transfers
Date: Thu, 31 Dec 2026 12:55:08 -0800
Message-ID: <20261231205519.1376908-5-f.fainelli@gmail.com>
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

The MII controller shares the MAC clock. An MDIO callback enables the
MAC under the device spinlock but releases it before accessing the MII
registers. A concurrent close can gate the clock before the next read,
which can hang the MTX-1. The TX watchdog can also reset the controller
mid-transfer and make an aborted transaction look complete.

Take the bus mdio_lock before gating the clock or forcing a reset.
This covers all users of the bus, including those without an attached
PHY. Keep the bus allocated until after the final reset on removal.
Take the mutex outside the device spinlock and release it before
calling phylib.

The watchdog runs in softirq context. Defer recovery to ndo_work,
which runs under RTNL for this driver. Recheck the stopped queue and
timestamp after waiting for MDIO and disabling the IRQ. Drain TX
before resetting the rings since the watchdog no longer holds the
queues frozen when the work runs. Keep the address list and device
locks across reset and reinitialization to exclude filter and link
updates while the clock is off. Cancel pending recovery on close.

The next patch waits for write completion under the same bus lock.
Sashiko AI review identified the race in that change. A host harness
using the driver callbacks and simulated MMIO reproduced a read with
the clock gated and a stuck write returning success after a watchdog
reset. The race was not forced on hardware. OpenAI Codex assisted
with the fix and testing.

Fixes: 0638dec01e89 ("[PATCH] net: au1000_eth: PHY framework conversion")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/ethernet/amd/au1000_eth.c | 137 ++++++++++++++------------
 1 file changed, 73 insertions(+), 64 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 7063f9e5bc7c..245cec63bbfc 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -31,6 +31,7 @@
 #include <linux/slab.h>
 #include <linux/interrupt.h>
 #include <linux/netdevice.h>
+#include <linux/mutex.h>
 #include <linux/etherdevice.h>
 #include <linux/ethtool.h>
 #include <linux/mii.h>
@@ -70,6 +71,8 @@ MODULE_AUTHOR(DRV_AUTHOR);
 MODULE_DESCRIPTION(DRV_DESC);
 MODULE_LICENSE("GPL");
 
+#define AU1000_WORK_TX_TIMEOUT	BIT(0)
+
 /* AU1000 MAC registers and bits */
 #define MAC_CONTROL		0x0
 #  define MAC_RX_ENABLE		(1 << 2)
@@ -241,25 +244,29 @@ MODULE_LICENSE("GPL");
  * ps: make sure the used irqs are configured properly in the board
  * specific irq-map
  */
-static void au1000_enable_mac(struct net_device *dev, int force_reset)
+static void __au1000_enable_mac(struct au1000_private *aup)
 {
-	unsigned long flags;
-	struct au1000_private *aup = netdev_priv(dev);
+	lockdep_assert_held(&aup->lock);
 
-	spin_lock_irqsave(&aup->lock, flags);
+	writel(MAC_EN_CLOCK_ENABLE, aup->enable);
+	wmb(); /* drain writebuffer */
+	mdelay(2);
+	writel(MAC_EN_RESET0 | MAC_EN_RESET1 | MAC_EN_RESET2 |
+	       MAC_EN_CLOCK_ENABLE, aup->enable);
+	wmb(); /* drain writebuffer */
+	mdelay(2);
 
-	if (force_reset || (!aup->mac_enabled)) {
-		writel(MAC_EN_CLOCK_ENABLE, aup->enable);
-		wmb(); /* drain writebuffer */
-		mdelay(2);
-		writel((MAC_EN_RESET0 | MAC_EN_RESET1 | MAC_EN_RESET2
-				| MAC_EN_CLOCK_ENABLE), aup->enable);
-		wmb(); /* drain writebuffer */
-		mdelay(2);
+	aup->mac_enabled = 1;
+}
 
-		aup->mac_enabled = 1;
-	}
+static void au1000_enable_mac(struct net_device *dev)
+{
+	struct au1000_private *aup = netdev_priv(dev);
+	unsigned long flags;
 
+	spin_lock_irqsave(&aup->lock, flags);
+	if (!aup->mac_enabled)
+		__au1000_enable_mac(aup);
 	spin_unlock_irqrestore(&aup->lock, flags);
 }
 
@@ -329,7 +336,7 @@ static int au1000_mdiobus_read(struct mii_bus *bus, int phy_addr, int regnum)
 	/* make sure the MAC associated with this
 	 * mii_bus is enabled
 	 */
-	au1000_enable_mac(dev, 0);
+	au1000_enable_mac(dev);
 
 	return au1000_mdio_read(dev, phy_addr, regnum);
 }
@@ -342,7 +349,7 @@ static int au1000_mdiobus_write(struct mii_bus *bus, int phy_addr, int regnum,
 	/* make sure the MAC associated with this
 	 * mii_bus is enabled
 	 */
-	au1000_enable_mac(dev, 0);
+	au1000_enable_mac(dev);
 
 	au1000_mdio_write(dev, phy_addr, regnum, value);
 	return 0;
@@ -355,7 +362,7 @@ static int au1000_mdiobus_reset(struct mii_bus *bus)
 	/* make sure the MAC associated with this
 	 * mii_bus is enabled
 	 */
-	au1000_enable_mac(dev, 0);
+	au1000_enable_mac(dev);
 
 	return 0;
 }
@@ -616,10 +623,10 @@ static void au1000_reset_mac(struct net_device *dev)
 	netif_dbg(aup, hw, dev, "reset mac, aup %x\n",
 					(unsigned)aup);
 
+	/* MDIO callbacks need the MAC clock for the entire transaction. */
+	guard(mutex)(&aup->mii_bus->mdio_lock);
 	spin_lock_irqsave(&aup->lock, flags);
-
 	au1000_reset_mac_unlocked(dev);
-
 	spin_unlock_irqrestore(&aup->lock, flags);
 }
 
@@ -677,16 +684,8 @@ static const struct ethtool_ops au1000_ethtool_ops = {
 	.set_link_ksettings = phy_ethtool_set_link_ksettings,
 };
 
-/*
- * Initialize the interface.
- *
- * When the device powers up, the clocks are disabled and the
- * mac is in reset state.  When the interface is closed, we
- * do the same -- reset the device and disable the clocks to
- * conserve power. Thus, whenever au1000_init() is called,
- * the device should already be in reset state.
- */
-static int au1000_init(struct net_device *dev)
+/* MDIO may already have enabled the MAC. Force a reset on every start. */
+static void au1000_init(struct net_device *dev, bool restart)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	unsigned long flags;
@@ -695,11 +694,16 @@ static int au1000_init(struct net_device *dev)
 
 	netif_dbg(aup, hw, dev, "au1000_init\n");
 
-	/* bring the device out of reset */
-	au1000_enable_mac(dev, 1);
+	lockdep_assert_held(&aup->mii_bus->mdio_lock);
 
+	netif_addr_lock_bh(dev);
 	spin_lock_irqsave(&aup->lock, flags);
 
+	/* Keep link and filter updates out of the clock-gated interval. */
+	if (restart)
+		au1000_reset_mac_unlocked(dev);
+	__au1000_enable_mac(aup);
+
 	writel(0, &aup->mac->control);
 	aup->tx_head = (aup->tx_dma_ring[0]->buff_stat & 0xC) >> 2;
 	aup->tx_tail = aup->tx_head;
@@ -735,7 +739,7 @@ static int au1000_init(struct net_device *dev)
 	wmb(); /* drain writebuffer */
 
 	spin_unlock_irqrestore(&aup->lock, flags);
-	return 0;
+	netif_addr_unlock_bh(dev);
 }
 
 static inline void au1000_update_rx_stats(struct net_device *dev, u32 status)
@@ -911,12 +915,8 @@ static int au1000_open(struct net_device *dev)
 		return retval;
 	}
 
-	retval = au1000_init(dev);
-	if (retval) {
-		netdev_err(dev, "error in au1000_init\n");
-		free_irq(dev->irq, dev);
-		return retval;
-	}
+	scoped_guard(mutex, &aup->mii_bus->mdio_lock)
+		au1000_init(dev, false);
 
 	if (dev->phydev)
 		phy_start(dev->phydev);
@@ -930,25 +930,16 @@ static int au1000_open(struct net_device *dev)
 
 static int au1000_close(struct net_device *dev)
 {
-	unsigned long flags;
-	struct au1000_private *const aup = netdev_priv(dev);
+	struct au1000_private *aup = netdev_priv(dev);
 
 	netif_dbg(aup, drv, dev, "close: dev=%p\n", dev);
 
+	netdev_work_cancel(dev, AU1000_WORK_TX_TIMEOUT);
+	free_irq(dev->irq, dev);
+	netif_stop_queue(dev);
 	if (dev->phydev)
 		phy_stop(dev->phydev);
-
-	spin_lock_irqsave(&aup->lock, flags);
-
-	au1000_reset_mac_unlocked(dev);
-
-	/* stop the device */
-	netif_stop_queue(dev);
-
-	spin_unlock_irqrestore(&aup->lock, flags);
-
-	/* disable the interrupt */
-	free_irq(dev->irq, dev);
+	au1000_reset_mac(dev);
 
 	return 0;
 }
@@ -1006,17 +997,34 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
 	return NETDEV_TX_OK;
 }
 
-/*
- * The Tx ring has been full longer than the watchdog timeout
- * value. The transmitter must be hung?
- */
 static void au1000_tx_timeout(struct net_device *dev, unsigned int txqueue)
 {
-	netdev_err(dev, "au1000_tx_timeout: dev=%p\n", dev);
-	au1000_reset_mac(dev);
-	au1000_init(dev);
-	netif_trans_update(dev); /* prevent tx timeout */
-	netif_wake_queue(dev);
+	/* The watchdog runs in softirq context and cannot take mdio_lock. */
+	netdev_work_sched(dev, AU1000_WORK_TX_TIMEOUT);
+}
+
+static void au1000_work(struct net_device *dev, unsigned long events)
+{
+	struct netdev_queue *txq = netdev_get_tx_queue(dev, 0);
+	struct au1000_private *aup = netdev_priv(dev);
+
+	if (!(events & AU1000_WORK_TX_TIMEOUT) || !netif_running(dev))
+		return;
+
+	/* ndo_work runs under RTNL. Wait for MDIO before stopping RX. */
+	guard(mutex)(&aup->mii_bus->mdio_lock);
+	disable_irq(dev->irq);
+
+	/* A completion may have woken the queue since the timeout. */
+	if (netif_queue_stopped(dev) &&
+	    time_after(jiffies, READ_ONCE(txq->trans_start) + dev->watchdog_timeo)) {
+		netif_tx_disable(dev);
+		au1000_init(dev, true);
+		netif_trans_update(dev);
+		netif_wake_queue(dev);
+	}
+
+	enable_irq(dev->irq);
 }
 
 static void au1000_multicast_list(struct net_device *dev)
@@ -1056,6 +1064,7 @@ static const struct net_device_ops au1000_netdev_ops = {
 	.ndo_set_rx_mode	= au1000_multicast_list,
 	.ndo_eth_ioctl		= phy_do_ioctl_running,
 	.ndo_tx_timeout		= au1000_tx_timeout,
+	.ndo_work		= au1000_work,
 	.ndo_set_mac_address	= eth_mac_addr,
 	.ndo_validate_addr	= eth_validate_addr,
 };
@@ -1271,8 +1280,8 @@ static int au1000_probe(struct platform_device *pdev)
 	dev->watchdog_timeo = ETH_TX_TIMEOUT;
 
 	/*
-	 * The boot code uses the ethernet controller, so reset it to start
-	 * fresh.  au1000_init() expects that the device is in reset state.
+	 * The boot code uses the ethernet controller, so stop it and gate
+	 * its clock until the driver needs it.
 	 */
 	au1000_reset_mac(dev);
 
@@ -1340,10 +1349,10 @@ static void au1000_remove(struct platform_device *pdev)
 	if (dev->phydev)
 		phy_disconnect(dev->phydev);
 	mdiobus_unregister(aup->mii_bus);
-	mdiobus_free(aup->mii_bus);
 
 	/* PHY teardown may have re-enabled the MAC for MDIO accesses. */
 	au1000_reset_mac(dev);
+	mdiobus_free(aup->mii_bus);
 
 	for (i = 0; i < NUM_RX_DMA; i++)
 		if (aup->rx_db_inuse[i])
-- 
2.53.0

