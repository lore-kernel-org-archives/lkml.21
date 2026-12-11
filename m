Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797025028;
	b=Cic4tv1BmFMtBbL1+OqgASiTpmpDV8/Yrb/LQXiipJHtIq0GCUokIwJ9BQCd6vNRpv2u
	 UT2DseXpyy5vmPVv8MBZZkbPaF2LF7RqSLZPV41xHQMS+011URgX3lycgDDeQlOjkx5sq
	 Bd/Y78SgbyXEiUkC6wAzIxVSIaRbdb93hhxAkPPsaCf76rRSq6ayI0Ex/R7GTchmlSTb0
	 u5dBSRR6rItwXDj5xjKk5r8hTz9Y+mUIHluRgHiwzrx1K4eKrDBUir7PfckVya0cYbxf4
	 hj8iQPQ8m1i9wh6V/4pxGOjpVsudQ/h8d4EkOE5pseqpYxoPu84wvXM8zNxq7UrQz9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025028;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IHy0Sy1zQchTMhm7zDOLX5UKG4CVusdGQXlk8QtbYj4=;
	b=jBcIFpVAmc+hkWstgspem0SswX3e7/YeMnJ1phDQFAM0TkmjavUM2kwT6Vop+z10z1ew
	 HqyjhPvmue7pR2h4UukyBttLubYgur+a5a4a6Zu7gVZUobBC/tRtSTElFG0fIiGFvYgJ7
	 jRVdpia5QIHayG3Og6Hmh+zrBpkK6Rq/+TETdSXG+XaN75vW5Rbu1mwSDBm1B0oGngjHq
	 UDO/41FzUwVLw1TYHCadkMr2PmiWaTeidAjmugmhfIRVrxIPg2lfVxdoGiwSIOSfVxcCr
	 qRYo2zdg8qKNqmx4pebeR3XG4+TFbUlpRxHMK72A0wf5og15NRJr4QEJFBS1ZyNBapQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zdm+rh4g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D915A606A6B3;
	Fri, 11 Dec 2026 21:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zdm+rh4g
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797025028;
	b=tRthz4he3Dk46VpHoHHxPCET5/jlRyBRCqJccfHYfhPC5R14rBvcmred/KIY/9oOxtbU
	 Kt9J7vdGo+QmAgoEN9zXEuVNhbaZvy7/GzfF6XA6oB5HJpMmpjfZjklAHQ/k2ITAjo4jf
	 wQSIi4ydXqkHZe0DHL9uWu004tM5zy403/E52xLkxOgVr1Pni4SZZjcJofAIZEtGaODAY
	 LsuiQHT0vAdUFBj3s7zWQosGOU8NCfX8rgIXXhL0w5fS1HW7SDztfP+71xr8zfhieepev
	 vN2Hk3WIw+uiNyCHUR1NceAHC0Yyf74CHESdYQOIWqdpQLfVA9osecHxD41Yb+XgDzw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797025028;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IHy0Sy1zQchTMhm7zDOLX5UKG4CVusdGQXlk8QtbYj4=;
	b=tpbHFt8mTUTspnY3h2EqCH1pnxee0my/79s80nM0CR3nPVQSpli0lsd9SLyn4wGn4l04
	 Eoz3yd+sX3uPRA6G2EXAwwe6QrUg0n+tjNHTSrKYItdX82HiwD1o5M5nhUm1bqUXwqdd9
	 ZecOPNp7fUlVtYLM+FGXumMKrJEhBWnvnbtafRArezVdrzvhce4/09i3dwYfFvJUxx+/7
	 0IjRvwL8fjm6qZlSNbJMkLQdYu2ZSql4+illC+dUg62doiS72RVepjFkQxyeORKMf9Id2
	 8jFxJJ1ks5Dxctlp6uDw3k27T7LjpccDMNrJK6BG/ROvO0DtypYkp8a+IIJHvstHzlg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DAE811F01567;
	Fri, 11 Dec 2026 21:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797025028;
	bh=IHy0Sy1zQchTMhm7zDOLX5UKG4CVusdGQXlk8QtbYj4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zdm+rh4geNbFhnH2MQ+wrxOLkHT7ZUcvE9N8a2KA1maoXnZcaYvPqooO1Pccz41OC
	 TlVgDRysZqK5IjJJUrEWxoEj//rZ8qXiA7vzXRSBO2fGfzIe7bNtXFPpeOvz6QoBko
	 Lgz+Cw+vFEbS31cnYEYdDO7eh3NkeyxLd2LjMHUt4TUt4vaSCZQRp1eO/fx2Ka52MN
	 LZ6cp3SJMDSUaweIb6/EDzUJJ8f6JQJA91AuJ75E4+aNYyNjGZC32Jun33kS1+BV7x
	 /edEbowGmHzqIMHkiN0O0qMCrLuAsVYHWA8Xs2FtCfBllw1Tcyu45SYVO9qLgRWMVH
	 QosbUA8urK9sA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BDD352AD7;
	Fri, 11 Dec 2026 21:37:04 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 21:37:06 +0000
Subject: [PATCH RFC net-next v3 6/8] net: dsa: mt7530: select MAC, MDIO and
 TC operations from chip data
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
Message-Id: <20261211-mt7620-dsa-rfc-draft-20261208-v3-6-f01d00695875@gmail.com>
References: <20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com>
In-Reply-To: <20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797025021; l=6661;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=l5+N+To5doEtOU+ZFA6T0KLbrL6o7aIxnA68h2IaV7Y=;
 b=Q9kuz6wS1H+2cbUNkAL0dfsPaBhEN8W+4aGotQ1ZH4JRp83Ia/SibZh5isonoI0KQH1tnmyeo
 /FHjJjFArrbDk251vAf0NKxr207ef0xyGoCgtfwYuJRLlNFZhy3ODya
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

Let each chip entry name its phylink MAC operations, the function that
sets up the internal MDIO bus together with its interrupt source, and
its traffic control handler, instead of wiring the common ones in
unconditionally.

mt7530_setup_mdio() now sets up the interrupt controller before it
registers the bus, as mt753x_setup() did, and all existing switches
use it.

No functional change intended.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/dsa/mt7530.c | 52 ++++++++++++++++++++++++++++++++++++++++--------
 drivers/net/dsa/mt7530.h |  7 +++++++
 2 files changed, 51 insertions(+), 8 deletions(-)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index f7f799ee2dc9..c175e00326f3 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -2330,7 +2330,7 @@ mt7530_free_mdio_irq(struct mt7530_priv *priv)
 }
 
 static int
-mt7530_setup_mdio(struct mt7530_priv *priv)
+mt7530_register_mdio(struct mt7530_priv *priv)
 {
 	struct device_node *mnp, *np = priv->dev->of_node;
 	struct dsa_switch *ds = priv->ds;
@@ -2378,6 +2378,17 @@ mt7530_setup_mdio(struct mt7530_priv *priv)
 	return ret;
 }
 
+static int mt7530_setup_mdio(struct mt7530_priv *priv)
+{
+	int ret;
+
+	ret = mt7530_setup_irq(priv);
+	if (ret)
+		return ret;
+
+	return mt7530_register_mdio(priv);
+}
+
 static int
 mt7530_setup(struct dsa_switch *ds)
 {
@@ -3204,11 +3215,7 @@ mt753x_setup(struct dsa_switch *ds)
 	if (ret)
 		return ret;
 
-	ret = mt7530_setup_irq(priv);
-	if (ret)
-		return ret;
-
-	ret = mt7530_setup_mdio(priv);
+	ret = priv->info->setup_mdio(priv);
 	if (ret)
 		return ret;
 
@@ -3362,7 +3369,7 @@ static int mt753x_tc_setup_qdisc_tbf(struct dsa_switch *ds, int port,
 	return 0;
 }
 
-static int mt753x_setup_tc(struct dsa_switch *ds, int port,
+static int mt7530_setup_tc(struct dsa_switch *ds, int port,
 			   enum tc_setup_type type, void *type_data)
 {
 	switch (type) {
@@ -3373,6 +3380,14 @@ static int mt753x_setup_tc(struct dsa_switch *ds, int port,
 	}
 }
 
+static int mt753x_setup_tc(struct dsa_switch *ds, int port,
+			   enum tc_setup_type type, void *type_data)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	return priv->info->setup_tc(ds, port, type, type_data);
+}
+
 static int mt7988_setup(struct dsa_switch *ds)
 {
 	struct mt7530_priv *priv = ds->priv;
@@ -3454,6 +3469,9 @@ static const struct phylink_mac_ops mt753x_phylink_mac_ops = {
 const struct mt753x_info mt753x_table[] = {
 	[ID_MT7621] = {
 		.id = ID_MT7621,
+		.setup_tc = mt7530_setup_tc,
+		.setup_mdio = mt7530_setup_mdio,
+		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
 		.gmaccr = MT7530_GMACCR,
 		.max_mtu = MT7530_MAX_MTU,
@@ -3472,6 +3490,9 @@ const struct mt753x_info mt753x_table[] = {
 	},
 	[ID_MT7530] = {
 		.id = ID_MT7530,
+		.setup_tc = mt7530_setup_tc,
+		.setup_mdio = mt7530_setup_mdio,
+		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
 		.gmaccr = MT7530_GMACCR,
 		.max_mtu = MT7530_MAX_MTU,
@@ -3490,6 +3511,9 @@ const struct mt753x_info mt753x_table[] = {
 	},
 	[ID_MT7531] = {
 		.id = ID_MT7531,
+		.setup_tc = mt7530_setup_tc,
+		.setup_mdio = mt7530_setup_mdio,
+		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
 		.phy_iac = MT7531_PHY_IAC,
 		.gmaccr = MT7530_GMACCR,
@@ -3509,6 +3533,9 @@ const struct mt753x_info mt753x_table[] = {
 	},
 	[ID_MT7988] = {
 		.id = ID_MT7988,
+		.setup_tc = mt7530_setup_tc,
+		.setup_mdio = mt7530_setup_mdio,
+		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
 		.phy_iac = MT7531_PHY_IAC,
 		.gmaccr = MT7530_GMACCR,
@@ -3527,6 +3554,9 @@ const struct mt753x_info mt753x_table[] = {
 	},
 	[ID_EN7581] = {
 		.id = ID_EN7581,
+		.setup_tc = mt7530_setup_tc,
+		.setup_mdio = mt7530_setup_mdio,
+		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
 		.phy_iac = MT7531_PHY_IAC,
 		.gmaccr = MT7530_GMACCR,
@@ -3545,6 +3575,9 @@ const struct mt753x_info mt753x_table[] = {
 	},
 	[ID_AN7583] = {
 		.id = ID_AN7583,
+		.setup_tc = mt7530_setup_tc,
+		.setup_mdio = mt7530_setup_mdio,
+		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
 		.phy_iac = MT7531_PHY_IAC,
 		.gmaccr = MT7530_GMACCR,
@@ -3563,6 +3596,9 @@ const struct mt753x_info mt753x_table[] = {
 	},
 	[ID_EN7528] = {
 		.id = ID_EN7528,
+		.setup_tc = mt7530_setup_tc,
+		.setup_mdio = mt7530_setup_mdio,
+		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.phy_iac = MT7531_PHY_IAC,
 		.gmaccr = MT7530_GMACCR,
 		.max_mtu = MT7530_MAX_MTU,
@@ -3604,7 +3640,7 @@ mt7530_probe_common(struct mt7530_priv *priv)
 	priv->dev = dev;
 	priv->ds->priv = priv;
 	priv->ds->ops = &mt7530_switch_ops;
-	priv->ds->phylink_mac_ops = &mt753x_phylink_mac_ops;
+	priv->ds->phylink_mac_ops = priv->info->phylink_mac_ops;
 	mutex_init(&priv->reg_mutex);
 	spin_lock_init(&priv->stats_lock);
 	INIT_DELAYED_WORK(&priv->stats_work, mt7530_stats_poll);
diff --git a/drivers/net/dsa/mt7530.h b/drivers/net/dsa/mt7530.h
index f326ca936f24..2c7fe588ebb6 100644
--- a/drivers/net/dsa/mt7530.h
+++ b/drivers/net/dsa/mt7530.h
@@ -858,8 +858,11 @@ struct mt753x_pcs {
  * @tag_protocol:	CPU port tagging protocol
  * @tag_len:		In-band CPU port tag length
  * @cpu_vlan_egress:	VLAN egress mode of the CPU port
+ * @phylink_mac_ops:	MAC link management operations
  * @lpi_capabilities:	Speeds with supported transmit LPI
  * @pcs_ops:		Holding the pointer to the MAC PCS operations structure
+ * @setup_tc:		Optional hardware traffic control operations
+ * @setup_mdio:		Register the internal MDIO bus and its interrupt source
  * @sw_setup:		Holding the handler to a device initialization
  * @phy_read_c22:	Holding the way reading PHY port using C22
  * @phy_write_c22:	Holding the way writing PHY port using C22
@@ -879,9 +882,13 @@ struct mt753x_info {
 	u8 tag_len;
 	u8 cpu_vlan_egress;
 
+	const struct phylink_mac_ops *phylink_mac_ops;
 	unsigned long lpi_capabilities;
 	const struct phylink_pcs_ops *pcs_ops;
 
+	int (*setup_tc)(struct dsa_switch *ds, int port,
+			enum tc_setup_type type, void *type_data);
+	int (*setup_mdio)(struct mt7530_priv *priv);
 	int (*sw_setup)(struct dsa_switch *ds);
 	int (*phy_read_c22)(struct mt7530_priv *priv, int port, int regnum);
 	int (*phy_write_c22)(struct mt7530_priv *priv, int port, int regnum,

-- 
2.53.0


