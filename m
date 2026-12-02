Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207960;
	b=uTZW8d2Y4kqB9x38bED0L5pftyPYl2pe2N29mmybHJlDOWeUgQwtVP2+0K4+47NApNbE
	 R+9+wneTNsceGtb50y1N2JrCwDwryRJEhPy4o9XZ3rIbH3I0o0tZdYTzdb/X8XSbhiuPg
	 pwF7NZ3PaHgR/L3we98sUjxsRQxi4XSrdrYNhD8u0pAH6NzH/i3oYxBxN9v3RhfMVBG86
	 HS+5JQxCAIKSTWFG/shn8mBGxD+uU/K+01/E99LroYkP7zH/hsOW0vHpebynMQ3GR72nP
	 GkR6vD5GOcnWL9R6J13o41RJ/qp9vwbY7WEdMRDIds8hpFD2H0eSmFL+l5HGh6Z8syA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eJCk6DW4mXXYelzL1NmWhCeax0N5n4HAEm9jVpJnwb0=;
	b=Wzv7z7GuNfgcVDfOf0CKR5g/piIkXujg79jOy82/z3Dfgg7JWDpHyfjXOZxK/oGJ6rY/
	 XNDiGmwvwnXmWNB/bNuOa1NVpqwLUEqmV8BL3xpoF6MyAJ4Qm9MuxmpbuPOrv4Y83Z+vR
	 A5HD5vKQWb0+3A+asQFjH6OiKKfj78btvfw+EPHXOWxOsjJJ5nj6dJfq7o6teMJTJUSRM
	 yhKhJky8+pk1JkvkWSw0vPHP7qVRKfEgGCAYjaF3OI/JT7HPyPP6ekTFwmcZ4rBi5L7ha
	 9Tuv7Wz5WRsPfijqrWODv+ioUirN9v+yWUoveUdFSh9e0MnpKloTmATA9bmwmwxsyUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=TeodiYVG;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32F1606A692
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C32F1606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=TeodiYVG
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a42b34e930so11424600f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796207955; x=1796812755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eJCk6DW4mXXYelzL1NmWhCeax0N5n4HAEm9jVpJnwb0=;
        b=TeodiYVGa2CXbfHV7vPcKBUXuShwYAf/+kDMV1OBrE84qDBMMKEoAHgr0mSt1EcczG
         1WWNrBSV8ttbtdKBwLjMz9ykaLzEu1x/nCNQbFdwnVLB/qDQ9BaxHyuiGw8A0gNca9AS
         RwvGO7ua2QL83lrAt9p6njAv9Ue949K0onOeQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207955; x=1796812755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eJCk6DW4mXXYelzL1NmWhCeax0N5n4HAEm9jVpJnwb0=;
        b=BtksxqKarlkMSvW1FHGHf5VwJdnselKQFccw2hjWSMgdQZgTW3rP/gioKC3eXlrITf
         iTDoLTahOqmn1C4PQb7vwGJC0Jhb4X+Lm4bIvtvc1Q3o9qypXBdMVgczLqqU68yYnYp8
         auVrEmv3ZIUcgwVMYBJ8BHks0r3zX8WLLGSTCY2GmT6TGjWqGFUbp+D3nonX15jUx5U+
         +CaCnxtBp0ZiuD6gVlp2bCWupBFnyJM4hoSf3DkIhlTdgW8XssF188IETFXYcN23uXKL
         XokfbfBOKRwpZQZ5NL5dcx5ApjKiofEEfo9jE+3gMUIVpd++7OHvlXY2ThPY3YMIu8fG
         +mrw==
X-Forwarded-Encrypted: i=1; AL+hErHgYqMOZiOPwKZe5p3c8UmTzaLBzFYg9+7mqPmxVFHeAqr1TC9A/FH4DXYcN08rfuF2RiGhgI9u7I7gV6A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zkq2o80n8TQ+KODJzSWv/HD184SyxGy44QMMUu2B2s8zBduVt
	jpHs1ZRW/4vzRKAQDOhTMEPv4/g85iJqdVG1m4YAU3kGWTxIMZkJzVE9SqzCzB/CWlA=
X-Gm-Gg: AZFdTZfkdHIiGjfg3fo5mqcUoz/vC6ZtQF+0bSRVu2XEIrTA5QdEgfP61CXAxji+/ib
	aRgpS8Q5v1DlnNf0b+v4rdgE5OkxUUAHOu0FPTSiR61u8n+rn6PEMSYW+Hdk7zOmb2Dv8221eSX
	0AeE7c2EcakjXZsESWwZfEX0aHcRCCg2G2lZfgHgeydhfWlQXxAbHCnrKbOHX7JA5lHung/XsFv
	sDKZUlcBZB4zjQJNNTqv56OC1s39cvsxmLiFq2uDOOYGTMBVfx2bFmr5XY9Suir3DVqx1jaZGVz
	Qr+Ee7gjSRYHEcvuZXgw3RQpLOCLfjSgt1BAns2FYktoXpVYXIDT7w5E26g5aL9klBzz83+vNr0
	HpoHeP8A+6MqzR0tJxHmnCKmWPbOIe1oKUwr2xWkgE4wBf/ETiKBxMLAHgU55eE+f0mMucxjIS2
	SlUGR/RrHJlYCi0I+onytSkbWw6/3GXG58FkAfcwvYeEbI9HuJMns17dAyGm49zXOZtsctkta+M
	WtZvxtfRp3pq8t/23TcveDzl6BYjRtakYzFcli8aQiynZKLB6UQsBAwQFCE6XEelprYTEJ7R8jz
	/49g4Wya/t6tuHWyonQ2i1WE6vnMxzxhi9oKDjYMJsbTtmbQGmFYs8oPOTy8tr28NCKsRRv9E5H
	sSb0ggwi/6OlGDduqY9QB
X-Received: by 2002:a5d:5f91:0:b0:48e:6812:5ef1 with SMTP id ffacd0b85a97d-4abb2910559mr77421623f8f.25.1796207955120;
        Wed, 02 Dec 2026 02:39:15 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:39:14 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com,
	simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Inki Dae <inki.dae@samsung.com>,
	Jagan Teki <jagan@amarulasolutions.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 5/6] drm/bridge: samsung-dsim: Implement hw state readout
Date: Wed,  2 Dec 2026 11:38:53 +0100
Message-ID: <20261202103901.577431-6-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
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

Read out the state of the bridge from the hardware, so that a video
stream left running by the bootloader is taken over without
initializing the bridge again.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v2:
- Update the atomic_sro_install_state hook to its new prototype
- Save the mode read out from the hardware, as no mode_set is run and
  the PLL is configured from it when the bridge is enabled again

 drivers/gpu/drm/bridge/samsung-dsim.c | 130 +++++++++++++++++++++++---
 1 file changed, 117 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/bridge/samsung-dsim.c b/drivers/gpu/drm/bridge/samsung-dsim.c
index 480e568dd2c9..9b950e2e779d 100644
--- a/drivers/gpu/drm/bridge/samsung-dsim.c
+++ b/drivers/gpu/drm/bridge/samsung-dsim.c
@@ -20,11 +20,15 @@
 #include <linux/of.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
 #include <linux/units.h>
 
 #include <video/mipi_display.h>
 
 #include <drm/bridge/samsung-dsim.h>
+#include <drm/drm_atomic_state_readout.h>
+#include <drm/drm_atomic_state_readout_helper.h>
+#include <drm/drm_connector.h>
 #include <drm/drm_print.h>
 
 /* returns true iff both arguments logically differs */
@@ -1562,6 +1566,17 @@ static int samsung_dsim_transfer(struct samsung_dsim *dsi,
 	return xfer->result;
 }
 
+static void samsung_dsim_unmask_irqs(struct samsung_dsim *dsi)
+{
+	unsigned long mask = ~(DSIM_INT_RX_DONE |
+			       DSIM_INT_SFR_FIFO_EMPTY |
+			       DSIM_INT_SFR_HDR_FIFO_EMPTY |
+			       DSIM_INT_RX_ECC_ERR |
+			       DSIM_INT_SW_RST_RELEASE);
+
+	samsung_dsim_write(dsi, DSIM_INTMSK_REG, mask);
+}
+
 static irqreturn_t samsung_dsim_irq(int irq, void *dev_id)
 {
 	struct samsung_dsim *dsi = dev_id;
@@ -1578,12 +1593,7 @@ static irqreturn_t samsung_dsim_irq(int irq, void *dev_id)
 	samsung_dsim_write(dsi, DSIM_INTSRC_REG, status);
 
 	if (status & DSIM_INT_SW_RST_RELEASE) {
-		unsigned long mask = ~(DSIM_INT_RX_DONE |
-				       DSIM_INT_SFR_FIFO_EMPTY |
-				       DSIM_INT_SFR_HDR_FIFO_EMPTY |
-				       DSIM_INT_RX_ECC_ERR |
-				       DSIM_INT_SW_RST_RELEASE);
-		samsung_dsim_write(dsi, DSIM_INTMSK_REG, mask);
+		samsung_dsim_unmask_irqs(dsi);
 		complete(&dsi->completed);
 		return IRQ_HANDLED;
 	}
@@ -1758,14 +1768,9 @@ samsung_dsim_atomic_get_input_bus_fmts(struct drm_bridge *bridge,
 	return input_fmts;
 }
 
-static int samsung_dsim_atomic_check(struct drm_bridge *bridge,
-				     struct drm_bridge_state *bridge_state,
-				     struct drm_crtc_state *crtc_state,
-				     struct drm_connector_state *conn_state)
+static void samsung_dsim_fixup_mode(struct samsung_dsim *dsi,
+				    struct drm_display_mode *adjusted_mode)
 {
-	struct samsung_dsim *dsi = bridge_to_dsi(bridge);
-	struct drm_display_mode *adjusted_mode = &crtc_state->adjusted_mode;
-
 	/*
 	 * The i.MX8M Mini/Nano glue logic between LCDIF and DSIM
 	 * inverts HS/VS/DE sync signals polarity, therefore, while
@@ -1808,6 +1813,16 @@ static int samsung_dsim_atomic_check(struct drm_bridge *bridge,
 			adjusted_mode->htotal      += remainder;
 		}
 	}
+}
+
+static int samsung_dsim_atomic_check(struct drm_bridge *bridge,
+				     struct drm_bridge_state *bridge_state,
+				     struct drm_crtc_state *crtc_state,
+				     struct drm_connector_state *conn_state)
+{
+	struct samsung_dsim *dsi = bridge_to_dsi(bridge);
+
+	samsung_dsim_fixup_mode(dsi, &crtc_state->adjusted_mode);
 
 	return 0;
 }
@@ -1831,6 +1846,92 @@ static int samsung_dsim_attach(struct drm_bridge *bridge,
 				 flags);
 }
 
+static bool samsung_dsim_hw_is_running(struct samsung_dsim *dsi)
+{
+	const struct samsung_dsim_driver_data *driver_data = dsi->driver_data;
+	u32 reg;
+
+	if (!(samsung_dsim_read(dsi, DSIM_PLLCTRL_REG) & DSIM_PLL_EN))
+		return false;
+
+	if (driver_data->has_legacy_status_reg)
+		reg = samsung_dsim_read(dsi, DSIM_STATUS_REG);
+	else
+		reg = samsung_dsim_read(dsi, DSIM_LINK_STATUS_REG);
+
+	if (!(reg & BIT(driver_data->pll_stable_bit)))
+		return false;
+
+	return samsung_dsim_read(dsi, DSIM_MDRESOL_REG) & DSIM_MAIN_STAND_BY;
+}
+
+static int samsung_dsim_readout_state(struct drm_bridge *bridge,
+				      struct drm_atomic_sro_state *state,
+				      struct drm_bridge_state *bridge_state,
+				      struct drm_crtc_state *crtc_state,
+				      struct drm_connector_state *conn_state)
+{
+	struct samsung_dsim *dsi = bridge_to_dsi(bridge);
+	struct drm_display_info *info = &conn_state->connector->display_info;
+	u32 format = MEDIA_BUS_FMT_FIXED;
+	bool running;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(dsi->dev);
+	if (ret < 0)
+		return ret;
+
+	running = samsung_dsim_hw_is_running(dsi);
+	pm_runtime_put(dsi->dev);
+
+	/* The pipeline is active but the video stream is not */
+	if (!running)
+		return -EINVAL;
+
+	/* Rebuild the bus configuration the atomic helpers negotiate */
+	if (info->num_bus_formats)
+		format = info->bus_formats[0];
+
+	bridge_state->output_bus_cfg.format = format;
+	bridge_state->output_bus_cfg.flags = info->bus_flags;
+
+	if (!samsung_dsim_pixel_output_fmt_supported(format))
+		format = MEDIA_BUS_FMT_RGB888_1X24;
+
+	bridge_state->input_bus_cfg.format = format;
+	bridge_state->input_bus_cfg.flags = info->bus_flags;
+
+	/* The mode fixups done in atomic_check can't be read back */
+	samsung_dsim_fixup_mode(dsi, &crtc_state->adjusted_mode);
+
+	return 0;
+}
+
+static void samsung_dsim_install_state(struct drm_bridge *bridge,
+				       struct drm_bridge_state *bridge_state,
+				       struct drm_crtc_state *crtc_state,
+				       struct drm_connector_state *conn_state)
+{
+	struct samsung_dsim *dsi = bridge_to_dsi(bridge);
+
+	/* No mode_set is run for a state read out from the hardware */
+	drm_mode_copy(&dsi->mode, &crtc_state->adjusted_mode);
+
+	/* Take the reference samsung_dsim_atomic_pre_enable() would have */
+	if (pm_runtime_resume_and_get(dsi->dev) < 0) {
+		dev_err(dsi->dev, "failed to enable DSI device.\n");
+		return;
+	}
+
+	samsung_dsim_write(dsi, DSIM_INTSRC_REG,
+			   samsung_dsim_read(dsi, DSIM_INTSRC_REG));
+	samsung_dsim_unmask_irqs(dsi);
+	samsung_dsim_enable_irq(dsi);
+
+	dsi->state |= DSIM_STATE_ENABLED | DSIM_STATE_INITIALIZED |
+		      DSIM_STATE_VIDOUT_AVAILABLE;
+}
+
 static const struct drm_bridge_funcs samsung_dsim_bridge_funcs = {
 	.atomic_duplicate_state		= drm_atomic_helper_bridge_duplicate_state,
 	.atomic_destroy_state		= drm_atomic_helper_bridge_destroy_state,
@@ -1843,6 +1944,9 @@ static const struct drm_bridge_funcs samsung_dsim_bridge_funcs = {
 	.atomic_post_disable		= samsung_dsim_atomic_post_disable,
 	.mode_set			= samsung_dsim_mode_set,
 	.attach				= samsung_dsim_attach,
+	.atomic_sro_readout_state	= samsung_dsim_readout_state,
+	.atomic_sro_install_state	= samsung_dsim_install_state,
+	.atomic_sro_compare_state	= drm_atomic_helper_bridge_compare_state,
 };
 
 static irqreturn_t samsung_dsim_te_irq_handler(int irq, void *dev_id)
-- 
2.43.0

