Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683112;
	b=bh4vsYCtBYqyB1xVpwMy8q1wXXwNbpS91j0GXh/E0tK3ahG+Aw9VoTZL4Hz+tM85ZvVu
	 /FkPfn/kpvV3I1d5k/V2w9adj+V62+7VGm1wWgQ+4q0kB00OinA9EevDRFJNs+yMr/3jW
	 Un+x/6Xdk/0v+G+Be2EGLuZdlB3qaYcx7t6bxMAH9GG2m6RTSP5QvNHmZDSmEa77Ao3Yx
	 qCFUnjnA/jwwKEMV3GsR8zpeKVjURkflJqdt0JjGglVkjkOsPHw1AkgS53w5yaPuir69J
	 SOkCMvzEKbwELIfu7bzxTl44t7QHhAsC32wCVdNksAYrwGuF3xi2ez0opuTCtq7mGQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683112;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GxMZecDE+pYby3SjHKfCtW7/CYZ2bxcNkiZklUkDpQM=;
	b=A1bppG4AtVw3Ces136XTEXfQ/mw58UdEgoHmOm3mnhR7utXxLSgMQeU48MDXG+9quchk
	 Q0eQ03hlYkKWpklJDjhBKphFAxzlkdo70AzInmD11j3gJsBKTSVejBu29Q2HeX72IGNYm
	 VnP/Rce+ap6OqEj5mkUT1393CG+117xoHS+dwmB1v0RyUOEk6fY/La8aMaqPrWQPZ0mcK
	 lKX3DFC3NGRuZnNsVssdWCo1a3nt+lISXbwEIUU6sUGbUE0W62q8JYIt2aCnsyw5W+geL
	 HgEGxtj9zbmtVkeVuOZipEQJNIgGmZc6848EJWe8rM0Kr2AE10EcIJ0DZaZkVzA8Jvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.99
Received: from out28-99.mail.aliyun.com (out28-99.mail.aliyun.com [115.124.28.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E627F606A6A0;
	Thu, 31 Dec 2026 02:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E627F606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00899571-0.0017332-0.989271;FP=15166863608874814133|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.ka27s.o_1798683099;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.ka27s.o_1798683099 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 10:11:39 +0800
From: Kyle Switch <kyle.switch@motor-comm.com>
To: andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	mmyangfl@gmail.com,
	horms@kernel.org,
	linux@armlinux.org.uk,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	david.laight.linux@gmail.com,
	ming.xu@motor-comm.com,
	xiaolin.xu@motor-comm.com,
	jianmin.wang@motor-comm.com,
	wei.zhang@gl-inet.com,
	sijia.huang@gl-inet.com,
	robh@kernel.org,
	willemb@google.com,
	mail@tioan.org
Subject: [RFC v22 net-next 5/5] net: dsa: motorcomm: Add support for Motorcomm YT922x
Date: Thu, 31 Dec 2026 10:11:28 +0800
Message-Id: <20261231021128.399744-6-kyle.switch@motor-comm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231021128.399744-1-kyle.switch@motor-comm.com>
References: <20261231021128.399744-1-kyle.switch@motor-comm.com>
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

Add support for the Motorcomm YT922x family of Ethernet switches,
which includes the YT9224 and YT9228. This patch only adds support
for the YT9224; YT9228 is not supported yet.

This adds basic support for a working DSA switch, including
.port_setup, .setup, .phylink_get_caps and .get_tag_protocol,
tear_down, mtu.
Alongside the YT9224-specific additions, this touches shared yt921x
code, so the blast radius on the existing YT921x path is called out
below.

New functionality:
- Add basic dsa_switch_ops for the YT9224.
- Implement a full phylink_mac_ops set (mac_config, mac_link_up,
  mac_link_down, mac_select_pcs).
- Add a new PCS driver in pcs-922x.c supporting SGMII, 1000BASE-X,
  2500BASE-X, 100BASE-FX and USXGMII.
- Add two MDIO helpers, yt921x_intif_ext_read() and
  yt921x_intif_ext_write().

Shared code changes (also used by the YT921x path):
- Add YT921X_SPEED_5000 to the yt921x_speed enum and a SPEED_5000
  case in ethtool_speed_to_yt921x().
- Add an early return for YT9224 in yt921x_chip_detect(), skipping
  the CHIP_MODE, EXTMODE.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
---
 MAINTAINERS                          |   2 +-
 drivers/net/dsa/motorcomm/Kconfig    |   7 +-
 drivers/net/dsa/motorcomm/Makefile   |   1 +
 drivers/net/dsa/motorcomm/chip.c     | 586 ++++++++++++++++++++++++++-
 drivers/net/dsa/motorcomm/chip.h     | 108 ++++-
 drivers/net/dsa/motorcomm/mdio_bus.c |  33 ++
 drivers/net/dsa/motorcomm/mdio_bus.h |   4 +
 drivers/net/dsa/motorcomm/pcs-922x.c | 336 +++++++++++++++
 drivers/net/dsa/motorcomm/pcs.h      |   1 +
 9 files changed, 1071 insertions(+), 7 deletions(-)
 create mode 100644 drivers/net/dsa/motorcomm/pcs-922x.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 5be07c204d89..2fa33a2867f6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19021,7 +19021,7 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/net/motorcomm,yt8xxx.yaml
 F:	drivers/net/phy/motorcomm.c
 
-MOTORCOMM YT921X ETHERNET SWITCH DRIVER
+MOTORCOMM YT921X AND YT922X ETHERNET SWITCH DRIVER
 M:	David Yang <mmyangfl@gmail.com>
 M:	Kyle Switch <kyle.switch@motor-comm.com>
 L:	netdev@vger.kernel.org
diff --git a/drivers/net/dsa/motorcomm/Kconfig b/drivers/net/dsa/motorcomm/Kconfig
index 79cdd79a1fd2..648c49d6c527 100644
--- a/drivers/net/dsa/motorcomm/Kconfig
+++ b/drivers/net/dsa/motorcomm/Kconfig
@@ -1,11 +1,12 @@
 # SPDX-License-Identifier: GPL-2.0-only
 config NET_DSA_YT921X
-	tristate "Motorcomm YT9215 ethernet switch chip support"
+	tristate "Motorcomm YT9215 and YT9224 ethernet switch chip support"
 	select NET_DSA_TAG_YT921X
+	select NET_DSA_TAG_YT922X
 	select NET_IEEE8021Q_HELPERS if DCB
 	help
-	  This enables support for the Motorcomm YT9215 ethernet switch
-	  chip.
+	  This enables support for the Motorcomm YT9215 and YT9224
+	  ethernet switch chip.
 
 config NET_DSA_YT921X_LEDS
 	bool "LED support for Motorcomm YT9215"
diff --git a/drivers/net/dsa/motorcomm/Makefile b/drivers/net/dsa/motorcomm/Makefile
index 0b31d815ce43..733afff04ae7 100644
--- a/drivers/net/dsa/motorcomm/Makefile
+++ b/drivers/net/dsa/motorcomm/Makefile
@@ -5,6 +5,7 @@ yt921x-$(CONFIG_NET_DSA_YT921X_LEDS) += leds.o
 yt921x-objs += devlink.o
 yt921x-objs += mdio_bus.o
 yt921x-objs += mib.o
+yt921x-objs += pcs-922x.o
 yt921x-objs += pcs-921x.o
 yt921x-objs += smi.o
 yt921x-objs += tc.o
diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 057459660183..da99dc438afb 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 /*
- * Driver for Motorcomm YT921x Switch
+ * Driver for Motorcomm YT921x and YT922x Switch
  *
  * Should work on YT9213/YT9214/YT9215/YT9218, but only tested on YT9215+SGMII,
  * be sure to do your own checks before porting to another chip.
@@ -85,6 +85,13 @@ static const struct yt921x_info yt921x_infos[] = {
 		BIT(8) | BIT(9),
 		BIT(8) | BIT(9),
 	},
+	{
+		"YT9224", YT9224_MAJOR, 0, 0,
+		YT92XX_MODE_YT922X,
+		GENMASK(7, 4),
+		0,
+		BIT(8) | BIT(0),
+	},
 	{}
 };
 
@@ -2287,6 +2294,16 @@ static int yt921x_chip_detect(struct yt921x_priv *priv)
 		return -ENODEV;
 	}
 
+	if (!is_extmode_check(major)) {
+		dev_info(dev,
+			 "Motorcomm %s ethernet switch, chipid: 0x%x\n",
+			 info->name, chipid);
+		priv->info = info;
+		priv->series = &yt92xx_series_table[info->series_mode];
+
+		return 0;
+	}
+
 	res = yt921x_reg_read(priv, YT921X_CHIP_MODE, &mode);
 	if (res)
 		return res;
@@ -2697,6 +2714,558 @@ static const struct dsa_switch_ops yt921x_dsa_switch_ops = {
 	.setup			= yt921x_dsa_setup,
 };
 
+static int yt922x_port_down(struct yt921x_priv *priv, int port)
+{
+	u32 mask;
+	u32 data;
+	int res;
+
+	/* mac force down */
+	mask = YT922X_PORT_LINK | YT922X_PORT_RX_MAC_EN |
+	YT922X_PORT_TX_MAC_EN | YT922X_PORT_LINK_AN;
+	res = yt921x_reg_clear_bits(priv, YT922X_PORTn_CTRL(port), mask);
+	if (res)
+		return res;
+	/*
+	 * Need force op to make soft configuration effective.
+	 * FORCE_OP is write-1-to-trigger and self-clearing.
+	 */
+	res = yt921x_reg_read(priv, YT922X_PORTn_CTRL(port), &data);
+	if (res)
+		return res;
+	data |= YT922X_PORT_FORCE_OP;
+	res = yt921x_reg_write(priv, YT922X_PORTn_CTRL(port), data);
+	if (res)
+		return res;
+
+	return 0;
+}
+
+static void
+yt922x_phylink_mac_link_down(struct phylink_config *config, unsigned int mode,
+			     phy_interface_t interface)
+{
+	struct dsa_port *dp = dsa_phylink_to_port(config);
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(dp->ds);
+	int port = dp->index;
+	int res;
+
+	mutex_lock(&priv->reg_lock);
+	res = yt922x_port_down(priv, port);
+	mutex_unlock(&priv->reg_lock);
+
+	if (res)
+		dev_err(dp->ds->dev, "Failed to %s port %d: %i\n", "bring down",
+			port, res);
+}
+
+static int
+yt922x_port_up(struct yt921x_priv *priv, int port, unsigned int mode,
+	       phy_interface_t interface, int speed, int duplex,
+	       bool tx_pause, bool rx_pause)
+{
+	struct yt921x_port *pp = &priv->ports[port];
+	int ps = ethtool_speed_to_yt921x(speed);
+	u32 mask;
+	u32 data;
+	u32 ctrl;
+	int res;
+
+	if (ps == YT921X_SPEED_INVALID)
+		return -EINVAL;
+
+	mask = YT922X_PORT_SPEED_M | YT922X_PORT_TX_MAC_EN |
+	       YT922X_PORT_RX_MAC_EN | YT922X_PORT_TX_PAUSE |
+	       YT922X_PORT_RX_PAUSE | YT922X_PORT_DUPLEX_FULL |
+	       YT922X_PORT_LINK_AN | YT922X_PORT_CFG_RX_EN |
+	       YT922X_PORT_CFG_TX_EN | YT922X_PORT_LINK;
+
+	ctrl = YT921X_PORT_SPEED(ps);
+
+	if (duplex == DUPLEX_FULL)
+		ctrl |= YT922X_PORT_DUPLEX_FULL;
+	if (tx_pause)
+		ctrl |= YT922X_PORT_TX_PAUSE;
+	if (rx_pause)
+		ctrl |= YT922X_PORT_RX_PAUSE;
+	ctrl |= YT922X_PORT_RX_MAC_EN | YT922X_PORT_TX_MAC_EN |
+			YT922X_PORT_CFG_TX_EN | YT922X_PORT_CFG_RX_EN |
+			YT922X_PORT_LINK;
+
+	/* Link auto-negotiation: enable LINK_AN as long as inband is true */
+	if (pp->inband && pp->serdes)
+		ctrl |= YT922X_PORT_LINK_AN;
+
+	res = yt921x_reg_update_bits(priv, YT922X_PORTn_CTRL(port), mask, ctrl);
+	if (res)
+		return res;
+
+	/* force op */
+	res = yt921x_reg_read(priv, YT922X_PORTn_CTRL(port), &data);
+	if (res)
+		return res;
+	data |= YT922X_PORT_FORCE_OP;
+	res = yt921x_reg_write(priv, YT922X_PORTn_CTRL(port), data);
+	if (res)
+		return res;
+
+	return 0;
+}
+
+static void
+yt922x_phylink_mac_link_up(struct phylink_config *config,
+			   struct phy_device *phydev, unsigned int mode,
+			   phy_interface_t interface, int speed, int duplex,
+			   bool tx_pause, bool rx_pause)
+{
+	struct dsa_port *dp = dsa_phylink_to_port(config);
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(dp->ds);
+	int port = dp->index;
+	int res;
+
+	mutex_lock(&priv->reg_lock);
+	res = yt922x_port_up(priv, port, mode, interface, speed, duplex,
+			     tx_pause, rx_pause);
+	mutex_unlock(&priv->reg_lock);
+
+	if (res)
+		dev_err(dp->ds->dev, "Failed to %s port %d: %i\n", "bring up",
+			port, res);
+}
+
+static int
+yt922x_port_config(struct yt921x_priv *priv, int port, unsigned int mode,
+		   phy_interface_t interface)
+{
+	struct device *dev = yt921x_priv_to_device(priv);
+	const struct yt921x_info *info = priv->info;
+	struct yt921x_port *pp = &priv->ports[port];
+
+	if (BIT(port) & info->internal_mask) {
+		if (interface != PHY_INTERFACE_MODE_INTERNAL)
+			goto err;
+		return 0;
+	}
+
+	switch (interface) {
+	/* SERDES */
+	case PHY_INTERFACE_MODE_SGMII:
+	case PHY_INTERFACE_MODE_100BASEX:
+	case PHY_INTERFACE_MODE_1000BASEX:
+	case PHY_INTERFACE_MODE_2500BASEX:
+	case PHY_INTERFACE_MODE_USXGMII:
+		if (!(BIT(port) & info->serdes_mask))
+			goto err;
+		pp->serdes = true;
+		break;
+	default:
+		goto err;
+	}
+
+	return 0;
+
+err:
+	dev_err(dev, "Wrong mode %d on port %d\n", interface, port);
+	return -EINVAL;
+}
+
+static void
+yt922x_phylink_mac_config(struct phylink_config *config, unsigned int mode,
+			  const struct phylink_link_state *state)
+{
+	struct dsa_port *dp = dsa_phylink_to_port(config);
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(dp->ds);
+	int port = dp->index;
+	int res;
+
+	mutex_lock(&priv->reg_lock);
+	res = yt922x_port_config(priv, port, mode, state->interface);
+	mutex_unlock(&priv->reg_lock);
+
+	if (res)
+		dev_err(dp->ds->dev, "Failed to %s port %d: %i\n", "config",
+			port, res);
+}
+
+static struct phylink_pcs *
+yt922x_phylink_mac_select_pcs(struct phylink_config *config,
+			      phy_interface_t interface)
+{
+	struct dsa_port *dp = dsa_phylink_to_port(config);
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(dp->ds);
+	const struct yt921x_info *info = priv->info;
+	int port = dp->index;
+
+	if (!(BIT(port) & info->serdes_mask))
+		return NULL;
+
+	switch (interface) {
+	case PHY_INTERFACE_MODE_SGMII:
+	case PHY_INTERFACE_MODE_100BASEX:
+	case PHY_INTERFACE_MODE_1000BASEX:
+	case PHY_INTERFACE_MODE_2500BASEX:
+	case PHY_INTERFACE_MODE_USXGMII:
+		return &priv->ports[port].pcs;
+	default:
+		return NULL;
+	}
+}
+
+static const struct phylink_mac_ops yt922x_phylink_mac_ops = {
+	.mac_select_pcs = yt922x_phylink_mac_select_pcs,
+	.mac_link_down = yt922x_phylink_mac_link_down,
+	.mac_link_up = yt922x_phylink_mac_link_up,
+	.mac_config = yt922x_phylink_mac_config,
+};
+
+static enum dsa_tag_protocol
+yt922x_dsa_get_tag_protocol(struct dsa_switch *ds, int port,
+			    enum dsa_tag_protocol m)
+{
+	return DSA_TAG_PROTO_YT922X;
+}
+
+static void
+yt922x_dsa_phylink_get_caps(struct dsa_switch *ds, int port,
+			    struct phylink_config *config)
+{
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	const struct yt921x_info *info = priv->info;
+
+	config->mac_capabilities = MAC_ASYM_PAUSE | MAC_SYM_PAUSE |
+				   MAC_10 | MAC_100 | MAC_1000;
+
+	if (info->internal_mask & BIT(port)) {
+		/* port 4 to port 7, internal utp */
+		__set_bit(PHY_INTERFACE_MODE_INTERNAL,
+			  config->supported_interfaces);
+		config->mac_capabilities |= MAC_2500FD;
+	}
+	if (info->serdes_mask & BIT(port)) {
+		/* serdes */
+		__set_bit(PHY_INTERFACE_MODE_SGMII,
+			  config->supported_interfaces);
+		__set_bit(PHY_INTERFACE_MODE_100BASEX,
+			  config->supported_interfaces);
+		__set_bit(PHY_INTERFACE_MODE_1000BASEX,
+			  config->supported_interfaces);
+		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
+			  config->supported_interfaces);
+		config->mac_capabilities |= MAC_2500FD;
+		__set_bit(PHY_INTERFACE_MODE_USXGMII,
+			  config->supported_interfaces);
+		config->mac_capabilities |= MAC_5000FD;
+		config->mac_capabilities |= MAC_10000FD;
+	}
+}
+
+static int yt922x_port_setup(struct yt921x_priv *priv, int port)
+{
+	struct dsa_switch *ds = &priv->ds;
+	u32 mask;
+	u32 ctrl;
+	int res;
+
+	/* enable user port isolation and disable fdb learning */
+	ctrl = ~priv->cpu_ports_mask;
+	res = yt921x_reg_write(priv, YT922X_PORTn_ISOLATION(port), ctrl);
+	if (res)
+		return res;
+
+	mask = YT922X_PORT_LEARN_DIS;
+	res = yt921x_reg_set_bits(priv, YT922X_PORTn_LEARN(port), mask);
+	if (res)
+		return res;
+
+	if (dsa_is_cpu_port(ds, port)) {
+		ctrl = ~(u32)0;
+		res = yt921x_reg_write(priv, YT922X_PORTn_ISOLATION(port),
+				       ctrl);
+		if (res)
+			return res;
+	}
+
+	return 0;
+}
+
+static int yt922x_dsa_port_setup(struct dsa_switch *ds, int port)
+{
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	int res;
+
+	mutex_lock(&priv->reg_lock);
+	res = yt922x_port_setup(priv, port);
+	mutex_unlock(&priv->reg_lock);
+
+	return res;
+}
+
+static int yt922x_dsa_port_change_mtu(struct dsa_switch *ds, int port,
+				      int new_mtu)
+{
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	struct dsa_port *dp = dsa_to_port(ds, port);
+	int frame_size;
+	int data;
+	int res;
+
+	/*
+	 * Since the configuration is global, the current setting
+	 * applies to all ports, and the frame size is calculated
+	 * on the CPU port.
+	 */
+	if (!dsa_port_is_cpu(dp))
+		return 0;
+
+	frame_size = new_mtu + ETH_HLEN + ETH_FCS_LEN + YT921X_TAG_LEN;
+
+	/*
+	 * frame_size must be a multiple of 1024.
+	 * If it's not a multiple of 1024, round up to the next
+	 * multiple of 1024.
+	 */
+	if ((frame_size % 1024) != 0)
+		frame_size = roundup(frame_size, 1024);
+
+	if (frame_size > YT921X_FRAME_SIZE_MAX)
+		return -EINVAL;
+
+	if (frame_size <= YT922X_FRAME_SIZE_MIN)
+		frame_size = YT922X_FRAME_SIZE_MIN;
+
+	mutex_lock(&priv->reg_lock);
+	res = yt921x_reg_update_bits(priv,
+				     YT922X_JUMBO_CTRL_REG,
+				     YT922X_JUMBO_SIZE_M,
+				     YT922X_JUMBO_SIZE(frame_size));
+	if (res)
+		goto out;
+
+	/* bit4: means the configuration has taken effect */
+	data = ((frame_size / 1024) - 2) | (1 << 4);
+	res = yt921x_reg_update_bits(priv,
+				     YT922X_XGMAC_SDS0_WATCHDOG_REG,
+				     YT922X_XGMAC_WDOG_M,
+				     YT922X_XGMAC_WDOG(data));
+	if (res)
+		goto out;
+
+	res = yt921x_reg_update_bits(priv,
+				     YT922X_XGMAC_SDS1_WATCHDOG_REG,
+				     YT922X_XGMAC_WDOG_M,
+				     YT922X_XGMAC_WDOG(data));
+	if (res)
+		goto out;
+
+	res = yt921x_reg_update_bits(priv,
+				     YT922X_GAC_GLOBAL_REG,
+				     YT922X_GMAC_GLOBAL_M,
+				     YT922X_GMAC_GLOBAL(frame_size));
+	if (res)
+		goto out;
+
+out:
+	mutex_unlock(&priv->reg_lock);
+	return res;
+}
+
+static int yt922x_cpu_tag_mode_set_8b(struct yt921x_priv *priv)
+{
+	u32 val;
+	u32 val1;
+	int res;
+
+	/* cpu tag mode set to 8b */
+	res = yt921x_reg_read(priv, YT922X_CPU_TAG_RX_CTRL, &val);
+	if (res)
+		return res;
+	res = yt921x_reg_read(priv, YT922X_CPU_TAG_TX_CTRL, &val1);
+	if (res)
+		return res;
+	val &= ~YT922X_CPU_TAG_RX_MODE;
+	val1 &= ~YT922X_CPU_TAG_TX_MODE;
+	val1 &= ~YT922X_CPU_TAG_TX_TYPE;
+	res = yt921x_reg_write(priv, YT922X_CPU_TAG_RX_CTRL, val);
+	if (res)
+		return res;
+	res = yt921x_reg_write(priv, YT922X_CPU_TAG_TX_CTRL, val1);
+	if (res)
+		return res;
+
+	return 0;
+}
+
+static int yt922x_cpu_port_set(struct yt921x_priv *priv)
+{
+	struct dsa_switch *ds = &priv->ds;
+	u32 ctrl;
+	int res;
+
+	/* cpu tag mode */
+	res = yt922x_cpu_tag_mode_set_8b(priv);
+	if (res)
+		return res;
+
+	/* Enable DSA */
+	priv->cpu_ports_mask = dsa_cpu_ports(ds);
+	if (!priv->cpu_ports_mask)
+		return -EINVAL;
+	ctrl = YT921X_EXT_CPU_PORT_TAG_EN | YT921X_EXT_CPU_PORT_PORT_EN |
+	       YT921X_EXT_CPU_PORT_PORT(__ffs(priv->cpu_ports_mask));
+	res = yt921x_reg_write(priv, YT921X_EXT_CPU_PORT, ctrl);
+	if (res)
+		return res;
+
+	/* Setup software switch */
+	ctrl = YT922X_CPU_COPY_TO_EXT_CPU;
+	res = yt921x_reg_write(priv, YT922X_CPU_COPY, ctrl);
+	if (res)
+		return res;
+
+	return res;
+}
+
+static int yt922x_chip_setup_dsa(struct yt921x_priv *priv)
+{
+	unsigned long cpu_ports_mask;
+	u32 ctrl;
+	int port;
+	int res;
+	int i;
+
+	/* cpu port set */
+	res = yt922x_cpu_port_set(priv);
+	if (res)
+		return res;
+
+	ctrl = GENMASK_U32(8, 0);
+	res = yt921x_reg_write(priv, YT922X_FILTER_UNK_UCAST, ctrl);
+	if (res)
+		return res;
+
+	ctrl = 0;
+	for (i = 0; i < priv->series->max_ports; i++)
+		ctrl |= YT922X_ACT_UNK_ACTn_TRAP(i);
+	cpu_ports_mask = priv->cpu_ports_mask;
+	for_each_set_bit(port, &cpu_ports_mask, priv->series->max_ports) {
+		ctrl &= ~YT922X_ACT_UNK_ACTn_M(port);
+		ctrl |= YT922X_ACT_UNK_ACTn_DROP(port);
+	}
+	res = yt921x_reg_write(priv, YT922X_ACT_UNK_UCAST, ctrl);
+	if (res)
+		return res;
+	res = yt921x_reg_write(priv, YT922X_ACT_UNK_MCAST, ctrl);
+	if (res)
+		return res;
+
+	return 0;
+}
+
+static int yt922x_chip_setup(struct yt921x_priv *priv)
+{
+	u32 ctrl;
+	int res;
+
+	ctrl = YT922X_FUNC_MIB | YT922X_FUNC_ACL;
+	res = yt921x_reg_set_bits(priv, YT921X_FUNC, ctrl);
+	if (res)
+		return res;
+
+	res = yt922x_chip_setup_dsa(priv);
+	if (res)
+		return res;
+
+	return 0;
+}
+
+static void yt922x_pcs_setup(struct dsa_switch *ds)
+{
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	const struct yt921x_info *info = priv->info;
+	unsigned long mask;
+	int port;
+
+	mask = info->serdes_mask;
+	for_each_set_bit(port, &mask, priv->series->max_ports) {
+		struct yt921x_port *pp = &priv->ports[port];
+
+		pp->pcs.ops = &yt922x_phylink_pcs_ops;
+		pp->pcs.poll = true;
+
+		__set_bit(PHY_INTERFACE_MODE_SGMII,
+			  pp->pcs.supported_interfaces);
+		__set_bit(PHY_INTERFACE_MODE_100BASEX,
+			  pp->pcs.supported_interfaces);
+		__set_bit(PHY_INTERFACE_MODE_1000BASEX,
+			  pp->pcs.supported_interfaces);
+		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
+			  pp->pcs.supported_interfaces);
+		__set_bit(PHY_INTERFACE_MODE_USXGMII,
+			  pp->pcs.supported_interfaces);
+	}
+}
+
+static int yt922x_dsa_setup(struct dsa_switch *ds)
+{
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	struct device *dev = yt921x_priv_to_device(priv);
+	struct device_node *np = dev->of_node;
+	struct device_node *child;
+	int res;
+
+	mutex_lock(&priv->reg_lock);
+	res = yt921x_chip_reset(priv);
+	mutex_unlock(&priv->reg_lock);
+	if (res)
+		return res;
+
+	/* Register the internal mdio bus. */
+	child = of_get_child_by_name(np, "mdio");
+	if (child) {
+		res = yt921x_mbus_int_init(priv, child);
+		of_node_put(child);
+		if (res)
+			goto err;
+	}
+
+	mutex_lock(&priv->reg_lock);
+	res = yt922x_chip_setup(priv);
+	mutex_unlock(&priv->reg_lock);
+	if (res)
+		goto err;
+
+	/* switch sds pcs setup */
+	yt922x_pcs_setup(ds);
+
+	return 0;
+
+err:
+	if (priv->mbus_int)
+		yt921x_mbus_int_cleanup(priv);
+	return res;
+}
+
+static void yt922x_dsa_teardown(struct dsa_switch *ds)
+{
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+
+	if (priv->mbus_int)
+		yt921x_mbus_int_cleanup(priv);
+}
+
+static const struct dsa_switch_ops yt922x_dsa_switch_ops = {
+	/* port */
+	.get_tag_protocol = yt922x_dsa_get_tag_protocol,
+	.phylink_get_caps = yt922x_dsa_phylink_get_caps,
+	.port_setup  = yt922x_dsa_port_setup,
+	/* mtu */
+	.port_max_mtu = yt921x_dsa_port_max_mtu,
+	.port_change_mtu = yt922x_dsa_port_change_mtu,
+	/* chip */
+	.setup   = yt922x_dsa_setup,
+	.teardown	= yt922x_dsa_teardown,
+};
+
 static const struct yt92xx_series yt92xx_series_table[] = {
 	[YT92XX_MODE_YT921X] = {
 		.name = "YT921x",
@@ -2709,6 +3278,17 @@ static const struct yt92xx_series yt92xx_series_table[] = {
 		.switch_ops = &yt921x_dsa_switch_ops,
 		.mac_ops = &yt921x_phylink_mac_ops
 	},
+	[YT92XX_MODE_YT922X] = {
+		.name = "YT922x",
+		.max_ports = YT922X_PORT_NUM,
+		.num_lag_ids = YT922X_LAG_NUM,
+		.ageing_time_min = 1U * YT922X_AGEING_TIME_UNIT,
+		.ageing_time_max = U16_MAX * YT922X_AGEING_TIME_UNIT,
+		.dscp_prio_mapping_is_global = true,
+		.assisted_learning_on_cpu_port = true,
+		.switch_ops = &yt922x_dsa_switch_ops,
+		.mac_ops = &yt922x_phylink_mac_ops,
+	},
 };
 
 static int yt92xx_register_switch(struct dsa_switch *ds)
@@ -2833,6 +3413,7 @@ static int yt921x_mdio_probe(struct mdio_device *mdiodev)
 
 static const struct of_device_id yt921x_of_match[] = {
 	{ .compatible = "motorcomm,yt9215" },
+	{ .compatible = "motorcomm,yt9224" },
 	{}
 };
 MODULE_DEVICE_TABLE(of, yt921x_of_match);
@@ -2850,5 +3431,6 @@ static struct mdio_driver yt921x_mdio_driver = {
 mdio_module_driver(yt921x_mdio_driver);
 
 MODULE_AUTHOR("David Yang <mmyangfl@gmail.com>");
-MODULE_DESCRIPTION("Driver for Motorcomm YT921x Switch");
+MODULE_AUTHOR("Kyle Switch <kyle.switch@motor-comm.com>");
+MODULE_DESCRIPTION("Driver for Motorcomm YT921x and YT922x Switch");
 MODULE_LICENSE("GPL");
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index 519dfd627e28..0e45773a4635 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -119,6 +119,7 @@ enum yt921x_speed {
 	YT921X_SPEED_1000,
 	YT921X_SPEED_10000,
 	YT921X_SPEED_2500,
+	YT921X_SPEED_5000,
 	YT921X_SPEED_INVALID
 };
 
@@ -433,6 +434,7 @@ enum yt921x_fdb_entry_status {
 
 #define YT9215_MAJOR	0x9002
 #define YT9218_MAJOR	0x9001
+#define YT9224_MAJOR	0x9004
 
 /* required for a hard reset */
 #define YT921X_RST_DELAY_US	10000
@@ -452,6 +454,102 @@ enum yt921x_fdb_entry_status {
 
 #define YT921X_NAME	"yt921x"
 
+/* yt922x register lists */
+#define YT92XX_PAGE_SELECT	0x1e
+#define YT92XX_PAGE		0x1f
+
+/* Define top ext addr for yt922x */
+#define YT922X_COMMON_EXT_PHYADDR 9
+
+#define YT922X_PORT_NUM			9
+
+#define YT922X_FRAME_SIZE_MIN     0x800
+
+/* FDB */
+#define YT922X_AGEING_TIME_UNIT 6000U
+
+/* LAG group number */
+#define YT922X_LAG_NUM			4
+
+/* CTRL: force op to make soft configuration effective */
+#define YT922X_PORTn_CTRL(port)		(0x80080 + 4 * (port))
+#define  YT922X_PORT_FORCE_OP			BIT(14)
+#define  YT922X_PORT_CFG_TX_EN			BIT(13)
+#define  YT922X_PORT_CFG_RX_EN			BIT(12)
+#define  YT922X_PORT_FC_AN			BIT(11)
+#define  YT922X_PORT_LINK_AN			BIT(10)  /* CTRL: auto negotiation */
+#define  YT922X_PORT_LINK			BIT(9)  /* CTRL: link status */
+#define  YT922X_PORT_HALF_PAUSE			BIT(8)  /* Half-duplex back pressure mode */
+#define  YT922X_PORT_DUPLEX_FULL		BIT(7)
+#define  YT922X_PORT_RX_PAUSE			BIT(6)
+#define  YT922X_PORT_TX_PAUSE			BIT(5)
+#define  YT922X_PORT_RX_MAC_EN			BIT(4)
+#define  YT922X_PORT_TX_MAC_EN			BIT(3)
+#define  YT922X_PORT_SPEED_M			GENMASK(2, 0)
+#define YT922X_PORT_SDS		0x400
+#define  YT922X_SERDES_MODE_M			GENMASK(6, 4)
+#define   YT922X_SERDES_MODE(x)				FIELD_PREP(YT922X_SERDES_MODE_M, (x))
+#define YT922X_SERDES_MODE_SGMII	YT922X_SERDES_MODE(0)
+#define YT922X_SERDES_MODE_REVSGMII	YT922X_SERDES_MODE(1)
+#define YT922X_SERDES_MODE_1000BASEX	YT922X_SERDES_MODE(2)
+#define YT922X_SERDES_MODE_100BASEX	YT922X_SERDES_MODE(3)
+#define YT922X_SERDES_MODE_2500BASEX	YT922X_SERDES_MODE(4)
+#define YT922X_SERDES_MODE_USXGMII	YT922X_SERDES_MODE(6)
+
+#define YT922X_PCS_LINK_CTRL		0x11
+#define YT922X_PCS_LINK_STATUS		BIT(10)
+#define YT922X_PCS_AN_COMPLETE		BIT(11)
+
+#define YT922X_PCS_WRITE_PROTECT    0x4be
+#define YT922X_PORTn_ISOLATION(port)	(0x180d80 + 0x4 * (port))
+#define YT922X_PORTn_LEARN(port)	(0x180300 + 4 * (port))
+#define  YT922X_PORT_LEARN_DIS			BIT(18)
+#define  YT922X_FUNC_ACL			BIT(5)
+#define  YT922X_FUNC_MIB			BIT(4)
+
+#define YT922X_FILTER_UNK_UCAST		0x180ec8
+#define YT922X_ACT_UNK_UCAST		0x180ed8
+#define YT922X_ACT_UNK_MCAST		0x180ee0
+#define  YT922X_ACT_UNK_MCAST_BYPASS_DROP_PIM	BIT(22)
+#define  YT922X_ACT_UNK_MCAST_BYPASS_DROP_MLD	BIT(21)
+#define  YT922X_ACT_UNK_MCAST_BYPASS_DROP_IGMP	BIT(20)
+#define  YT922X_ACT_UNK_ACTn_M(port)			GENMASK(2 * (port) + 1, 2 * (port))
+#define  YT922X_ACT_UNK_ACTn(port, x)			((x) << (2 * (port)))
+#define  YT922X_ACT_UNK_ACTn_FORWARD(port)		YT922X_ACT_UNK_ACTn(port, 0)  /* flood */
+#define  YT922X_ACT_UNK_ACTn_DROP(port)			YT922X_ACT_UNK_ACTn(port, 1)  /* discard */
+#define  YT922X_ACT_UNK_ACTn_TRAP(port)			YT922X_ACT_UNK_ACTn(port, 3)  /* steer to CPU */
+
+#define YT922X_CPU_COPY			0x181100
+#define  YT922X_CPU_COPY_TO_INT_CPU		BIT(1)
+#define  YT922X_CPU_COPY_TO_EXT_CPU		BIT(0)
+#define YT922X_CPU_TAG_RX_CTRL		0x80504
+#define  YT922X_CPU_TAG_RX_MODE			BIT(0)
+#define YT922X_CPU_TAG_TX_CTRL		0x100710
+#define  YT922X_CPU_TAG_TX_TYPE		BIT(0)
+#define  YT922X_CPU_TAG_TX_MODE		BIT(1)
+#define  YT922X_CPU_TAG_TX_CTAG_OP	BIT(2)
+#define  YT922X_CPU_TAG_TX_STAG_OP	BIT(3)
+
+/* MTU */
+#define YT922X_JUMBO_CTRL_REG		0x210228
+#define  YT922X_JUMBO_SIZE_M			GENMASK(15, 0)
+#define   YT922X_JUMBO_SIZE(x)				FIELD_PREP(YT922X_JUMBO_SIZE_M, (x))
+#define YT922X_XGMAC_SDS0_WATCHDOG_REG	0xd0008
+#define YT922X_XGMAC_SDS1_WATCHDOG_REG	0xd0808
+#define  YT922X_XGMAC_WDOG_M			GENMASK(4, 0)
+#define   YT922X_XGMAC_WDOG(x)				FIELD_PREP(YT922X_XGMAC_WDOG_M, (x))
+#define YT922X_GAC_GLOBAL_REG		0x80580
+#define	 YT922X_GMAC_GLOBAL_M			GENMASK(31, 18)
+#define   YT922X_GMAC_GLOBAL(x)				FIELD_PREP(YT922X_GMAC_GLOBAL_M, (x))
+
+enum yt922x_phy_reg_type {
+	YT922X_PHY_REG_TYPE_COMMON_EXT,
+	YT922X_PHY_REG_TYPE_SDS_COMMON_EXT,
+	YT922X_PHY_REG_TYPE_MII,
+	YT922X_PHY_REG_TYPE_EXT,
+	YT922X_PHY_REG_TYPE_MAX
+};
+
 struct yt921x_port {
 	unsigned char index;
 
@@ -489,6 +587,7 @@ struct yt921x_reg_ops {
 
 enum yt92xx_mode {
 	YT92XX_MODE_YT921X,
+	YT92XX_MODE_YT922X,
 	YT92XX_MODE_MAX,
 };
 
@@ -499,7 +598,7 @@ struct yt921x_info {
 	u8 mode;
 	u8 extmode;
 	enum yt92xx_mode series_mode;
-	/* Ports with integral GbE PHYs, not including MCU Port 10 */
+	/* integral PHYs */
 	u16 internal_mask;
 	/* Note: xmii_mask and serdes_mask may overlap */
 	u16 xmii_mask;
@@ -571,6 +670,8 @@ static inline int ethtool_speed_to_yt921x(int speed)
 		return YT921X_SPEED_2500;
 	case SPEED_10000:
 		return YT921X_SPEED_10000;
+	case SPEED_5000:
+		return YT921X_SPEED_5000;
 	default:
 		return YT921X_SPEED_INVALID;
 	}
@@ -586,4 +687,9 @@ static inline u32 ethaddr_lo2_to_u32(const unsigned char *addr)
 	return (addr[4] << 8) | addr[5];
 }
 
+static inline bool is_extmode_check(u32 major)
+{
+	return (major == YT9224_MAJOR) ? false : true;
+}
+
 #endif
diff --git a/drivers/net/dsa/motorcomm/mdio_bus.c b/drivers/net/dsa/motorcomm/mdio_bus.c
index 78836034e075..e819239b1967 100644
--- a/drivers/net/dsa/motorcomm/mdio_bus.c
+++ b/drivers/net/dsa/motorcomm/mdio_bus.c
@@ -107,6 +107,39 @@ yt921x_intif_modify_changed(struct yt921x_priv *priv, int port, int reg,
 	return 1;
 }
 
+/* intif extend register read/write api, need cover common extend addr */
+int
+yt921x_intif_ext_write(struct yt921x_priv *priv, int port, int reg, u16 val)
+{
+	int res;
+
+	res = yt921x_intif_write(priv, port, YT92XX_PAGE_SELECT, reg);
+	if (res)
+		return res;
+
+	res = yt921x_intif_write(priv, port, YT92XX_PAGE, val);
+	if (res)
+		return res;
+
+	return 0;
+}
+
+int
+yt921x_intif_ext_read(struct yt921x_priv *priv, int port, int reg, u16 *valp)
+{
+	int res;
+
+	res = yt921x_intif_write(priv, port, YT92XX_PAGE_SELECT, reg);
+	if (res)
+		return res;
+
+	res = yt921x_intif_read(priv, port, YT92XX_PAGE, valp);
+	if (res)
+		return res;
+
+	return 0;
+}
+
 static int yt921x_mbus_int_read(struct mii_bus *mbus, int port, int reg)
 {
 	struct yt921x_priv *priv = mbus->priv;
diff --git a/drivers/net/dsa/motorcomm/mdio_bus.h b/drivers/net/dsa/motorcomm/mdio_bus.h
index 603088b5b8f4..1b06091854ff 100644
--- a/drivers/net/dsa/motorcomm/mdio_bus.h
+++ b/drivers/net/dsa/motorcomm/mdio_bus.h
@@ -35,6 +35,10 @@ struct yt921x_priv;
 
 int yt921x_intif_read(struct yt921x_priv *priv, int port, int reg, u16 *valp);
 int yt921x_intif_write(struct yt921x_priv *priv, int port, int reg, u16 val);
+int yt921x_intif_ext_write(struct yt921x_priv *priv, int port, int reg,
+			   u16 val);
+int yt921x_intif_ext_read(struct yt921x_priv *priv, int port, int reg,
+			  u16 *valp);
 int yt921x_intif_modify_changed(struct yt921x_priv *priv, int port, int reg,
 				u16 mask, u16 val);
 
diff --git a/drivers/net/dsa/motorcomm/pcs-922x.c b/drivers/net/dsa/motorcomm/pcs-922x.c
new file mode 100644
index 000000000000..904e6c54c87f
--- /dev/null
+++ b/drivers/net/dsa/motorcomm/pcs-922x.c
@@ -0,0 +1,336 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (c) 2026 Kyle Switch
+ */
+
+#include "chip.h"
+#include "mdio_bus.h"
+#include "pcs.h"
+#include "smi.h"
+
+static int yt922x_sds_phyaddr_get(struct yt921x_priv *priv, int port,
+				  enum yt922x_phy_reg_type reg_type)
+{
+	const struct yt921x_info *info = priv->info;
+
+	if (!(BIT(port) & info->serdes_mask))
+		return -EINVAL;
+
+	/*
+	 * YT922x PCS MDIO addressing:
+	 * Chip-level common extended registers are accessed at a fixed MDIO
+	 * address (YT922X_COMMON_EXT_PHYADDR, 9), regardless of the port.
+	 * All other register types, including the per-port SDS space, are
+	 * accessed at the plain port number.
+	 */
+	switch (reg_type) {
+	case YT922X_PHY_REG_TYPE_COMMON_EXT:
+		return YT922X_COMMON_EXT_PHYADDR;
+	default:
+		return port;
+	}
+}
+
+static void yt922x_pcs_get_state(struct phylink_pcs *pcs, unsigned int neg_mode,
+				 struct phylink_link_state *state)
+{
+	struct yt921x_port *pp = pcs_to_yt921x_port(pcs);
+	struct yt921x_priv *priv = yt921x_port_to_priv(pp);
+	int port = pp->index;
+	u16 link_ctrl;
+	int res;
+	u16 bmsr;
+	int addr;
+	u16 lp;
+
+	addr = yt922x_sds_phyaddr_get(priv, port, YT922X_PHY_REG_TYPE_MII);
+	if (addr < 0) {
+		state->link = false;
+		return;
+	}
+
+	mutex_lock(&priv->reg_lock);
+	switch (state->interface) {
+	case PHY_INTERFACE_MODE_SGMII:
+	case PHY_INTERFACE_MODE_1000BASEX:
+	case PHY_INTERFACE_MODE_2500BASEX:
+		res = yt921x_intif_read(priv, addr, MII_BMSR, &bmsr);
+		if (res)
+			goto err;
+		res = yt921x_intif_read(priv, addr, MII_LPA, &lp);
+		if (res)
+			goto err;
+		phylink_mii_c22_pcs_decode_state(state, neg_mode, bmsr, lp);
+		break;
+	case PHY_INTERFACE_MODE_100BASEX:
+		res = yt921x_intif_read(priv, addr, MII_BMSR, &bmsr);
+		if (res)
+			goto err;
+		state->speed = SPEED_100;
+		state->duplex = DUPLEX_FULL;
+		state->pause |= MLO_PAUSE_TX | MLO_PAUSE_RX;
+		state->link = !!(bmsr & BMSR_LSTATUS);
+		break;
+	case PHY_INTERFACE_MODE_USXGMII:
+		res = yt921x_intif_read(priv, addr, YT922X_PCS_LINK_CTRL,
+					&link_ctrl);
+		if (res)
+			goto err;
+		state->link = FIELD_GET(YT922X_PCS_LINK_STATUS, link_ctrl);
+		state->an_complete = FIELD_GET(YT922X_PCS_AN_COMPLETE,
+					       link_ctrl);
+		if (!state->an_complete) {
+			state->link = false;
+			break;
+		}
+		res = yt921x_intif_read(priv, addr, MII_LPA, &lp);
+		if (res)
+			goto err;
+		if (!(lp & MDIO_USXGMII_LINK)) {
+			state->link = false;
+			break;
+		}
+		if (state->link)
+			phylink_decode_usxgmii_word(state, lp);
+		break;
+	default:
+		state->link = false;
+		break;
+	}
+	mutex_unlock(&priv->reg_lock);
+	return;
+
+err:
+	mutex_unlock(&priv->reg_lock);
+	state->link = false;
+}
+
+static void yt922x_pcs_an_restart(struct phylink_pcs *pcs)
+{
+	struct yt921x_port *pp = pcs_to_yt921x_port(pcs);
+	struct yt921x_priv *priv = yt921x_port_to_priv(pp);
+	struct device *dev = yt921x_priv_to_device(priv);
+	int port = pp->index;
+	u16 bmcr;
+	int addr;
+	int res;
+
+	addr = yt922x_sds_phyaddr_get(priv, port, YT922X_PHY_REG_TYPE_MII);
+	if (addr < 0) {
+		dev_err(dev, "Invalid SDS PHY addr for port %d\n", port);
+		return;
+	}
+
+	mutex_lock(&priv->reg_lock);
+	res = yt921x_intif_read(priv, addr, MII_BMCR, &bmcr);
+	if (res)
+		goto err;
+	bmcr |= BMCR_ANRESTART;
+	res = yt921x_intif_write(priv, addr, MII_BMCR, bmcr);
+	if (res)
+		goto err;
+	mutex_unlock(&priv->reg_lock);
+	return;
+
+err:
+	mutex_unlock(&priv->reg_lock);
+	dev_err(dev, "Failed to an restart PCS port %d: %i\n", port, res);
+}
+
+static int yt922x_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
+			     phy_interface_t interface,
+			     const unsigned long *advertising,
+			     bool permit_pause_to_mac)
+{
+	bool inband = neg_mode & PHYLINK_PCS_NEG_INBAND;
+	struct yt921x_port *pp = pcs_to_yt921x_port(pcs);
+	struct yt921x_priv *priv = yt921x_port_to_priv(pp);
+	bool changed = false;
+	int res, port;
+	u32 port_ctrl;
+	u16 bmcr_old;
+	u16 bmcr_new;
+	u16 data;
+	u16 mask;
+	u16 ctrl;
+	int addr;
+	int adv;
+
+	port = pp->index;
+	addr = yt922x_sds_phyaddr_get
+		(priv, port, YT922X_PHY_REG_TYPE_SDS_COMMON_EXT);
+	if (addr < 0)
+		return addr;
+
+	mutex_lock(&priv->reg_lock);
+
+	/*
+	 * Unlock the SerDes extended space so the YT922X_PORT_SDS write
+	 * below takes effect. 0xd is the unlock value and is intentionally
+	 * left in place: the space stays writable for subsequent
+	 * configuration, no restore is needed.
+	 */
+	res = yt921x_intif_ext_write(priv, addr, YT922X_PCS_WRITE_PROTECT, 0xd);
+	if (res)
+		goto err;
+	switch (interface) {
+	case PHY_INTERFACE_MODE_SGMII:
+		ctrl = YT922X_SERDES_MODE_SGMII;
+		break;
+	case PHY_INTERFACE_MODE_100BASEX:
+		ctrl = YT922X_SERDES_MODE_100BASEX;
+		break;
+	case PHY_INTERFACE_MODE_1000BASEX:
+		ctrl = YT922X_SERDES_MODE_1000BASEX;
+		break;
+	case PHY_INTERFACE_MODE_2500BASEX:
+		ctrl = YT922X_SERDES_MODE_2500BASEX;
+		break;
+	case PHY_INTERFACE_MODE_USXGMII:
+		ctrl = YT922X_SERDES_MODE_USXGMII;
+		break;
+	default:
+		res = -EINVAL;
+		goto err;
+	}
+	res = yt921x_intif_ext_read(priv, addr, YT922X_PORT_SDS, &data);
+	if (res)
+		goto err;
+	data &= ~YT922X_SERDES_MODE_M;
+	data |= ctrl;
+	res = yt921x_intif_ext_write(priv, addr, YT922X_PORT_SDS, data);
+	if (res)
+		goto err;
+
+	mask = YT922X_PORT_FC_AN | YT922X_PORT_LINK_AN;
+	ctrl = 0;
+	if (inband)
+		ctrl |= YT922X_PORT_LINK_AN;
+	if (neg_mode == PHYLINK_PCS_NEG_INBAND_ENABLED && permit_pause_to_mac &&
+	    interface != PHY_INTERFACE_MODE_SGMII &&
+	    interface != PHY_INTERFACE_MODE_100BASEX &&
+	    interface != PHY_INTERFACE_MODE_USXGMII)
+		ctrl |= YT922X_PORT_FC_AN;
+	res = yt921x_reg_update_bits(priv, YT922X_PORTn_CTRL(port), mask, ctrl);
+	if (res)
+		goto err;
+
+	/* force op */
+	res = yt921x_reg_read(priv, YT922X_PORTn_CTRL(port), &port_ctrl);
+	if (res)
+		return res;
+	port_ctrl |= YT922X_PORT_FORCE_OP;
+	res = yt921x_reg_write(priv, YT922X_PORTn_CTRL(port), port_ctrl);
+	if (res)
+		return res;
+
+	if (inband) {
+		adv = phylink_mii_c22_pcs_encode_advertisement(interface,
+							       advertising);
+		if (adv >= 0) {
+			res = yt921x_intif_modify_changed(priv, port,
+							  MII_ADVERTISE,
+							  U16_MAX, adv);
+			if (res < 0)
+				goto err;
+
+			changed = !!res;
+		}
+	}
+
+	addr = yt922x_sds_phyaddr_get
+		(priv, port, YT922X_PHY_REG_TYPE_MII);
+	if (addr < 0) {
+		res = addr;
+		goto err;
+	}
+	res = yt921x_intif_read(priv, addr, MII_BMCR, &bmcr_old);
+	if (res)
+		goto err;
+
+	bmcr_new = bmcr_old;
+	if (neg_mode == PHYLINK_PCS_NEG_INBAND_ENABLED)
+		bmcr_new |= BMCR_ANENABLE;
+	else
+		bmcr_new &= ~BMCR_ANENABLE;
+
+	changed |= (bmcr_new != bmcr_old);
+
+	res = yt921x_intif_write(priv, addr, MII_BMCR, bmcr_new);
+	if (res)
+		goto err;
+	pp->inband = inband;
+	mutex_unlock(&priv->reg_lock);
+
+	return changed;
+
+err:
+	mutex_unlock(&priv->reg_lock);
+
+	return res;
+}
+
+static int yt922x_pcs_enable(struct phylink_pcs *pcs)
+{
+	struct yt921x_port *pp = pcs_to_yt921x_port(pcs);
+	struct yt921x_priv *priv = yt921x_port_to_priv(pp);
+	struct device *dev = yt921x_priv_to_device(priv);
+	int port = pp->index;
+	int addr;
+	u16 bmcr;
+	int res;
+
+	addr = yt922x_sds_phyaddr_get(priv, port, YT922X_PHY_REG_TYPE_MII);
+	if (addr < 0)
+		return addr;
+
+	mutex_lock(&priv->reg_lock);
+
+	res = yt921x_intif_read(priv, addr, MII_BMCR, &bmcr);
+	if (res)
+		goto end;
+
+	bmcr &= ~BMCR_PDOWN;
+	bmcr |= BMCR_ANRESTART;
+	res = yt921x_intif_write(priv, addr, MII_BMCR, bmcr);
+
+end:
+	mutex_unlock(&priv->reg_lock);
+
+	if (res)
+		dev_err(dev, "Failed to enable PCS port %d: %i\n", port, res);
+
+	return res;
+}
+
+static void yt922x_pcs_disable(struct phylink_pcs *pcs)
+{
+	struct yt921x_port *pp = pcs_to_yt921x_port(pcs);
+	struct yt921x_priv *priv = yt921x_port_to_priv(pp);
+	struct device *dev = yt921x_priv_to_device(priv);
+	int port = pp->index;
+	int addr;
+	int res;
+
+	addr = yt922x_sds_phyaddr_get(priv, port, YT922X_PHY_REG_TYPE_MII);
+	if (addr < 0) {
+		dev_err(dev, "Invalid SDS PHY addr for port %d\n", port);
+		return;
+	}
+
+	mutex_lock(&priv->reg_lock);
+	res = yt921x_intif_modify(priv, addr, MII_BMCR, BMCR_PDOWN, BMCR_PDOWN);
+	mutex_unlock(&priv->reg_lock);
+
+	if (res)
+		dev_err(dev, "Failed to power down PCS port %d: %i\n", port,
+			res);
+}
+
+const struct phylink_pcs_ops yt922x_phylink_pcs_ops = {
+	.pcs_get_state = yt922x_pcs_get_state,
+	.pcs_config = yt922x_pcs_config,
+	.pcs_an_restart = yt922x_pcs_an_restart,
+	.pcs_enable = yt922x_pcs_enable,
+	.pcs_disable = yt922x_pcs_disable,
+};
diff --git a/drivers/net/dsa/motorcomm/pcs.h b/drivers/net/dsa/motorcomm/pcs.h
index 42426558086a..c85caa7bf212 100644
--- a/drivers/net/dsa/motorcomm/pcs.h
+++ b/drivers/net/dsa/motorcomm/pcs.h
@@ -9,5 +9,6 @@
 #include <linux/phylink.h>
 
 extern const struct phylink_pcs_ops yt921x_phylink_pcs_ops;
+extern const struct phylink_pcs_ops yt922x_phylink_pcs_ops;
 
 #endif
-- 
2.25.1

