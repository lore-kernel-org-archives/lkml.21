Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797111508;
	b=ruwreFL6UfePAyTflGpm5+E4X51hHHjFxLdedfXr+2s3dGmXauEIlq34aMovdRlcH4FW
	 5wau8qmHO/BwLUACQtT2/onSbPuinixLtyVoUOQYyb/thR+tzXy0JzZrpaXSphn7+Fr+3
	 7QOiAa8LIRtTHy9AGtiWwlWh9vmE7i+/IJAmmiTqA/IgeqoD68utmqG4BAPLKuJQIPa4h
	 hBNUAVuCVWBREy5dfCnVm+VLWrBmmmiY1fw9hWtZ9RCoRWmwAgvpuCXr6HP2C5MPQsPwR
	 8/wgniL+FsDQlwYDZ/0XHYm6inRL2KvGMbtyPy/JcSnUHWhNjVe8f1IvQxz2UNXT0Mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111508;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TUdcyGc7qwDS7Ih1utCP9y5+5NnOkXetJWFrbs+gMiU=;
	b=Dr0du4xBfhdRhx+YWRBswe7Hn5CF8naLlr8CYLAW5Wk4he/9boAQo7TXAzvHlLbgJMeX
	 vT97WYtERMLH0gzGaSXeoz2kOPqn5N9mTYMMQrlUE0xYUm/hXDnjnr/NeBMkrk6Dg+OPR
	 7e1wkzdYBjE5sqMia63To/VM7CCPTF3eANSd1p+/uSHdauSigg1HsmNXg5EPVLdQH39w9
	 4w+Rhf/Sg7wrF0IsrIosQt7KlvjAKvLmZpjT9uX4xrmPk23mpxJyWRmuq1LKaf0Wy+ylm
	 UhLgE5yyDvm68jxQEwCl1RXwInMSZVHP7ubqiljTassYd2mSlEE4iZIGjbehz4N3X1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEACULIR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB58606A6B8;
	Sat, 12 Dec 2026 21:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEACULIR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797111507;
	b=pbfvqcYcGVfwMEX5d+vUAhoTdobqEGcDBi3zczBmSU4FP2yCqwMNWwUEdPCHfuKhcDA3
	 ga6k4m1I5sCNHx1ZKiNF+M7GRFYbiBx8xLuK3pe+uDqPTdrqCNj6yAJVrLnI6KwS9JQOA
	 ajjqkP2B0qO7TD7fF0nsNOVPLGjOma+9EZ4W/ScgoIskHeHU1SNup4pqoNmFxMUk+YTFx
	 Y61w84oweGpOoxY5Fl7Oc4PUD4J5QdkRvsg5k20FXHnORLt5t0Gm+1k3cdGwx1wRwtARg
	 YpXKSvt2d4Opfk8M8kH7tkm8IRND3Br8i2DH/9YWMNlMeq4R2gqz71YESE9pZ6MrKHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797111507;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TUdcyGc7qwDS7Ih1utCP9y5+5NnOkXetJWFrbs+gMiU=;
	b=ZVL684vv41Ja8fMkIV6xQNT+DJ+QXkUGmdaEn+B0TMRI5Z0ZwR0cYhOw7r6+8SdSKiWe
	 fxwii3PYUr5nKKAFd4ZOpdwNruRDDM6E13xFTVcGx4bD6L/yYkzfIGdaq0k70A5E2fNn0
	 GQGz7yj1jEXKcfJeWJDx8AT+Rys4C8fE4KMz7Q1C17Wy7uXU8Afg2DJ0gOosKwlpE5lB5
	 QRDIdQUZZZdGZIy9w+MLeHqEuGblxU3UNyylFk4SkbPrd5e5hG5/Pdp/hAstNyXRBKy17
	 BTgBZwntqn8Oar/Yh+D1pBDwzTSEU+g8z/Cz2d1pX7G+821aUR8IKtyzYvWDiJJHGwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 684B71F01568;
	Sat, 12 Dec 2026 21:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111507;
	bh=TUdcyGc7qwDS7Ih1utCP9y5+5NnOkXetJWFrbs+gMiU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iEACULIRA3efeohU+r7fNUs1IGM3WvUGGZBkZLGafAoBx9qvlPcF/2oOoAs5ZssUm
	 zQweYUIaPVsIsITcB0R0x9tM1/FXxii46rWrQqKPzJOiaZe48fbVaBz4blmQK2uHTN
	 AvzejD7A9bKgoxdjdy7bb3LmkSRa67Oh+z8YcpDpnBnh/mEWH9gHbbgSSYPL4Ed0zI
	 n3oILzMjTdV4FQ82NoIXye8Ykc0M4lgATqPnbsdPSvhG734ek9IwNMSaLU5AB9EVyh
	 Cv3a+JIIGcnGPpVTlZGVHnLdhU3doD6iqkQ+ddUcNz6KlFH1VSO0rxbPdvPpAweYLg
	 /M+Qt/s3g2WkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E8AC2530D6;
	Sat, 12 Dec 2026 21:38:24 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 21:38:22 +0000
Subject: [PATCH RFC net-next v4 5/8] net: dsa: mt7530: describe register
 and frame format differences in chip data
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
Message-Id: <20261212-mt7620-dsa-rfc-draft-20261208-v4-5-a2e0513944e9@gmail.com>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
In-Reply-To: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
 SkyLake Huang <SkyLake.Huang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, 
 "Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, 
 Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797111502; l=15030;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=zDzaLj9wSUjTITXgsE/LyV3XoAhaQYCEx8Ju6k2ay80=;
 b=ZPKMC4B6YabYF9bEXqIY9ejOs27ThNOQSJ2eQ4ctmSqX7tJH//UGPnmzreMddJtxbTNlmeDeL
 m+ti0ttHFz8B6UA/sq3hua4YgWMA0ar4TB/o4U/s2Hnh74l7Gp2bdVL
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

The driver hard-codes a few properties that are the same for every
switch it supports today: the indirect PHY access and receive length
registers, the maximum MTU, the frame length accepted in the shortest
receive length mode, the tag protocol and its length, the VLAN egress
mode of the CPU port and the speeds with LPI support.

Move them into struct mt753x_info so that a family member which
differs in these points can be described without model checks in the
shared code. All existing entries get the values that were hard-coded,
and EN7528 gets no LPI capabilities, which replaces the explicit model
check in mt753x_phylink_get_caps().

No functional change intended.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/dsa/mt7530.c | 120 ++++++++++++++++++++++++++++++++++-------------
 drivers/net/dsa/mt7530.h |  18 ++++++-
 2 files changed, 104 insertions(+), 34 deletions(-)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index d5a199293f78..f7f799ee2dc9 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -5,6 +5,7 @@
  */
 #include <linux/etherdevice.h>
 #include <linux/if_bridge.h>
+#include <linux/if_vlan.h>
 #include <linux/iopoll.h>
 #include <linux/mdio.h>
 #include <linux/mfd/syscon.h>
@@ -490,7 +491,7 @@ mt7531_ind_c45_phy_read(struct mt7530_priv *priv, int port, int devad,
 
 	mutex_lock(&priv->reg_mutex);
 
-	ret = regmap_read_poll_timeout(priv->regmap, MT7531_PHY_IAC, val,
+	ret = regmap_read_poll_timeout(priv->regmap, priv->info->phy_iac, val,
 				       !(val & MT7531_PHY_ACS_ST), 20, 100000);
 	if (ret < 0) {
 		dev_err(priv->dev, "poll timeout\n");
@@ -499,12 +500,12 @@ mt7531_ind_c45_phy_read(struct mt7530_priv *priv, int port, int devad,
 
 	reg = MT7531_MDIO_CL45_ADDR | MT7531_MDIO_PHY_ADDR(port) |
 	      MT7531_MDIO_DEV_ADDR(devad) | regnum;
-	ret = regmap_write(priv->regmap, MT7531_PHY_IAC,
+	ret = regmap_write(priv->regmap, priv->info->phy_iac,
 			   reg | MT7531_PHY_ACS_ST);
 	if (ret < 0)
 		goto out;
 
-	ret = regmap_read_poll_timeout(priv->regmap, MT7531_PHY_IAC, val,
+	ret = regmap_read_poll_timeout(priv->regmap, priv->info->phy_iac, val,
 				       !(val & MT7531_PHY_ACS_ST), 20, 100000);
 	if (ret < 0) {
 		dev_err(priv->dev, "poll timeout\n");
@@ -513,12 +514,12 @@ mt7531_ind_c45_phy_read(struct mt7530_priv *priv, int port, int devad,
 
 	reg = MT7531_MDIO_CL45_READ | MT7531_MDIO_PHY_ADDR(port) |
 	      MT7531_MDIO_DEV_ADDR(devad);
-	ret = regmap_write(priv->regmap, MT7531_PHY_IAC,
+	ret = regmap_write(priv->regmap, priv->info->phy_iac,
 			   reg | MT7531_PHY_ACS_ST);
 	if (ret < 0)
 		goto out;
 
-	ret = regmap_read_poll_timeout(priv->regmap, MT7531_PHY_IAC, val,
+	ret = regmap_read_poll_timeout(priv->regmap, priv->info->phy_iac, val,
 				       !(val & MT7531_PHY_ACS_ST), 20, 100000);
 	if (ret < 0) {
 		dev_err(priv->dev, "poll timeout\n");
@@ -541,7 +542,7 @@ mt7531_ind_c45_phy_write(struct mt7530_priv *priv, int port, int devad,
 
 	mutex_lock(&priv->reg_mutex);
 
-	ret = regmap_read_poll_timeout(priv->regmap, MT7531_PHY_IAC, val,
+	ret = regmap_read_poll_timeout(priv->regmap, priv->info->phy_iac, val,
 				       !(val & MT7531_PHY_ACS_ST), 20, 100000);
 	if (ret < 0) {
 		dev_err(priv->dev, "poll timeout\n");
@@ -550,12 +551,12 @@ mt7531_ind_c45_phy_write(struct mt7530_priv *priv, int port, int devad,
 
 	reg = MT7531_MDIO_CL45_ADDR | MT7531_MDIO_PHY_ADDR(port) |
 	      MT7531_MDIO_DEV_ADDR(devad) | regnum;
-	ret = regmap_write(priv->regmap, MT7531_PHY_IAC,
+	ret = regmap_write(priv->regmap, priv->info->phy_iac,
 			   reg | MT7531_PHY_ACS_ST);
 	if (ret < 0)
 		goto out;
 
-	ret = regmap_read_poll_timeout(priv->regmap, MT7531_PHY_IAC, val,
+	ret = regmap_read_poll_timeout(priv->regmap, priv->info->phy_iac, val,
 				       !(val & MT7531_PHY_ACS_ST), 20, 100000);
 	if (ret < 0) {
 		dev_err(priv->dev, "poll timeout\n");
@@ -564,12 +565,12 @@ mt7531_ind_c45_phy_write(struct mt7530_priv *priv, int port, int devad,
 
 	reg = MT7531_MDIO_CL45_WRITE | MT7531_MDIO_PHY_ADDR(port) |
 	      MT7531_MDIO_DEV_ADDR(devad) | data;
-	ret = regmap_write(priv->regmap, MT7531_PHY_IAC,
+	ret = regmap_write(priv->regmap, priv->info->phy_iac,
 			   reg | MT7531_PHY_ACS_ST);
 	if (ret < 0)
 		goto out;
 
-	ret = regmap_read_poll_timeout(priv->regmap, MT7531_PHY_IAC, val,
+	ret = regmap_read_poll_timeout(priv->regmap, priv->info->phy_iac, val,
 				       !(val & MT7531_PHY_ACS_ST), 20, 100000);
 	if (ret < 0) {
 		dev_err(priv->dev, "poll timeout\n");
@@ -590,7 +591,7 @@ mt7531_ind_c22_phy_read(struct mt7530_priv *priv, int port, int regnum)
 
 	mutex_lock(&priv->reg_mutex);
 
-	ret = regmap_read_poll_timeout(priv->regmap, MT7531_PHY_IAC, val,
+	ret = regmap_read_poll_timeout(priv->regmap, priv->info->phy_iac, val,
 				       !(val & MT7531_PHY_ACS_ST), 20, 100000);
 	if (ret < 0) {
 		dev_err(priv->dev, "poll timeout\n");
@@ -600,12 +601,12 @@ mt7531_ind_c22_phy_read(struct mt7530_priv *priv, int port, int regnum)
 	val = MT7531_MDIO_CL22_READ | MT7531_MDIO_PHY_ADDR(port) |
 	      MT7531_MDIO_REG_ADDR(regnum);
 
-	ret = regmap_write(priv->regmap, MT7531_PHY_IAC,
+	ret = regmap_write(priv->regmap, priv->info->phy_iac,
 			   val | MT7531_PHY_ACS_ST);
 	if (ret < 0)
 		goto out;
 
-	ret = regmap_read_poll_timeout(priv->regmap, MT7531_PHY_IAC, val,
+	ret = regmap_read_poll_timeout(priv->regmap, priv->info->phy_iac, val,
 				       !(val & MT7531_PHY_ACS_ST), 20, 100000);
 	if (ret < 0) {
 		dev_err(priv->dev, "poll timeout\n");
@@ -628,7 +629,7 @@ mt7531_ind_c22_phy_write(struct mt7530_priv *priv, int port, int regnum,
 
 	mutex_lock(&priv->reg_mutex);
 
-	ret = regmap_read_poll_timeout(priv->regmap, MT7531_PHY_IAC, reg,
+	ret = regmap_read_poll_timeout(priv->regmap, priv->info->phy_iac, reg,
 				       !(reg & MT7531_PHY_ACS_ST), 20, 100000);
 	if (ret < 0) {
 		dev_err(priv->dev, "poll timeout\n");
@@ -638,12 +639,12 @@ mt7531_ind_c22_phy_write(struct mt7530_priv *priv, int port, int regnum,
 	reg = MT7531_MDIO_CL22_WRITE | MT7531_MDIO_PHY_ADDR(port) |
 	      MT7531_MDIO_REG_ADDR(regnum) | data;
 
-	ret = regmap_write(priv->regmap, MT7531_PHY_IAC,
+	ret = regmap_write(priv->regmap, priv->info->phy_iac,
 			   reg | MT7531_PHY_ACS_ST);
 	if (ret < 0)
 		goto out;
 
-	ret = regmap_read_poll_timeout(priv->regmap, MT7531_PHY_IAC, reg,
+	ret = regmap_read_poll_timeout(priv->regmap, priv->info->phy_iac, reg,
 				       !(reg & MT7531_PHY_ACS_ST), 20, 100000);
 	if (ret < 0) {
 		dev_err(priv->dev, "poll timeout\n");
@@ -1378,6 +1379,7 @@ static int
 mt7530_port_change_mtu(struct dsa_switch *ds, int port, int new_mtu)
 {
 	struct mt7530_priv *priv = ds->priv;
+	u32 reg = priv->info->gmaccr;
 	int length;
 	u32 val;
 
@@ -1388,12 +1390,12 @@ mt7530_port_change_mtu(struct dsa_switch *ds, int port, int new_mtu)
 	if (!dsa_is_cpu_port(ds, port))
 		return 0;
 
-	regmap_read(priv->regmap, MT7530_GMACCR, &val);
+	regmap_read(priv->regmap, reg, &val);
 	val &= ~MAX_RX_PKT_LEN_MASK;
 
-	/* RX length also includes Ethernet header, MTK tag, and FCS length */
-	length = new_mtu + ETH_HLEN + MTK_HDR_LEN + ETH_FCS_LEN;
-	if (length <= 1522) {
+	/* Include the Ethernet header, any in-band CPU tag, and FCS. */
+	length = new_mtu + ETH_HLEN + priv->info->tag_len + ETH_FCS_LEN;
+	if (length <= priv->info->max_rx_pkt_len0) {
 		val |= MAX_RX_PKT_LEN_1522;
 	} else if (length <= 1536) {
 		val |= MAX_RX_PKT_LEN_1536;
@@ -1405,7 +1407,7 @@ mt7530_port_change_mtu(struct dsa_switch *ds, int port, int new_mtu)
 		val |= MAX_RX_PKT_LEN_JUMBO;
 	}
 
-	regmap_write(priv->regmap, MT7530_GMACCR, val);
+	regmap_write(priv->regmap, reg, val);
 
 	return 0;
 }
@@ -1413,7 +1415,9 @@ mt7530_port_change_mtu(struct dsa_switch *ds, int port, int new_mtu)
 static int
 mt7530_port_max_mtu(struct dsa_switch *ds, int port)
 {
-	return MT7530_MAX_MTU;
+	struct mt7530_priv *priv = ds->priv;
+
+	return priv->info->max_mtu;
 }
 
 static void
@@ -1890,15 +1894,11 @@ mt7530_hw_vlan_add(struct mt7530_priv *priv,
 	      VLAN_VALID;
 	regmap_write(priv->regmap, MT7530_VAWD1, val);
 
-	/* Decide whether adding tag or not for those outgoing packets from the
-	 * port inside the VLAN.
-	 * CPU port is always taken as a tagged port for serving more than one
-	 * VLANs across and also being applied with egress type stack mode for
-	 * that VLAN tags would be appended after hardware special tag used as
-	 * DSA tag.
+	/* CPU ports carry tagged VLANs. Switches with an in-band DSA tag
+	 * use stack mode to insert the VLAN header after the special tag.
 	 */
 	if (dsa_port_is_cpu(dp))
-		val = MT7530_VLAN_EGRESS_STACK;
+		val = priv->info->cpu_vlan_egress;
 	else if (entry->untagged)
 		val = MT7530_VLAN_EGRESS_UNTAG;
 	else
@@ -2115,7 +2115,9 @@ static enum dsa_tag_protocol
 mtk_get_tag_protocol(struct dsa_switch *ds, int port,
 		     enum dsa_tag_protocol mp)
 {
-	return DSA_TAG_PROTO_MTK;
+	struct mt7530_priv *priv = ds->priv;
+
+	return priv->info->tag_protocol;
 }
 
 #ifdef CONFIG_GPIOLIB
@@ -3106,15 +3108,14 @@ static void mt753x_phylink_get_caps(struct dsa_switch *ds, int port,
 	 * phylink disables EEE on these PHYs and refuses to enable it from
 	 * userspace.
 	 */
-	if (priv->id != ID_EN7528 &&
-	    config->mac_capabilities & (MAC_100FD | MAC_1000FD)) {
+	if (config->mac_capabilities & priv->info->lpi_capabilities) {
 		u32 eeecr;
 
 		regmap_read(priv->regmap, MT753X_PMEEECR_P(port), &eeecr);
 
 		/* LPI above 1 Gbps is not supported */
 		config->lpi_capabilities = config->mac_capabilities &
-					   (MAC_100FD | MAC_1000FD);
+					   priv->info->lpi_capabilities;
 		phy_interface_copy(config->lpi_interfaces,
 				   config->supported_interfaces);
 		__clear_bit(PHY_INTERFACE_MODE_2500BASEX,
@@ -3453,6 +3454,13 @@ static const struct phylink_mac_ops mt753x_phylink_mac_ops = {
 const struct mt753x_info mt753x_table[] = {
 	[ID_MT7621] = {
 		.id = ID_MT7621,
+		.lpi_capabilities = MAC_100FD | MAC_1000FD,
+		.gmaccr = MT7530_GMACCR,
+		.max_mtu = MT7530_MAX_MTU,
+		.max_rx_pkt_len0 = VLAN_ETH_FRAME_LEN + ETH_FCS_LEN,
+		.tag_protocol = DSA_TAG_PROTO_MTK,
+		.tag_len = MTK_HDR_LEN,
+		.cpu_vlan_egress = MT7530_VLAN_EGRESS_STACK,
 		.pcs_ops = &mt7530_pcs_ops,
 		.sw_setup = mt7530_setup,
 		.phy_read_c22 = mt7530_phy_read_c22,
@@ -3464,6 +3472,13 @@ const struct mt753x_info mt753x_table[] = {
 	},
 	[ID_MT7530] = {
 		.id = ID_MT7530,
+		.lpi_capabilities = MAC_100FD | MAC_1000FD,
+		.gmaccr = MT7530_GMACCR,
+		.max_mtu = MT7530_MAX_MTU,
+		.max_rx_pkt_len0 = VLAN_ETH_FRAME_LEN + ETH_FCS_LEN,
+		.tag_protocol = DSA_TAG_PROTO_MTK,
+		.tag_len = MTK_HDR_LEN,
+		.cpu_vlan_egress = MT7530_VLAN_EGRESS_STACK,
 		.pcs_ops = &mt7530_pcs_ops,
 		.sw_setup = mt7530_setup,
 		.phy_read_c22 = mt7530_phy_read_c22,
@@ -3475,6 +3490,14 @@ const struct mt753x_info mt753x_table[] = {
 	},
 	[ID_MT7531] = {
 		.id = ID_MT7531,
+		.lpi_capabilities = MAC_100FD | MAC_1000FD,
+		.phy_iac = MT7531_PHY_IAC,
+		.gmaccr = MT7530_GMACCR,
+		.max_mtu = MT7530_MAX_MTU,
+		.max_rx_pkt_len0 = VLAN_ETH_FRAME_LEN + ETH_FCS_LEN,
+		.tag_protocol = DSA_TAG_PROTO_MTK,
+		.tag_len = MTK_HDR_LEN,
+		.cpu_vlan_egress = MT7530_VLAN_EGRESS_STACK,
 		.pcs_ops = &mt7530_pcs_ops,
 		.sw_setup = mt7531_setup,
 		.phy_read_c22 = mt7531_ind_c22_phy_read,
@@ -3486,6 +3509,14 @@ const struct mt753x_info mt753x_table[] = {
 	},
 	[ID_MT7988] = {
 		.id = ID_MT7988,
+		.lpi_capabilities = MAC_100FD | MAC_1000FD,
+		.phy_iac = MT7531_PHY_IAC,
+		.gmaccr = MT7530_GMACCR,
+		.max_mtu = MT7530_MAX_MTU,
+		.max_rx_pkt_len0 = VLAN_ETH_FRAME_LEN + ETH_FCS_LEN,
+		.tag_protocol = DSA_TAG_PROTO_MTK,
+		.tag_len = MTK_HDR_LEN,
+		.cpu_vlan_egress = MT7530_VLAN_EGRESS_STACK,
 		.pcs_ops = &mt7530_pcs_ops,
 		.sw_setup = mt7988_setup,
 		.phy_read_c22 = mt7531_ind_c22_phy_read,
@@ -3496,6 +3527,14 @@ const struct mt753x_info mt753x_table[] = {
 	},
 	[ID_EN7581] = {
 		.id = ID_EN7581,
+		.lpi_capabilities = MAC_100FD | MAC_1000FD,
+		.phy_iac = MT7531_PHY_IAC,
+		.gmaccr = MT7530_GMACCR,
+		.max_mtu = MT7530_MAX_MTU,
+		.max_rx_pkt_len0 = VLAN_ETH_FRAME_LEN + ETH_FCS_LEN,
+		.tag_protocol = DSA_TAG_PROTO_MTK,
+		.tag_len = MTK_HDR_LEN,
+		.cpu_vlan_egress = MT7530_VLAN_EGRESS_STACK,
 		.pcs_ops = &mt7530_pcs_ops,
 		.sw_setup = mt7988_setup,
 		.phy_read_c22 = mt7531_ind_c22_phy_read,
@@ -3506,6 +3545,14 @@ const struct mt753x_info mt753x_table[] = {
 	},
 	[ID_AN7583] = {
 		.id = ID_AN7583,
+		.lpi_capabilities = MAC_100FD | MAC_1000FD,
+		.phy_iac = MT7531_PHY_IAC,
+		.gmaccr = MT7530_GMACCR,
+		.max_mtu = MT7530_MAX_MTU,
+		.max_rx_pkt_len0 = VLAN_ETH_FRAME_LEN + ETH_FCS_LEN,
+		.tag_protocol = DSA_TAG_PROTO_MTK,
+		.tag_len = MTK_HDR_LEN,
+		.cpu_vlan_egress = MT7530_VLAN_EGRESS_STACK,
 		.pcs_ops = &mt7530_pcs_ops,
 		.sw_setup = mt7988_setup,
 		.phy_read_c22 = mt7531_ind_c22_phy_read,
@@ -3516,6 +3563,13 @@ const struct mt753x_info mt753x_table[] = {
 	},
 	[ID_EN7528] = {
 		.id = ID_EN7528,
+		.phy_iac = MT7531_PHY_IAC,
+		.gmaccr = MT7530_GMACCR,
+		.max_mtu = MT7530_MAX_MTU,
+		.max_rx_pkt_len0 = VLAN_ETH_FRAME_LEN + ETH_FCS_LEN,
+		.tag_protocol = DSA_TAG_PROTO_MTK,
+		.tag_len = MTK_HDR_LEN,
+		.cpu_vlan_egress = MT7530_VLAN_EGRESS_STACK,
 		.pcs_ops = &mt7530_pcs_ops,
 		.sw_setup = mt7988_setup,
 		.phy_read_c22 = mt7531_ind_c22_phy_read,
diff --git a/drivers/net/dsa/mt7530.h b/drivers/net/dsa/mt7530.h
index 2bbbe617b52e..f326ca936f24 100644
--- a/drivers/net/dsa/mt7530.h
+++ b/drivers/net/dsa/mt7530.h
@@ -851,6 +851,14 @@ struct mt753x_pcs {
 /* struct mt753x_info -	This is the main data structure for holding the specific
  *			part for each supported device
  * @id:			Holding the identifier to a switch model
+ * @phy_iac:		Indirect PHY access register
+ * @gmaccr:		Global receive frame length register
+ * @max_mtu:		Maximum supported IP MTU
+ * @max_rx_pkt_len0:	Frame length threshold for RX length mode zero
+ * @tag_protocol:	CPU port tagging protocol
+ * @tag_len:		In-band CPU port tag length
+ * @cpu_vlan_egress:	VLAN egress mode of the CPU port
+ * @lpi_capabilities:	Speeds with supported transmit LPI
  * @pcs_ops:		Holding the pointer to the MAC PCS operations structure
  * @sw_setup:		Holding the handler to a device initialization
  * @phy_read_c22:	Holding the way reading PHY port using C22
@@ -863,7 +871,15 @@ struct mt753x_pcs {
  */
 struct mt753x_info {
 	enum mt753x_id id;
-
+	u32 phy_iac;
+	u32 gmaccr;
+	unsigned int max_mtu;
+	u16 max_rx_pkt_len0;
+	enum dsa_tag_protocol tag_protocol;
+	u8 tag_len;
+	u8 cpu_vlan_egress;
+
+	unsigned long lpi_capabilities;
 	const struct phylink_pcs_ops *pcs_ops;
 
 	int (*sw_setup)(struct dsa_switch *ds);

-- 
2.53.0


