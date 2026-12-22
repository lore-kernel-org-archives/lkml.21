Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923583;
	b=KSLklnsqOdhLqfD7Y/KdKaY7DJcCTMAsp962AXiTrDxL/oBWGk6Y0u9CYdeQqNkOMGyK
	 Uf4oop51n0IhhPBXSLhdQ2X9O8/TWw6irxv8xe6d8XaZdI2sQnqSY0Snfmu7HcRYnpTD3
	 Bk9nvMN/G22Yust+EeHOOCqvqNft6EPah2pzenL2k7tZJUtW3PmcB62A6MCvZ0pBeJnT/
	 KX7IBY1XnMJRUdiR5GQBM2D9YL1xvPYHQGwVl7IWaTMbKwTGcHge/r/LSwHp1uHVqbiu5
	 Mlv3CLpN7zefHNhHlL04nB5X8JrxGQLFCEvRMFR+wx/CJTTavR649nyad2pFzHsXP+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923583;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bhcoEs1OxoHh4mCyxYj8oCZ6xIgnHsTjfKRs5W0bMe4=;
	b=ENVgNSwl0Bf+xAsI4g1MSH7pHk7dHjzKWG/POnHUMhARNioda6Rm0/nT1D4r6c6Jt3X7
	 AvC8Ub1wSq6AdplkMmzG26Qf5X1/bSkgfZREPsEtRBjZE1MVEZ9xBoMu9U6URtDhgRp8B
	 EEpSgkI3fchJCSt7iSaaF17P+1nScSNMXOO1myNPAYBAuiHcGDdoAjZ8a3H8DfGow+LZt
	 tgniA4fGcX0WhKrm8PxbTdI2Ia/L/p3WFVtlXYwm1xkiUJFYEhLcu3Psc5TZ9wlqED91M
	 SiuIUeghRuVixyX4qFFihJd4+LBfMNWYstfWU+D//ukPLSAJj0mmvL9VllI9bXokraw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.97
Received: from out28-97.mail.aliyun.com (out28-97.mail.aliyun.com [115.124.28.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815E5606A334;
	Tue, 22 Dec 2026 07:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 815E5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436293|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.124227-0.000375399-0.875398;FP=10403079192042935956|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kTVD4BQ_1797923577;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kTVD4BQ_1797923577 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 15:12:58 +0800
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
Subject: [PATCH v20 net-next 1/5] net: dsa: motorcomm: initialize dsa_switch based on chipid
Date: Tue, 22 Dec 2026 15:12:47 +0800
Message-Id: <20261222071251.3430711-2-kyle.switch@motor-comm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
References: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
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

Add a new struct yt92xx_series to describe the basic capabilities of
a chip family, such as port count, LAG count, ageing time range, DSCP
priority mapping scope, assisted learning on CPU port, and the
switch/phylink ops tables. A series table indexed by an enum
yt92xx_mode holds these definitions.

Add a series_mode enum to struct yt921x_info so each chip entry in
yt921x_infos[] directly identifies its series table slot, and move
the series table declaration before yt921x_infos[] so it can be
referenced from the initializers.

yt921x_chip_detect() now resolves priv->series directly from the
matched chip info instead of recomputing it from the major ID, and
yt92xx_register_switch() derives the dsa_switch configuration from
priv->series. This removes the need for a separate lookup path keyed
on the chip major.

While at it, move the SMI state machine realignment and chip
detection from yt921x_chip_reset() into yt92xx_register_switch()
so detection happens before the hardware reset, and replace the
hardcoded 5000 with YT921X_AGEING_TIME_UNIT.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
---
 drivers/net/dsa/motorcomm/chip.c | 89 +++++++++++++++++++++++++-------
 drivers/net/dsa/motorcomm/chip.h | 21 ++++++++
 2 files changed, 90 insertions(+), 20 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 82f364986aeb..057459660183 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -34,45 +34,53 @@
 #include "smi.h"
 #include "tc.h"
 
+static const struct yt92xx_series yt92xx_series_table[];
 static const struct yt921x_info yt921x_infos[] = {
 	{
 		"YT9215SC", YT9215_MAJOR, 1, 0,
+		YT92XX_MODE_YT921X,
 		GENMASK(4, 0),
 		BIT(9),
 		BIT(8) | BIT(9),
 	},
 	{
 		"YT9215S", YT9215_MAJOR, 2, 0,
+		YT92XX_MODE_YT921X,
 		GENMASK(4, 0),
 		BIT(9),
 		BIT(8),
 	},
 	{
 		"YT9215RB", YT9215_MAJOR, 3, 0,
+		YT92XX_MODE_YT921X,
 		GENMASK(4, 0),
 		BIT(8) | BIT(9),
 		0,
 	},
 	{
 		"YT9214NB", YT9215_MAJOR, 3, 2,
+		YT92XX_MODE_YT921X,
 		BIT(1) | BIT(3),
 		BIT(9),
 		BIT(8),
 	},
 	{
 		"YT9213NB", YT9215_MAJOR, 3, 3,
+		YT92XX_MODE_YT921X,
 		BIT(1) | BIT(3),
 		BIT(9),
 		BIT(9),
 	},
 	{
 		"YT9218N", YT9218_MAJOR, 0, 0,
+		YT92XX_MODE_YT921X,
 		GENMASK(7, 0),
 		0,
 		0,
 	},
 	{
 		"YT9218MB", YT9218_MAJOR, 1, 0,
+		YT92XX_MODE_YT921X,
 		GENMASK(7, 0),
 		BIT(8) | BIT(9),
 		BIT(8) | BIT(9),
@@ -942,7 +950,7 @@ yt921x_dsa_set_ageing_time(struct dsa_switch *ds, unsigned int msecs)
 	int res;
 
 	/* AGEING reg is set in 5s step */
-	ctrl = clamp(msecs / 5000, 1, U16_MAX);
+	ctrl = clamp(msecs / YT921X_AGEING_TIME_UNIT, 1, U16_MAX);
 
 	mutex_lock(&priv->reg_lock);
 	res = yt921x_reg_write(priv, YT921X_AGEING, ctrl);
@@ -2317,6 +2325,7 @@ static int yt921x_chip_detect(struct yt921x_priv *priv)
 		 info->name, chipid, mode, extmode);
 
 	priv->info = info;
+	priv->series = &yt92xx_series_table[info->series_mode];
 
 	return 0;
 }
@@ -2328,17 +2337,6 @@ static int yt921x_chip_reset(struct yt921x_priv *priv)
 	u32 val;
 	int res;
 
-	res = yt921x_reg_mdio_reset(priv->reg_ctx);
-	if (res) {
-		dev_err(dev, "Failed to realign SMI state machine: %i\n",
-			res);
-		return res;
-	}
-
-	res = yt921x_chip_detect(priv);
-	if (res)
-		return res;
-
 	/* Reset */
 	res = yt921x_reg_write(priv, YT921X_RST, YT921X_RST_HW);
 	if (res)
@@ -2699,6 +2697,61 @@ static const struct dsa_switch_ops yt921x_dsa_switch_ops = {
 	.setup			= yt921x_dsa_setup,
 };
 
+static const struct yt92xx_series yt92xx_series_table[] = {
+	[YT92XX_MODE_YT921X] = {
+		.name = "YT921x",
+		.max_ports = YT921X_PORT_NUM,
+		.num_lag_ids = YT921X_LAG_NUM,
+		.ageing_time_min = 1U * YT921X_AGEING_TIME_UNIT,
+		.ageing_time_max = U16_MAX * YT921X_AGEING_TIME_UNIT,
+		.dscp_prio_mapping_is_global = true,
+		.assisted_learning_on_cpu_port = true,
+		.switch_ops = &yt921x_dsa_switch_ops,
+		.mac_ops = &yt921x_phylink_mac_ops
+	},
+};
+
+static int yt92xx_register_switch(struct dsa_switch *ds)
+{
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	struct device *dev = yt921x_priv_to_device(priv);
+	int res;
+
+	mutex_lock(&priv->reg_lock);
+	res = yt921x_reg_mdio_reset(priv->reg_ctx);
+	mutex_unlock(&priv->reg_lock);
+	if (res) {
+		dev_err(dev, "Failed to realign SMI state machine: %i\n",
+			res);
+		return res;
+	}
+
+	mutex_lock(&priv->reg_lock);
+	res = yt921x_chip_detect(priv);
+	mutex_unlock(&priv->reg_lock);
+	if (res)
+		return res;
+
+	ds->assisted_learning_on_cpu_port =
+		priv->series->assisted_learning_on_cpu_port;
+	ds->dscp_prio_mapping_is_global =
+		priv->series->dscp_prio_mapping_is_global;
+	ds->ageing_time_min = priv->series->ageing_time_min;
+	ds->ageing_time_max = priv->series->ageing_time_max;
+	ds->num_lag_ids = priv->series->num_lag_ids;
+	if (priv->series->max_ports > ARRAY_SIZE(priv->ports)) {
+		dev_err(dev, "max_ports %u exceeds priv->ports array size %zu\n",
+			priv->series->max_ports, ARRAY_SIZE(priv->ports));
+		return -EINVAL;
+	}
+	ds->num_ports = priv->series->max_ports;
+
+	ds->ops = priv->series->switch_ops;
+	ds->phylink_mac_ops = priv->series->mac_ops;
+
+	return 0;
+}
+
 static void yt921x_mdio_shutdown(struct mdio_device *mdiodev)
 {
 	struct yt921x_priv *priv = mdiodev_get_drvdata(mdiodev);
@@ -2741,6 +2794,7 @@ static int yt921x_mdio_probe(struct mdio_device *mdiodev)
 	struct yt921x_reg_mdio *mdio;
 	struct yt921x_priv *priv;
 	struct dsa_switch *ds;
+	int res;
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
@@ -2767,15 +2821,10 @@ static int yt921x_mdio_probe(struct mdio_device *mdiodev)
 
 	ds = &priv->ds;
 	ds->dev = dev;
-	ds->assisted_learning_on_cpu_port = true;
-	ds->dscp_prio_mapping_is_global = true;
 	ds->priv = priv;
-	ds->ops = &yt921x_dsa_switch_ops;
-	ds->ageing_time_min = 1 * 5000;
-	ds->ageing_time_max = U16_MAX * 5000;
-	ds->phylink_mac_ops = &yt921x_phylink_mac_ops;
-	ds->num_lag_ids = YT921X_LAG_NUM;
-	ds->num_ports = YT921X_PORT_NUM;
+	res = yt92xx_register_switch(ds);
+	if (res)
+		return res;
 
 	mdiodev_set_drvdata(mdiodev, priv);
 
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index fc315f1d8f87..519dfd627e28 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -410,6 +410,8 @@ enum yt921x_app_selector {
 
 #define YT921X_FDB_NUM	4096
 
+#define YT921X_AGEING_TIME_UNIT	5000U
+
 enum yt921x_fdb_entry_status {
 	YT921X_FDB_ENTRY_STATUS_INVALID = 0,
 	YT921X_FDB_ENTRY_STATUS_MIN_TIME = 1,
@@ -485,12 +487,18 @@ struct yt921x_reg_ops {
 	int (*write)(void *context, u32 reg, u32 val);
 };
 
+enum yt92xx_mode {
+	YT92XX_MODE_YT921X,
+	YT92XX_MODE_MAX,
+};
+
 struct yt921x_info {
 	const char *name;
 	u16 major;
 	/* Unknown, seems to be plain enumeration */
 	u8 mode;
 	u8 extmode;
+	enum yt92xx_mode series_mode;
 	/* Ports with integral GbE PHYs, not including MCU Port 10 */
 	u16 internal_mask;
 	/* Note: xmii_mask and serdes_mask may overlap */
@@ -503,9 +511,22 @@ static inline u16 yt921x_info_ports_mask(const struct yt921x_info *info)
 	return info->internal_mask | info->xmii_mask | info->serdes_mask;
 }
 
+struct yt92xx_series {
+	const char *name;
+	unsigned int max_ports;
+	unsigned int num_lag_ids;
+	u32 ageing_time_min;
+	u32 ageing_time_max;
+	u32 dscp_prio_mapping_is_global;
+	u32 assisted_learning_on_cpu_port;
+	const struct dsa_switch_ops *switch_ops;
+	const struct phylink_mac_ops *mac_ops;
+};
+
 struct yt921x_priv {
 	struct dsa_switch ds;
 
+	const struct yt92xx_series *series;
 	const struct yt921x_info *info;
 	unsigned int meter_slot_ns;
 	unsigned int port_shape_slot_ns;
-- 
2.25.1

