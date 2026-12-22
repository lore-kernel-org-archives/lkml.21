Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961568;
	b=2aTAmyq88372xgNmqDsgiE3Fyg2Hf6nsPZL898z9UXVyyUFJjxlkGcowuBw6JYNLYcRT
	 ZaJPcWkbn+ycHga72GwUCfuIZvis0zDrIXKfPo8YKEB/sWp2UTpIiTgXvuxPXq+udAB+o
	 /1apfI5T2xC4kHa4lY7/39NDfwW7W8IcMMSftOoknZiVFNvhpeP5dwfwldsng24kIMlna
	 g6nS+jElgW3uWoTEGkL+b6HYhKTII92lg6mzq40mYmNF7XeDhqIgTX8FnD1uwoKHz96Il
	 I0iSmU4ci03WOliw4ZLchA/KosdCar+VnJaFX6ua3g7lK/9F1L6FxlObL3qmROZQX0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pgQ8/EMRRRL5fD2t7InuiJLNKudv9zulG9DV7a3USGI=;
	b=EGpoDBvSh3t2WZ3BePz0/G+O98gNo0mgthTqMtIOaPbWuz3UOhsLH01pmN7IPE7Tpl0X
	 TRHApbvsBcdlWXyy/ICXTnlC3OaQENJRofa96FGqW36SlvN4LrQVtMw4V/dQK1u3aN2ZX
	 qpUFnwuOYqZmnAmKGQbObSopnUeT406KPPcGSR3SYrBDRlMO2yWVr0MPAGGsB9RBFx1j2
	 GZyuZ3/FeZEPF3MneyYVeLz9qeYNr2sA3qRSgKiVrtv4TKVlBfgWtuYGZhSiWRQzNtupO
	 nW5mwBal7oSlxSAk5BhQUkE1Y0dJAwXHk/g5faPRaLDCUA9c2lCUjPN4etN3mrBkxiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQWBGbzA;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501A2606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 501A2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQWBGbzA
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so1275075c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961567; x=1798566367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pgQ8/EMRRRL5fD2t7InuiJLNKudv9zulG9DV7a3USGI=;
        b=yQWBGbzAU84v+HSWrdWUbLr2nJ+t8ilpjsu2T9DprrAMKYj/9MI8jXHmAlUrmAnnWo
         WuLRYAHQn7vwyu3QuBkjZvIswOUP7Qht6htNYT6N/wrj1oHrbpuTXYx7kf/nzbZthDzC
         ysU0t3+Ugzmb/yoIfPWKwbI5YEcWd6naOjjSWJQvVx0mzt8y11D6Bt04bJVUqg8B0bG1
         axoaKdPNR0lNsGn2PAJI0V2hcia9UuNvr/DvT/u7qCSvKz8voVLzr7aRrr9ccPluRYEy
         i7vreC0niRgeFxmXDCII5T7YKCq8D+/YikfQ3kWO0dIeHJ96c7nFdUlvhhZhzrrdQdhy
         cs/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961567; x=1798566367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pgQ8/EMRRRL5fD2t7InuiJLNKudv9zulG9DV7a3USGI=;
        b=hfEdeoN+sWOSavHM58ikKb8QSl/+PiDA9Sstw4zJGtuFjIu6wAflbZcqHUhvtLGpi/
         ReBWoLEfRZXgOnAjT7w5ozx3dj9l1CnTRiKmMosIluZd9LQ89YdHkJ8UG8valD3zjQBW
         MgqSH7Go5A11QNDWxQ7yfahHbmWaYHzGD9IPAG6XPumXBEv5oOtNTjutEkZ8wfKnsAKk
         5b8eiAhdgUaSq8Hob41Itu5D5Gq5EtX4b8b82/8S1xpI0iloNXAbtRHKpy9zUi7SSkkA
         REYsfmppuIx8XJ7v+45d8pDXF/vgTxH3Ku4ti7YC+IGBtMkENMebcppmSmrywXEej9yF
         jtig==
X-Forwarded-Encrypted: i=1; AL+hErFrlK089Xpwx5o1rkBzCBladPF2qvoafiY9yQXANh2EssHzG+tAMRTYkUWvirH37/Sg5LOhyPH0YkFUnHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE87KL3QbT6S8oliPEBkZyg1BUUwBBfmv4VNKXM9p9LTXsU0YNk
	koZwViVEhpIsmOnWrzN494s9RB3QaJERj815mBh170eK1sqKuJ0erwJM
X-Gm-Gg: AZFdTZeRz2udVeZxlpcFvAECkNY/8N2zA/cJo8SFzoxNeqbaL1DZYq5QxVA2IuqTuJl
	JbVpj8f4qz4ozMevqRpXPjxviHRe7Hjy4JYQgSFtsz+t/PRNfjFee00WHkf0sLTsicw7nG1jctG
	BaBQ95XhMJpxRTqXgfsJTuY9ludj+FZKhPozPnBSMNlJDsrtt04MNwqUezQ0UN3q2PU0LXyk9hQ
	8TK/295Jk+V5xbDYF0m3sC6E8Dp3xFVBXIFbo/hAFSRChr/l6L0YGnOE1wCd/H9ZaIASXdC7S/Y
	bkA/ejPAu2JL6+S8tMFfqQArQlbYal+PyIW8jNidrraNqAj0o7Xz53pGuwxouh/0xRJy5q7PFgS
	cjulO/WbjwmLJq39X1y3DYekUF06EAqP3GTSPACJ3wBofz3HFfezLDejrro4g/sCEO2NvKJJkiU
	PJnMYVOeywnIMAtETVHfhgCZ74WonKeww4sXHcT8/M7fTeNHnMH1ShGOiV471cV4/2C840UWZzw
	+EqXr6X/IdI6KGAE8A2s429jHPsDAjGht2ppV99LzIQi0JIu/yGcPqL3Hdsm2IKulM9Av4ha11i
	+a1RySgwdRwi77HkiVH+zidhZkXbT57k8GhMNe9HjRO1QDwSpXo=
X-Received: by 2002:a05:701a:cbd6:10b0:1b8:fd6c:9cf1 with SMTP id a92af1059eb24-1c9b5bfb285mr2327696c88.6.1797961567323;
        Tue, 22 Dec 2026 09:46:07 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:46:07 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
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
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v8 10/12] net: au1000: keep the MAC stopped until the PHY link is ready
Date: Tue, 22 Dec 2026 09:41:31 -0800
Message-ID: <20261222174133.2885567-11-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222174133.2885567-1-f.fainelli@gmail.com>
References: <20261222174133.2885567-1-f.fainelli@gmail.com>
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

An open/close/open sequence on a Meshcube MTX-1 can hang because the
MAC runs while the LAN83C183 has stopped supplying MII clocks or is
still recovering from power-down. phy_stop() powers down the PHY on
close, and the driver enables MAC RX/TX during initialization before
the PHY resumes. The fix also needs the recovery delay in
"net: phy: smsc: wait for LAN83C183 power-down recovery".

Initialize and resume the PHY synchronously before setting up the MAC
on open. Clear the cached link state and leave RX/TX disabled until
the link-up callback programs the duplex mode. Keep the acknowledged
link settings for watchdog recovery. On link-down, wait for the MAC
to stop after restoring local interrupts.

Stop RX/TX explicitly before phy_stop() on close, even if phylib
delivers no link-down callback. Reset the MAC after the last PHY
access so that the MDIO clock is gated again.

The reopen hang was reproduced during development on the MTX-1.
Sashiko AI review identified the missing link-down callback case.
OpenAI Codex assisted with implementation and testing.

Fixes: be9dad1f9f26 ("net: phy: suspend phydev when going to HALTED")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/ethernet/amd/au1000_eth.c | 114 ++++++++++++++++++--------
 1 file changed, 80 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index ec28ed33bf69..7131f606a52c 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -368,7 +368,7 @@ static int au1000_mdiobus_reset(struct mii_bus *bus)
 	return 0;
 }
 
-static void au1000_hard_stop(struct net_device *dev)
+static bool au1000_disable_rx_tx(struct net_device *dev)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	u32 reg;
@@ -376,9 +376,18 @@ static void au1000_hard_stop(struct net_device *dev)
 	netif_dbg(aup, drv, dev, "hard stop\n");
 
 	reg = readl(&aup->mac->control);
+	if (!(reg & (MAC_RX_ENABLE | MAC_TX_ENABLE)))
+		return false;
+
 	reg &= ~(MAC_RX_ENABLE | MAC_TX_ENABLE);
 	writel(reg, &aup->mac->control);
 	wmb(); /* drain writebuffer */
+	return true;
+}
+
+static void au1000_hard_stop(struct net_device *dev)
+{
+	au1000_disable_rx_tx(dev);
 	mdelay(10);
 }
 
@@ -405,6 +414,7 @@ au1000_adjust_link(struct net_device *dev)
 	u32 reg;
 
 	int status_change = 0;
+	bool wait_for_stop = false;
 
 	BUG_ON(!phydev);
 
@@ -456,7 +466,8 @@ au1000_adjust_link(struct net_device *dev)
 		/* link state changed */
 
 		if (!phydev->link) {
-			/* link went down */
+			/* Stop the MAC before the PHY can remove its clocks. */
+			wait_for_stop = au1000_disable_rx_tx(dev);
 			aup->old_speed = 0;
 			aup->old_duplex = -1;
 		}
@@ -467,6 +478,10 @@ au1000_adjust_link(struct net_device *dev)
 
 	spin_unlock_irqrestore(&aup->lock, flags);
 
+	/* phylib holds its PHY lock until this callback returns. */
+	if (wait_for_stop)
+		usleep_range(10000, 11000);
+
 	if (status_change) {
 		if (phydev->link)
 			netdev_info(dev, "link up (%d/%s)\n",
@@ -688,15 +703,13 @@ static const struct ethtool_ops au1000_ethtool_ops = {
 static u32 au1000_rx_mode(struct net_device *dev, u32 reg);
 
 /*
- * Initialize the interface.
+ * Reset and initialize the interface.
  *
- * When the device powers up, the clocks are disabled and the
- * mac is in reset state.  When the interface is closed, we
- * do the same -- reset the device and disable the clocks to
- * conserve power. Thus, whenever au1000_init() is called,
- * the device should already be in reset state.
+ * The PHY must be resumed before initializing the MAC. MDIO accesses
+ * during PHY resume may have already enabled the MAC clocks and released
+ * reset; au1000_enable_mac(dev, 1) forces a reset regardless of that state.
  */
-static int au1000_init(struct net_device *dev)
+static void au1000_init(struct net_device *dev)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	unsigned long flags;
@@ -729,12 +742,12 @@ static int au1000_init(struct net_device *dev)
 
 	wmb(); /* drain writebuffer */
 
-	control = MAC_RX_ENABLE | MAC_TX_ENABLE;
+	control = 0;
 #ifndef CONFIG_CPU_LITTLE_ENDIAN
 	control |= MAC_BIG_ENDIAN;
 #endif
 	if (dev->phydev) {
-		if (dev->phydev->link && (DUPLEX_FULL == dev->phydev->duplex))
+		if (aup->old_link && aup->old_duplex == DUPLEX_FULL)
 			control |= MAC_FULL_DUPLEX;
 		else
 			control |= MAC_DISABLE_RX_OWN;
@@ -744,13 +757,16 @@ static int au1000_init(struct net_device *dev)
 
 	control = au1000_rx_mode(dev, control);
 
+	/* Only use link state acknowledged by au1000_adjust_link(). */
+	if (!dev->phydev || aup->old_link)
+		control |= MAC_RX_ENABLE | MAC_TX_ENABLE;
+
 	writel(control, &aup->mac->control);
 	writel(0x8100, &aup->mac->vlan1_tag); /* activate vlan support */
 	wmb(); /* drain writebuffer */
 
 	spin_unlock_irqrestore(&aup->lock, flags);
 	netif_addr_unlock_bh(dev);
-	return 0;
 }
 
 static inline void au1000_update_rx_stats(struct net_device *dev, u32 status)
@@ -916,25 +932,48 @@ static irqreturn_t au1000_interrupt(int irq, void *dev_id)
 	return IRQ_RETVAL(1);
 }
 
+static int au1000_start(struct net_device *dev)
+{
+	struct au1000_private *aup = netdev_priv(dev);
+	unsigned long flags;
+	int ret;
+
+	spin_lock_irqsave(&aup->lock, flags);
+	aup->old_link = 0;
+	aup->old_speed = 0;
+	aup->old_duplex = -1;
+	spin_unlock_irqrestore(&aup->lock, flags);
+
+	/* Restore the MII clocks before starting the MAC or PHY worker. */
+	if (dev->phydev) {
+		ret = phy_init_hw_and_resume(dev->phydev);
+		if (ret) {
+			au1000_reset_mac(dev);
+			return ret;
+		}
+	}
+
+	au1000_init(dev);
+	return 0;
+}
+
 static int au1000_open(struct net_device *dev)
 {
-	int retval;
 	struct au1000_private *aup = netdev_priv(dev);
+	int ret;
 
 	netif_dbg(aup, drv, dev, "open: dev=%p\n", dev);
 
-	retval = request_irq(dev->irq, au1000_interrupt, 0,
-					dev->name, dev);
-	if (retval) {
+	ret = request_irq(dev->irq, au1000_interrupt, 0, dev->name, dev);
+	if (ret) {
 		netdev_err(dev, "unable to get IRQ %d\n", dev->irq);
-		return retval;
+		return ret;
 	}
 
-	retval = au1000_init(dev);
-	if (retval) {
-		netdev_err(dev, "error in au1000_init\n");
+	ret = au1000_start(dev);
+	if (ret) {
 		free_irq(dev->irq, dev);
-		return retval;
+		return ret;
 	}
 
 	if (dev->phydev)
@@ -947,27 +986,34 @@ static int au1000_open(struct net_device *dev)
 	return 0;
 }
 
-static int au1000_close(struct net_device *dev)
+/* The IRQ and TX queue must be quiescent before resetting the rings. */
+static void au1000_stop(struct net_device *dev)
 {
+	struct au1000_private *aup = netdev_priv(dev);
 	unsigned long flags;
-	struct au1000_private *const aup = netdev_priv(dev);
+	bool wait;
 
-	netif_dbg(aup, drv, dev, "close: dev=%p\n", dev);
+	/* phy_stop() need not deliver a link-down callback. */
+	spin_lock_irqsave(&aup->lock, flags);
+	wait = aup->mac_enabled && au1000_disable_rx_tx(dev);
+	spin_unlock_irqrestore(&aup->lock, flags);
+	if (wait)
+		usleep_range(10000, 11000);
 
 	if (dev->phydev)
 		phy_stop(dev->phydev);
+	au1000_reset_mac(dev);
+}
 
-	spin_lock_irqsave(&aup->lock, flags);
-
-	au1000_reset_mac_unlocked(dev);
-
-	/* stop the device */
-	netif_stop_queue(dev);
+static int au1000_close(struct net_device *dev)
+{
+	struct au1000_private *aup = netdev_priv(dev);
 
-	spin_unlock_irqrestore(&aup->lock, flags);
+	netif_dbg(aup, drv, dev, "close: dev=%p\n", dev);
 
-	/* disable the interrupt */
 	free_irq(dev->irq, dev);
+	netif_stop_queue(dev);
+	au1000_stop(dev);
 
 	return 0;
 }
@@ -1311,8 +1357,8 @@ static int au1000_probe(struct platform_device *pdev)
 	dev->watchdog_timeo = ETH_TX_TIMEOUT;
 
 	/*
-	 * The boot code uses the ethernet controller, so reset it to start
-	 * fresh.  au1000_init() expects that the device is in reset state.
+	 * The boot code uses the ethernet controller, so stop it and gate
+	 * its clock until the driver needs it.
 	 */
 	au1000_reset_mac(dev);
 
-- 
2.53.0

