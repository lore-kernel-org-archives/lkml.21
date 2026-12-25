Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241502;
	b=aBuzpts+6td5St8ww+CZV7oe5xqjTm/MBFg59WzvMQ93LoNfjVGBqMbFYnmP76Xs/4qb
	 uJkq4uRZxdyTjCDXguYq/NeCp1m/iEFfDrp1IcQxbPX0D8B/gGGp+yk7mB0x8lqVLp8KI
	 eVQIRVON6+rSPIIliKOQU16N3/MfUTnGwLI/dwXHoGk2Txlh4V6FHFaZu9062/DxPEror
	 SduW/+1e+C/7hCwk0t5QHzzweAdoYdf+xQV/juAtVYnRqtF5VAePO04dxUSKX8jomB4JV
	 0+++Y4WJmlsl85mNQJQOu27FmvcoayfM8wBmJdxnxnpDXUAz0xrHm6I71KBqBbaP63w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nD87Q+d8yq4bFbPiJxM56wAMCU/3e+vGGZ5hYbO3oN4=;
	b=5pu8nJ1SpafbiD6OFFcBui4WMLpPyW0akz3b2Da1kvBaWO3eOprild+z6d0x2dgJGQWW
	 JhpnxL83fKL0+Tej3ZrqSrTjcMg0sVZGp6TATu+by9Pc1+pM/IzGReZ62THXtHsYMPAEq
	 ODDre3WsNzGUTFUCb1EGmzDSdqeCutYPL1tLSTwqJfYDDR4TD1w34ixT86RUBH+K4xf/M
	 LFFLm6Z6oOCz0w6IQoPSbjgxcr6xpkuNyzQVjY4TekZVujV2TDXJ+DVrf3mDNfQ4qYkBe
	 CVvyhcwN668Km98SvFcMCISTN0CgzdM8oCJHNatUo65wsfV2t7Vghlk8lyEdRky10JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pR3GiA7x;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8F0606A336
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A8F0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pR3GiA7x
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so25656905e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241501; x=1798846301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nD87Q+d8yq4bFbPiJxM56wAMCU/3e+vGGZ5hYbO3oN4=;
        b=pR3GiA7xUnno8eI0gIXa+uWEDCR95kAT+kL5fES001bAh937kgRTiNyuseJKdzukaM
         qKv9nrOINbOQ59sJbBDR0mnLPr/XY0ghsQCjpm+f/DIkvVLKXGOboFiAts8iTV8UdgGn
         xzec8eVSzz/6bKBfTufBU2/zfwEyZ80tIYByl6ZRuTgI8/C1RzH/tEFDSXpqXQYa64Tx
         8F6PxHPaHmQBOWv6EHo9hsqp1qskgYR/fi4kQ9PINkxHgSDLEhXtrdsWY4iYHLRsaDEs
         RCqyv7hhDwcwyaciVmYNNYmg9VAwlq3EKWIPpepFqfBTWuRBTuzJOfLGcBknzuAuc8N8
         IODQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241501; x=1798846301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nD87Q+d8yq4bFbPiJxM56wAMCU/3e+vGGZ5hYbO3oN4=;
        b=sIIA9qd12kfyppb0fea0Gm5+vlB4YcFApNQGhGTEUdtm8NK5bZc/iuFJDMhb61gqVI
         J9qKFTXL/33m40kiKURK+MB29jrG5B7RxexJqaX/QIptQiao82EQIbRZK+rWr/0tCzp+
         V1LrWpxB14WuUJdAd7cUeuA15X109FgcsWwVb5KILFGFGoxIwWrmnK9gAgw38jcyWRc3
         0wtgIdDF5on9SA+PJr/Vu4gKXnLmBrIynDZ7yfPGxM9XxMe8SPa7LxCyTVZF2WxahEbt
         gmvm2DAPvSBrafWmGhdfsHTQIb3CHqIVwp1eRzC1+/fQe6LKg0L3d2alUWxEgSiQBJ+K
         HWcg==
X-Forwarded-Encrypted: i=1; AL+hErFRo+nPekpcPQChmjV3WyeO+qAzXqx3GUdsnCoa1phjfHLQFkzT3iT6+0fA3YbZN0MyP/89KwuWmW/aMyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFL4SwZAMXKfMlhaNXLmsvgQl9b05UHiVzixVq1TxVNcB9zgA07
	CmGIFCCtTDrQ+Er9TvSkFj/UyTnBY9M7mhv3X5q8Z7N4+6MMJFWl3dc=
X-Gm-Gg: AZFdTZf8AXXGM3ES+xN7g31Y4oAy2NKvHOnqSRnuD46c0tpdEO9PEp33frLPKv53OHW
	7wPMbCmh+GSIdFQtpono1Tg+d11nAKluIJZZqw4tlL3VIkFWBjPZCOLvgVhQ+UvDrurFfRoE5SA
	6XlhiUVYMYV+RIXympSD5+7YXkxxrvMzxcOt7JHbsfXcvahuOk+CtnXWsYwOzbk53Ev38nqvw+F
	XLorn2YBh2sDI0th5N+eEYZ7rFJtZXerfvtjk2MdHrgwRp7Bu1PrD0r9l1c1n5EX+VLnbdv9hku
	kBdm+ZoTaSumNmCAGMc7fvllHfqQ95/WvHH9hF6AfQlHj5vGarnRNmxORKdvJAUg4gRKdQ1MgOv
	6ZvJX0OHMwUVN1+sKtiZL0gSQGBIrl3D7V/XLF8t/t72gBjkYp6FVOfP3+s96fAPFHo7uDChUxV
	Lf0FppojNsBDatmfJfG14Fx7Cd+x1IuI/sO5svonTc8IavlaDy62ZOfIJMMX0CSMFsXO1qOcZIL
	eMmMFWKo0BR+jTeDCbU+o8NusnCkljAJ3XtbCe93fztTFNMtGEWuaUSvcrHU98PbHkKJAMWRDUW
	DdPx04ZeHs6Yn2VgcfX9YBu923N8vbXzBdMbT723eU+ClJDD2CK0/bXjEu9RE0+aezksMD9HsXO
	msjtow4iQ8t/MGDc+cw==
X-Received: by 2002:a05:600c:8b74:b0:4bd:c7e8:ae1f with SMTP id 5b1f17b1804b1-4bdcf89132emr204648585e9.6.1798241500610;
        Fri, 25 Dec 2026 15:31:40 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm435265315e9.12.2026.12.25.15.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:31:39 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 2/2] drm/msm/dp: support eDP panels and bridges without aux-bus
Date: Sat, 26 Dec 2026 00:31:27 +0100
Message-ID: <20261225233127.23390-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
References: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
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

msm_dp_display_get_connector_type() currently treats a controller as eDP
only when an aux-bus/panel child node is present in DT. Boards that wire
a non-aux-bus eDP panel or an eDP-to-LVDS bridge (such as nxp-ptn3460)
to port@1 are therefore configured as external DisplayPort: the PHY is
put in PHY_SUBMODE_DP instead of PHY_SUBMODE_EDP, eDP mode bring-up is
skipped, and external DP bridge ops are registered instead of
msm_edp_bridge_ops.

Check the downstream DT graph from port@1 during probe using
of_drm_find_panel() and of_drm_find_and_get_bridge(), walking past
transparent DRM_MODE_CONNECTOR_Unknown bridges (such as the QMP combo
PHY drm_aux_bridge or redrivers) to find the endpoint connector type
without allocating a panel_bridge early. Treat DRM_MODE_CONNECTOR_eDP
and DRM_MODE_CONNECTOR_LVDS endpoints as eDP, and only populate the DP
AUX bus when an available aux-bus/panel child exists.

Fixes: d8f177ba1b98 ("drm/msm/dp: Add support for determining the eDP/DP mode from DT")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 140 ++++++++++++++++++++++++----
 1 file changed, 124 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 0fa1bdfc6c59..ada0bbd8b347 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -8,6 +8,7 @@
 #include <linux/uaccess.h>
 #include <linux/debugfs.h>
 #include <linux/component.h>
+#include <linux/of_graph.h>
 #include <linux/of_irq.h>
 #include <linux/phy/phy.h>
 #include <linux/delay.h>
@@ -15,6 +16,7 @@
 #include <drm/display/drm_dp_aux_bus.h>
 #include <drm/display/drm_hdmi_audio_helper.h>
 #include <drm/drm_edid.h>
+#include <drm/drm_panel.h>
 
 #include "msm_drv.h"
 #include "msm_kms.h"
@@ -1177,23 +1179,127 @@ static int msm_dp_auxbus_done_probe(struct drm_dp_aux *aux)
 	return msm_dp_display_probe_tail(aux->dev);
 }
 
-static int msm_dp_display_get_connector_type(struct platform_device *pdev,
-					 const struct msm_dp_desc *desc)
+static bool msm_dp_display_has_aux_bus_panel(struct device_node *node)
 {
-	struct device_node *node = pdev->dev.of_node;
-	struct device_node *aux_bus = of_get_child_by_name(node, "aux-bus");
-	struct device_node *panel = of_get_child_by_name(aux_bus, "panel");
-	int connector_type;
-
-	if (panel)
-		connector_type = DRM_MODE_CONNECTOR_eDP;
-	else
-		connector_type = DRM_MODE_SUBCONNECTOR_DisplayPort;
+	struct device_node *aux_bus;
+	struct device_node *panel;
 
+	/* Match of_dp_aux_populate_bus() availability lookup semantics. */
+	aux_bus = of_get_child_by_name(node, "aux-bus");
+	panel = of_get_available_child_by_name(aux_bus, "panel");
 	of_node_put(panel);
 	of_node_put(aux_bus);
 
-	return connector_type;
+	return panel;
+}
+
+static int msm_dp_display_get_downstream_type(struct device_node *node)
+{
+	struct device_node *prev_node;
+	struct device_node *remote;
+	int type = DRM_MODE_CONNECTOR_Unknown;
+	int hops = 0;
+
+	if (!of_graph_is_present(node))
+		return DRM_MODE_CONNECTOR_Unknown;
+
+	remote = of_graph_get_remote_node(node, 1, 0);
+	if (!remote)
+		return DRM_MODE_CONNECTOR_Unknown;
+
+	prev_node = of_node_get(node);
+
+	while (remote) {
+		struct drm_panel *panel;
+		struct drm_bridge *bridge;
+		struct device_node *next_remote;
+
+		panel = of_drm_find_panel(remote);
+		if (!IS_ERR(panel)) {
+			type = panel->connector_type;
+			drm_panel_put(panel);
+			break;
+		}
+
+		bridge = of_drm_find_and_get_bridge(remote);
+		if (!bridge) {
+			/*
+			 * Hop 0 is the controller's direct port@1 target, which
+			 * devm_drm_of_get_bridge() requires to probe. Beyond
+			 * hop 0, the preceding bridge is already registered, so
+			 * an unregistered remote is a passive/non-bridge node.
+			 */
+			if (hops == 0)
+				type = -EPROBE_DEFER;
+			break;
+		}
+
+		type = bridge->type;
+		drm_bridge_put(bridge);
+		if (type != DRM_MODE_CONNECTOR_Unknown)
+			break;
+
+		if (++hops >= 8) {
+			type = -EINVAL;
+			break;
+		}
+
+		next_remote = of_graph_get_remote_node(remote, 0, 0);
+		if (!next_remote || next_remote == prev_node) {
+			of_node_put(next_remote);
+			next_remote = of_graph_get_remote_node(remote, 1, 0);
+			if (!next_remote || next_remote == prev_node) {
+				of_node_put(next_remote);
+				next_remote = of_graph_get_remote_node(remote, 1, -1);
+			}
+		}
+		if (next_remote == prev_node) {
+			of_node_put(next_remote);
+			next_remote = NULL;
+		}
+
+		of_node_put(prev_node);
+		prev_node = remote;
+		remote = next_remote;
+	}
+
+	of_node_put(remote);
+	of_node_put(prev_node);
+
+	return type;
+}
+
+static int msm_dp_display_setup_connector_type(struct msm_dp_display_private *dp)
+{
+	struct platform_device *pdev = dp->msm_dp_display.pdev;
+	struct device_node *node = pdev->dev.of_node;
+	int bridge_type;
+
+	if (msm_dp_display_has_aux_bus_panel(node)) {
+		dp->msm_dp_display.connector_type = DRM_MODE_CONNECTOR_eDP;
+		dp->msm_dp_display.is_edp = true;
+		return 0;
+	}
+
+	bridge_type = msm_dp_display_get_downstream_type(node);
+	if (bridge_type < 0)
+		return dev_err_probe(&pdev->dev, bridge_type,
+				     "failed to resolve downstream bridge\n");
+
+	/*
+	 * Treat eDP panels and eDP-to-LVDS bridges (e.g. nxp-ptn3460,
+	 * parade-ps8622) as eDP on the controller side.
+	 */
+	if (bridge_type == DRM_MODE_CONNECTOR_eDP ||
+	    bridge_type == DRM_MODE_CONNECTOR_LVDS) {
+		dp->msm_dp_display.connector_type = DRM_MODE_CONNECTOR_eDP;
+		dp->msm_dp_display.is_edp = true;
+	} else {
+		dp->msm_dp_display.connector_type = DRM_MODE_CONNECTOR_DisplayPort;
+		dp->msm_dp_display.is_edp = false;
+	}
+
+	return 0;
 }
 
 static void __iomem *msm_dp_ioremap(struct platform_device *pdev, int idx, size_t *len)
@@ -1328,12 +1434,13 @@ static int msm_dp_display_probe(struct platform_device *pdev)
 
 	dp->msm_dp_display.pdev = pdev;
 	dp->id = desc->id;
-	dp->msm_dp_display.connector_type = msm_dp_display_get_connector_type(pdev, desc);
 	dp->wide_bus_supported = desc->wide_bus_supported;
-	dp->msm_dp_display.is_edp =
-		(dp->msm_dp_display.connector_type == DRM_MODE_CONNECTOR_eDP);
 	dp->hpd_isr_status = 0;
 
+	rc = msm_dp_display_setup_connector_type(dp);
+	if (rc)
+		return rc;
+
 	mutex_init(&dp->plugged_lock);
 
 	rc = msm_dp_display_get_io(dp);
@@ -1361,7 +1468,8 @@ static int msm_dp_display_probe(struct platform_device *pdev)
 	if (rc)
 		goto err;
 
-	if (dp->msm_dp_display.is_edp) {
+	if (dp->msm_dp_display.is_edp &&
+	    msm_dp_display_has_aux_bus_panel(pdev->dev.of_node)) {
 		rc = devm_of_dp_aux_populate_bus(dp->aux, msm_dp_auxbus_done_probe);
 		if (rc) {
 			DRM_ERROR("eDP auxbus population failed, rc=%d\n", rc);
-- 
2.50.1

