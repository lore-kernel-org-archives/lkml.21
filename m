Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233107;
	b=WbnT7Z/cwVFNMVUsx+GBQppnPondtLPYsIhy17ZgyFbvjvI+WqT/uLt8UKR5h+MET/ND
	 4dS7cXyAL/5jlUy3olE06G3YQpAIs30w8We59UvT4D7f57krTWCChcH4+C9bl5gUxwfM7
	 asfgHkS7wzI/EvBqmn6bevNB/IKcBx1NdQ1OnlTq8MJywoXfkIwTPqyWcVBPRaCCoJ0V/
	 8T49E0YzQfDzuNNuWWJ5x2sW4+q/mTFkFY598Qc1IQA4Bg/7aAuKht3eF/9JieBKcmQmq
	 Qa7TOT0L5SIf1tMShW0nm30f0Te81R5ZdGoMu6xK2U5LxjmUxkw/JDRTL4XjjWw/krA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233107;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2CKVgMfOBek7lANSWQyFgwUZQ13aRgBTjW0dxZ5rFf4=;
	b=A5WC0VyupaCs05GN+wxgDk24XLq2VxNo5O2kJd9JcJ01m5qKQz/bGPYUwc89ga+Bul0V
	 E6BAV4/0KnbUTUxWWZ1tJPH9BK1Ooqy8NB2y26EYGWsXLk9uykMtvj3iGZQTIzy/tl1it
	 t1okvoDs/xA/SqI4KGG80CXcKdNmYnj/Zz7dOfQeLNBIbK4LyYv2f7KjGGwgjF616OGUM
	 utfT3U24KXAbSRcP0TrmZ04b77v5HVACDpiD3yC5yiTWXet8yGLJBPVB8OYrmrZuOlX4L
	 2rHMZCYNXpUyqUWnXq4pteL8wPP2UDHasIPuk96Lv6zJnXDxyykXf+0OvLZ0QiJht2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBv75yTd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E80B60A2607;
	Wed,  2 Dec 2026 17:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBv75yTd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796233106;
	b=Y5S4YM/RCQJ/kD21/fp/KdDHZjbxvLFZattJNiZotRWyo792WZb6Ptzb51UI25J+9ioG
	 slL2Tx3F9tlqeIUfWyfanFuE+80mEy6G4gCO5XOmCaJ1UVUZCD83LQin71/5Xn5UIsM0F
	 4/21AvWQsPHrR4GsPkd7e32v23itUe324E7+P9otr0W0KmJ84uKvwrgMaQl1Qf1/FyeJo
	 I5NHpZpfgOUsOKMZjGh/L8EtUBPETwufK92fk7RhkRyCjDxY9vIj7Ol1sc2UdWSDTURFa
	 fhqBEFLdJj56AF7QrTbQYDo8kcJEZey6rvm3PNNaDvb1006fv2rHGObYV2fKteM16Ag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796233106;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2CKVgMfOBek7lANSWQyFgwUZQ13aRgBTjW0dxZ5rFf4=;
	b=RmXzw2nMQ+eHDu4wm3YhubWVX8Ve6A3oshL8X4fCA7vefUrX/EKd0UW7182j0RrHHU4u
	 L55XWkks7CdJPYbL011PagPVbupYp9/Ks75xeN96etoy8iYvfgTwM583K6jAaxQvHiZnM
	 Kpuw6a1p6lg0CkdMD5tEtwOtZY2yXkLdeI7P9KizMr2lsBVoHbwIlou26nsMG0ug/hdeH
	 RtdpFf/PEojzgTPKSrkQ8+LHu/6qXdwMn/N9Sja+Dg5TtizwomDZi0J51lt51eBLmchiu
	 ilWqIjIeXjopBB9Nbe2HqEshWsYnw+sATijkeYJbA+noCIiBIOjJTiChnnOIhy1nacw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 183F21F00925;
	Wed,  2 Dec 2026 17:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233106;
	bh=2CKVgMfOBek7lANSWQyFgwUZQ13aRgBTjW0dxZ5rFf4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DBv75yTdwOjShBqyo2AhOoF2uEmpmYy/EBpRCmyNridjZW3gyf6uf45c6QhYCMx4w
	 LzOpLYt6G1Nstp7ElB7kgKzzxp7R2ZNyE3FQ+UZ2hRy2capNAbYmwPLqTIn6OIahvt
	 iT9tfLaiKgeiERLcUPSYty16No+59+rqVPPRlgrXC3xy6lut6HFEsf43RrqoSJmUJA
	 bV36o+zMMwyEoqS6+jqYC7QvRkxUDfb062Ah7+HYwbhJMQnLt3ck+xx85DOrDBclQB
	 7LhQh+wUPIVWKV3+Wj1+PLb5/ojsxuFxIXZUD9I8rqfXhF53u5lTSJ3A1wFNIijz/A
	 +kxsLSFDdSwpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 778AE4F5B8;
	Wed,  2 Dec 2026 17:37:53 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Wed, 02 Dec 2026 09:37:56 -0800
Subject: [PATCH net-next v13 13/15] net: phy: ncn26000: Support for
 onsemi's S2500 internal phy
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-s2500-mac-phy-support-v13-13-a2908fad2693@onsemi.com>
References: <20261202-s2500-mac-phy-support-v13-0-a2908fad2693@onsemi.com>
In-Reply-To: <20261202-s2500-mac-phy-support-v13-0-a2908fad2693@onsemi.com>
To: Selva Rajagopal <selvamani.rajagopal@onsemi.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Richard Cochran <richardcochran@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Eric Dumazet <edumazet@kernel.org>, 
 Piergiorgio Beruto <piergiorgio.beruto@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Eric Dumazet <edumazet@kernel.org>
Cc: Selva Rajagopal <Selvamani.Rajagopal@onsemi.com>, 
 netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Jerry Ray <jerry.ray@microchip.com>, 
 Ciprian Regus <ciprian.regus@analog.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796233066; l=6284;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=XKds5y0ZlwXlg8OzgyA0pVP4F4H4HrD1E50MXsJCNLA=;
 b=L41WBHJU++T0wuSTG5+hDBOcC6Asm3iscccVL3Af5EksfHmB7XuZYUbjKudkyO1LB813/z+q4
 cz6fFHF6+XKBn1TiaAV7xTnUah7y5Vyfzvit+OD1taST5pyM9FYsuz9
X-Developer-Key: i=Selvamani.Rajagopal@onsemi.com; a=ed25519;
 pk=5QRdM0HS/LGWWcUZZ9hVfZ+qbPQGZCumcTXOiN7Fyug=
X-Endpoint-Received: by B4 Relay for
 Selvamani.Rajagopal@onsemi.com/20260531 with auth_id=803
X-Original-From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
Reply-To: Selvamani.Rajagopal@onsemi.com
Content-Transfer-Encoding: 7bit

From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

Add support for internal PHY of the integrated media access
controller S2500. PLCA tx opportunity timer's default value
is correct in this device, compared to the currently supported
PHY NCN26000.

The S2500 entry additionally supports SQI reporting, OATC14 cable
testing and loopback, and enables direct Clause 45 MMD access. The
S2500 entry works in polled mode only.

S2500 uses its own config_aneg that sets BMCR_ANENABLE without
affecting other bits in BMCR register. Also this keeps NCN26000
behavior unchanged.

Also add S2500 support to the Kconfig help text, add a MAINTAINERS
entry and a MODULE_AUTHOR line.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

---
changes in v13
  - No change
changes in v12
  - No change
changes in v11
  - Copyright year changed from 2022 to 2022-2026
    Previous patch had 2026 only.
  - Added more information in commit message
  - s2500 has its own config_aneg so that it won't cause any
    change in behavior to ncn26000.
changes in v10
  - removed config_intr callback as PHY driver is in polled mode
changes in v9
  - Added Reviewed tag
changes in v8
  - changes to use newer API for read/write_mmd callback
changes in v7
  - No change
changes in v6
  - No change
changes in v5
  - No change
changes in v4
  - no change
changes in v3
   added new PHY support in a separate patch
   changed model comparison to use phy_id_compare_model
changes in v2
   Removed bug fixes. Retained only S2500 specific changes
changes in v1
   Added support for an internal PHY of onsemi's MAC-PHY S2500
---
 MAINTAINERS                |  1 +
 drivers/net/phy/Kconfig    |  2 +-
 drivers/net/phy/ncn26000.c | 45 ++++++++++++++++++++++++++++++++++++++++++---
 3 files changed, 44 insertions(+), 4 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 97f0311c1b12..b1cadba36b5c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20993,6 +20993,7 @@ F:	arch/mips/boot/dts/ralink/omega2p.dts
 
 ONSEMI ETHERNET PHY DRIVERS
 M:	Piergiorgio Beruto <piergiorgio.beruto@gmail.com>
+M:	Selvamani Rajagopal <selvamani.rajagopal@onsemi.com>
 L:	netdev@vger.kernel.org
 S:	Supported
 W:	http://www.onsemi.com
diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
index 30e9d22c8d1a..cff58dbe391d 100644
--- a/drivers/net/phy/Kconfig
+++ b/drivers/net/phy/Kconfig
@@ -396,7 +396,7 @@ config NCN26000_PHY
 	help
 	  Adds support for the onsemi 10BASE-T1S Ethernet PHY.
 	  Currently supports the NCN26000 10BASE-T1S Industrial PHY
-	  with MII interface.
+	  with MII interface and the S2500 10BASE-T1S PHY.
 
 source "drivers/net/phy/qcom/Kconfig"
 
diff --git a/drivers/net/phy/ncn26000.c b/drivers/net/phy/ncn26000.c
index 888d74b83125..ec2ebddef5b9 100644
--- a/drivers/net/phy/ncn26000.c
+++ b/drivers/net/phy/ncn26000.c
@@ -2,7 +2,7 @@
 /*
  *  Driver for the onsemi 10BASE-T1S NCN26000 PHYs family.
  *
- * Copyright 2022 onsemi
+ * Copyright 2022-2026 onsemi
  */
 #include <linux/kernel.h>
 #include <linux/bitfield.h>
@@ -14,6 +14,7 @@
 
 #include "mdio-open-alliance.h"
 
+#define PHY_ID_S2500			0x180FF411
 #define PHY_ID_NCN26000			0x180FF5A1
 
 #define NCN26000_REG_IRQ_CTL            16
@@ -40,13 +41,18 @@
 
 static int ncn26000_config_init(struct phy_device *phydev)
 {
+	int ret = 0;
+
 	/* HW bug workaround: the default value of the PLCA TO_TIMER should be
 	 * 32, where the current version of NCN26000 reports 24. This will be
 	 * fixed in future PHY versions. For the time being, we force the
 	 * correct default here.
 	 */
-	return phy_write_mmd(phydev, MDIO_MMD_VEND2, MDIO_OATC14_PLCA_TOTMR,
-			     TO_TMR_DEFAULT);
+	if (phy_id_compare_model(phydev->drv->phy_id, PHY_ID_NCN26000))
+		ret = phy_write_mmd(phydev, MDIO_MMD_VEND2,
+				    MDIO_OATC14_PLCA_TOTMR,
+				    TO_TMR_DEFAULT);
+	return ret;
 }
 
 static int ncn26000_config_aneg(struct phy_device *phydev)
@@ -62,6 +68,17 @@ static int ncn26000_config_aneg(struct phy_device *phydev)
 	return phy_write(phydev, MII_BMCR, NCN26000_BCMR_LINK_CTRL_BIT);
 }
 
+/* Kept separate to leave ncn26000_config_aneg() unchanged. BMCR is
+ * modified instead of overwritten, to keep loopback enabled.
+ */
+static int s2500_config_aneg(struct phy_device *phydev)
+{
+	phydev->mdix_ctrl = ETH_TP_MDI_AUTO;
+	phydev->mdix = ETH_TP_MDI;
+
+	return phy_set_bits(phydev, MII_BMCR, NCN26000_BCMR_LINK_CTRL_BIT);
+}
+
 static int ncn26000_read_status(struct phy_device *phydev)
 {
 	/* The NCN26000 reports NCN26000_LINK_STATUS_BIT if the link status of
@@ -162,6 +179,26 @@ static int ncn26000_config_intr(struct phy_device *phydev)
 }
 
 static struct phy_driver ncn26000_driver[] = {
+	{
+		PHY_ID_MATCH_MODEL(PHY_ID_S2500),
+		.name                  = "S2500",
+		.features              = PHY_BASIC_T1S_P2MP_FEATURES,
+		.config_init           = ncn26000_config_init,
+		.config_aneg           = s2500_config_aneg,
+		.read_status           = ncn26000_read_status,
+		.set_loopback          = genphy_loopback_no_speed,
+		.set_plca_cfg          = ncn26000_c45_plca_set_cfg,
+		.get_plca_cfg          = genphy_c45_plca_get_cfg,
+		.get_plca_status       = genphy_c45_plca_get_status,
+		.soft_reset            = genphy_soft_reset,
+		.get_sqi               = genphy_c45_oatc14_get_sqi,
+		.get_sqi_max           = genphy_c45_oatc14_get_sqi_max,
+		.read_mmd              = genphy_read_mmd_c45,
+		.write_mmd             = genphy_write_mmd_c45,
+		.cable_test_get_status =
+			genphy_c45_oatc14_cable_test_get_status,
+		.cable_test_start      = genphy_c45_oatc14_cable_test_start,
+	},
 	{
 		PHY_ID_MATCH_MODEL(PHY_ID_NCN26000),
 		.name			= "NCN26000",
@@ -182,11 +219,13 @@ module_phy_driver(ncn26000_driver);
 
 static const struct mdio_device_id __maybe_unused ncn26000_tbl[] = {
 	{ PHY_ID_MATCH_MODEL(PHY_ID_NCN26000) },
+	{ PHY_ID_MATCH_MODEL(PHY_ID_S2500) },
 	{ }
 };
 
 MODULE_DEVICE_TABLE(mdio, ncn26000_tbl);
 
+MODULE_AUTHOR("Selvamani Rajagopal <selvamani.rajagopal@onsemi.com>");
 MODULE_AUTHOR("Piergiorgio Beruto");
 MODULE_DESCRIPTION("onsemi 10BASE-T1S PHY driver");
 MODULE_LICENSE("Dual BSD/GPL");

-- 
2.43.0


