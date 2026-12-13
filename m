Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184152;
	b=bBNDu6hXP9Fc0v8Ob8WMiM3pIqvaCu/STic3FIsl6Aa2BKe3WND5RI6DmUZbs+6EHypI
	 7rlFLccNUIT2gBrkn9q1EvaH3FhrlHY8K/124H53EN4xN3Hm1jZUMw7MtP82e8UNQLsQa
	 OlNSYGYBDLcH9BZ1h8M90XHlM9C6nr5YHWKIhYaC9z7LsvixFyyv6nNYuMQT0Em24bF5Q
	 8oQZhGu7gplYhQqyclThkYGLyT53XQjO3RxjItfxsow+urYmFQ1wfbgZTfz4KYJpXC/RF
	 QBucyVAgeL3lxOhk4GwKjKPDt0qdV9JkniWD13Qw25wDD9U9TXpQKoH79uaGKa2GbpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184152;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HNzchbHSNQzjllkthQVsTozrKB3JUIe6S/mGvFhItKU=;
	b=oUbuAB5yKOZpTkDNH98KtZLbkNA76MjbnKf1rMjpsv58ugo/zpfK5QN5WtrwI9uFb8Nf
	 uTqV8gq2OudCBstkcEeQCOTR8p/gW2nmO3B3R4tN2kFQkIhtvB1lIj9EitWOxGz4Etzz0
	 SYQKyVHFGvQAB9qpl5nw8J9Xcdsmm/ES3yLHbMGQGu0RVAlEKczD0YFXBto8skh6zuv0O
	 TGHIqGSmIgZa0UEDroBodTgCZnZaKWBn9EemXz4BtEYQPVFBAxug8IYYD/0x4adE7fpjL
	 YrxU9yFStDbP5agT/zYTSlZEw/9U/ZqehPFXAD7Hz4xyIXVbC+nEialESGi/UeUtO9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=j1fM8Las;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A6F606A33A;
	Sun, 13 Dec 2026 17:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A6F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=j1fM8Las
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 6CA8C82FDE;
	Sun, 13 Dec 2026 18:49:10 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uOhhZlJx3Wvw; Sun, 13 Dec 2026 18:49:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1797184149; bh=l11MEzKqoRP1zwnZO00wK3A+XlbSg2lKrdy5b4DQHuo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j1fM8LasPhL1q8segDOe/jyf9ziR9v8iOmAlS4hDbRU9XFiwCmWL96uWTGOJkaRTM
	 yJvqvZzOsR7hSvt7bx2xuZJlgkZ2tbX5x6fzsyxkElvewvvkKP5rcMQjkKRLieK8ge
	 3tbiplW6XRj593FogpGzI1m5k0OpN9CU53NOs9m7mWjFNdHUn2QKAmj1bRA3EXBREC
	 QT6WMeX9x/WBUQTXgWBDkxNngyZgea+5MkXhlQqheIc+wVJhRQc8bru3ZH5D0Idgep
	 w62gLyH/XdBIv3R1GlVEQa2lM1NzCE0HGLfSy8om5qMoxZwPSC6dYChZcvqp2jRXtV
	 xUP9JF0NCy9gQ==
From: Rustam Adilov <adilov@disroot.org>
To: Linus Walleij <linusw@kernel.org>,
	Luiz Angelo Daros de Luca <luizluca@gmail.com>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Rustam Adilov <adilov@disroot.org>
Subject: [RFC PATCH v2 net-next 6/6] net: phy: realtek: add support for RTL9607C internal PHYs
Date: Sun, 13 Dec 2026 22:47:17 +0500
Message-ID: <20261213174812.54542-7-adilov@disroot.org>
In-Reply-To: <20261213174812.54542-1-adilov@disroot.org>
References: <20261213174812.54542-1-adilov@disroot.org>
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

The phy id is 0x001ccac0 for RTL9607C-VA and 0x001cc981 for RTL9607C-VB.

It has the same interrupt handling as on RTL8366RB and a very similar
cable test procedure as RTL8224 PHY. As such, introduce a new private
struct that holds the differences between them and use those in the
rtl8224_cable_test_get_status.

Just like with RTL8365MB-VC PHYs, RTL9607C's internal PHYs have no MMD
registers and stuff like EEE live in the switch's OCP address instead
and the C22 indirect-MMD is not implemented by this hardware.

But unlike in rtl8365mb phy driver, point the read_mmd/.write_mmd to
rtlgen_read_mmd and rtlgen_write_mmd as it handles the OCP address
conversion using the MDIO_MMD_VEND2 which the mdio bus will happily
take.

Signed-off-by: Rustam Adilov <adilov@disroot.org>
---
Q: It was also observed that the cable length result on RTL9607C PHY's
are bigger than the size of an actual cable which may be because it
includes the PCB traces to the port. Do they need be accounted for or
is it fine to leave them be?

 drivers/net/phy/realtek/realtek_main.c | 138 ++++++++++++++++++++-----
 1 file changed, 110 insertions(+), 28 deletions(-)

diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
index 124da01b5ec7..5ccba19e08af 100644
--- a/drivers/net/phy/realtek/realtek_main.c
+++ b/drivers/net/phy/realtek/realtek_main.c
@@ -198,7 +198,7 @@
 #define RTL8224_MII_SRAM_ADDR			0x1b
 #define RTL8224_MII_SRAM_DATA			0x1c
 
-#define RTL8224_SRAM_RTCT_FAULT(pair)		(0x8026 + (pair) * 4)
+#define RTL8224_SRAM_RTCT_FAULT			0x8026
 #define RTL8224_SRAM_RTCT_FAULT_BUSY		BIT(0)
 #define RTL8224_SRAM_RTCT_FAULT_OPEN		BIT(3)
 #define RTL8224_SRAM_RTCT_FAULT_SAME_SHORT	BIT(4)
@@ -206,7 +206,7 @@
 #define RTL8224_SRAM_RTCT_FAULT_DONE		BIT(6)
 #define RTL8224_SRAM_RTCT_FAULT_CROSS_SHORT	BIT(7)
 
-#define RTL8224_SRAM_RTCT_LEN(pair)		(0x8028 + (pair) * 4)
+#define RTL8224_SRAM_RTCT_LEN			0x8028
 
 #define RTL8224_VND1_MDI_PAIR_SWAP		0xa90
 #define RTL8224_VND1_MDI_POLARITY_SWAP		0xa94
@@ -232,6 +232,10 @@
 #define RTL9000A_GINMR				0x14
 #define RTL9000A_GINMR_LINK_STATUS		BIT(4)
 
+#define RTL9607C_SRAM_RTCT_FAULT		0x802b
+#define RTL9607C_SRAM_RTCT_FAULT_MISMATCH	(BIT(1) | BIT(2))
+#define RTL9607C_SRAM_RTCT_LEN			0x802d
+
 #define RTL_PHYSR				MII_RESV2
 #define RTL_PHYSR_DUPLEX			BIT(3)
 #define RTL_PHYSR_SPEEDL			GENMASK(5, 4)
@@ -362,6 +366,13 @@ struct rtl8261x_priv {
 	bool fw_loaded;
 };
 
+struct rtl_cable_priv {
+	u16 rtct_fault_addr;
+	u16 rtct_len_addr;
+	int (*extra_result_trans)(u32 result);
+	int (*len_calc)(int len);
+};
+
 static int rtl821x_read_page(struct phy_device *phydev)
 {
 	return __phy_read(phydev, RTL821x_PAGE_SELECT);
@@ -2580,35 +2591,20 @@ static int rtl8224_sram_read(struct phy_device *phydev, u32 reg)
 
 static int rtl8224_pair_len_get(struct phy_device *phydev, u32 pair)
 {
-	int cable_len;
-	u32 reg_len;
+	struct rtl_cable_priv *priv = phydev->priv;
 	int ret;
-	u32 cm;
-
-	reg_len = RTL8224_SRAM_RTCT_LEN(pair);
-
-	ret = rtl8224_sram_read(phydev, reg_len);
-	if (ret < 0)
-		return ret;
-
-	cable_len = ret & 0xff00;
 
-	ret = rtl8224_sram_read(phydev, reg_len + 1);
+	ret = rtl8224_sram_read(phydev, priv->rtct_len_addr + pair * 4);
 	if (ret < 0)
 		return ret;
 
-	cable_len |= (ret & 0xff00) >> 8;
-
-	cable_len -= 620;
-	cable_len = max(cable_len, 0);
-
-	cm = cable_len * 100 / 78;
-
-	return cm;
+	return priv->len_calc(ret);
 }
 
-static int rtl8224_cable_test_result_trans(u32 result)
+static int rtl8224_cable_test_result_trans(struct rtl_cable_priv *priv, u32 result)
 {
+	int ret;
+
 	if (!(result & RTL8224_SRAM_RTCT_FAULT_DONE))
 		return -EBUSY;
 
@@ -2624,18 +2620,16 @@ static int rtl8224_cable_test_result_trans(u32 result)
 	if (result & RTL8224_SRAM_RTCT_FAULT_BUSY)
 		return ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC;
 
-	if (result & RTL8224_SRAM_RTCT_FAULT_CROSS_SHORT)
-		return ETHTOOL_A_CABLE_RESULT_CODE_CROSS_SHORT;
-
-	return ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC;
+	return priv->extra_result_trans(result);
 }
 
 static int rtl8224_cable_test_report_pair(struct phy_device *phydev, unsigned int pair)
 {
+	struct rtl_cable_priv *priv = phydev->priv;
 	int fault_rslt;
 	int ret;
 
-	ret = rtl8224_sram_read(phydev, RTL8224_SRAM_RTCT_FAULT(pair));
+	ret = rtl8224_sram_read(phydev, priv->rtct_fault_addr + pair * 4);
 	if (ret < 0)
 		return ret;
 
@@ -2651,6 +2645,7 @@ static int rtl8224_cable_test_report_pair(struct phy_device *phydev, unsigned in
 	case ETHTOOL_A_CABLE_RESULT_CODE_OPEN:
 	case ETHTOOL_A_CABLE_RESULT_CODE_SAME_SHORT:
 	case ETHTOOL_A_CABLE_RESULT_CODE_CROSS_SHORT:
+	case ETHTOOL_A_CABLE_RESULT_CODE_IMPEDANCE_MISMATCH:
 		ret = rtl8224_pair_len_get(phydev, pair);
 		if (ret < 0)
 			return ret;
@@ -2815,12 +2810,41 @@ static int rtl8224_config_init(struct phy_device *phydev)
 	return rtl8224_mdi_config_polarity(phydev, port_offset);
 }
 
+static int rtl8224_len_calculate(int len);
+{
+	len -= 620;
+	len = max(cable_len, 0);
+
+	len *= 100 / 78;
+
+	return len;
+}
+
+static int rtl8224_extra_result_trans(u32 result)
+{
+	if (result & RTL8224_SRAM_RTCT_FAULT_CROSS_SHORT)
+		return ETHTOOL_A_CABLE_RESULT_CODE_CROSS_SHORT;
+
+	return ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC;
+}
+
 static int rtl8224_probe(struct phy_device *phydev)
 {
 	struct device *dev = &phydev->mdio.dev;
+	struct rtl_cable_priv *priv;
 	u32 base_addr;
 	int ret;
 
+	priv = devm_kzalloc_obj(dev, *priv);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->rtct_fault_addr = RTL8224_SRAM_RTCT_FAULT;
+	priv->rtct_len_addr = RTL8224_SRAM_RTCT_LEN;
+	priv->extra_result_trans = rtl8224_extra_result_trans;
+	priv->len_calc = rtl8224_len_calculate;
+	phydev->priv = priv;
+
 	ret = rtl8224_get_base_addr(phydev, &base_addr);
 	if (ret)
 		return ret;
@@ -3193,6 +3217,37 @@ static int rtl8365mb_read_status(struct phy_device *phydev)
 	return genphy_read_status(phydev);
 }
 
+static int rtl9607c_len_calculate(int len)
+{
+	return len * 5 / 4;
+}
+
+static int rtl9607c_extra_result_trans(u32 result)
+{
+	if (result & RTL9607C_SRAM_RTCT_FAULT_MISMATCH)
+		return ETHTOOL_A_CABLE_RESULT_CODE_IMPEDANCE_MISMATCH;
+
+	return ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC;
+}
+
+static int rtl9607c_probe(struct phy_device *phydev)
+{
+	struct device *dev = &phydev->mdio.dev;
+	struct rtl_cable_priv *priv;
+
+	priv = devm_kzalloc_obj(dev, *priv);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->rtct_fault_addr = RTL9607C_SRAM_RTCT_FAULT;
+	priv->rtct_len_addr = RTL9607C_SRAM_RTCT_LEN;
+	priv->extra_result_trans = rtl9607c_extra_result_trans;
+	priv->len_calc = rtl9607c_len_calculate;
+	phydev->priv = priv;
+
+	return 0;
+}
+
 static struct phy_driver realtek_drvs[] = {
 	{
 		PHY_ID_MATCH_EXACT(0x00008201),
@@ -3548,6 +3603,33 @@ static struct phy_driver realtek_drvs[] = {
 		.soft_reset		= genphy_c45_pma_soft_reset,
 		.suspend		= genphy_c45_pma_suspend,
 		.resume			= genphy_c45_pma_resume,
+	}, {
+		PHY_ID_MATCH_EXACT(0x001ccac0),
+		.name		= "RTL9607C-VA Gigabit Ethernet",
+		.flags = PHY_POLL_CABLE_TEST,
+		/* Interrupt handling analogous to RTL8366RB */
+		.config_intr	= genphy_no_config_intr,
+		.handle_interrupt = genphy_handle_interrupt_no_ack,
+		.suspend	= genphy_suspend,
+		.resume		= genphy_resume,
+		.read_mmd	= rtlgen_read_mmd,
+		.write_mmd	= rtlgen_write_mmd,
+		.cable_test_start = rtl8224_cable_test_start,
+		.cable_test_get_status = rtl8224_cable_test_get_status,
+	}, {
+		PHY_ID_MATCH_EXACT(0x001cc981),
+		.name		= "RTL9607C-VB Gigabit Ethernet",
+		.flags = PHY_POLL_CABLE_TEST,
+		.probe		= rtl9607c_probe,
+		/* Interrupt handling analogous to RTL8366RB */
+		.config_intr	= genphy_no_config_intr,
+		.handle_interrupt = genphy_handle_interrupt_no_ack,
+		.suspend	= genphy_suspend,
+		.resume		= genphy_resume,
+		.read_mmd	= rtlgen_read_mmd,
+		.write_mmd	= rtlgen_write_mmd,
+		.cable_test_start = rtl8224_cable_test_start,
+		.cable_test_get_status = rtl8224_cable_test_get_status,
 	},
 };
 
-- 
2.56.1

