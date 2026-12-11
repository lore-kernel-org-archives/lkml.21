Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957319;
	b=nqYGgD6yDEgnzJfnDRE1IQ/Qe97RBaIM6m2zM9kH7q7CA6voaqncVTUpHdgUjQTQc4ga
	 j421RYN1fT/o5+usTUPsA19EZM5Oqcqn5wNOzeDRgDKuccl+O7EGfmcGLo90qsDMZLa2V
	 +N/iCrSI2O0Ks7bKXVBVIvOiuVOp1HZnpBt+Ae8NryZuA03GX2GTuso25SU5zehjigTuo
	 EDYBpJsm1DsDgJ93blQ5sEH/VwulfSsURskZV2qklJ19sk5npJLr7vfTiETCa/Cuw7YVM
	 KL2m5K8nbtaJnjiHfUld5scd/sGePOm6jOIt9shVay2qRQSbytnfs0C34Ko+xLyLOng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957319;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1anXenp+oM2bPAnPlL2h4rWM1jgfmVYJwzuJvmsMqog=;
	b=GVGYDMI8UWe/OlAw4ixbP9IwOn8gtViHUqsgI2u4m0Qw9itnnjEDi5O7m8HRuJ5PvFoi
	 uW2rjn5KsbC208nmVVT8DD2Q6oufZaa9yaWt74gEedrxEpvuvbTbtgeFhpyI6LZGeQxP+
	 jd+4UzC97WJ8Sij1zvSJ5SC2O73BORXkKd7uZ/0/3UfQTsiQhAuBpj66lueL499SfQ1KW
	 KeRnMsGZ9KtLzrEBqRAWe1d5rUvM+QVPrnTNs8auYgPZILWuyWblhB3kl+dYtnYYrgvd4
	 +cR4QVCKl508cxuQpTkwtTU42OeFr5schtTK2Bf5jzSt4LKZlLcWuK+suYCIXJYMiaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Y8IYPIUv;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02F5606A31D;
	Fri, 11 Dec 2026 02:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E02F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Y8IYPIUv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957318; x=1828493318;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=yIOpyK9oGriXbRoAfXiidv8mICQcACJEqs39/9Xm9+A=;
  b=Y8IYPIUv0HGsa70Rx7wHZmIaPfFuOrW03YmYREwjUvKxxoQZVXWh9/aD
   bf7pBgMSXiWiNlCPHoRx/kxPyYF9xcAtzbCrNLrNwbju228mocTn2vpOa
   1C4QGdljkF9zGIgwrpyL6rvmhoh1nHWD0mb10j/rBaoEgjQYx+zwcvrqK
   NQ2KYWHoCYHVe+FHrWlTxk+OX+oJyUE1XfY+8g4UiCP5T83Y8PT4EJmFS
   GrulIqbWGFM6nhP+l/pV8CW+oe04EEVhiDsblkTghQRco4jz621QsdlDJ
   AK+VhDseKj6d/Qjr5pAqs7E5H8yJX1yojMqUkPyW354CVIczgfyahr9H8
   A==;
X-CSE-ConnectionGUID: +iLusCL9QhSO/X7X+TSZAw==
X-CSE-MsgGUID: tguUAoPRQyik+N4baQJyzg==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="234779378"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:48:38 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 19:48:37 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex03.mchp-main.com
 (10.10.85.151) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:48:37 -0700
From: <Tristram.Ha@microchip.com>
To: Woojung Huh <woojung.huh@microchip.com>, Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>
CC: Arun Ramadoss <arun.ramadoss@microchip.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	<UNGLinuxDriver@microchip.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Tristram Ha <tristram.ha@microchip.com>
Subject: [PATCH net] net: dsa: microchip: Fix kernel panic when driver is removed
Date: Thu, 10 Dec 2026 18:50:02 -0800
Message-ID: <20261211025002.12718-1-Tristram.Ha@microchip.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

From: Tristram Ha <tristram.ha@microchip.com>

When MDIO devices are declared in the device tree the switch driver will
create its own MDIO bus.  The core DSA driver then does not create that
bus.  When the DSA driver is unregistered the core DSA driver will free
this resource and when the driver is removed it will trigger a kernel
panic about freeing the resource again.  This problem can be fixed inside
the core DSA driver if other switch drivers behave that way.

This code was implemented first in lan937x_main.c and later moved to
ksz_common.c to be shared by all KSZ switches.

Fixes: a50b35366c64 ("net: dsa: microchip: lan937x: register mdio-bus")
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/dsa/microchip/ksz_common.c | 12 ++++++++++++
 drivers/net/dsa/microchip/ksz_common.h |  1 +
 2 files changed, 13 insertions(+)

diff --git a/drivers/net/dsa/microchip/ksz_common.c b/drivers/net/dsa/microchip/ksz_common.c
index 78af51c182b9..04bc934f8966 100644
--- a/drivers/net/dsa/microchip/ksz_common.c
+++ b/drivers/net/dsa/microchip/ksz_common.c
@@ -2468,6 +2468,8 @@ int ksz_mdio_register(struct ksz_device *dev)
 	ds->phys_mii_mask = bus->phy_mask;
 	bus->parent = ds->dev;
 
+	/* Indicate the bus is allocated by this driver. */
+	dev->user_mii_bus = bus;
 	ds->user_mii_bus = bus;
 
 	if (dev->irq > 0) {
@@ -2485,6 +2487,9 @@ int ksz_mdio_register(struct ksz_device *dev)
 	}
 
 put_mdio_node:
+	/* Remove the pointer if there is error. */
+	if (ret)
+		ds->user_mii_bus = NULL;
 	of_node_put(mdio_np);
 	of_node_put(parent_bus_node);
 
@@ -4168,6 +4173,13 @@ void ksz_switch_remove(struct ksz_device *dev)
 		cancel_delayed_work_sync(&dev->mib_read);
 	}
 
+	/* If the bus is allocated by this driver because MDIO devices are
+	 * defined in the device tree then remove the bus pointer as the DSA
+	 * DSA core driver will free it if existed.  This will trigger a
+	 * kernel panic as the bus is later freed during driver removal.
+	 */
+	if (dev->user_mii_bus)
+		dev->ds->user_mii_bus = NULL;
 	dsa_unregister_switch(dev->ds);
 }
 EXPORT_SYMBOL(ksz_switch_remove);
diff --git a/drivers/net/dsa/microchip/ksz_common.h b/drivers/net/dsa/microchip/ksz_common.h
index 8819670cbb05..7508a4386ede 100644
--- a/drivers/net/dsa/microchip/ksz_common.h
+++ b/drivers/net/dsa/microchip/ksz_common.h
@@ -266,6 +266,7 @@ struct ksz_device {
 	 * the switch’s internal PHYs, bypassing the main SPI interface.
 	 */
 	struct mii_bus *parent_mdio_bus;
+	struct mii_bus *user_mii_bus;
 
 	/* KSZ87xx low-loss tuning state */
 	u8 lpf_bw;		/* KSZ87XX_PHY_LPF_* */
-- 
2.34.1

