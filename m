Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797025027;
	b=Z6PhbTygzFyw7RZQslrQqcpP7h939n8ulYXVrhTdEWG7ymxtk0gsyVgwY5dRFpZzNZ/6
	 q2XpO7WKgQnQutoTIlZQ2Sp4Yd5Ro8yWlz15ErR3KuGWHxU/sF98OPDQIB+srvAO7WyXX
	 Vp5CopOVO3IRQZQhS0gx7q30hEa8npUVOzS1JXcw1GJ/UfKwKmisxoT2+1afGhR1iBdH/
	 OOR/EguhF8XMBwIfcdPbLSCpuAIeFMO0RQl9yAaQnLa2tqhjDkwEeI1yb3mG/ho57lztv
	 Nm1DoCyjFFzQ5WXnZKKW9NzAyND0K2jV6FsC4ahAA4s5Cu36nADoLQSr0ncfOdrrB+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025027;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BWcttV8nt/3t/c/PdrNw5l4NP5svsiqUaAzDhF9lGxc=;
	b=E0KMpqWfyESWJ64VuindELZGY5ezA07lI2+Y1Tsk5c8+UdN7L0Htvwx3NFKtvOpXlu+I
	 VMfiIZ4vg6Mc3aEVQ083+NFNUuze4UAqHH2ow1/Q7J8phzHPlyeXaDNWAPPgzviCOLuIL
	 OMZ8y3Z8JBipcLOcQeFWHEocXr+K+uEPF2kMnr1RW7NYs00lcbLtwZRjFH+Wm46uXKAr2
	 OG8IpL5yjCas0BSVBCicKUv4eFaXZ3QThw/8PYP5cmDOTUA2T6gjnIsMC6QSASYF8aFJA
	 zxWPkFnaEHpafEW9u2HQR/zkQhUw8l9jNuQG/w1GlBqVHW+aprH8QfS9x6A8I3KIjLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U92PGG6q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77082606A681;
	Fri, 11 Dec 2026 21:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U92PGG6q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797025027;
	b=DmCwk9gqNWCvI/0xLU4m9Y9HQ4J2QJSoL06eeaPcidwpBCopr+7Iq4W3UhdH9AIqXqWb
	 AX2LVCKW1nFghW/1tpW0ch9WNLhzw7j5nr/OellLC/CsRGaqoRn/p1TeWWEwJ/D6Z4GYr
	 3a3USH9VBFjFQZ9sp3xYm56bdc5Myiw4zNREmMkdYdGNbipn+Nxou/Ya1qu6MuPudUngj
	 X4sYrj2AgpH0HKWbYqhIg+ZSBnX2229/xsIPeuXeP8h78W0N2SbedKX7IuaQOxPGuElcW
	 VBwAYG/9zQ+Eu18n7FKAOw2IL3zwC/HSmUNDdymZDEse+nnNnMAgVnNU8OB4ANMZ/jA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797025027;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BWcttV8nt/3t/c/PdrNw5l4NP5svsiqUaAzDhF9lGxc=;
	b=ZabpXmI9cweOunv3z/uhiJNAZwiKb5oWMzd2umXn8sV0wNdYFr6upcZP8UdY4Bz/VU0d
	 jlZZ5Ty08pKL3AChSzFfmb5GUQQjEAZ+CD1PK+DoBZOC64M7aw4eNzEP6tF/lSzZlzfio
	 EOBnkXa6SGI6mhmr4OhYs8dyo9UtIJnM3+yoj4c9NeDR80dZu83aFZaVD//gHHxRWjpwD
	 VWKjef9NtTdxsfnGiXYirr/vIiVpVpawD65iWDgXgCjhRx5ZpwXzVlzP3lLdX/Pl+S1wg
	 AsW+Pb+jcJ/npxOCtt2OFDoypJTlhp4xypUNt5XtD60C8ngy1iXIRzFEbV7q3hlo1VQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 33E2E1F0156C;
	Fri, 11 Dec 2026 21:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797025027;
	bh=BWcttV8nt/3t/c/PdrNw5l4NP5svsiqUaAzDhF9lGxc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U92PGG6q/xDOE++rcAcYjPsGzo7sYxzC2OYwdvyOOd+mLI6SfBvu1dR60jPRV0wxb
	 QSYFaczFy80RL3N7df9LEyHx0DOswsZn/cLdsclgBv2jZqBQIDdAUPnFxnjd/xDAzz
	 CKfV5npukcZVC4eX5f1gBRgX1nCbVcZ1/0WolFggJbYFXUritN+tKsW8aATd5h/1LS
	 comxq7XJtJ8jlBwjQfHEY1Fr2jBMGaoqF+VJTrQNIW/RKVPF+c0NKlbWVy6XjXOkGT
	 M6jYDUNiD5hnisInZO1C7l6188YSZ8bcE4UpG756Hoz4q6MbgTmzzGGL7hlt/TUg6a
	 xv5o3ydfy0Ycg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63F4B52ADB;
	Fri, 11 Dec 2026 21:37:04 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 21:37:07 +0000
Subject: [PATCH RFC net-next v3 7/8] net: dsa: mt7530: separate counter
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
Message-Id: <20261211-mt7620-dsa-rfc-draft-20261208-v3-7-f01d00695875@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797025021; l=9523;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=9K/Ul742YBLaQj0nS4qZSBUWRBiT2UZfddgWH2qZ4vc=;
 b=G53Q9yf07tJfllK7CPXL4LUFi9vDYlhKqfGZSeeLQPf76txiI+uK0A0JL9tEefocorw/3M50m
 e2MYd5M7LZPAWkaPBW43k432qYja/UipDdiyVs3jxcp+vKMBnOtdTKc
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


