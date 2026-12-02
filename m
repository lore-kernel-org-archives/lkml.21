Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200840;
	b=OByy4T4RrK53eh+xr72lJWnHc5lBh1k51gAQuhYHVVaRu5wBlAqZw62hfyfHsWk9hLKz
	 p6WQflkW4Xthg7XnCicTDznn2bTuzkcb6RfSeuTd8+vp3OrtaqLAHxMLqED4EC3A8gGws
	 BUQ5k90GGHpFJE5goEi+ZoT0Ax5NOwbDjqQHfUHnEjykWPlVjzhgYESx9rhEQYIUHBo6X
	 02kR3jWtsAQ2wViWwPSz0bVPUQYup8p24btk5qy6hLkI61ypJTc/17IcbxsNCZTHyJVS6
	 1NRURqO+Sm61BpmS3ctD5SuxuffjNzx8N6TYv0fyg2OPRRInvdZx+6LEazVGdn+WsUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200840;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7ZOaIp6FtH04TbCKi/Wqn7s8I+/rSX6yt2maPAIpYKg=;
	b=xJVHjhd2v/VFXYvXxdFWHc9Q+Zz2m3YdYW7s+xHi03lzheDsxsVaSVfTMg7GlqyNvJVl
	 HlfyVWyqroHiWWuENTv7/Z/4/AKsgFYjiSs4OrURYd6/C5BaUTVFfQvWOAGlcos5tiBU8
	 9AWwRgppb2elYPAg1CyGFTsNOqOcVC2MmAZJtVQIpw9IgJjgDri6ndjjck/AXt+MVlgvY
	 B/8011qd8rr3BNDV3fQUWuJfAGzgD74F+8LznhgqMoAQ+N8Ez4KsnrtDT/lXl7gSGOMzW
	 vGPGXf6/tdICS+W8WzEe3SmevrlM61KfdOWOw/sOHqUmcrKxG4E+/0iIJ5/fmP1sOYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.196
Received: from out28-196.mail.aliyun.com (out28-196.mail.aliyun.com [115.124.28.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E5F606A6A5;
	Wed,  2 Dec 2026 08:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E5F606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07447997|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0609372-0.00119208-0.937871;FP=9250157689650681492|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=20;RT=20;SR=0;TI=SMTPD_---.kEtRdg0_1796200828;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kEtRdg0_1796200828 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 16:40:29 +0800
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
	sijia.huang@gl-inet.com
Subject: [PATCH net-next v18 1/6] net: dsa: motorcomm: initialize dsa_switch based on chipid
Date: Wed,  2 Dec 2026 16:40:17 +0800
Message-Id: <20261202084022.3716891-2-kyle.switch@motor-comm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202084022.3716891-1-kyle.switch@motor-comm.com>
References: <20261202084022.3716891-1-kyle.switch@motor-comm.com>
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

Replace the hardcoded dsa_switch configuration in yt921x_mdio_probe()
with a data-driven lookup by the chip ID and Major. This is a preparation
step for supporting additional chips in the YT92xx family.

Introduce struct yt92xx_series to describe per-chip properties
(max_ports, num_lag_ids, ageing_time_min/max, dscp_prio_mapping_is_global,
assisted_learning_on_cpu_port, switch_ops and mac_ops), and populate a
yt92xx_series_table[] indexed by enum yt92xx_mode. yt92xx_register_switch()
reads YT921X_CHIP_ID, extracts the major revision, looks up the matching
series and fills in ds->ops, ds->phylink_mac_ops and the remaining
dsa_switch fields from it.

The table currently contains a single YT921x entry covering the
YT9215 and YT9218 majors, so behaviour is unchanged. Store the matched
series in yt921x_priv for later use.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
---
 drivers/net/dsa/motorcomm/chip.c | 74 ++++++++++++++++++++++++++++----
 drivers/net/dsa/motorcomm/chip.h | 19 ++++++++
 2 files changed, 85 insertions(+), 8 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 82f364986aeb..197dadb1046a 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -2699,6 +2699,68 @@ static const struct dsa_switch_ops yt921x_dsa_switch_ops = {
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
+static const struct yt92xx_series *yt92xx_series_lookup(u32 major)
+{
+	if (major == YT9215_MAJOR || major == YT9218_MAJOR)
+		return &yt92xx_series_table[YT92XX_MODE_YT921X];
+	else
+		return NULL;
+}
+
+static int yt92xx_register_switch(struct dsa_switch *ds)
+{
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	struct device *dev = yt921x_priv_to_device(priv);
+	const struct yt92xx_series *series;
+	u32 chipid;
+	u32 major;
+	int res;
+
+	mutex_lock(&priv->reg_lock);
+	res = yt921x_reg_read(priv, YT921X_CHIP_ID, &chipid);
+	mutex_unlock(&priv->reg_lock);
+	if (res) {
+		dev_err(dev, "Failed to read Chip ID with errcode: %d\n", res);
+		return res;
+	}
+
+	major = FIELD_GET(YT921X_CHIP_ID_MAJOR, chipid);
+	series = yt92xx_series_lookup(major);
+	if (!series) {
+		dev_err(dev, "Unknown Chip ID: 0x%x, or unknown Major: 0x%x\n",
+			chipid, major);
+		return -ENODEV;
+	}
+	priv->series = series;
+
+	ds->assisted_learning_on_cpu_port =
+		priv->series->assisted_learning_on_cpu_port;
+	ds->dscp_prio_mapping_is_global =
+		priv->series->dscp_prio_mapping_is_global;
+	ds->ageing_time_min = priv->series->ageing_time_min;
+	ds->ageing_time_max = priv->series->ageing_time_max;
+	ds->num_lag_ids = priv->series->num_lag_ids;
+	ds->num_ports = priv->series->max_ports;
+	ds->ops = priv->series->switch_ops;
+	ds->phylink_mac_ops = priv->series->mac_ops;
+
+	return 0;
+}
+
 static void yt921x_mdio_shutdown(struct mdio_device *mdiodev)
 {
 	struct yt921x_priv *priv = mdiodev_get_drvdata(mdiodev);
@@ -2741,6 +2803,7 @@ static int yt921x_mdio_probe(struct mdio_device *mdiodev)
 	struct yt921x_reg_mdio *mdio;
 	struct yt921x_priv *priv;
 	struct dsa_switch *ds;
+	int res;
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
@@ -2767,15 +2830,10 @@ static int yt921x_mdio_probe(struct mdio_device *mdiodev)
 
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
index fc315f1d8f87..b58b47883b91 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -18,6 +18,7 @@
 #define  YT921X_SMI_READ			YT921X_SMI_RW
 
 #define YT921X_SWITCHID_NUM		4
+#define YT921X_AGEING_TIME_UNIT	5000U
 
 #define YT921X_RST			0x80000
 #define  YT921X_RST_HW				BIT(31)
@@ -503,9 +504,27 @@ static inline u16 yt921x_info_ports_mask(const struct yt921x_info *info)
 	return info->internal_mask | info->xmii_mask | info->serdes_mask;
 }
 
+enum yt92xx_mode {
+	YT92XX_MODE_YT921X,
+	YT92XX_MODE_MAX,
+};
+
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

