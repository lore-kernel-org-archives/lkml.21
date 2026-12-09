Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852183;
	b=UF7X2m2bGNNNijEMiG3/jEjPFMecXjbmqARk3RlHCMKhIWx0oJaPbi84FCKwxGokwMd6
	 3QtBW66hZijGDuSkZXNBRYra/XM/AQzmHF1mLP0JMUNdTFHVr9YadvVUV4X0F3vERBWv6
	 uC2n2UFzXFzB/pKvUhQCQlNhjQ7AfR61M2EhqZEdSUgt5Ied5lTRTtSSA0HTYOJprVReF
	 EKKSCImZB+sZzac/VIKVIGcDejSNrlGx6GTUzlPq9hHrOfwmcKVNUbflQ44M1HtoD/Y4E
	 iqbx96fhqW5c3WHmbCboNtaM0N8cE3MVGD6uj64xMQ0tnUimxhUtGMKSgddXqvv93Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=udczMICCdVf9PDnQJUs9R7d2whM1qe5SXu1mQdyQa7g=;
	b=2fZbcnQs3zEr3Wou3Wimcc06lwXrI0A3cL9RN24hclCy57bboK4XhASLqARSwYpVZxFK
	 LnDujyCK5F142fa2Drdk8djXKfrW0mX+JnpIWqVcIrUiiKzooUb7tlgmbYONUrk0UgdUk
	 46QfhuYxU6K9bvCNd0kaOqZeRpMZtI1by/m/SxWqeva6pzwJmt2UTWV3rK2UgCRexpCC/
	 XmtQLV/Nenl7pGOwGGy/gy8m3LygYf1C7ummXYx8LynuWojOd9OI5AJ+Iw70BkI+seG79
	 uOOFu/hmnJcSXkf/MkBrDOynYpf98gzn5LhSYtoE5fsEEBoBD4fGArGNsc+nI4hLkwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RHQgy7L;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B17606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RHQgy7L
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55b2b09e44so32405266b.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852180; x=1797456980; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udczMICCdVf9PDnQJUs9R7d2whM1qe5SXu1mQdyQa7g=;
        b=0RHQgy7LptlP+i1mDLQQBJdbCcDoSsThV10J6ts0OyxBa+EaOUS1voV79HwTmkz7Nz
         sq7N0Qa9is/8q8Wsi/VxhkCIiWX6c8Va0qxtkbabSwT9UAOtTOi5i3K5AeeATNdmJC0W
         nY5DFLIGzKiDuu2z0sI+UWV86fpZU2nAQzsckBOdoyW3XNhMHVIqfxYvTI9PCGdycgwZ
         V2tPDPzkRpHzRkr6drqaWV1n0ix0Lq9dUsvD6S2kHDzS2HhkvPsILRmSNH6/X1JpGYYN
         +0kCPry7HJR/Kmmuh1U7iBJaV7EQ/B84upXeYFj2brhDEBnikJapjcyRhcFDCZtKov3Z
         NItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852180; x=1797456980;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=udczMICCdVf9PDnQJUs9R7d2whM1qe5SXu1mQdyQa7g=;
        b=zL0PCUpfGxqsLn0bVqFRz46nT3Pbf8m7Z9mtLF5eNY3APMEFThg4eNpOV+BiEacCa/
         Qtz4hSSAaIZOU9hVLaMIk2x1jVQVtlf9OKQ92F00r/kCOluZWlY5L66qwOesbfoFczF1
         ExShEz2nn1P19KYw5VFQHhDT0N63zc0lqLyMXodt6YzOn/xR/fGawU8zXVVKeQiEGA4m
         LcJdneSuc8R/qvVZJZlk3kWjmaVi8na+UWJP9Q11sHeMuDCVWnkGfseZhtZlEPPnphIR
         SXePkVZSYAvevi+wtIphbxsZ4Arkoi8tUDOqoHWpyoBXt3OymyMBRgEfXOKNCB4Yh+y4
         VIWA==
X-Forwarded-Encrypted: i=1; AL+hErG7g1gUXOAjYAU9El/riXAf58aTcRINnz+LDIcNKWqhIZg96BnZmUPpxpA+LESurXA7Klvyg7rgaOa2rKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8Ua3IauIKOPIGuxQM30yygwiyNFi9+LEiLAYKl6jPBdH1/myY
	1HfZiXg0fmzJUZqeQNNauAbWA2SEbdiMzAPWK8bNEMtIZEYOvOnZPujs
X-Gm-Gg: AZFdTZePf2o5ClORbT5Uoze+b+7T9fCFlimFYUn7II/v898CiIWuTN9pMFUo8y/mU26
	wLKtp3F9m6ld9svczt5kHVJFQYZGb0ZBnO56Vd+BejCZy0KpeWzxQ1bVEGKbFnUza0ZrWnm4mBy
	CqRJRG4MsKP5luwo3TA+xgPsnp13a+vVZydJytX6f6XJGtDhoOY8BX/yokOxdCNEGM0J8QVbEqM
	+k91mx+PimtDWDOm8mYkSvigLJQOt27vVR67DjvucB4+CxvlLAUKY48NC1712jOibZdzdV7VrhX
	rV8KsCliF7gKum6NXRJiw+DM8E70GSbvViHICDghNhEEFiX/cbNJ4blPfRXEA/wygSw/5d9yJg+
	Nh/UkEbMYB4BHaCugciszhHEHj8z+iZqBS4l6vcsapEda+OT4oImlbH9DbHf8yeM3+yydlAnGFP
	c1rCqnC44t3h1MTUBMmbSrkQKscxvAOefgWK9Cjm/DKLsZbmSSeETomMo4oFA3pnQsw6VetnjVl
	oB0ZywH+3s2rV2mzn9V1Ss4/Ff4htP5XXq3P+vanDuYYUcn0eD1mVZrU3g1uytBh0rfvvb30o4B
	BBedbncK3YznTQihz4V/5QryshKnFl7325G+bOmML3V7/rIwDaXkyvNca0imFwAylP8zvAb4IXQ
	g3Ctch3NBRKQ55BamJUA=
X-Received: by 2002:a17:907:7ba4:b0:c42:e6c8:e494 with SMTP id a640c23a62f3a-c559610a8bcmr309579766b.37.1796852180369;
        Wed, 09 Dec 2026 13:36:20 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c10919sm112973266b.47.2026.12.09.13.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:36:20 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v2 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Wed,  9 Dec 2026 22:35:40 +0100
Message-ID: <20261209213540.409737-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209213540.409737-1-wafgo01@gmail.com>
References: <20261209213540.409737-1-wafgo01@gmail.com>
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

The IMP port of BCM53134 is a SerDes. Until now it worked only
because CFE did set it up. After a switch reset it is in default
mode and no traffic passes.

The SerDes is the same block as on Northstar Plus, but it is reached
through the port 4 MII page and has only one lane. Use the existing
b53_serdes PCS for it in the MDIO driver and add the 53134 specific
setup from the vendor driver: set DETECT2P5_CTRL, put the SerDes in
fiber mode, force 2.5G and restart the PLL sequencer. Check that the
PLL locks.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/Kconfig      |  4 +-
 drivers/net/dsa/b53/b53_mdio.c   | 24 +++++++++
 drivers/net/dsa/b53/b53_serdes.c | 88 +++++++++++++++++++++++++++++---
 drivers/net/dsa/b53/b53_serdes.h | 24 +++++++++
 4 files changed, 133 insertions(+), 7 deletions(-)

diff --git a/drivers/net/dsa/b53/Kconfig b/drivers/net/dsa/b53/Kconfig
index 915008e8eff5..2008aeabade0 100644
--- a/drivers/net/dsa/b53/Kconfig
+++ b/drivers/net/dsa/b53/Kconfig
@@ -21,6 +21,7 @@ config B53_SPI_DRIVER
 config B53_MDIO_DRIVER
 	tristate "B53 MDIO connected switch driver"
 	depends on B53
+	depends on B53_SERDES || !B53_SERDES
 	help
 	  Select to enable support for registering switches configured through MDIO.
 
@@ -46,4 +47,5 @@ config B53_SERDES
 	depends on B53
 	default ARCH_BCM_NSP
 	help
-	  Select to enable support for SerDes on e.g: Northstar Plus SoCs.
+	  Select to enable support for SerDes on e.g: Northstar Plus SoCs
+	  and the BCM53134 IMP port.
diff --git a/drivers/net/dsa/b53/b53_mdio.c b/drivers/net/dsa/b53/b53_mdio.c
index fc1ce57a80a3..3fd1abc5985f 100644
--- a/drivers/net/dsa/b53/b53_mdio.c
+++ b/drivers/net/dsa/b53/b53_mdio.c
@@ -26,6 +26,7 @@
 #include <net/dsa.h>
 
 #include "b53_priv.h"
+#include "b53_serdes.h"
 
 /* MII registers */
 #define REG_MII_PAGE    0x10    /* MII Page register */
@@ -268,6 +269,16 @@ static int b53_mdio_phy_write16(struct b53_device *dev, int addr, int reg,
 	return mdiobus_write_nested(bus, addr, reg, value);
 }
 
+#if IS_ENABLED(CONFIG_B53_SERDES)
+static u8 b53_mdio_serdes_map_lane(struct b53_device *dev, int port)
+{
+	if (dev->chip_id == BCM53134_DEVICE_ID && port == B53_CPU_PORT)
+		return 0;
+
+	return B53_INVALID_LANE;
+}
+#endif
+
 static const struct b53_io_ops b53_mdio_ops = {
 	.read8 = b53_mdio_read8,
 	.read16 = b53_mdio_read16,
@@ -281,6 +292,11 @@ static const struct b53_io_ops b53_mdio_ops = {
 	.write64 = b53_mdio_write64,
 	.phy_read16 = b53_mdio_phy_read16,
 	.phy_write16 = b53_mdio_phy_write16,
+#if IS_ENABLED(CONFIG_B53_SERDES)
+	.phylink_mac_select_pcs = b53_serdes_phylink_mac_select_pcs,
+	.serdes_map_lane = b53_mdio_serdes_map_lane,
+	.serdes_link_set = b53_serdes_link_set,
+#endif
 };
 
 #define B53_BRCM_OUI_1	0x0143bc00
@@ -342,6 +358,14 @@ static int b53_mdio_probe(struct mdio_device *mdiodev)
 
 	dev_set_drvdata(&mdiodev->dev, dev);
 
+	/* The SerDes setup needs to know the chip */
+	if (b53_switch_detect(dev))
+		return dev_err_probe(&mdiodev->dev, -EINVAL,
+				     "failed to detect switch\n");
+
+	if (dev->chip_id == BCM53134_DEVICE_ID)
+		b53_serdes_init(dev, B53_CPU_PORT);
+
 	ret = b53_switch_register(dev);
 	if (ret)
 		return dev_err_probe(&mdiodev->dev, ret,
diff --git a/drivers/net/dsa/b53/b53_serdes.c b/drivers/net/dsa/b53/b53_serdes.c
index 7460122f6abc..8fd00f90bb7c 100644
--- a/drivers/net/dsa/b53/b53_serdes.c
+++ b/drivers/net/dsa/b53/b53_serdes.c
@@ -7,6 +7,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/bitfield.h>
 #include <linux/delay.h>
 #include <linux/kernel.h>
 #include <linux/phy.h>
@@ -22,19 +23,31 @@ static inline struct b53_pcs *pcs_to_b53_pcs(struct phylink_pcs *pcs)
 	return container_of(pcs, struct b53_pcs, pcs);
 }
 
+static u8 b53_serdes_page(struct b53_device *dev)
+{
+	/* The BCM53134 IMP SerDes is reached through the port 4 MII page */
+	if (dev->chip_id == BCM53134_DEVICE_ID)
+		return B53_PORT_MII_PAGE(4);
+
+	return B53_SERDES_PAGE;
+}
+
 static void b53_serdes_write_blk(struct b53_device *dev, u8 offset, u16 block,
 				 u16 value)
 {
-	b53_write16(dev, B53_SERDES_PAGE, B53_SERDES_BLKADDR, block);
-	b53_write16(dev, B53_SERDES_PAGE, offset, value);
+	u8 page = b53_serdes_page(dev);
+
+	b53_write16(dev, page, B53_SERDES_BLKADDR, block);
+	b53_write16(dev, page, offset, value);
 }
 
 static u16 b53_serdes_read_blk(struct b53_device *dev, u8 offset, u16 block)
 {
+	u8 page = b53_serdes_page(dev);
 	u16 value;
 
-	b53_write16(dev, B53_SERDES_PAGE, B53_SERDES_BLKADDR, block);
-	b53_read16(dev, B53_SERDES_PAGE, offset, &value);
+	b53_write16(dev, page, B53_SERDES_BLKADDR, block);
+	b53_read16(dev, page, offset, &value);
 
 	return value;
 }
@@ -46,8 +59,10 @@ static void b53_serdes_set_lane(struct b53_device *dev, u8 lane)
 
 	WARN_ON(lane > 1);
 
-	b53_serdes_write_blk(dev, B53_SERDES_LANE,
-			     SERDES_XGXSBLK0_BLOCKADDRESS, lane);
+	/* The BCM53134 SerDes has only one lane */
+	if (dev->chip_id != BCM53134_DEVICE_ID)
+		b53_serdes_write_blk(dev, B53_SERDES_LANE,
+				     SERDES_XGXSBLK0_BLOCKADDRESS, lane);
 	dev->serdes_lane = lane;
 }
 
@@ -65,6 +80,64 @@ static u16 b53_serdes_read(struct b53_device *dev, u8 lane,
 	return b53_serdes_read_blk(dev, offset, block);
 }
 
+/* Force the BCM53134 IMP SerDes to 2.5G fiber mode, sequence from the
+ * vendor driver.
+ */
+static int b53_serdes_53134_config(struct b53_device *dev, u8 lane,
+				   phy_interface_t interface)
+{
+	unsigned int timeout = 10;
+	u16 ctrl, sts;
+	u32 reg;
+
+	if (interface != PHY_INTERFACE_MODE_2500BASEX)
+		return -EINVAL;
+
+	b53_read32(dev, B53_53134_SGMII_PAGE, B53_53134_DETECT2P5_CTRL, &reg);
+	reg &= ~DETECT2P5_CTRL_VALUE_MASK;
+	reg |= FIELD_PREP(DETECT2P5_CTRL_VALUE_MASK, 1);
+	b53_write32(dev, B53_53134_SGMII_PAGE, B53_53134_DETECT2P5_CTRL, reg);
+
+	ctrl = b53_serdes_read(dev, lane, B53_SERDES_XGXS_CONTROL,
+			       SERDES_XGXSBLK0_BLK);
+	ctrl &= ~XGXS_CONTROL_START_SEQ;
+	b53_serdes_write(dev, lane, B53_SERDES_XGXS_CONTROL,
+			 SERDES_XGXSBLK0_BLK, ctrl);
+
+	b53_serdes_write(dev, lane, B53_SERDES_DIGITAL_CONTROL(1),
+			 SERDES_DIGITAL_BLK,
+			 FIBER_MODE_1000X | SIGNAL_DETECT_EN |
+			 INVERT_SIGNAL_DETECT | COMMA_DET_EN);
+	b53_serdes_write(dev, lane, B53_SERDES_DIGITAL_MISC1,
+			 SERDES_DIGITAL_BLK,
+			 MISC1_REFCLK_SEL_50MHZ | MISC1_FORCE_2P5G);
+	b53_serdes_write(dev, lane, B53_SERDES_DIGITAL5_MISC6,
+			 SERDES_DIGITAL5_BLK, MISC6_OS2_MODE);
+	b53_serdes_write(dev, lane, B53_SERDES_MII_REG(MII_BMCR),
+			 SERDES_MII_BLK, BMCR_FULLDPLX | BMCR_SPEED1000);
+
+	ctrl |= XGXS_CONTROL_START_SEQ;
+	b53_serdes_write(dev, lane, B53_SERDES_XGXS_CONTROL,
+			 SERDES_XGXSBLK0_BLK, ctrl);
+
+	do {
+		b53_read16(dev, B53_53134_SGMII_PAGE, B53_53134_SGMII_STATUS,
+			   &sts);
+		if (sts & SGMII_STATUS_PLL_LOCK)
+			break;
+		usleep_range(1000, 2000);
+	} while (--timeout);
+
+	if (!timeout) {
+		dev_err(dev->dev, "IMP SerDes PLL did not lock\n");
+		return -ETIMEDOUT;
+	}
+
+	dev_dbg(dev->dev, "IMP SerDes status 0x%04x\n", sts);
+
+	return 0;
+}
+
 static int b53_serdes_config(struct phylink_pcs *pcs, unsigned int neg_mode,
 			     phy_interface_t interface,
 			     const unsigned long *advertising,
@@ -74,6 +147,9 @@ static int b53_serdes_config(struct phylink_pcs *pcs, unsigned int neg_mode,
 	u8 lane = pcs_to_b53_pcs(pcs)->lane;
 	u16 reg;
 
+	if (dev->chip_id == BCM53134_DEVICE_ID)
+		return b53_serdes_53134_config(dev, lane, interface);
+
 	reg = b53_serdes_read(dev, lane, B53_SERDES_DIGITAL_CONTROL(1),
 			      SERDES_DIGITAL_BLK);
 	if (interface == PHY_INTERFACE_MODE_1000BASEX)
diff --git a/drivers/net/dsa/b53/b53_serdes.h b/drivers/net/dsa/b53/b53_serdes.h
index 3d367c4df4d9..04e856c37b57 100644
--- a/drivers/net/dsa/b53/b53_serdes.h
+++ b/drivers/net/dsa/b53/b53_serdes.h
@@ -91,12 +91,36 @@
 #define  RXFIFO_ERR_DET			BIT(14)
 #define  TXFIFO_ERR_DET			BIT(15)
 
+/* SERDES_XGXSBLK0_XGXSCONTROL */
+#define B53_SERDES_XGXS_CONTROL		B53_SERDES_MII_REG(0)
+#define  XGXS_CONTROL_START_SEQ		BIT(13)
+
+/* SERDES_DIGITAL_MISC1 */
+#define B53_SERDES_DIGITAL_MISC1	B53_SERDES_MII_REG(8)
+#define  MISC1_FORCE_2P5G		BIT(4)
+#define  MISC1_REFCLK_SEL_50MHZ		(0x3 << 14)
+
+/* SERDES_DIGITAL5_MISC6 */
+#define B53_SERDES_DIGITAL5_MISC6	B53_SERDES_MII_REG(0xa)
+#define  MISC6_OS2_MODE			1
+
 /* Block offsets */
+#define SERDES_XGXSBLK0_BLK		0x8000
 #define SERDES_DIGITAL_BLK		0x8300
 #define SERDES_ID0			0x8310
+#define SERDES_DIGITAL5_BLK		0x8340
 #define SERDES_MII_BLK			0xffe0
 #define SERDES_XGXSBLK0_BLOCKADDRESS	0xffd0
 
+/* BCM53134 IMP SGMII registers */
+#define B53_53134_SGMII_PAGE		0xe6
+#define B53_53134_DETECT2P5_CTRL	0x00
+#define  DETECT2P5_CTRL_VALUE_MASK	GENMASK(7, 0)
+#define B53_53134_SGMII_STATUS		0x40
+#define  SGMII_STATUS_LNK_STAT		BIT(0)
+#define  SGMII_STATUS_SPD_2P5G		BIT(9)
+#define  SGMII_STATUS_PLL_LOCK		BIT(11)
+
 struct phylink_link_state;
 
 static inline u8 b53_serdes_map_lane(struct b53_device *dev, int port)
-- 
2.56.1

