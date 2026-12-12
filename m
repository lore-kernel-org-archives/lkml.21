Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797111507;
	b=wMOV2/k9xCPRlTYFgAlMy1uMwz7YAcbaXUfhLsp8lK+aKBQlN6bbC2C/64Dd9j24mJiE
	 f2DiGbojpgLWCMlBsccbnRXkLMGtpFtXXk9IgOdxUyNRZZqwV4NE4XPlTQege9kMrazQz
	 tvdtvZ/ghSnYOZEnvvGx6w9UprsSZwZ3KZvmxyx7OM2ANB2Pu1AmG9T8TihPwGbEuRJhd
	 Na4BZczP+nDEA6ZsCD9Z2V+c6AQVlkR8HcWci/nB7xLh4QgeQLO4rU/+r87ALhCWaTNuw
	 Ill0+DT5Nx/Px6/uhMkdc64IKZ0qZzVABACER4nHV8oo51w5jQr7jn67Tzw+n15D/Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111507;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BWcttV8nt/3t/c/PdrNw5l4NP5svsiqUaAzDhF9lGxc=;
	b=Y3A4KWb2CQnTBsfeh1bILcVPNNl0oqbzql2Rnv/buS3HgtY7L+dRGgALP9mSqi5VlLeL
	 6VkdtqUQBditBm1GYnnO7IuzlWSlbTl88wDo5QljHP2XM83NHX+nRgsNYanwZ/OlM8m8K
	 gqJBQ7vB+FVTx4b/FUllBFuf+b+nAd4G9Tj0PCez0dBGqjnYfFSzcBrWbOnWgZ9gEqRgL
	 z0vTp6vHvNY101DMPDr89iVQFdN+CnC9F03e3Orq/xzReP74L0sYC+eWpxO36IBy28t3u
	 sA3PkkZsXWtQSEHJKzX4xtIB7npIhq+JO1g/LiifMPSQNybaSeqqalBegniWArWjhmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkbcOLLS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89BB606A6B6;
	Sat, 12 Dec 2026 21:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkbcOLLS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797111507;
	b=d8RIkc8J4wkIdX9I6cQLdh9ORCP1I7Y6fMn/vJH1c5r6UJ2g9yklwPiURJJm2WuT1P0+
	 2AmHH5ZDaWikbqFEekYW43mvVgha38M5DmMViHaPNPC6KWdx2SNRj2oLK4aGaHa6R0TzY
	 d/aKfeZOdf8uDg475ezi9Kzx1Mb0b9c3RTWM8KjKO85GAQ8mZXkzJGNAWi9ihcU+kBuIs
	 M/PxxGU25aCcRjJhni1J4/OsttxHlfjeyLy1QbfmS2AdSL87mD84Ivq2DW69pkG2dR9jI
	 hdzaIRwrdqoM4PrD832QPqE2CAnW5mbw7OzEbHezGZkkrX7Rhob7cwPGU/vUSvUIo2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797111507;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BWcttV8nt/3t/c/PdrNw5l4NP5svsiqUaAzDhF9lGxc=;
	b=c4ACeXEfaWAAjNFL7VhaFft2veN/WZrQfetlQsr3M2c2rQR9J/RtyZmfQMBoog+uRcsS
	 jLyGTlR5TtC233LOQyo7b75X9NPOiOwcrUQn5jm92/8lSMchIBg4GwRQYISCRP2PdKHRI
	 bJsjwb/DFvUIa+KNZpH7Y4YBpMQBZC7C7ph4uayEmzIDPnj2cZWCEwwLE5z/S6Mok9G97
	 R2X87fMoSAMXYCkhuJ1Dvpv+7kFdPFIBvft1DrhYiiZSyqQSaBlwcZgt8v/o6WmnEnMPJ
	 cnPXz3b62hD1zLSKuLoirPLbgkc8lW2P5bGl3jb93G81TvNHmrfQbl1jori2Zr98m+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 159DC1F01562;
	Sat, 12 Dec 2026 21:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111507;
	bh=BWcttV8nt/3t/c/PdrNw5l4NP5svsiqUaAzDhF9lGxc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IkbcOLLSV9R/dJN5R/u8NH9TQNxjvqFLFbEzw/Z3EEj1c0qWxN/BndMALnvdcdnng
	 j7DLv5MTD6DqlfmCetu9OVilc/2k64CxSv8uVS5tcmXdVHenvTfB3fyJ94qwO77Ad7
	 h+MjFPsxzqQgNNRFGfBn5EWmLquHNmNSFtYcMkhmVuio1UJhSSAhsPzkQoeDWzsz0X
	 O4cIi3RMM2ap7wA00YTuRUpPCcNyeJV+CHg2eqTaNiZnvr7hEPUSvzZ2HZcYA6lbtY
	 9rPe3m/mKt2Gx2OwRmAHboMPvy88yzbE1IIyaBHNpBRFHTgIi396QFOjPJmq78sK8W
	 U8T48VVGpYkcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 57B5A530DD;
	Sat, 12 Dec 2026 21:38:25 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 21:38:24 +0000
Subject: [PATCH RFC net-next v4 7/8] net: dsa: mt7530: separate counter
 layouts through statistics operations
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
Message-Id: <20261212-mt7620-dsa-rfc-draft-20261208-v4-7-a2e0513944e9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797111502; l=9523;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=9K/Ul742YBLaQj0nS4qZSBUWRBiT2UZfddgWH2qZ4vc=;
 b=g7DtVWwCyOLPTAicdG1bZLktB3Zja70HTjqg5maNcyioqR4M++E9efrXtYXyW05RJ9uAKseFG
 CWQvJwgaqHcBAdStWmNcWyL34JbtcVcr0jc/uO1smmOBx8NY2dQP0pJ
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

The statistics callbacks assume the MT7530 MIB layout and a one second
polling interval. Collect them in a set of operations referenced from
the chip data, and dispatch the DSA callbacks and the polling worker
through it. All existing switches use the current implementation.

No functional change intended.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/dsa/mt7530.c | 123 ++++++++++++++++++++++++++++++++++++++++++-----
 drivers/net/dsa/mt7530.h |   2 +
 2 files changed, 113 insertions(+), 12 deletions(-)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index c175e00326f3..4fab10e89f0f 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -26,9 +26,27 @@
 
 #include "mt7530.h"
 
-#define MT7530_STATS_POLL_INTERVAL	(1 * HZ)
+#define MT7530_STATS_POLL_INTERVAL_MS	1000
 #define MT7530_STATS_RATE_LIMIT		(HZ / 10)
 
+struct mt7530_stats_ops {
+	void (*get_strings)(struct dsa_switch *ds, int port, u32 stringset,
+			    u8 *data);
+	void (*get_ethtool_stats)(struct dsa_switch *ds, int port, u64 *data);
+	int (*get_sset_count)(struct dsa_switch *ds, int port, int sset);
+	void (*get_stats64)(struct dsa_switch *ds, int port,
+			    struct rtnl_link_stats64 *stats);
+	void (*get_eth_mac_stats)(struct dsa_switch *ds, int port,
+				  struct ethtool_eth_mac_stats *stats);
+	void (*get_eth_ctrl_stats)(struct dsa_switch *ds, int port,
+				   struct ethtool_eth_ctrl_stats *stats);
+	void (*get_rmon_stats)(struct dsa_switch *ds, int port,
+			       struct ethtool_rmon_stats *stats,
+			       const struct ethtool_rmon_hist_range **ranges);
+	void (*update)(struct mt7530_priv *priv);
+	unsigned int poll_interval_ms;
+};
+
 static struct mt753x_pcs *pcs_to_mt753x_pcs(struct phylink_pcs *pcs)
 {
 	return container_of(pcs, struct mt753x_pcs, pcs);
@@ -918,10 +936,11 @@ static void mt7530_stats_poll(struct work_struct *work)
 {
 	struct mt7530_priv *priv = container_of(work, struct mt7530_priv,
 						stats_work.work);
+	const struct mt7530_stats_ops *ops = priv->info->stats_ops;
 
-	mt7530_stats_refresh(priv);
+	ops->update(priv);
 	schedule_delayed_work(&priv->stats_work,
-			      MT7530_STATS_POLL_INTERVAL);
+			      msecs_to_jiffies(ops->poll_interval_ms));
 }
 
 static void mt7530_get_stats64(struct dsa_switch *ds, int port,
@@ -956,6 +975,78 @@ static void mt7530_get_eth_ctrl_stats(struct dsa_switch *ds, int port,
 			       &ctrl_stats->MACControlFramesReceived);
 }
 
+static const struct mt7530_stats_ops mt7530_stats_ops = {
+	.get_strings = mt7530_get_strings,
+	.get_ethtool_stats = mt7530_get_ethtool_stats,
+	.get_sset_count = mt7530_get_sset_count,
+	.get_stats64 = mt7530_get_stats64,
+	.get_eth_mac_stats = mt7530_get_eth_mac_stats,
+	.get_eth_ctrl_stats = mt7530_get_eth_ctrl_stats,
+	.get_rmon_stats = mt7530_get_rmon_stats,
+	.update = mt7530_stats_refresh,
+	.poll_interval_ms = MT7530_STATS_POLL_INTERVAL_MS,
+};
+
+static void mt753x_get_strings(struct dsa_switch *ds, int port,
+			       u32 stringset, u8 *data)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	priv->info->stats_ops->get_strings(ds, port, stringset, data);
+}
+
+static void mt753x_get_ethtool_stats(struct dsa_switch *ds, int port,
+				     u64 *data)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	priv->info->stats_ops->get_ethtool_stats(ds, port, data);
+}
+
+static int mt753x_get_sset_count(struct dsa_switch *ds, int port,
+				 int sset)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	return priv->info->stats_ops->get_sset_count(ds, port, sset);
+}
+
+static void mt753x_get_stats64(struct dsa_switch *ds, int port,
+			       struct rtnl_link_stats64 *stats)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	priv->info->stats_ops->get_stats64(ds, port, stats);
+}
+
+static void mt753x_get_eth_mac_stats(struct dsa_switch *ds, int port,
+				     struct ethtool_eth_mac_stats *stats)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	if (priv->info->stats_ops->get_eth_mac_stats)
+		priv->info->stats_ops->get_eth_mac_stats(ds, port, stats);
+}
+
+static void mt753x_get_eth_ctrl_stats(struct dsa_switch *ds, int port,
+				      struct ethtool_eth_ctrl_stats *stats)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	if (priv->info->stats_ops->get_eth_ctrl_stats)
+		priv->info->stats_ops->get_eth_ctrl_stats(ds, port, stats);
+}
+
+static void mt753x_get_rmon_stats(struct dsa_switch *ds, int port,
+				  struct ethtool_rmon_stats *stats,
+				  const struct ethtool_rmon_hist_range **ranges)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	if (priv->info->stats_ops->get_rmon_stats)
+		priv->info->stats_ops->get_rmon_stats(ds, port, stats, ranges);
+}
+
 static int
 mt7530_set_ageing_time(struct dsa_switch *ds, unsigned int msecs)
 {
@@ -3209,6 +3300,7 @@ static int
 mt753x_setup(struct dsa_switch *ds)
 {
 	struct mt7530_priv *priv = ds->priv;
+	const struct mt7530_stats_ops *ops = priv->info->stats_ops;
 	int ret = priv->info->sw_setup(ds);
 	int i;
 
@@ -3233,9 +3325,9 @@ mt753x_setup(struct dsa_switch *ds)
 		mt7530_free_mdio_irq(priv);
 
 	if (!ret && priv->bus) {
-		mt7530_stats_refresh(priv);
+		ops->update(priv);
 		schedule_delayed_work(&priv->stats_work,
-				      MT7530_STATS_POLL_INTERVAL);
+				      msecs_to_jiffies(ops->poll_interval_ms));
 	}
 
 	return ret;
@@ -3420,13 +3512,13 @@ static const struct dsa_switch_ops mt7530_switch_ops = {
 	.teardown		= mt753x_teardown,
 	.preferred_default_local_cpu_port = mt753x_preferred_default_local_cpu_port,
 	.port_change_conduit	= mt753x_port_change_conduit,
-	.get_strings		= mt7530_get_strings,
-	.get_ethtool_stats	= mt7530_get_ethtool_stats,
-	.get_sset_count		= mt7530_get_sset_count,
-	.get_eth_mac_stats	= mt7530_get_eth_mac_stats,
-	.get_rmon_stats		= mt7530_get_rmon_stats,
-	.get_eth_ctrl_stats	= mt7530_get_eth_ctrl_stats,
-	.get_stats64		= mt7530_get_stats64,
+	.get_strings		= mt753x_get_strings,
+	.get_ethtool_stats	= mt753x_get_ethtool_stats,
+	.get_sset_count		= mt753x_get_sset_count,
+	.get_eth_mac_stats	= mt753x_get_eth_mac_stats,
+	.get_rmon_stats		= mt753x_get_rmon_stats,
+	.get_eth_ctrl_stats	= mt753x_get_eth_ctrl_stats,
+	.get_stats64		= mt753x_get_stats64,
 	.set_ageing_time	= mt7530_set_ageing_time,
 	.port_enable		= mt7530_port_enable,
 	.port_disable		= mt7530_port_disable,
@@ -3470,6 +3562,7 @@ const struct mt753x_info mt753x_table[] = {
 	[ID_MT7621] = {
 		.id = ID_MT7621,
 		.setup_tc = mt7530_setup_tc,
+		.stats_ops = &mt7530_stats_ops,
 		.setup_mdio = mt7530_setup_mdio,
 		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
@@ -3491,6 +3584,7 @@ const struct mt753x_info mt753x_table[] = {
 	[ID_MT7530] = {
 		.id = ID_MT7530,
 		.setup_tc = mt7530_setup_tc,
+		.stats_ops = &mt7530_stats_ops,
 		.setup_mdio = mt7530_setup_mdio,
 		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
@@ -3512,6 +3606,7 @@ const struct mt753x_info mt753x_table[] = {
 	[ID_MT7531] = {
 		.id = ID_MT7531,
 		.setup_tc = mt7530_setup_tc,
+		.stats_ops = &mt7530_stats_ops,
 		.setup_mdio = mt7530_setup_mdio,
 		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
@@ -3534,6 +3629,7 @@ const struct mt753x_info mt753x_table[] = {
 	[ID_MT7988] = {
 		.id = ID_MT7988,
 		.setup_tc = mt7530_setup_tc,
+		.stats_ops = &mt7530_stats_ops,
 		.setup_mdio = mt7530_setup_mdio,
 		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
@@ -3555,6 +3651,7 @@ const struct mt753x_info mt753x_table[] = {
 	[ID_EN7581] = {
 		.id = ID_EN7581,
 		.setup_tc = mt7530_setup_tc,
+		.stats_ops = &mt7530_stats_ops,
 		.setup_mdio = mt7530_setup_mdio,
 		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
@@ -3576,6 +3673,7 @@ const struct mt753x_info mt753x_table[] = {
 	[ID_AN7583] = {
 		.id = ID_AN7583,
 		.setup_tc = mt7530_setup_tc,
+		.stats_ops = &mt7530_stats_ops,
 		.setup_mdio = mt7530_setup_mdio,
 		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
@@ -3597,6 +3695,7 @@ const struct mt753x_info mt753x_table[] = {
 	[ID_EN7528] = {
 		.id = ID_EN7528,
 		.setup_tc = mt7530_setup_tc,
+		.stats_ops = &mt7530_stats_ops,
 		.setup_mdio = mt7530_setup_mdio,
 		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.phy_iac = MT7531_PHY_IAC,
diff --git a/drivers/net/dsa/mt7530.h b/drivers/net/dsa/mt7530.h
index 2c7fe588ebb6..d3329ee60134 100644
--- a/drivers/net/dsa/mt7530.h
+++ b/drivers/net/dsa/mt7530.h
@@ -862,6 +862,7 @@ struct mt753x_pcs {
  * @lpi_capabilities:	Speeds with supported transmit LPI
  * @pcs_ops:		Holding the pointer to the MAC PCS operations structure
  * @setup_tc:		Optional hardware traffic control operations
+ * @stats_ops:		Counter layout, readout and polling operations
  * @setup_mdio:		Register the internal MDIO bus and its interrupt source
  * @sw_setup:		Holding the handler to a device initialization
  * @phy_read_c22:	Holding the way reading PHY port using C22
@@ -882,6 +883,7 @@ struct mt753x_info {
 	u8 tag_len;
 	u8 cpu_vlan_egress;
 
+	const struct mt7530_stats_ops *stats_ops;
 	const struct phylink_mac_ops *phylink_mac_ops;
 	unsigned long lpi_capabilities;
 	const struct phylink_pcs_ops *pcs_ops;

-- 
2.53.0


