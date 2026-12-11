Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957293;
	b=k5whi+ZaSiXtycRAulIJiiiejJwVj+M3DGHurpBamB0e8/De1FV0vuzcKiC4ceoIcRTl
	 /raFXnJhFcBAaUFYs24Rz0R/kr6MgE6s82ehZsnFc2xoyvOWUXVqioFULXgdA3jl0VwGB
	 AbRaKZ9guOaz0Pe975+9B6dPLDbujnYYGytoYxIb2YWXAtmiJ0TpHvdvuS9n/IKAloGXx
	 vEHlc1Rw25Cp0gG/eZCj1VoGkzHwY12eXX2A/1CKV/9btM+ZPMNgY1b6Kx2o+nxvQ/Q81
	 IaxnP72T3XIWy1Zoz6vy20H0Ls5/An4sqjlrnOGrpxSvKLW7ySxts9ou/FxNBTC241w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957293;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=sIwH5G1y6RRZH/gMuGBqSIbLAA4fSFRkpGNrfigX5n0=;
	b=ch5tWWJvns8iwhpCEW6K0DWX184AhvfYgKs+Rya+MNiafRnIlX4fvtuNWP0wrWtb+KYC
	 2pQrVSPZtWiKf/MU9yZSTRp0ZoqNZfYV3Y/3Apay+WuBSwkRTHMDYuSqPLeVK8oFsw2Lb
	 rKzYj7ZnyVwwmRt2dh/MarQeuKlB5CB2cic3SyU6GAnVWpJ7bXlZqrIlMeQfqdTxRFwVe
	 nUpJ8r3tH6hjvEYUUkaVHuF6sIbo2YcYzoyCyHRLvEvL3jMsNCu1EKXCvkNmrGFDdCC82
	 J3Ga50jajttuX0l2SMJYev3QSoTv50ty8pPqT5r9bkT3g1a2pJ1x5XPbtct4Lufmrwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=p5UaztsM;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B6B1606A33F;
	Fri, 11 Dec 2026 02:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B6B1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=p5UaztsM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957303; x=1828493303;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bdfoAtYnRT3FHAmuWodRkmaZVvoY9dxekyDSi2+2T8o=;
  b=p5UaztsMXSl93gw7DoEHteB7iqb6An7sPsPspJCkQ9JR7g3ylry9QLBM
   U65EOoBnKwD19aA4uISirfZiJZKCLILCqUADMpKJDFgqOxeNGSPzf4JjW
   VHQW7SvPlHrxS2Ze/urvIa192FhAst9nlQ1eC8RVSMKQJk6WQnGsjBy3/
   Cxzpl7JuW/vq1qzD7Ggu7YtfGsBh22yzv6qpaqZKZKSWGzPeYLMUie2Wp
   0RzdDOBusakXo7NSAVBCkm5a4fUju89VNvzi5Ef34rsQASPbEJxOYJnbe
   r2j2wbum9lF8YQViE6nt4ErsFxnMqOtRobUqVBFPRBqBN6XZe8RrL44Xe
   g==;
X-CSE-ConnectionGUID: z9FbXxe5Thq2q4BRN12CBQ==
X-CSE-MsgGUID: jy9aLjcyRzusz/EoOXy+aA==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="67764757"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:48:16 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 19:48:06 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:48:05 -0700
From: <Tristram.Ha@microchip.com>
To: Woojung Huh <woojung.huh@microchip.com>, Dipinder Chhabra
	<dipinder_chhabra@dell.com>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean
	<olteanv@gmail.com>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <UNGLinuxDriver@microchip.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, <devicetree@vger.kernel.org>, Tristram Ha
	<tristram.ha@microchip.com>
Subject: [PATCH net-next 03/11] net: dsa: microchip: prepare common code to work with IBA transport
Date: Thu, 10 Dec 2026 18:49:20 -0800
Message-ID: <20261211024928.12686-4-Tristram.Ha@microchip.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211024928.12686-1-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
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
Content-Type: text/plain

From: Tristram Ha <tristram.ha@microchip.com>

An in-band register transport cannot survive a switch software reset and
so that step is skipped.  If the conduit is down there is no point to
continue accessing registers as error messages will be returned.

Upon resuming from suspend it may be necessary to wait for the conduit to
be ready as the switch driver may be asked to provide register values.

Assisted-by: Codex:gpt-5
Signed-off-by: Dipinder Chhabra <dipinder_chhabra@dell.com>
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/dsa/microchip/ksz9477.c    | 48 +++++++++++++++++++++++---
 drivers/net/dsa/microchip/ksz_common.c | 43 +++++++++++++++++++++--
 drivers/net/dsa/microchip/ksz_common.h |  3 ++
 3 files changed, 88 insertions(+), 6 deletions(-)

diff --git a/drivers/net/dsa/microchip/ksz9477.c b/drivers/net/dsa/microchip/ksz9477.c
index 43f86b134c48..aa36c0edf13c 100644
--- a/drivers/net/dsa/microchip/ksz9477.c
+++ b/drivers/net/dsa/microchip/ksz9477.c
@@ -200,6 +200,10 @@ static int ksz9477_pcs_read(struct mii_bus *bus, int phy, int mmd, int reg)
 	int port = ksz_get_sgmii_port(dev);
 	u16 val;
 
+	/* If IBA is used and is off then access cannot be done. */
+	if (dev->iba_off)
+		return 0;
+
 	port_sgmii_r(dev, port, mmd, reg, &val);
 
 	/* Simulate a value to activate special code in the XPCS driver if
@@ -266,6 +270,10 @@ static int ksz9477_pcs_write(struct mii_bus *bus, int phy, int mmd, int reg,
 	struct ksz_device *dev = bus->priv;
 	int port = ksz_get_sgmii_port(dev);
 
+	/* If IBA is used and is off then access cannot be done. */
+	if (dev->iba_off)
+		return 0;
+
 	if (mmd == MDIO_MMD_VEND2) {
 		struct ksz_port *p = &dev->ports[port];
 
@@ -357,11 +365,14 @@ static int ksz9477_reset_switch(struct ksz_device *dev)
 	u32 data32;
 
 	/* reset switch */
-	ksz_cfg(dev, REG_SW_OPERATION, SW_RESET, true);
+	if (!dev->no_reset) {
+		ksz_cfg(dev, REG_SW_OPERATION, SW_RESET, true);
 
-	/* turn off SPI DO Edge select */
-	regmap_update_bits(ksz_regmap_8(dev), REG_SW_GLOBAL_SERIAL_CTRL_0,
-			   SPI_AUTO_EDGE_DETECTION, 0);
+		/* turn off SPI DO Edge select */
+		regmap_update_bits(ksz_regmap_8(dev),
+				   REG_SW_GLOBAL_SERIAL_CTRL_0,
+				   SPI_AUTO_EDGE_DETECTION, 0);
+	}
 
 	/* default configuration */
 	ksz_write8(dev, REG_SW_LUE_CTRL_1,
@@ -588,6 +599,11 @@ static int ksz9477_r_phy(struct ksz_device *dev, u16 addr, u16 reg, u16 *data)
 			break;
 		}
 	} else {
+		/* If IBA is used and is off then access cannot be done. */
+		if (dev->iba_off) {
+			*data = 0;
+			return 0;
+		}
 		ret = ksz_pread16(dev, addr, 0x100 + (reg << 1), &val);
 		if (ret)
 			return ret;
@@ -621,6 +637,10 @@ static int ksz9477_w_phy(struct ksz_device *dev, u16 addr, u16 reg, u16 val)
 	if (!dev->info->internal_phy[addr])
 		return 0;
 
+	/* If IBA is used and is off then access cannot be done. */
+	if (dev->iba_off)
+		return 0;
+
 	if (reg < 0x10)
 		return ksz_pwrite16(dev, addr, 0x100 + (reg << 1), val);
 
@@ -661,6 +681,10 @@ void ksz9477_flush_dyn_mac_table(struct dsa_switch *ds, int port)
 	const u16 *regs = dev->info->regs;
 	u8 data;
 
+	/* If IBA is used and is off then access cannot be done. */
+	if (dev->iba_off)
+		return;
+
 	regmap_update_bits(ksz_regmap_8(dev), REG_SW_LUE_CTRL_2,
 			   SW_FLUSH_OPTION_M << SW_FLUSH_OPTION_S,
 			   SW_FLUSH_OPTION_DYN_MAC << SW_FLUSH_OPTION_S);
@@ -860,6 +884,10 @@ int ksz9477_fdb_del(struct dsa_switch *ds, int port,
 	if (ksz9477_link_local_is_trapped(dev, addr))
 		return 0;
 
+	/* If IBA is used and is off then access cannot be done. */
+	if (dev->iba_off)
+		return 0;
+
 	mutex_lock(&dev->alu_mutex);
 
 	/* read any entry with mac & vid */
@@ -1096,6 +1124,10 @@ int ksz9477_mdb_del(struct dsa_switch *ds, int port,
 	if (ksz9477_link_local_is_trapped(dev, mdb->addr))
 		return 0;
 
+	/* If IBA is used and is off then access cannot be done. */
+	if (dev->iba_off)
+		return 0;
+
 	shifts = dev->info->shifts;
 	masks = dev->info->masks;
 
@@ -2214,6 +2246,10 @@ static void ksz9477_port_teardown(struct dsa_switch *ds, int port)
 {
 	struct ksz_device *dev = ds->priv;
 
+	/* If IBA is used and is off then access cannot be done. */
+	if (dev->iba_off)
+		return;
+
 	if (dsa_is_user_port(ds, port))
 		ksz9477_port_acl_free(dev, port);
 }
@@ -2238,6 +2274,10 @@ void ksz9477_phylink_mac_link_up(struct phylink_config *config,
 
 	p->speed = speed;
 
+	/* No need to change for IBA. */
+	if ((dev->no_reset && port == dev->cpu_port) || dev->iba_off)
+		return;
+
 	ksz9477_port_set_xmii_speed(dev, port, speed);
 
 	ksz9477_duplex_flowctrl(dev, port, duplex, tx_pause, rx_pause);
diff --git a/drivers/net/dsa/microchip/ksz_common.c b/drivers/net/dsa/microchip/ksz_common.c
index 86959d5ac16e..67697922f8dc 100644
--- a/drivers/net/dsa/microchip/ksz_common.c
+++ b/drivers/net/dsa/microchip/ksz_common.c
@@ -2,7 +2,7 @@
 /*
  * Microchip switch driver main logic
  *
- * Copyright (C) 2017-2025 Microchip Technology Inc.
+ * Copyright (C) 2017-2026 Microchip Technology Inc.
  */
 
 #include <linux/delay.h>
@@ -2518,10 +2518,15 @@ void ksz_irq_bus_sync_unlock(struct irq_data *d)
 	struct ksz_device *dev = kirq->dev;
 	int ret;
 
+	/* If IBA is used and is off then access cannot be done. */
+	if (dev->iba_off)
+		goto done;
+
 	ret = ksz_write8(dev, kirq->reg_mask, kirq->masked);
 	if (ret)
 		dev_err(dev->dev, "failed to change IRQ mask\n");
 
+done:
 	mutex_unlock(&dev->lock_irq);
 }
 
@@ -2758,6 +2763,13 @@ void ksz_phylink_mac_link_down(struct phylink_config *config,
 	struct dsa_port *dp = dsa_phylink_to_port(config);
 	struct ksz_device *dev = dp->ds->priv;
 
+	/* This is called during system suspend where mib_read_interval is not
+	 * empty.  Even though the subsequent call will cancel the task, it is
+	 * better not to start it here.
+	 */
+	if (dev->suspending)
+		return;
+
 	/* Read all MIB counters when the link is going down. */
 	dev->ports[dp->index].read = true;
 	/* timer started */
@@ -2829,6 +2841,10 @@ void ksz_port_stp_state_set(struct dsa_switch *ds, int port, u8 state)
 	const u16 *regs;
 	u8 data;
 
+	/* If IBA is used and is off then access cannot be done. */
+	if (dev->iba_off)
+		return;
+
 	regs = dev->info->regs;
 
 	ksz_pread8(dev, port, regs[P_STP_CTRL], &data);
@@ -2982,6 +2998,10 @@ bool ksz_phylink_need_config(struct phylink_config *config,
 	if (ksz_is_sgmii_port(dev, port))
 		return false;
 
+	/* No need to change for IBA. */
+	if ((dev->no_reset && port == dev->cpu_port) || dev->iba_off)
+		return false;
+
 	if (phylink_autoneg_inband(mode)) {
 		dev_err(dev->dev, "In-band AN not supported!\n");
 		return false;
@@ -3759,7 +3779,24 @@ int ksz_resume(struct dsa_switch *ds)
 {
 	struct ksz_device *dev = ds->priv;
 
-	if (dev->mib_read_interval)
+	/* IBA needs to wait for link up and tx queue ready to be able to
+	 * send.  Note the suspending indication is false in normal suspend
+	 * but is true when called by IBA driver as waiting is already done to
+	 * get the variable iba_off to turn off.
+	 */
+	if (dev->management_rcv && !dev->iba_off && !dev->suspending) {
+		struct dsa_port *dp = dsa_to_port(ds, dev->cpu_port);
+		int timeout = 200;
+
+		/* For USB MAC driver like LAN78XX using old PHY model there
+		 * is no wait to get transmit queue ready, but for new driver
+		 * using phylink model the wait can be up to 200 ms.
+		 */
+		while ((!netif_carrier_ok(dp->conduit) ||
+			qdisc_tx_is_noop(dp->conduit)) && timeout--)
+			usleep_range(1000, 1100);
+	}
+	if (dev->mib_read_interval && !dev->iba_off)
 		schedule_delayed_work(&dev->mib_read, dev->mib_read_interval);
 	return 0;
 }
@@ -4186,6 +4223,7 @@ int ksz_switch_suspend(struct device *dev)
 {
 	struct ksz_device *priv = dev_get_drvdata(dev);
 
+	priv->suspending = true;
 	return dsa_switch_suspend(priv->ds);
 }
 EXPORT_SYMBOL(ksz_switch_suspend);
@@ -4194,6 +4232,7 @@ int ksz_switch_resume(struct device *dev)
 {
 	struct ksz_device *priv = dev_get_drvdata(dev);
 
+	priv->suspending = false;
 	return dsa_switch_resume(priv->ds);
 }
 EXPORT_SYMBOL(ksz_switch_resume);
diff --git a/drivers/net/dsa/microchip/ksz_common.h b/drivers/net/dsa/microchip/ksz_common.h
index d50d5ca55e0e..02ddce993c26 100644
--- a/drivers/net/dsa/microchip/ksz_common.h
+++ b/drivers/net/dsa/microchip/ksz_common.h
@@ -235,6 +235,9 @@ struct ksz_device {
 	bool synclko_disable;
 	bool wakeup_source;
 	bool pme_active_high;
+	bool iba_off;
+	bool no_reset;
+	bool suspending;
 	/* Optional sleepable transport setup before switch configuration. */
 	int (*prepare_setup)(struct ksz_device *dev);
 	/* Optional softirq handler that consumes recognised management skbs. */
-- 
2.34.1

