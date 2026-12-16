Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458748;
	b=JQgwiOIxhbTvEbXQv7TtYrHA2Hwf+qvC3PI9WFp0Pq8VWlgHe1tFt8d2eBGlyjQdrytF
	 nx8Pp0AEl+woi8hoNS2MWx3GQHL3ivPK8KW564y7fDEE6M1jOUSaLyAA1IFZzcAGGVa1W
	 4b1Jo8k2Pvmc/gjH7QTmTtlo85yp2J7sd3eJmvzr8/avpDnlRGAI8unGO4ZRvszd6r+gr
	 QoU3joFzcXxcueDCZJISJSt8NmcaT+Be3xd4tL8bF8iNmBtwt38vqXlwXZimcBfgvHIbV
	 O1fda1BFZCvfYCE2KLxRxSXCTilb7Pgg/dK8mxokL3PPrAYDkh+A8XsnSY/EykG1M6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=75SU3F76+8bq+iSmhr8gBaIvrWdb8he2M2B7kYsla/Q=;
	b=w4qOOTPAazcVepQPXZGY/eJuiTmlhWC3AcVlsspUc2HAsTB8Xk659rYQYcefn6eHPBdm
	 B8b0/xKQp33hIA6jvYE4k+ewUluLfekXU7JRnfB8Sbyh84NlTSlOi4KSZDeHKNSZeExnC
	 5uZhxqoPd+/3n8ecWzj5TnrK5/gSWyWkpDRElXIDBwfv4GYFmR6vPOFMJMArET92PDt8F
	 sHK77GA6K8wBx/euv5paVGJoc6xwIHRABBpYOCL6X3KX8aQSfeirn1WkbEYF7NR+8ef5K
	 ehN3Fy4zso/NE9rS+JA+t1nkzcoW28De0HQobgR47mp5KlrFcKagAWmZNG3HZpza/4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alDbx1Tn;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3A5606A6BA
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE3A5606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alDbx1Tn
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5588e01920so99375066b.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458746; x=1798063546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=75SU3F76+8bq+iSmhr8gBaIvrWdb8he2M2B7kYsla/Q=;
        b=alDbx1TnVnCjfAr+3ASNGhX7N1zj/gXukVz6FN8Lbjlpc3r7bmhoOfq6ynbaW7eQ84
         nDFOASuIyKROcfS8qctZXJNUW/2WuVa2wCKSi+XBeF1E9/dsa9ht501kzV5Cw6IbvS8g
         0FLu2jHf1P0I9UtaOZkS/M2MMaVATaoepuYbAV14zXMGtHBYbOsn8V988ONYxI0zmEOX
         unwNRalE566OMGmcGOkffvjNO095WTm9eDW2uew2HEoJ09YAIM0LhqlQSdOQOhmu3huo
         r/LZEmRXZ00ESSySTEi7ObZHaMDNg2B0urzPJr7l8zTTi09AVgd1YWB5Q6KcI0Wbvspl
         GI2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458746; x=1798063546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=75SU3F76+8bq+iSmhr8gBaIvrWdb8he2M2B7kYsla/Q=;
        b=VzIwN39N9io8XPZ0j68qmEOgyqFvgqWySMuPehm5UtxA/leE/ezLqYhnM6Pwh/xs/f
         14gfqoyDNu+92gw8NVrWKVx1T+mx/DlSyvCkpAWxt3I0aOpKYC6VmdweZwUrf6WT/fLs
         EiNERjGkRRUhrPwGALBm75z9YPOLKcIHZv98KOsRgtl+os8HU25lSdqD6AvR1ngoU7/W
         8fld6GNzW0dH2j6OTQVMhfxdLGCFca1vIKYH9Y60mvrI5i5YN0kwZYu+cyz7uIDy4Z61
         XgOxEZMqwdLi/yY2AO6jIePrcneodqRdjABug922E9moD42IypMbJ8ZD0hG5RelvtLLV
         267Q==
X-Forwarded-Encrypted: i=1; AL+hErGtP4brK8PuDLnYZdZLqdMH6uas3X6bFVkb6OHVYtNT26qaN/gBL4ImZKXPPAr3wP4RsYHWZuyREetobGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ9AFwvIV4M6V/btjvie6S60ho4FmABNfbfAlJgI31CU+MfCzH
	FxfrJMcEvLJd3fhlO63tzOfWU6MBkLzS9E5NP1S3FDplBUTPDm76LFQs
X-Gm-Gg: AZFdTZcqpSxfqOdkN6uVyL3hNbz0iRQCqc7g/6nGAyETO8XazkMfJRrwCchVuKIgHeJ
	Uy+JuI3bL+Dq8nM5A3ji6QCG86kCO5tleJ0FEkLPwzKpCW2/lOPazS5TRIjgQTfPMuqRU+0b5eO
	sWvCOLrOmXfvVP36iWYNDzWszyjvaH2n9zifcyzvV3NvN1wzglL+Mic35IKQYxTPcnmcuEWjsLs
	pt55Ye5isyKVMLG5IpNYpgF8cXBy6eVXI7v4quxXkof6pT9rV4xj9QtvS8sliO63eFuU4IZbXCV
	0eGzdtnN1NxXmXKmNw89o0X1K7wuD8blApkH3YsuXzKQEN0zVoiKVgXe8koceUJwOm+II2/rO/z
	XVHSIwrFcAPAMCNXL+Vys/o1ooipBHs45TBiOC1Jc+bNHa4++MQOoDHZafHWYJKzOmM9WuLCxbq
	XgL1kSdENRI38jT8yMKHvRkiNNy0tL+9C+nvDlnoewINHTe/H54Wj1o2nlxBnsV1CkrEk6eDws9
	KgY7TJVT/tJPi2p6HqAZFO63X1L+PB6G3VSHKmTJa2kKuQrxs7HIhzw2MkUHyt3vUa+gzk9dfQn
	k8wgQOsw/hAlBzmZB8daVoGt6+wRDsd2x6pTcskr2lY+d9pr
X-Received: by 2002:a17:906:31c1:b0:c56:7f75:dd5d with SMTP id a640c23a62f3a-c56915cdcfamr83622166b.6.1797458745825;
        Wed, 16 Dec 2026 14:05:45 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm1520017a12.10.2026.12.16.14.05.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:45 -0800 (PST)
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
Subject: [PATCH net-next v3 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Wed, 16 Dec 2026 23:05:36 +0100
Message-ID: <20261216220536.320251-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220536.320251-1-wafgo01@gmail.com>
References: <20261216220536.320251-1-wafgo01@gmail.com>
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
PLL locks. If the SerDes already runs at 2.5G, do nothing.

The CPU port needs phy-mode "2500base-x" and a fixed-link, like the
vendor driver forces the IMP port up. The SerDes is forced, so there
is no in-band AN. For in-band mode the PCS still reports the link
from the SGMII status register, polled by phylink because the MDIO
host has no link interrupt. No serdes_link_set: a powered down
SerDes would never report link again.

Warn if the SerDes can not be set up, e.g. when B53_SERDES is not
enabled.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/Kconfig      |   4 +-
 drivers/net/dsa/b53/b53_mdio.c   |  27 ++++++
 drivers/net/dsa/b53/b53_serdes.c | 141 +++++++++++++++++++++++++++++--
 drivers/net/dsa/b53/b53_serdes.h |  24 ++++++
 4 files changed, 189 insertions(+), 7 deletions(-)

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
index fc1ce57a80a3..f676306756b4 100644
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
@@ -281,6 +292,10 @@ static const struct b53_io_ops b53_mdio_ops = {
 	.write64 = b53_mdio_write64,
 	.phy_read16 = b53_mdio_phy_read16,
 	.phy_write16 = b53_mdio_phy_write16,
+#if IS_ENABLED(CONFIG_B53_SERDES)
+	.phylink_mac_select_pcs = b53_serdes_phylink_mac_select_pcs,
+	.serdes_map_lane = b53_mdio_serdes_map_lane,
+#endif
 };
 
 #define B53_BRCM_OUI_1	0x0143bc00
@@ -342,6 +357,18 @@ static int b53_mdio_probe(struct mdio_device *mdiodev)
 
 	dev_set_drvdata(&mdiodev->dev, dev);
 
+	/* The SerDes setup needs to know the chip */
+	if (b53_switch_detect(dev))
+		return dev_err_probe(&mdiodev->dev, -EINVAL,
+				     "failed to detect switch\n");
+
+	if (dev->chip_id == BCM53134_DEVICE_ID) {
+		ret = b53_serdes_init(dev, B53_CPU_PORT);
+		if (ret)
+			dev_warn(&mdiodev->dev, "IMP SerDes not set up: %pe\n",
+				 ERR_PTR(ret));
+	}
+
 	ret = b53_switch_register(dev);
 	if (ret)
 		return dev_err_probe(&mdiodev->dev, ret,
diff --git a/drivers/net/dsa/b53/b53_serdes.c b/drivers/net/dsa/b53/b53_serdes.c
index 7460122f6abc..bf0394cfaeea 100644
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
 
@@ -65,6 +80,83 @@ static u16 b53_serdes_read(struct b53_device *dev, u8 lane,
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
+	int ret;
+
+	if (interface != PHY_INTERFACE_MODE_2500BASEX)
+		return -EINVAL;
+
+	/* do not restart the PLL when it already runs at 2.5G */
+	ret = b53_read16(dev, B53_53134_SGMII_PAGE, B53_53134_SGMII_STATUS,
+			 &sts);
+	if (ret)
+		return ret;
+	ctrl = b53_serdes_read(dev, lane, B53_SERDES_DIGITAL_MISC1,
+			       SERDES_DIGITAL_BLK);
+	if ((sts & SGMII_STATUS_PLL_LOCK) && (ctrl & MISC1_FORCE_2P5G))
+		return 0;
+
+	ret = b53_read32(dev, B53_53134_SGMII_PAGE, B53_53134_DETECT2P5_CTRL,
+			 &reg);
+	if (ret)
+		return ret;
+	reg &= ~DETECT2P5_CTRL_VALUE_MASK;
+	reg |= FIELD_PREP(DETECT2P5_CTRL_VALUE_MASK, 1);
+	ret = b53_write32(dev, B53_53134_SGMII_PAGE, B53_53134_DETECT2P5_CTRL,
+			  reg);
+	if (ret)
+		return ret;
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
+		ret = b53_read16(dev, B53_53134_SGMII_PAGE,
+				 B53_53134_SGMII_STATUS, &sts);
+		if (ret)
+			return ret;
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
@@ -74,6 +166,9 @@ static int b53_serdes_config(struct phylink_pcs *pcs, unsigned int neg_mode,
 	u8 lane = pcs_to_b53_pcs(pcs)->lane;
 	u16 reg;
 
+	if (dev->chip_id == BCM53134_DEVICE_ID)
+		return b53_serdes_53134_config(dev, lane, interface);
+
 	reg = b53_serdes_read(dev, lane, B53_SERDES_DIGITAL_CONTROL(1),
 			      SERDES_DIGITAL_BLK);
 	if (interface == PHY_INTERFACE_MODE_1000BASEX)
@@ -99,6 +194,22 @@ static void b53_serdes_an_restart(struct phylink_pcs *pcs)
 			 SERDES_MII_BLK, reg);
 }
 
+static void b53_serdes_53134_get_state(struct b53_device *dev,
+				       struct phylink_link_state *state)
+{
+	u16 sts;
+
+	if (b53_read16(dev, B53_53134_SGMII_PAGE, B53_53134_SGMII_STATUS,
+		       &sts)) {
+		state->link = false;
+		return;
+	}
+
+	state->link = !!(sts & SGMII_STATUS_LNK_STAT);
+	state->speed = sts & SGMII_STATUS_SPD_2P5G ? SPEED_2500 : SPEED_1000;
+	state->duplex = DUPLEX_FULL;
+}
+
 static void b53_serdes_get_state(struct phylink_pcs *pcs, unsigned int neg_mode,
 				 struct phylink_link_state *state)
 {
@@ -106,6 +217,11 @@ static void b53_serdes_get_state(struct phylink_pcs *pcs, unsigned int neg_mode,
 	u8 lane = pcs_to_b53_pcs(pcs)->lane;
 	u16 dig, bmsr;
 
+	if (dev->chip_id == BCM53134_DEVICE_ID) {
+		b53_serdes_53134_get_state(dev, state);
+		return;
+	}
+
 	dig = b53_serdes_read(dev, lane, B53_SERDES_DIGITAL_STATUS,
 			      SERDES_DIGITAL_BLK);
 	bmsr = b53_serdes_read(dev, lane, B53_SERDES_MII_REG(MII_BMSR),
@@ -156,7 +272,18 @@ void b53_serdes_link_set(struct b53_device *dev, int port, unsigned int mode,
 }
 EXPORT_SYMBOL(b53_serdes_link_set);
 
+static unsigned int b53_serdes_inband_caps(struct phylink_pcs *pcs,
+					   phy_interface_t interface)
+{
+	/* the BCM53134 IMP SerDes is forced to 2.5G, no in-band AN */
+	if (pcs_to_b53_pcs(pcs)->dev->chip_id == BCM53134_DEVICE_ID)
+		return LINK_INBAND_DISABLE;
+
+	return 0;
+}
+
 static const struct phylink_pcs_ops b53_pcs_ops = {
+	.pcs_inband_caps = b53_serdes_inband_caps,
 	.pcs_get_state = b53_serdes_get_state,
 	.pcs_config = b53_serdes_config,
 	.pcs_an_restart = b53_serdes_an_restart,
@@ -239,6 +366,8 @@ int b53_serdes_init(struct b53_device *dev, int port)
 	pcs->dev = dev;
 	pcs->lane = lane;
 	pcs->pcs.ops = &b53_pcs_ops;
+	/* without a link interrupt phylink has to poll */
+	pcs->pcs.poll = !dev->ops->irq_enable;
 
 	return 0;
 }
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

