Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920033;
	b=F2fiA/1AGIS3uEuP2QqTofqEIvr99GrFnY+B0dEr2wfaQxYzAMNqLDzT0gCTlZcUOJqs
	 W6htx5co3Iqb+KZnmTtPEXHgaqKRAO6mNWW+7q0YSTqGW8DnftgkvXmFO8KkcxKqdNTg1
	 QZ7Nc3VtfePkk4Ae8ckVVJoO3tZ70MREakIcoiPL1o1eIdfvKuTgXYBm0pVnqrd36wa3/
	 bsIZLW0HzmMX0X5AWmhlImPjUgMfoCZ5u4KrL2aUCLU3OuopSHzHhbHyhWV6V3CKqlwKw
	 1ljF9ZX21YNvxOTGE/exeNDdDHeZQ/9YR1RHZf05z2VeMBjnGivTYmPn5MaBqBJkQrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920033;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BWcttV8nt/3t/c/PdrNw5l4NP5svsiqUaAzDhF9lGxc=;
	b=eCKsCfaeb2HlyWYxNXbM3vaGR06uYk9jNc2ooHD1//XhKgUOnUwPyFnhKpNN5DUGH7gY
	 OqDYCZ9sPDDy47OQl4EloiSWIlH6tp5TSqPdpUAiKNG+GIsKoV18uNrxyeoSfuIfdx6R9
	 gt4ULu+nQPJ0LCUVfAwOAZhfrN8MjuuoyyJLPGweNbnlAb0u0j3nPDliVI0A8BS+lPR67
	 yKg3tJvXXrxFdMiV8mf+1Q3yb3jtHxtZKLyAntdIYO+IteFFeFGA4st01wsDS6oxFhiY/
	 mY2FI3RjIE2VYfiMed6V8NdhZjywHdMa4J+SWmyGrTmNt11RIspLWxDkdqMu6ejf5Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I/P4k1Jp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA3B60A3802;
	Thu, 10 Dec 2026 16:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/P4k1Jp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796920033;
	b=Irc2FL/i5eYpZyA9zMWPYtCN+IqC9dSMwTeE7XM80vthT+xeseM19avKPG1/BtwwZypI
	 We/V37mfWU+zXQIZM7PlH/VzTLLVzS50BWDmW9PHugwcsGQEHa2iaUR8CzGQ/WgTMhqZL
	 TPjJzBj5mE7tcmGoXl8EnAeFunwAaHGKnlG5XaMyMEt8uOjoqBFokxf1+3f4JTMw5yEDt
	 dvUgtQjpt4lkbfxzCaHYm5K1eUxFXyqBwZGC4lFbE5K1gUhqDCGk0/rqTUJm+qgK2GcgF
	 XC4sL52IRM0J8rzoeqTeYjNdfRD1Qv3Qxpm0X3IoaqLLNt70heScbt1ib/5VJx4f77w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920033;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BWcttV8nt/3t/c/PdrNw5l4NP5svsiqUaAzDhF9lGxc=;
	b=deFkVVNWz58qcKzQuraqwIjZTY+zmc1GyYTtpkVu8vgc2TXgtjdSBz/FMM2hzmO6X6Tb
	 y7IyWMntS4ugdYVID09u/RgXeCZ5a2HocjFiXryS1Ub6BJEp9HDSNi0PM4rV7rrk7LiTB
	 ijTTFPlGmJOQSH/KiY17GkIblPB+jsZ1tZvgR9s7RHAn3z7WcUB6Ahg7j7EFlyC/Qb+rX
	 gl8ww3h1pAkxxit+oUy7nRHQJBl70mULDDP4FVD81xhpBXFKNWP1ybIKgHkN9402lVkhf
	 vPK1Nspn5Fm4GDlzrkdwyMr2d8t9hywVD4IYaLZNhFtitrEq4QnFFf8/eB0Bdi3sTxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 80DCB1F00A2D;
	Thu, 10 Dec 2026 16:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920033;
	bh=BWcttV8nt/3t/c/PdrNw5l4NP5svsiqUaAzDhF9lGxc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I/P4k1JpCJCqoUBnje5vSUI8kg5Q7122N31wjmZBDfezDxLca+lF7CMNGsxcVuCED
	 3Wuvx9WjXmUR0PYmddaDcxaUnIVLsmj3dGbEanpiMFC7bGUKy6QHrIS6f6Op3N9LU+
	 cz66PJitLDILVRmfdoXKZNNuyB2FZR++l+NuNqqKGGFnYEZbDaH/Jww8epdzSm52Sv
	 xqs46EOtPucHMh0ievqKGL4uXIz/yviNyxqwYgbrJos4jSaTGZ5YhKw+pgbDCchz7C
	 CVUwlEKvJeOn6xAjvr7+pGRF3UCFigrU6+u61kbikM/x587ADFdbRs2WPPQ86OgEZz
	 TfhATT6DqSA4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B3250521B8;
	Thu, 10 Dec 2026 16:27:10 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 16:27:13 +0000
Subject: [PATCH RFC net-next v2 7/8] net: dsa: mt7530: separate counter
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
Message-Id: <20261210-mt7620-dsa-rfc-draft-20261208-v2-7-18fc0c79bd05@gmail.com>
References: <20261210-mt7620-dsa-rfc-draft-20261208-v2-0-18fc0c79bd05@gmail.com>
In-Reply-To: <20261210-mt7620-dsa-rfc-draft-20261208-v2-0-18fc0c79bd05@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796920027; l=9523;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=9K/Ul742YBLaQj0nS4qZSBUWRBiT2UZfddgWH2qZ4vc=;
 b=tgiHxEsjwp7Crg3JUYQ1Z8Zxd+xcZArzEaILf0YJVMXIGSwWrYDQWZy835GR8KSvygUBcSrjl
 2xNHRqdDEbyDhuIAAIFRuc4Pmq7wb35wnVPOSeDGy2FKLjj5nW/2RJK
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


