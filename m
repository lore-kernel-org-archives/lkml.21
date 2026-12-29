Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561104;
	b=emorWFXetAn0jVhzk1rn9zvDCPUq7mpxNF8+XXfw8sSIg7447bL5hnvJv86jnqx8ZhHC
	 HJdZcRbe4OhFj+V9MBp72nOlfgRn99KlfeRAnvE5rJwZV6E8xdx8OfaLBXp1pH1ICGMug
	 7rDpeL12qRw62Zsf76Tmjaq2NuXlG6KnPX+02iwwI/CV7O8XH/2aNsAGndwRN+CNVj/Z4
	 3/d4ZO0sTKVGXjMcQOQlbw8qYID21P/DHlA/GedTEW9islVs9IT/1+W6aD8g4yDfT1vGv
	 CkKTKtdYnf0ohuMgoiCbycXvQYMI2xVys+reSeWmT9wSoyNLRfhzO/V5kHP3smUnW8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yh7n6wdFgE3qbWhf26ruUowfGdJT5jhCZcbo/W4bYBQ=;
	b=ILwPhlFcEPB7BYogdv5AcHXeAbcBdyYn45F8uRxkFRuvYSwyl1Snmp/2w283T16hp2VX
	 oBwviyBpJCmc7t8YU0XLdWb5pdPGNOlm/VnGPkcW7HfG0SHu0KytfeL7K/lmzaN4QrErU
	 tgfl2YlUxXPEGo4oeHISkKw7GsqQonjY46p3HxqlXSeLtK/hlOd3s+4g6WG7DbkV1dhuS
	 LMVz3nRk0OqtfP4BDoJ34NGCabCVZ/2ddpRoLkZfRjAD78l9TPsOw5xDUZdRvlaapaT9I
	 JYlo+JOHtW/KHgIOvK8yWxxnrVcx7PqF0izdH2qG7UqC0ONEntbo5S8uq6GawOtM7+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=iT8Zx3Nv;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC4D606A68E
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC4D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=iT8Zx3Nv
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so39460155e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798561102; x=1799165902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yh7n6wdFgE3qbWhf26ruUowfGdJT5jhCZcbo/W4bYBQ=;
        b=iT8Zx3Nv04ZUdtRXHdnhfsdsM/cxugRfMFXJEvd5LdaExr3yTXc2Mucfb9OBIfHJvZ
         0HrXSlJl4U/tfZyCdZuBvQxWqOjT0ks+yKt9UqzY+MKFAWZaEhcjNSrzY47wvNqYQlxG
         GNKTEg8Bnvqg8txmj6o6L0/yt7eH99k1uPCjU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561102; x=1799165902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yh7n6wdFgE3qbWhf26ruUowfGdJT5jhCZcbo/W4bYBQ=;
        b=jobT6hOY5yKiAxdXW/6hnIWfpe6wl5Q8osGzHoNpdBvCqS4P46AEmYHq6pNrfVI/GJ
         AYi3ChUb+mSc5nbOGODeoXjosTfp06FU7yldzTNy2OoYdq7XkbD86/f31F2GdOPcc4yk
         GskId6xZL6ieSXvKl1+nw9j9zZ8sXP+j7VhQzvig6rQLd4tt3HRx19F1p9im3k7hHTEi
         TzIPNvreZwvllSk7FuExpEHLpGej7kDuuzpiY/JTAnUhVBasTmhEDhpx4SYWDLXCcUJv
         HCYyUOr+z3OrtYydql50Et/rD/wiVufkKIe2zrSoaS1C8bsWw8MQoiNgZCEWt/za0thE
         rKlQ==
X-Forwarded-Encrypted: i=1; AL+hErFNmKjdlQ5H5o8m8tWNtF59ngIJOk7LCx8cIHPgdw/T9vobezU1zq+gUAmLa48y0Kq5FpvTcx3+HxY8deY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEarEIpBxIFUEOLUPeM2vgsfGnxePScJZxoBfH5ZyJvMaup5XnI
	zyIvz+zzi9bkXSmeBwAfEREKI7N2YCzsaAfNjM4y+DboCuEtL20EO6RWAgJYpYmOW8g=
X-Gm-Gg: AZFdTZeXxV6msA1MQPWWcsxE87QOPRK9426z0P0hjLIZqR570XZ939veOVwdQ3ejFSY
	baQOOrmsbz7qtf/MVpC0drmqyiN91t3a+CMut0kuFvPHL+Te3imM2O5ksej/pEi0l79BxGl4uGX
	Ptz54whAyKmH0OE1tnl5lPLIfJNaa39PHwuPI+9hlWqZUmaGLTjG5zHzRWkEPmC73PFD2X0Ro6H
	9I2lBg0MryxdlJUPaNvhOiGEhR+/q5mC6nx1U2HY0Ftm1ozEYtRFRhbHpEAUiRPSa/xhBxvLZ0C
	S7NX/rLzCYddLeP9G/1CQE6qjy1M85bG3939fEnrQadXBkBwTgZz8oTzmy+sALmsJFcAP602EkS
	aVyl5RuuxsjYdVxgsmS+OxIA404YANExZjbee0fcuVfttd/FmNpcT4JHqW7ZSsMYNqUTdy04oDJ
	XbZMMn9LfVHZtr/3Dlsp1MN803pnlyqHo2gFO2XOplVXrtwPgCYC8U/UJgHAR+C84i2dWKAXeoP
	YGDhS0hg15YONfyEWo24JqJuoahZ4peoPi19U9WtfhSmf2VGUzKvyRZRRT4ekgTFXYvmbh79bnY
	hV/N41360VifIzDvMcZm7HLenUXKwJpievQWv1i5Y03qQJlgJWiN5WQmvbVlT2d0Ay3IofghOST
	C8bqS8NNFmiFNr+9nuq+X5YC75B/ptNxoO9hdmi1jh9d1Od6pFHjtl8mBzpMx0IeEZPYLQkdmAd
	g9rj6BLNOguiOBkoLezr9wLqramEGHWWwRw9TqTNVzWMyx
X-Received: by 2002:a05:600c:8b74:b0:4bd:c248:797a with SMTP id 5b1f17b1804b1-4bdcf88f629mr368674325e9.5.1798561101905;
        Tue, 29 Dec 2026 08:18:21 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:18:21 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	simon.holesch@bshg.com,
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
Subject: [RFC PATCH v4 5/6] drm/bridge: samsung-dsim: Implement hw state readout
Date: Tue, 29 Dec 2026 17:18:01 +0100
Message-ID: <20261229161806.384921-6-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
References: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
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

(no changes since v2)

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

