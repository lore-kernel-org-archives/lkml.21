Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731810;
	b=YNzOQ5TqH11dSx5x2oD0/D8g86NijS0kWd81hhzRpbvC7CK/qRRxAvBT4Kl52FPvg/T3
	 vPaanoPui5osONhDSFRvray9No2KXdef3glQ3cEQ6TKzJqEFp2Rso/avK2MjDbu/y6mjH
	 11Yeix2RHQUG6hpOhu5f9YfS3COZSb39Z42/16KlqevVn2bJo8pxqtg7NEKCwytLu3Y8T
	 iaQBJSTVWoJ3XcBffs/SMXLj7zA1dRejoNgawIxxP+ADAgBKBCy4aDWOgQTFYm0H1yIxL
	 nkrG5Tdjs3//Dp6FkRCliKweZFbEeMwEsklWfXp9du0kVJv0M/wZjizxWfGWG4EtMPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731810;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2XLSWAEbGkNGMqH51sYfLY3X6yGHcRDRovGUdTGJ91U=;
	b=PaBH9klveGZzKVhKx/gC+6ijwwvbDNywbLlain+xi2KeDelBwyvQKgw4VQddsyttufoG
	 j7KqW8e61sxDqjfvySH3cnOlHsXjAgg/l57CaW0MO+1SddWlPs4DUbji5v1UcRzpEdCSC
	 u5c03ApRy0abTNcCMjp1ksJvonARtl3oKLiyX3i+Ga2U1q0iHvt3UnBtaJTtgIX5LVx/Z
	 hRLZ+nupOOlVXAO7fbVvLXizm6g/P2YQTxPnEwOx6unYAENeqji7xPwYMdLpUPZWb/XAy
	 taKmlz6zSUMowOge4uAwObsSw8c14rfv6++wWha1KgkSGnSnSDj7oygjEXpJNmrtXhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=gWNc9L6g;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB27606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB27606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=gWNc9L6g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=2XLSWAEbGkNGMqH51sYfLY3X6yGHcRDRovGUdTGJ91U=; t=1798731809; x=1799941409; 
	b=gWNc9L6gDhPKxdFroFGOTWOEbv+XIAY9TG1gwwRBjE/ehMIxI+lH7O9LtnlpEsRoptbu6pavg7D
	Lb68O4f9wsHrbaAkDuYKTlRImBlf30sMlVaAa2046JEGmOM2bn74VAM7c/KxHFuwI16YeYhmVkSpu
	mU4SqSzJZq5n+O6F5kJEMOdQO34FC3zXMbOPmHUtN9QyhZwIHFnEFzhp1ITDs6SRScPIdfs/R3jU6
	4coZ6uJipXD6NAVwcIZ/6Uqwhsp126eQDybX1yF40erYEm2Tk/tebHal3/PkwQEC8NZOBX8U9HBKY
	pLA+CgLelkCnDNL2HIrhRR8TvD3FeupJVqZQ==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Thu, 31 Dec 2026 16:42:48 +0100
Subject: [PATCH] drm/omap: dsi: Avoid deferring probe after host
 registration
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
Message-Id: <20261231-dsi-lifecycle-fix-v1-1-34d51716339f@kemnade.info>
X-B4-Tracking: v=1; b=H4sIAPd3NmsC/yXMQQqDQAyF4atI1gacsbTVq4iLacy0EVGZqCji3
 R3t8nvw/h2Ug7BCmewQeBGVoY8waQL0c/2XUZposJl9GpsbbFSwE8+0UcfoZcWscGRf+ePtvYH
 4GwPH+W5W9d86f1qm6QrBcZwbZck/dQAAAA==
X-Change-ID: 20261231-dsi-lifecycle-fix-09ac27348ff1
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Tomi Valkeinen <tomi.valkeinen@ti.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=5849; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=MuiIuQGBakyN7+qfLBeXLaQfcBPYRKZyEVgZmYz2TPw=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrNngIuRt7xzlzbiFOHEgVkizxEjdzQYZE1miL5
 N2GYR+SssuJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazZ4CAAKCRCEYUX6QCjc
 8aAlD/0WXMiqU/7kThz4TH9ZpJPioKKBTLejLIuzXCh04WF5Dh5oKd9B1s9qQwqXnLZD4r9L5M3
 DmagiBsxschCwA6M8dEVPPN7nBj2kIeprwabGP4RypVYEIXFnzHbN5qXFyoCuuU4gSGWpS3ArYN
 cDTek+s4/BCIVmXXfSVH7f7cuVFm7SDCsF7CGsAgsVzycDvrqjZcNZO91veg3HtqaLywyZkTWHz
 PwY3qNDtQw5wL7fVgFD+vWdjmI+KKmicdUUFgTg6bYk6Ns4eW4AMMaK10e3SzY+s1snWjo1gqcR
 9bKxVWCWsQQ8J6TfNxmVn+jkyf9AwdQpk9U8N529kjr81Ymb4MxmhQ4eoXuKTRoPK6l8Dr2Lq4w
 Xu5sXn2AM59pGLUxdnTM1KQ17sPVx+jDKjfnmRICfqJDiGLS8EyCCXiiK6xew+oH1FTeCFv5XS2
 ZqIpG+PI2oFnEW+e4e4OEfdU4KR/RABlvRHU/8o/jplrcqPaxeldytNw8HsPfkSlAtFGGaLuQMZ
 8EUCW2j3rfq7GF3cGG+YvyUc9AQjNA4f898YipVdGyeovPnZf3aS05KsDa/IuG0XjXzh+TaIkv/
 2cZi/WMD0sVFPBev2kGlbbbW/ozTxrGFBGuTCC7GWSpEmNLvI6ihrARRtiUCd1AK60m22VqY13w
 pPMjaPUZe2O6pDw==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

mipi_dsi_host_register() creates MIPI DSI child devices. If the
downstream bridge has not probed yet, dsi_init_output() returns
-EPROBE_DEFER and dsi_probe() unregisters the host. A child binding
successfully can trigger another deferred probe, resulting in a loop
of registering and unregistering the child devices. That was observed
during analysis of life cycle issues pointed out by Sashiko with the
addition of SPI child devices to the TC358762 bridge:
https://lore.kernel.org/lkml/20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info/

Looking up the downstream bridge before registering the host would not
work either, as the bridge may belong to one of these child devices.

Instead, initialize the local output based on the presence of a remote
DT endpoint. Look up and attach the downstream bridge in the local
bridge's attach callback, which runs during the omapdrm platform
device's probe. The latter can defer without unregistering the DSI
host or its children.

Also register the DSI component before the host, as component_add()
can propagate a deferred probe from the component master bind. Since
adding the component can synchronously trigger omapdrm probing, defer
bridge attachment until the DSI host has been registered. Successful
probing of the DSI host or its downstream devices will trigger a
retry.

Fixes: 9cd87829522c0 ("drm/omap: dsi: introduce mipi_dsi_host")
Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
Found while trying to fix Sashiko issues on mentioned series, did same
ftrace analysis, did some hacks to find a solution, asked ChatGPT,
reviewed and tested the result by looking for probe / teardown cycles,
found none of them anymore.
---
 drivers/gpu/drm/omapdrm/dss/dsi.c | 63 ++++++++++++++++++++++++++-------------
 drivers/gpu/drm/omapdrm/dss/dsi.h |  1 +
 2 files changed, 44 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/omapdrm/dss/dsi.c b/drivers/gpu/drm/omapdrm/dss/dsi.c
index 838b34ea7e31e..a3563d88fd768 100644
--- a/drivers/gpu/drm/omapdrm/dss/dsi.c
+++ b/drivers/gpu/drm/omapdrm/dss/dsi.c
@@ -4610,12 +4610,28 @@ static int dsi_bridge_attach(struct drm_bridge *bridge,
 			     enum drm_bridge_attach_flags flags)
 {
 	struct dsi_data *dsi = drm_bridge_to_dsi(bridge);
+	struct drm_bridge *next_bridge;
+	int r;
 
 	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
 		return -EINVAL;
 
-	return drm_bridge_attach(encoder, dsi->output.next_bridge,
-				 bridge, flags);
+	/*
+	 * component_add() may have triggered the omapdrm probe before the
+	 * DSI host has been registered.
+	 */
+	if (!smp_load_acquire(&dsi->host_registered))
+		return -EPROBE_DEFER;
+
+	next_bridge = of_drm_get_bridge_by_endpoint(dsi->dev->of_node,
+						   dsi->output.of_port, 0);
+	if (IS_ERR(next_bridge))
+		return PTR_ERR(next_bridge);
+
+	r = drm_bridge_attach(encoder, next_bridge, bridge, flags);
+	drm_bridge_put(next_bridge);
+
+	return r;
 }
 
 static enum drm_mode_status
@@ -4710,10 +4726,10 @@ static void dsi_bridge_cleanup(struct dsi_data *dsi)
  * Probe & Remove, Suspend & Resume
  */
 
-static int dsi_init_output(struct dsi_data *dsi)
+static void dsi_init_output(struct dsi_data *dsi)
 {
 	struct omap_dss_device *out = &dsi->output;
-	int r;
+	struct device_node *remote;
 
 	dsi_bridge_init(dsi);
 
@@ -4730,15 +4746,20 @@ static int dsi_init_output(struct dsi_data *dsi)
 		       | DRM_BUS_FLAG_DE_HIGH
 		       | DRM_BUS_FLAG_SYNC_DRIVE_NEGEDGE;
 
-	r = omapdss_device_init_output(out, &dsi->bridge);
-	if (r < 0) {
-		dsi_bridge_cleanup(dsi);
-		return r;
+	/*
+	 * Only expose an output if there is a video sink in the DT.
+	 * Look up its bridge in dsi_bridge_attach(), not in our probe.
+	 */
+	if (of_graph_is_present(out->dev->of_node)) {
+		remote = of_graph_get_remote_node(out->dev->of_node,
+						  out->of_port, 0);
+		if (remote) {
+			out->bridge = drm_bridge_get(&dsi->bridge);
+			of_node_put(remote);
+		}
 	}
 
 	omapdss_device_register(out);
-
-	return 0;
 }
 
 static void dsi_uninit_output(struct dsi_data *dsi)
@@ -5013,26 +5034,28 @@ static int dsi_probe(struct platform_device *pdev)
 		goto err_pm_disable;
 	}
 
+	dsi_init_output(dsi);
+
+	r = component_add(&pdev->dev, &dsi_component_ops);
+	if (r)
+		goto err_uninit_output;
+
+	/* Do not defer probing after registering the DSI child devices. */
 	r = mipi_dsi_host_register(&dsi->host);
 	if (r < 0) {
 		dev_err(&pdev->dev, "failed to register DSI host: %d\n", r);
-		goto err_pm_disable;
+		goto err_component_del;
 	}
 
-	r = dsi_init_output(dsi);
-	if (r)
-		goto err_dsi_host_unregister;
-
-	r = component_add(&pdev->dev, &dsi_component_ops);
-	if (r)
-		goto err_uninit_output;
+	/* Paired with smp_load_acquire() in dsi_bridge_attach(). */
+	smp_store_release(&dsi->host_registered, true);
 
 	return 0;
 
+err_component_del:
+	component_del(&pdev->dev, &dsi_component_ops);
 err_uninit_output:
 	dsi_uninit_output(dsi);
-err_dsi_host_unregister:
-	mipi_dsi_host_unregister(&dsi->host);
 err_pm_disable:
 	pm_runtime_disable(dev);
 	return r;
diff --git a/drivers/gpu/drm/omapdrm/dss/dsi.h b/drivers/gpu/drm/omapdrm/dss/dsi.h
index 2b25247ea8935..54bc3e37d936f 100644
--- a/drivers/gpu/drm/omapdrm/dss/dsi.h
+++ b/drivers/gpu/drm/omapdrm/dss/dsi.h
@@ -354,6 +354,7 @@ struct dsi_data {
 	struct dss_device *dss;
 
 	struct mipi_dsi_host host;
+	bool host_registered;
 
 	struct dispc_clock_info user_dispc_cinfo;
 	struct dss_pll_clock_info user_dsi_cinfo;

---
base-commit: 9ca8ec2d657977718af097b914509fa4fe7e482a
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261231-dsi-lifecycle-fix-09ac27348ff1

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>

