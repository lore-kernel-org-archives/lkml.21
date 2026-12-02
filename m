Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251821;
	b=KRLZQ11NRQdvd8xDH98wu9rFch1gH8RqUv3CSrWqMrgv6GaCDjfaNPBpvRCBdEcAO7wv
	 e22M+V+VcmPRv+wjZZfRgZPJ5Wyi6cSaAbJLZ99KpJ6IZjzz6rgMwO32o3SqaWzcqzewh
	 2zbEq3n03rY4hj8MUDKMOf+eBIG8BAwtvvNGBh9CYqZ/FY12ReapTmE2dws8aYEtQWztW
	 z9Q8yALkc3R9mP56PaPJhx0E4yT6KKag780tmLR8l7xKhxYhCV7QmATuIeXyoDhLkobbw
	 SdBZhVoNAqsQBQObnp31yGDOdfBqYgpdcbclViDVOG2DvJ1t/tK2Pvdpcaxg/ZtSGwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N1jqc8rq/rnulgGXWkuvu0OWMmJb4f7YegJ4DFwE4F0=;
	b=NWRU7R6ECef8uH+otc59xDeQfF/TK1gXnHa+GtwQJmj90U/2QKWl3atG1Wry7hc2nXys
	 tWNrZnU5/8SV5E7nOkYLRburIrKp8AU89+vNKxEiTDrrZSgS7bi96mFdVreaFFo2BTf5Q
	 D9KiAizwIJwHPeEe7NaLDOAQ8eTtMxsDDdZxOk0Y9alFT1C3G+lhevONNLyM9qgVTMt2Q
	 2548p7U24B8i2oIbDFKEDS2jikjYguYZ+FBBKnTUxamz0ODO6FsTPZdC7eXUwceOdFpqZ
	 nhlxI/WB8M+r5V2FbzcK4iW2UDpzk3CKoXCuPnxdt6zIJVrtUoTL8SDQGkWJ0Rct/SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TF9UP5om;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2A5606A6AB
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2A5606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TF9UP5om
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b59dfe466bso7299909c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251820; x=1796856620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N1jqc8rq/rnulgGXWkuvu0OWMmJb4f7YegJ4DFwE4F0=;
        b=TF9UP5omhm1syFysvceSoMOgbcLEPLw4b0KhQ2Ihz52eYeKW89fsdYQ0QvJfZFP8Pg
         VK6qa3YOY8TNJ2AMFYWQFHAF7yumXcbgnX3qfqIGyPqE4dgd2f+uZX+lCsv2W0SzYUai
         +NG7M7BNIkpIpbxL8a72FERU1tGGzXkXG481CQMkXw3pK1YvXW3S40ypOTEPzF9zlS65
         67hKbg/CQNCZcfF2rga5tPxM41GePtwrdYtcqelfAQAgiwfKmXEm8Qiged90UH4lSDaU
         EwAzziv+9c/TS0JtXXrprocXAs4TyFquxwL55bAmtjVCPgBxr/HgTlw6th8+96mUm8Oy
         ruQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251820; x=1796856620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N1jqc8rq/rnulgGXWkuvu0OWMmJb4f7YegJ4DFwE4F0=;
        b=E9eKTOxLTwAyNGVRSovDzjJ/VQJeC+7IxJ0X0RCPoXH1m9iRc8IkYLcAG3SHAq1nP/
         kr0+30yQWPBM4Uy56FJyCJSQfb2nfwY8Zb+AKzG4EwI8Z5IzDJ93oeFTGdOol/KnJxlX
         EG56jqFI1KV93n8oWxj7JKkESlWqGhEK6zCaxPm5LCbA3SkAQhWhpByjHL+v1ItaKTu3
         Cb7f6wqyW3Yrl04dK4YVsh54a7zN4pR05c1wP3Ttx57jOOPz9T/NQQP2YMa7RHyQmogl
         amdr8Mg0J3XvHC+Bi2xKrDqnn4WlOdJjwSkZLZr3UUheJU6oHzN+a0FM9cf7wWHWPaen
         +QQw==
X-Forwarded-Encrypted: i=1; AL+hErHyG2E6pfnPeGxgycN4+xnJc2uNmz8L9su24rH8CQy0nBREDGDDiNxTol6gGj1T5g4xDW043yvqqAavTp8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BxXF8aFPiHywzOQqQg2pdTn8n+SBBjOWD8e2KkQCOMF/6JYkA
	6ZSNyO3oIBudS0GuT27Cy4nvDWynekH6drqFEejpAryyklN5Y5Jc7qUV
X-Gm-Gg: AZFdTZd7+hInzwYJrKkXunt3eFtH2ZllaoWhNJWmw902nQeC7ldGHIpOTbZjh3HbgXk
	qL4D8B12f/OTP/NnoIgF/OcBmicWWdLER7srJ8sZi2XE5NoZ6qtkJBlsboblWqYoBY9hANGWfVc
	dzzQp94TcsYYZjZHzBq/ZyYmUxRABtISFkBYGer6s8LygQkQPQxXUPUlkCVYI38bN1sOzzHm3+r
	h8qqVolSuBSPqJ+FlKPc4RAbWUfPbbaJLs6MSRlXDEn/wImURhtP8lmoR36RCm9AGAgyU5KNhg9
	cXfzsn5i4rRyc69Vb/pc9IdhxqrEy1Nn1e50wu4ZCOQJeHBOPzvTAyNeAWrFm4FZTK9wOKNj/48
	6Dk/mnQcFJ+6vAWZH15tsm3td5d2gzS5dygxRLA37PczZME1qCsU1M4qvxRzxKLWTR7MFbgPTWz
	7x9wR12Vcn/3bvXVjQCUpzZSJJ8XmC1a6XeVPrq/Owuis71dTkEV2j6sopAnG1/z6CcbwcsiDGG
	c0QsDzM7j5SF+TUKAp3ZaSZHrwMzJmBiyOtWetSnMZCxo7Ha69dNw8vqyB8xx0TRpSGs0AJC+gk
	PuqCX+0P5UqlSv1jEbwZaSa3wmmd
X-Received: by 2002:a05:701b:2403:b0:1b5:9bdd:5036 with SMTP id a92af1059eb24-1b59bdd5298mr16440585c88.13.1796251820044;
        Wed, 02 Dec 2026 14:50:20 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88:d294:66ff:fe95:a98e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm151770048c88.14.2026.12.02.14.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:50:18 -0800 (PST)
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
Subject: [PATCH net v5 09/10] net: au1000: keep the MAC stopped until the PHY link is ready
Date: Wed,  2 Dec 2026 14:49:56 -0800
Message-ID: <20261202224957.3043478-10-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202224957.3043478-1-f.fainelli@gmail.com>
References: <20261202224957.3043478-1-f.fainelli@gmail.com>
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

phy_stop() powers down the PHY when the interface is closed. The driver
leaves MAC receive/transmit enabled on link-down and enables them during
initialization before the PHY resumes. System sleep can also suspend the
PHY without invoking the link-down callback. MTX-1 can hang when the MAC
runs while its MII clocks are absent or still recovering.

Stop the MAC on link-down before phylib suspends the PHY. On open, clear
the driver's acknowledged link cache and synchronously resume the PHY to
restore its MII clocks and honor its recovery delay before MAC
initialization. Preserve the existing au1000_init() before phy_start()
ordering so the PHY worker cannot access MDIO or enable traffic during
setup. Leave RX/TX stopped until a link-up callback configures duplex
and enables traffic.

Use the acknowledged link and duplex cache under the device lock during
initialization, retaining it for watchdog recovery. Keep the reset-time
hard stop for paths without a preceding link-down callback. If PHY
resume fails during open, reset the MAC and release the IRQ. Remove the
unreachable initialization-error branch, since au1000_init() always
returns zero. Reconcile the initialization and probe comments:
initialization forces a reset itself, and PHY resume may already have
enabled the MAC for MDIO accesses.

Manage system-sleep PHY power transitions from the MAC driver. For a
running interface, detach and drain the TX queue, disable its IRQ, and
explicitly stop MAC RX/TX before stopping the PHY and resetting the MAC.
This also covers PHY states that do not deliver a link-down callback.
Suspend an inactive PHY without starting the interface. On resume,
initialize and resume the PHY before MAC initialization, then restore
its IRQ and state machine and reattach the interface. Keep an inactive
interface stopped and leave a failed resume detached with the MAC reset.
Set mac_managed_pm so MDIO bus PM does not independently power down the
PHY before the MAC has stopped.

Keep the link-down control-register update under the device lock, but
wait for RX/TX quiescence after restoring local interrupts. phylib holds
the PHY lock across the callback, so PHY suspend and a subsequent link
callback cannot overtake that wait. Retain the existing atomic stop
waits for duplex changes and reset paths.

Mark every PHY on the MAC's MDIO bus as MAC-managed, not just the
attached one. The LAN83C183 on MTX-1 responds at both address 0 and 31;
the unattached alias must not power down the physical PHY before the MAC
stops or access MDIO after the MAC has resumed or gated its clock. Leave
unattached PHY instances alone rather than issuing duplicate power and
reset operations through possible aliases.

Reinitialize and resume the attached PHY even when the interface is down
across sleep, then reset the MAC again to gate the clock enabled by
MDIO. Do not enable the MAC IRQ or start the PHY state machine for an
inactive interface.

A failed system resume leaves the running interface detached until it is
retried or brought down. Skip phy_stop() for an already halted PHY in
close and restore device presence after freeing the IRQ. The next ifup
can then request its IRQ again and retry PHY initialization and resume,
without requiring driver rebind. Also initialize the PHY on open so
failed initialization and configuration lost during sleep can be retried
before MAC setup.

Fixes: be9dad1f9f26 ("net: phy: suspend phydev when going to HALTED")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/ethernet/amd/au1000_eth.c | 157 +++++++++++++++++++++++---
 1 file changed, 139 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index ec28ed33bf69..5bfafe52020f 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -31,6 +31,7 @@
 #include <linux/slab.h>
 #include <linux/interrupt.h>
 #include <linux/netdevice.h>
+#include <linux/rtnetlink.h>
 #include <linux/etherdevice.h>
 #include <linux/ethtool.h>
 #include <linux/mii.h>
@@ -39,6 +40,7 @@
 #include <linux/crc32.h>
 #include <linux/phy.h>
 #include <linux/platform_device.h>
+#include <linux/pm.h>
 #include <linux/cpu.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
@@ -368,7 +370,7 @@ static int au1000_mdiobus_reset(struct mii_bus *bus)
 	return 0;
 }
 
-static void au1000_hard_stop(struct net_device *dev)
+static void au1000_disable_rx_tx(struct net_device *dev)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	u32 reg;
@@ -379,6 +381,11 @@ static void au1000_hard_stop(struct net_device *dev)
 	reg &= ~(MAC_RX_ENABLE | MAC_TX_ENABLE);
 	writel(reg, &aup->mac->control);
 	wmb(); /* drain writebuffer */
+}
+
+static void au1000_hard_stop(struct net_device *dev)
+{
+	au1000_disable_rx_tx(dev);
 	mdelay(10);
 }
 
@@ -405,6 +412,7 @@ au1000_adjust_link(struct net_device *dev)
 	u32 reg;
 
 	int status_change = 0;
+	bool wait_for_stop = false;
 
 	BUG_ON(!phydev);
 
@@ -456,7 +464,9 @@ au1000_adjust_link(struct net_device *dev)
 		/* link state changed */
 
 		if (!phydev->link) {
-			/* link went down */
+			/* Stop the MAC before the PHY can remove its clocks. */
+			au1000_disable_rx_tx(dev);
+			wait_for_stop = true;
 			aup->old_speed = 0;
 			aup->old_duplex = -1;
 		}
@@ -467,6 +477,10 @@ au1000_adjust_link(struct net_device *dev)
 
 	spin_unlock_irqrestore(&aup->lock, flags);
 
+	/* phylib holds its PHY lock until this callback returns. */
+	if (wait_for_stop)
+		usleep_range(10000, 11000);
+
 	if (status_change) {
 		if (phydev->link)
 			netdev_info(dev, "link up (%d/%s)\n",
@@ -688,13 +702,11 @@ static const struct ethtool_ops au1000_ethtool_ops = {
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
 static int au1000_init(struct net_device *dev)
 {
@@ -729,12 +741,12 @@ static int au1000_init(struct net_device *dev)
 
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
@@ -744,6 +756,10 @@ static int au1000_init(struct net_device *dev)
 
 	control = au1000_rx_mode(dev, control);
 
+	/* Only use link state acknowledged by au1000_adjust_link(). */
+	if (!dev->phydev || aup->old_link)
+		control |= MAC_RX_ENABLE | MAC_TX_ENABLE;
+
 	writel(control, &aup->mac->control);
 	writel(0x8100, &aup->mac->vlan1_tag); /* activate vlan support */
 	wmb(); /* drain writebuffer */
@@ -918,6 +934,7 @@ static irqreturn_t au1000_interrupt(int irq, void *dev_id)
 
 static int au1000_open(struct net_device *dev)
 {
+	unsigned long flags;
 	int retval;
 	struct au1000_private *aup = netdev_priv(dev);
 
@@ -930,13 +947,24 @@ static int au1000_open(struct net_device *dev)
 		return retval;
 	}
 
-	retval = au1000_init(dev);
-	if (retval) {
-		netdev_err(dev, "error in au1000_init\n");
-		free_irq(dev->irq, dev);
-		return retval;
+	spin_lock_irqsave(&aup->lock, flags);
+	aup->old_link = 0;
+	aup->old_speed = 0;
+	aup->old_duplex = -1;
+	spin_unlock_irqrestore(&aup->lock, flags);
+
+	/* Restore the MII clocks without starting the PHY state machine. */
+	if (dev->phydev) {
+		retval = phy_init_hw(dev->phydev);
+		if (retval)
+			goto err_reset;
+		retval = phy_resume(dev->phydev);
+		if (retval)
+			goto err_reset;
 	}
 
+	au1000_init(dev);
+
 	if (dev->phydev)
 		phy_start(dev->phydev);
 
@@ -945,6 +973,11 @@ static int au1000_open(struct net_device *dev)
 	netif_dbg(aup, drv, dev, "open: Initialization done.\n");
 
 	return 0;
+
+err_reset:
+	au1000_reset_mac(dev);
+	free_irq(dev->irq, dev);
+	return retval;
 }
 
 static int au1000_close(struct net_device *dev)
@@ -954,7 +987,7 @@ static int au1000_close(struct net_device *dev)
 
 	netif_dbg(aup, drv, dev, "close: dev=%p\n", dev);
 
-	if (dev->phydev)
+	if (dev->phydev && dev->phydev->state != PHY_HALTED)
 		phy_stop(dev->phydev);
 
 	spin_lock_irqsave(&aup->lock, flags);
@@ -969,9 +1002,91 @@ static int au1000_close(struct net_device *dev)
 	/* disable the interrupt */
 	free_irq(dev->irq, dev);
 
+	/* Allow ifdown/ifup to recover a failed system resume. */
+	netif_device_attach(dev);
+
 	return 0;
 }
 
+static int au1000_suspend(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct au1000_private *aup = netdev_priv(dev);
+	unsigned long flags;
+	int ret = 0;
+
+	rtnl_lock();
+	if (netif_running(dev)) {
+		if (!netif_device_present(dev))
+			goto out;
+		netif_device_detach(dev);
+		netif_tx_disable(dev);
+		disable_irq(dev->irq);
+		/* Do not depend on phylib delivering a link-down callback. */
+		spin_lock_irqsave(&aup->lock, flags);
+		if (aup->mac_enabled)
+			au1000_disable_rx_tx(dev);
+		spin_unlock_irqrestore(&aup->lock, flags);
+		usleep_range(10000, 11000);
+		if (dev->phydev)
+			phy_stop(dev->phydev);
+	} else if (dev->phydev) {
+		ret = phy_suspend(dev->phydev);
+	}
+
+	/* The final PHY MDIO access may have enabled the MAC clock. */
+	au1000_reset_mac(dev);
+out:
+	rtnl_unlock();
+	return ret;
+}
+
+static int au1000_resume(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct au1000_private *aup = netdev_priv(dev);
+	unsigned long flags;
+	int ret = 0;
+
+	rtnl_lock();
+	spin_lock_irqsave(&aup->lock, flags);
+	aup->old_link = 0;
+	aup->old_speed = 0;
+	aup->old_duplex = -1;
+	spin_unlock_irqrestore(&aup->lock, flags);
+
+	if (dev->phydev) {
+		ret = phy_init_hw(dev->phydev);
+		if (ret)
+			goto err_reset;
+		ret = phy_resume(dev->phydev);
+		if (ret)
+			goto err_reset;
+	}
+
+	if (!netif_running(dev)) {
+		/* PHY reinitialization may have enabled the MAC for MDIO. */
+		au1000_reset_mac(dev);
+		netif_device_attach(dev);
+		goto out;
+	}
+
+	au1000_init(dev);
+	enable_irq(dev->irq);
+	if (dev->phydev)
+		phy_start(dev->phydev);
+	netif_device_attach(dev);
+	goto out;
+
+err_reset:
+	au1000_reset_mac(dev);
+out:
+	rtnl_unlock();
+	return ret;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(au1000_pm_ops, au1000_suspend, au1000_resume);
+
 /*
  * Au1000 transmit routine.
  */
@@ -1105,6 +1220,7 @@ static int au1000_probe(struct platform_device *pdev)
 	struct au1000_private *aup = NULL;
 	struct au1000_eth_platform_data *pd;
 	struct net_device *dev = NULL;
+	struct phy_device *phydev;
 	struct db_dest *pDB, *pDBfree;
 	int irq, i, err = 0;
 	struct resource *base, *macen, *macdma;
@@ -1267,6 +1383,10 @@ static int au1000_probe(struct platform_device *pdev)
 		goto err_mdiobus_reg;
 	}
 
+	/* Unattached PHYs, including aliases, must not access a gated MAC. */
+	mdiobus_for_each_phy(aup->mii_bus, phydev)
+		phydev->mac_managed_pm = true;
+
 	dev->netdev_ops = &au1000_netdev_ops;
 
 	err = au1000_mii_probe(dev);
@@ -1311,8 +1431,8 @@ static int au1000_probe(struct platform_device *pdev)
 	dev->watchdog_timeo = ETH_TX_TIMEOUT;
 
 	/*
-	 * The boot code uses the ethernet controller, so reset it to start
-	 * fresh.  au1000_init() expects that the device is in reset state.
+	 * The boot code uses the ethernet controller, so stop it and gate
+	 * its clock until the driver needs it.
 	 */
 	au1000_reset_mac(dev);
 
@@ -1417,6 +1537,7 @@ static struct platform_driver au1000_eth_driver = {
 	.remove = au1000_remove,
 	.driver = {
 		.name   = "au1000-eth",
+		.pm = pm_sleep_ptr(&au1000_pm_ops),
 	},
 };
 
-- 
2.53.0

