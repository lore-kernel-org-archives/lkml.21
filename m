Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099981;
	b=zVBJy13nqvfkOTHtDvweRzUBFgeVM9/19yBFHnEuMFF7frZn2k6WZiuYVqQpPkmxLyjE
	 1mNgUKxjKmeUM937wzfM1SrCo+0KMVRffgou9Mi+w2xmYZNVVB8IuD0W5gPUvovvoD4ND
	 J+ZirMOqCSSHprVuBzOai4N/VV0M3L5oQwUYVDeHkAI392AQ24Cu7xCWLZz9jY/vPHJl6
	 +PrKo25HzybXU0f7aDPJX5vr1xvdScLE6AO8NLGskgmmmPCY0d3iXvFW9ltlb4Fg6Sd+O
	 SZ8TYODBUcx5iDVY45npAh5JXjK2ZnPLoas4TGSbGF9QCggUDczdFNZBbV1A+qbFDYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099981;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=P4B5PJbiG2IMZa1GXtcowHboHQ0mYcEbJkwh9F3jtEs=;
	b=toTLZ/yD+2i1Uvz5KaIvmIPgiC/H0pv9I9+ZcZPTdhKnozz83g8dGBSWHWR+QKtIKiPD
	 qE0+xCFR3N/cpRFU3oeBhus7UyJf6kM3BwUMCW8cmQdNZ4y7+tMQyubt83Ayt3JjSIv7l
	 ixTMxKzvL/d6Xj32bhr4LG0WdawWGWo41MzpPU4Xhw+BpuvnOJgdvZ8bmLj/OBfgbVjKl
	 gOJO1g78Ols82V36DvX4krTJq8bFhEzOtkrBAZvVuqypZq4v2du+9zqy9ITkXtBnOajMB
	 PcU506OITPmTR+dZgSfqanAhxDpeLFuel6ViYn4X6vvxMD3rCtw7bD+owqf/bZnqujg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JLJtZZEc;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917CD606A336;
	Sat, 12 Dec 2026 18:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 917CD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JLJtZZEc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797099970;
	bh=RJhOGoxsLzdh2//zGcQe3LR9l+tUrOrLTvtlexzWz70=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=JLJtZZEcxQb2q/r8iLerQT9Y0JMTztZxU9Knya5ufNF8H/prKXAi6Hn1EnAja1Emq
	 Mh8XvKN5k2VYDZFQxNgW6wlsfTZJSLHY0K2+iu21d4sUANo0BNoGq3IOArbGygSIn7
	 hLewUmTP4OW/8xrRM+qmum6R8rMoYy4iNdA0VkE3Pdh2L72le0FlUAhymQ2RcmTkSV
	 ki410ev5/mBsdhoMPp2p6YpOU6sZ4q/KnT9xgRxXFxHUB6xEqUoQWuYM6hrMALemMC
	 ZLy6ENLTRWUB/S8QDPg6YLCYzqtshWErt55zr4oddph58YfY4ehpMGYvY+gYKxPt+k
	 ggry3kPlHCWeA==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id DD32617E3CA0;
	Sat, 12 Dec 2026 19:26:09 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 2EB3B480055; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:25:59 +0100
Subject: [PATCH v13 12/23] drm/bridge: synopsys: dw-dp: Support software
 triggered OOB HPD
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-12-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, kernel@collabora.com, 
 linux-arm-kernel@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4341;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=RJhOGoxsLzdh2//zGcQe3LR9l+tUrOrLTvtlexzWz70=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcC+AOBxlR8VL0dxYsXNgSdhQ99SGbMfv
 IS6zkGBKBdG0YkCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qa5zMQAIzBs0UH0tlQBazaPuxnCJVemcKqwJQVG9ZsZmlP3cafc8w3vgXGvg8bjwFNJx0aS9h
 l8kEsFimDOBtSaUMhhEujPj/i2e5KrNJcGvNiAYvsUjNolEAW6I27aGBcrLyFvPg1QnYNMZrIOE
 EFZwfEyMrH7SUgtLgiqkcOwY7DRD4yFmaI7/s3KCHYkx1nLbvWVUmshAPJPqJegZmUW9vSCAo0L
 q5af7RB1mmt+jULl/nNmJeAeYdrZPrcSCZaCXUbpI5UfXHgduN3wM4MXCjFStTuJxbPXhdzdXgb
 HKmJFP2R8Glqp0B2GGroynrdlzi9rnHaNbwaypkXq9D++mq7a3n5mkTUrUgS3RGalO3TD8yXjad
 Eo23dbsXghYeSX8eYfoLhiqtqcdDzx55zkG+DGYPEdmgnDXJ/z7oRzUzgXez7rMKk3JfYuTc7T3
 ykOuyNe4K0edhAsNzfD43BtZv+5ZJ6SV9DfnJd3snWOb+I9XRODIHc2FVaN4AxhUcdq4dMjSzm/
 zBDBW8MoVDRPXhz6Y0J219ezTGpRdnTNDnUSJlqvU5JL/72o6gQGZbGUxVEek2hOoQi5iwhAOZ8
 VZYh/SP9r40zOWipTq9WCT219ZpfN+ljdw4UYJ0y+EdstDA/XRgh3xq9b+bvwfb845TVzz3DyDZ
 fMG4AuWobbh9Sh3INyGApow==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A

Add support for USB-C DP AltMode out-of-band hotplug handling. The
handling itself is implemented in the platform specific driver as the
registers to force HPD state are not part of the Designware DisplayPort
IP itself. Instead the platform integration might provide the necessary
functionality to mux the HPD signal.

After forcing the HPD level, wait for the controller to finish debouncing
and update its HPD state. Otherwise the connector probe, which happens
directly after the out-of-band notification, reads a stale HPD state.

Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 52 +++++++++++++++++++++++++++++++++
 include/drm/bridge/dw_dp.h              |  3 ++
 2 files changed, 55 insertions(+)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index 7d4bd9ef5d09..a8373782e338 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -1873,6 +1873,19 @@ static struct drm_bridge_state *dw_dp_bridge_atomic_duplicate_state(struct drm_b
 	return &state->base;
 }
 
+static bool dw_dp_is_routed_to_usb_c(struct drm_encoder *encoder)
+{
+	struct drm_bridge *last_bridge __free(drm_bridge_put) =
+		drm_bridge_chain_get_last_bridge(encoder);
+	struct fwnode_handle *fwnode;
+
+	if (!last_bridge)
+		return false;
+
+	fwnode = of_fwnode_handle(last_bridge->of_node);
+	return fwnode_device_is_compatible(fwnode, "usb-c-connector");
+}
+
 static int dw_dp_bridge_attach(struct drm_bridge *bridge,
 			       struct drm_encoder *encoder,
 			       enum drm_bridge_attach_flags flags)
@@ -1902,6 +1915,13 @@ static int dw_dp_bridge_attach(struct drm_bridge *bridge,
 		goto err_disable;
 	}
 
+	if (dw_dp_is_routed_to_usb_c(encoder)) {
+		dev_dbg(dev, "USB-C mode\n");
+
+		if (dp->plat_data.hpd_sw_sel)
+			dp->plat_data.hpd_sw_sel(dp->plat_data.data, 1);
+	}
+
 	return 0;
 
 err_disable:
@@ -1921,6 +1941,33 @@ static void dw_dp_bridge_detach(struct drm_bridge *bridge)
 	disable_irq(dp->irq);
 }
 
+static void dw_dp_bridge_oob_notify(struct drm_bridge *bridge,
+				    struct drm_connector *connector,
+				    enum drm_connector_status status)
+{
+	bool hpd_high = status != connector_status_disconnected;
+	struct dw_dp *dp = bridge_to_dp(bridge);
+	u32 value;
+	int ret;
+
+	if (!dp->plat_data.hpd_sw_cfg) {
+		dev_err_once(dp->dev, "Missing platform handler for OOB HPD handling\n");
+		return;
+	}
+
+	dev_dbg(dp->dev, "Force HPD connected=%s\n", str_yes_no(hpd_high));
+	dp->plat_data.hpd_sw_cfg(dp->plat_data.data, hpd_high);
+
+	/* Wait for controller HPD debounce */
+	ret = regmap_read_poll_timeout(dp->regmap, DW_DP_HPD_STATUS, value,
+				       (FIELD_GET(HPD_STATE, value) ==
+					DW_DP_HPD_STATE_PLUG) == hpd_high,
+				       1000, 200000);
+	if (ret)
+		dev_warn(dp->dev, "timeout waiting for HPD %s\n",
+			 hpd_high ? "plug" : "unplug");
+}
+
 static const struct drm_bridge_funcs dw_dp_bridge_funcs = {
 	.attach = dw_dp_bridge_attach,
 	.detach = dw_dp_bridge_detach,
@@ -1935,6 +1982,7 @@ static const struct drm_bridge_funcs dw_dp_bridge_funcs = {
 	.atomic_disable = dw_dp_bridge_atomic_disable,
 	.detect = dw_dp_bridge_detect,
 	.edid_read = dw_dp_bridge_edid_read,
+	.oob_notify = dw_dp_bridge_oob_notify,
 };
 
 static int dw_dp_link_retrain(struct dw_dp *dp)
@@ -2097,6 +2145,10 @@ struct dw_dp *dw_dp_probe(struct platform_device *pdev, const struct dw_dp_plat_
 
 	dp->dev = dev;
 	dp->pixel_mode = plat_data->pixel_mode;
+
+	dp->plat_data.hpd_sw_sel = plat_data->hpd_sw_sel;
+	dp->plat_data.hpd_sw_cfg = plat_data->hpd_sw_cfg;
+	dp->plat_data.data = plat_data->data;
 	dp->plat_data.max_link_rate = plat_data->max_link_rate;
 
 	INIT_WORK(&dp->hpd_work, dw_dp_hpd_work);
diff --git a/include/drm/bridge/dw_dp.h b/include/drm/bridge/dw_dp.h
index 20391ce8561a..07ef7346a90d 100644
--- a/include/drm/bridge/dw_dp.h
+++ b/include/drm/bridge/dw_dp.h
@@ -21,6 +21,9 @@ enum {
 struct dw_dp_plat_data {
 	u32 max_link_rate;
 	u8 pixel_mode;
+	void *data;
+	void (*hpd_sw_sel)(void *data, bool hpd);
+	void (*hpd_sw_cfg)(void *data, bool hpd);
 };
 
 int dw_dp_bind(struct dw_dp *dp, struct drm_encoder *encoder);

-- 
2.53.0

