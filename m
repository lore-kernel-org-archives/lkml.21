Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233103;
	b=BjcvQX/ZmuiQebBAVTbltIbt5MosuxChGD0pPMtOXAUHXJMzWFTUGf8I1FuRqAh1r26D
	 v7aQLFf7IbWtodSsm8YRtNhgB7UUiG++ifnNxcKS4aXIHEbYN7SgHMvnitrdn4Sl25I2w
	 87kVE8vy/59pRSVYJXfPEkxam7zX64O9U8j8OTObgzEAlMBt7ReWaXNeCeoxZ2ilqiuIN
	 h58m1gsSvsNX77R7M2GZ4XgHxdbJnCmQYV4AwsmC6QSwjDNrVE3DKdGO27tIZ32bmw+Y2
	 ZhZgV3Ot7vu990seXk9tgD7RImB0WYab4ZKPpq/QCoqXICCCLpckw+adIfUnZ4SAJ3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233103;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zF3sJCV/CiTD5rWEOGEPFvzP688J3leBuJ80e7lHclw=;
	b=lhvnwUlvIrRI24a61DnKX2gYb5OKn84FLu2leb7lwZRxrDhM/2WSmYBltDfwqTqHvsOO
	 hf2BNK0qhgE/VazM7qfu5ahwjnK9kkpyzXS7PYDFJWpJAyInIDCbR8uZh9Ue/YbAC4FqW
	 hulgDAHuIgQIJQ67H0jjYQGfpJSFkCVUuTIL9iGYNoheggNcH9urDbSzeDWFL1E4Y25e4
	 BLqONojfKmcC2dSKQvlR6nhruUvawRusfv78ESFtbT2vAUDch1ykRghr3xGdUcOPWqhhL
	 AYG+C0o8kUFP9kRIHZLKK1RuwDS3OmCoNOrZZhC5TrBlgWrtil7pfIWV40YX2KlhnuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1FeiEFU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A89606A32E;
	Wed,  2 Dec 2026 17:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1FeiEFU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796233103;
	b=dsE/PR1EwZcprBW54TLSiKgWtOl9bThV90bBgasRLBGz+iTwApqfdsDZsOEzSgOklypB
	 2hWZePnBlQnXlX7b3iMOtK2XdHtS7uy6toXOZM6jC7LgjCO/wqj3mn/2kBcYl7JPrfEg0
	 0cFfqvZPgrociOjJ2oMUq47QrNZ5Ayjuzg/QukrrCc9iKjqyayC54k4D9mbs6anZoNGk+
	 qlFLsBinzyV3Qk9ZH1ZJXkDZaryo2J5PvzLAxSQQGOLzhVZR+oq3qy9zPzIxEVoJXTsyL
	 L7tsdR6qr0W+cObTGprj/n/U9XdPvgnoVV/Zv98cPcp18vxdsk0vRwUD+YMizNDDXgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796233103;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zF3sJCV/CiTD5rWEOGEPFvzP688J3leBuJ80e7lHclw=;
	b=CsmOqggtZ65/Vx1bGWy+ODx7dROJIrVpw9xTvPoKLpvxjee9Ln0sICmNijxgSXdg83qq
	 /s7l19Cp5m4j8z0OIyiVkur9c92gG1bA9CQWm2s2mKauzSJLAu4UiaF4RKXE7dHBK8tF1
	 STXsfPJuJSM0Zn0P5XNmU3wZIRCk6Qw14Vb4MLSpFAMcR1y98ejSpmFPQtX5/XyBZIXe4
	 sR3KQU4N2Tzk9YFbB1jihLXtYdanbspXaaDBtb2+NHBNNcx0NkdqEB8SHh64GbYlYDVHu
	 7KgejM+Hj1PMu/mHvhl8tLwEJ1M9cEFSaIUV+ViWa1G0O7bHCzTKdbL00r/0ZeCwA5A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C2EF1F000C1;
	Wed,  2 Dec 2026 17:38:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233103;
	bh=zF3sJCV/CiTD5rWEOGEPFvzP688J3leBuJ80e7lHclw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E1FeiEFU109Q0gyFBbSAqLFUcROj+QrAa+QwahIX7PDfXwZ1LAQInsntsSrncUoY9
	 AMVhfZ2i6mNPJn3/SxaRq2P/7uzRbnBjkRt+0DW3c0omkua/bzdVNyagtWqVd4ilTi
	 TEYm01T3nXxrhXHU5H2kayxRkz0eKha1HWL6ntqWzl2TMV3c/N4q1PXzoztYvAhwqZ
	 fwkRJsSlKGlDQl9cn/AquDYFd9lGH141Gvh6FvFTt1e2J6nJjUrvf05dwMypyDN+5r
	 wz6ogxKjP/bDeI+/aBgheMG0vPiVybtP38rq8lJto41UlHx0uBnvrD7zEaz0VOaHkX
	 uZeTIJbD041FA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C2A724F5A8;
	Wed,  2 Dec 2026 17:37:52 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Wed, 02 Dec 2026 09:37:52 -0800
Subject: [PATCH net-next v13 09/15] net: ethernet: oa_tc6: Support for
 vendor specific MMS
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
Message-Id: <20261202-s2500-mac-phy-support-v13-9-a2908fad2693@onsemi.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796233066; l=6226;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=bq7XHh6UJifmfqaOxXiW+Zzk5c6SVKrqCV0HjPodI+s=;
 b=Ftj0/0avKkVo2V51Pb/HQC9Sa315pWRPJ2J7l5UqNIoadbBVJAukpojBJtNkdMLJRybXAACF0
 d1khdc7/78wBWc5wo8SGkWm9a24z+ZHyL7A8yre7de1pC7jRHK7NTAV
X-Developer-Key: i=Selvamani.Rajagopal@onsemi.com; a=ed25519;
 pk=5QRdM0HS/LGWWcUZZ9hVfZ+qbPQGZCumcTXOiN7Fyug=
X-Endpoint-Received: by B4 Relay for
 Selvamani.Rajagopal@onsemi.com/20260531 with auth_id=803
X-Original-From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
Reply-To: Selvamani.Rajagopal@onsemi.com
Content-Transfer-Encoding: 7bit

From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

Add vend1_mms to struct oa_tc6_quirks to let a vendor driver
map MDIO_MMD_VEND1 to one of the vendor specific MMS values,
10 to 15, in table 6 of the OPEN Alliance 10BASE-T1x MAC-PHY
Serial Interface specification.

The mapping must be known when oa_tc6_init() scans for the PHY,
which can access MMD VEND1.

A zero vend1_mms keeps the current behavior. A value outside 10 to 15
makes oa_tc6_init() fail with -EINVAL.

Signed-off-by: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

---

changes in v13
  - No change
changes in v12
  - Dropped Reviewed-by from Andrew Lunn as the code has changed.
  - MMD VEND1 mapping is now part of the quirks, not an API.
changes in v11
  - Accidentally patch got removed
changes in v10
  - No change
changes in v9
  - No change
changes in v8
  - No change
changes in v7
  - No change
changes in v6
  - No change
changes in v5
  - no change
changes in v4
  - no change
changes in v3
  - no change
changes in v2
  - Moved the handling of vendor specific MMS mapping to separate patch
  - new patch
---
 Documentation/networking/oa-tc6-framework.rst | 12 +++++++++++-
 drivers/net/ethernet/oa_tc6/oa_tc6_main.c     | 22 ++++++++++++++++------
 drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h  |  6 +++++-
 include/linux/oa_tc6.h                        |  1 +
 4 files changed, 33 insertions(+), 8 deletions(-)

diff --git a/Documentation/networking/oa-tc6-framework.rst b/Documentation/networking/oa-tc6-framework.rst
index 390529419133..558dc25038d3 100644
--- a/Documentation/networking/oa-tc6-framework.rst
+++ b/Documentation/networking/oa-tc6-framework.rst
@@ -469,7 +469,17 @@ The include/linux/oa_tc6.h defines the following functions:
                                            struct net_device *netdev, \
                                            struct oa_tc6_quirks *quirks)
 
-Initialize OA TC6 lib.
+Initialize the OA TC6 lib. Pass ``NULL`` for quirks if no device-specific
+settings are needed.
+
+The quirk_flags field supports:
+
+- OA_TC6_BROKEN_PHY: Leave MDIO bus registration and PHY connection to the
+  vendor driver instead of the framework.
+
+A zero value for vend1_mms means no Clause 45 ``MDIO_MMD_VEND1``
+mapping is requested; it does not select MMS 0. For any nonzero value
+outside the range 10 through 15, ``oa_tc6_init()`` fails with ``-EINVAL``.
 
 .. c:function:: void oa_tc6_exit(struct oa_tc6 *tc6)
 
diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
index 1740b9d00a3c..e9e7b4ad3b2c 100644
--- a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
+++ b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
@@ -605,7 +605,7 @@ static int oa_tc6_mdiobus_write(struct mii_bus *bus, int addr, int regnum,
 				     val);
 }
 
-static int oa_tc6_get_phy_c45_mms(int devnum)
+static int oa_tc6_get_phy_c45_mms(struct oa_tc6 *tc6, int devnum)
 {
 	switch (devnum) {
 	case MDIO_MMD_PCS:
@@ -618,6 +618,8 @@ static int oa_tc6_get_phy_c45_mms(int devnum)
 		return OA_TC6_PHY_C45_AUTO_NEG_MMS5;
 	case MDIO_MMD_POWER_UNIT:
 		return OA_TC6_PHY_C45_POWER_UNIT_MMS6;
+	case MDIO_MMD_VEND1:
+		return tc6->quirks.vend1_mms;
 	default:
 		return -EOPNOTSUPP;
 	}
@@ -631,7 +633,7 @@ int oa_tc6_mdiobus_read_c45(struct mii_bus *bus, int addr, int devnum,
 	int mms;
 	int ret;
 
-	mms = oa_tc6_get_phy_c45_mms(devnum);
+	mms = oa_tc6_get_phy_c45_mms(tc6, devnum);
 	if (mms < 0)
 		return mms;
 
@@ -649,7 +651,7 @@ int oa_tc6_mdiobus_write_c45(struct mii_bus *bus, int addr, int devnum,
 	struct oa_tc6 *tc6 = bus->priv;
 	int mms;
 
-	mms = oa_tc6_get_phy_c45_mms(devnum);
+	mms = oa_tc6_get_phy_c45_mms(tc6, devnum);
 	if (mms < 0)
 		return mms;
 
@@ -708,7 +710,7 @@ static int oa_tc6_phy_init(struct oa_tc6 *tc6)
 {
 	int ret;
 
-	if (tc6->quirk_flags & OA_TC6_BROKEN_PHY)
+	if (tc6->quirks.quirk_flags & OA_TC6_BROKEN_PHY)
 		return 0;
 
 	ret = oa_tc6_check_phy_reg_direct_access_capability(tc6);
@@ -747,7 +749,7 @@ static int oa_tc6_phy_init(struct oa_tc6 *tc6)
 
 static void oa_tc6_phy_exit(struct oa_tc6 *tc6)
 {
-	if (tc6->quirk_flags & OA_TC6_BROKEN_PHY)
+	if (tc6->quirks.quirk_flags & OA_TC6_BROKEN_PHY)
 		return;
 
 	phy_disconnect(tc6->phydev);
@@ -1711,7 +1713,15 @@ struct oa_tc6 *oa_tc6_init(struct spi_device *spi, struct net_device *netdev,
 	init_completion(&tc6->ts_cfg_done);
 
 	if (quirks)
-		tc6->quirk_flags = quirks->quirk_flags;
+		tc6->quirks = *quirks;
+
+	if (!tc6->quirks.vend1_mms)
+		tc6->quirks.vend1_mms = -EOPNOTSUPP;
+	else if (tc6->quirks.vend1_mms < OA_TC6_VENDOR_MMS_MIN ||
+		 tc6->quirks.vend1_mms > OA_TC6_VENDOR_MMS_MAX)
+		return ERR_PTR(dev_err_probe(&spi->dev, -EINVAL,
+					     "Invalid VEND1 MMS: %d\n",
+					     tc6->quirks.vend1_mms));
 
 	/* Set the SPI controller to pump at realtime priority */
 	tc6->spi->rt = true;
diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h b/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h
index ec9a9bb03c0d..cbc4fd661113 100644
--- a/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h
+++ b/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h
@@ -32,6 +32,10 @@
 #define OA_TC6_CTRL_HEADER_LENGTH		GENMASK(7, 1)
 #define OA_TC6_CTRL_HEADER_PARITY		BIT(0)
 
+/* Vendor-specific MMS range from Table 6 of OA TC6 specification. */
+#define OA_TC6_VENDOR_MMS_MIN			10
+#define OA_TC6_VENDOR_MMS_MAX			15
+
 /* Data header */
 #define OA_TC6_DATA_HEADER_DATA_NOT_CTRL	BIT(31)
 #define OA_TC6_DATA_HEADER_DATA_VALID		BIT(21)
@@ -131,7 +135,7 @@ struct oa_tc6 {
 	bool int_flag;
 	bool disable_traffic;
 	bool prot_ctrl;
-	enum oa_tc6_quirk_flag quirk_flags;
+	struct oa_tc6_quirks quirks;
 	struct gpio_desc *reset_gpio;
 	struct list_head ttsc_skb_list;
 	struct ptp_clock *ptp_clock;
diff --git a/include/linux/oa_tc6.h b/include/linux/oa_tc6.h
index 32c25b5e2aa3..f34ed8218a7c 100644
--- a/include/linux/oa_tc6.h
+++ b/include/linux/oa_tc6.h
@@ -86,6 +86,7 @@ enum oa_tc6_quirk_flag {
 
 struct oa_tc6_quirks {
 	enum oa_tc6_quirk_flag quirk_flags;
+	int vend1_mms;
 };
 
 struct oa_tc6 *oa_tc6_init(struct spi_device *spi, struct net_device *netdev,

-- 
2.43.0


