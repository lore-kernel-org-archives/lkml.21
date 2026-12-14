Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797291525;
	b=FjnfKtv58d1xrBctsnq7AsiYSb+T1IuMcpxzsn2j9+by7MK9Tif6EbWWv1uFZ2LPYyK2
	 rZcvCFc62pxChdwp7b5IZxVpeIC6Dq3HD4kSv7V4DWwgzJ1qgMU4LTWN4g1NcYpN2IzvR
	 WKrG/YI7U06og6FHiPaQQ2ts7CYC0XITtd7sP8rtR8uHqL/qg0F906sdJlEaVWYG22Q/E
	 zYXAZbTq5/pwgjGk4uwlYGDS+zQkSb6dQKeI+FGMbQOftGQRFZFObyeBYAQFuc4xUpHer
	 RLI59lTVwVTPFfS0otsZ952y/dwcRTqFw3Qyl141cKuAQZxJzZ4ZxEhVaJdI3KdgG8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291525;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=94oR9wOgKfA64xF/9hvij1gthAU750aPhQVu6ElePJM=;
	b=kJhXzK/SEXpUX/8Gxvhnc1miRiC3TLDkfXplMZPUWgxjEFYYPYPEEwJbxFgIjMuNNR25
	 oGHIGfh/7VTq18/0FCrkhFQUxnE3e8mBgmiR9T0iyWy+PFeubJkxQHb/4VoG+st9AzdEs
	 EfcnFgluTz3WgnGWfud3oKAWyyEBqFWj+HxYxr/FFAP/RrpQtvVJR2bZAJpSZ4wwwj5a5
	 NSE4iV1RABSOofxZQnxYyu9c5HsrBmt5kMoS9W8WNyrBeF01YsbgLTgW0d1uIaf4B63IY
	 IMFCp3oqT8MQTqGWYgDgTXHFvO1KRiUrR/+GLPO3F+jzfC/bH+AojFE6kwi5dVTDqrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZLsps34;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B34F606A6B0;
	Mon, 14 Dec 2026 23:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZLsps34
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797291525;
	b=K0R98iL6KvCk8HXnUZB05QKEopPhWYaS+BynUpsnCMp7Np3jOlvXJtBB7TFjBzIseS/+
	 PgWnvxsAcoV7J+surng6kV/IIFthiEJtktKsCOxMJP78S2MqD+4nETQrcKFweJMjFDSkm
	 zhb4cq7njRMuPn62SS7MLEln1lAqmgbjXrWhdncm475C1Hvpmv3tjy/cAB3FVlj0iUMPG
	 chQ3y3MGYaGZh43dZNnhVUvptGSWtNGfEUjUeLtGxZAGEobyQ/NZznmQe+v9/0K+XIfRE
	 kn1Q3wC/4bLjJj+bQZRA3uIZRzlhmN4MVafq+QTdeccorU1NjolRJE+u2Cy0sVxXqVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797291525;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=94oR9wOgKfA64xF/9hvij1gthAU750aPhQVu6ElePJM=;
	b=yuuApL2gSn734gQykrGrgp5Q2hjvg3FCaiBu0k6kLjrr6+BmAw2NduC84bp0WteSEkk1
	 iC0T4F3FqrGPBngBbVSsbvvNt23h9l4gKxg4MAY9X/oO6rD3MWZPlicS37iXXnIANL35J
	 MvjDgrW1MDKISzdxHDFIeyTFHthzOv7lDywKAvPV3JXnkaC3Zof3tJ0TgLiMx1t5trauM
	 oNeQxrdLHgxBJ6AWkpJSDneumM/bEYSmdkVwaiG3qC/LjabNV+ZuHTuRC3HjzwfAjL+KF
	 b2T+UOwNfko6tKPznRoJJc5dNL6P3qsqqtRm5lut+Ta0rP4MufXJaWmcqp3KDeRERDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2D3141F01568;
	Mon, 14 Dec 2026 23:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291525;
	bh=94oR9wOgKfA64xF/9hvij1gthAU750aPhQVu6ElePJM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EZLsps34bO31iLb7CqwPdGjJ2oi3Y6bduEeYtM4G6R9uiWt0mA7hpiQqIRHw8esyI
	 uB7rUlubL16VmonSOKbAXdr8HnrXm15k7T3YpF1Xxobf4usoZovvpQBFKIkIeUjfmS
	 h6+QF9ScCWbhmZYn7EufJh0v6rvHaqyAFGoJkiJlpfhPI+kUSt1G/SHaBDQZXEL+CI
	 A71TXrMo8dLG8koPhbw9A8SwMB4tl7XyB52g985lHidbsnRt32LPd/VnNDaHTN38do
	 yBSdajU4XrvlOhyJOt2gBz3Yj56dUrcrHQX5GZN2m8Co/t1YREboPeunT5grt5AbcE
	 0zzgOTCEqJYgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50D3953DF4;
	Mon, 14 Dec 2026 23:38:39 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Mon, 14 Dec 2026 15:38:08 -0800
Subject: [PATCH net-next v14 09/15] net: ethernet: oa_tc6: Support for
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
Message-Id: <20261214-s2500-mac-phy-support-v14-9-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
In-Reply-To: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291488; l=6255;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=rjPKg7HV1BpO6muRy841iF+QoGeLIUb31jEjCpCnHtI=;
 b=8c0RLgNPTAl1nEsw0KlyuLRwSnnOcNrMMeMFJd7lKwVUQ2TPvbQbNjcLK5WOXlSd1Fo/IJ+Q9
 eDVqI0eYvk1CSfo78VPW4fZu4AQqCX9R6SCpjltn21mz//mQLgY2IS+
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
changes in v14
  - No change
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
index f50199897c06..8b936a0ed382 100644
--- a/Documentation/networking/oa-tc6-framework.rst
+++ b/Documentation/networking/oa-tc6-framework.rst
@@ -468,7 +468,17 @@ The include/linux/oa_tc6.h defines the following functions:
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
index 6a02e264ec83..7ff6233a4bdc 100644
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


