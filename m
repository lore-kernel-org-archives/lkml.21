Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562085;
	b=d7Xqvauz28t+MK61TnnatCfQgPk7fGWlp6GJ/Lcb82MIqSn5PfarItEE7rDePS/vPS1G
	 J5ue+0UQtjBJcaM1lL4+UBqIdxwt6jtdbQlGs/nwCYfVIJsbT0zYCCMgS3e0SEGzS4MSZ
	 85jhaG0QiIbDsZsUcs+MzcRN1FfytNTyloD8Tw0srbPzMbaqON0DRIKC4sAzDCC0CLMqJ
	 BZFPG9nAlt4acIr95e+bZN2wvhBpnCPOlOUUTDZavMQR0ffDdTLz44ePn6Tc3DlzJcHkT
	 /WegDiREg5FTT/++d65XAVe6IUS8XzlOjlkrgxNbBSZmzkTkl3GSlIo6sS8t2/vWZjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Fu4N4Z3B41M+9fUXOR67+m0+zTyUA8PhGkDDjR7ooY=;
	b=fjjm1eHprXtv5lKZqXYNy/QkfRba6ETArq801iSVe0w4bod3lShAu4vWs+AN7d6Wy/qH
	 nDjBA95k6wVfzG7cCtqQf+4VuYOkCkrmFedGIJk5l+L2EJnMv3QM0hlP0mQcd/1/UTUy4
	 zVc3Eecoeyz2klsfKLwlggckhxHpqaW+fBrni8sMsjYakuqTBQG7afCE1T7FxoHVwU1d1
	 1T4Efz5Y4cwmHAJcgMXCytB/IGWG0X5L4jgtEZDbQIuTaQAOSKCfkkfBKi/AcrpbdjW7H
	 bxY5l5b51XlpyDt857XKDCBMPAaYlI5QX6eouMKo/pYRD2Hpk7UuiqyOwlXLiQrn+Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="Jy/HOAW4";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E39606A692
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E39606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Jy/HOAW4
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd84544573so42588395e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798562083; x=1799166883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Fu4N4Z3B41M+9fUXOR67+m0+zTyUA8PhGkDDjR7ooY=;
        b=Jy/HOAW41SvWxuwZHlYdgbwHCGjj0j9sSPIt8msKU8gdItPmstiJp+fFcf0Fvjfwj1
         +RA+zA87Rk9dO6bR9ecc1Zbwwn7wJWPjrCqJQjSW6BshAzTAiWiWyvRScEKg5PQkVn7Z
         uX6lS/VeTbch970JPmewi/jOBiyIf2mX5nkfE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562083; x=1799166883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Fu4N4Z3B41M+9fUXOR67+m0+zTyUA8PhGkDDjR7ooY=;
        b=ZYiMC/qo1H26Y0C14ULFxBxWjwvKkAj6Egoh0YzKcXmFmt9IMEAvfpjvgY34568MZJ
         IQ6hbrq7KLdBytzHv2QmTeie/27HBSMcK4MA5vrTAWd7jzXCg03MmpzWk9JVnhdfx15O
         SBZ+6FlTgPEgGXIXMOLt9QxxR2J/j7eP+34X35YO6veWgvcBrCY2AwObYi+v5Aa4t2Ql
         XmBRfVqbk/RUfAt2Mbqz7nakwrQZfibycnMSmUz8z0RBaZja20mdk30fULf8tGwdrn/g
         OdzAND9wwI2s8hhctOqZjJnMcRsptKZJeE8LCoG74GJ2SUeSOK0BvbcTUZLzQdv1j8zn
         eqqw==
X-Forwarded-Encrypted: i=1; AL+hErHIYJGva1O/9k6jF0JeGh6ETGsH9Pamo1bcpHc1gUydW9E0xQ3RMm74cI9q24YSjCuLwHJKc2Jaszw22v8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaIMvqle0Atz1HpNzIJPNjWwbJvcVCrx59bNtAc508wkt/BPeN
	8agRDpQQacsCVa84ActTRH7P35lR/8lCoVzwcWaq8hCozKhfAJ7ObeM/LuU4YhnBIO4=
X-Gm-Gg: AZFdTZelj8cwd4yIIVbp607YtEqSIEzcoW4u05XeZmJrDNeV0PGLtP5Lq+6obZX/sJV
	nvORC/NX+4tlQd0NUu2dA19IRSaaTxrw2nV0qkYYInmRhwlVaQbKY97YW/jkeJJG5znds+454uE
	fmm1uOZ1luMACYdbLLxcpUHibWPpdwb6gbztcv2vVUrqmS06ZaiXJFAGaKHf7zGGRNpY7llfndu
	xqngYuBlv2omJ/kN7Arm6TCM23RSWIMGblMAw79f6hPJvSnLeiPfSP2VSvgBHi9ALQ/nOx2A2JN
	4x+DZKYlNYqtCBYtjjTTQY7Is86hXM4LY/zrzhWOa2+ANksHUl/h7cYpxpyjov6sQ0pghXWiAXX
	xABnsKw7KEHMhAHeTt6CeeLOMw4PfrSIjMlPDHPexdtFvrXhQbUVcIy1yyOTtSguv5TDXOorXhb
	hsLItEA2Kr92oZKhKDT3Z8uYWqF7qJ6DibMtv15q4iPNZUf2gdmzQLmw0Hztwlo2kqRH3rS6li8
	P4bqPR/sojchpIGrBvR5PfMZ5DVsMXh8VhURhui5pcJSB5ulG8WoU0lQtbbTee/l3PW+b9kqpB0
	wV/6JfwJK+Klcw/yy0HWWgzizqQ7HnFr487t4Mm1+7brqNPKXCCn26CVlLSpTLirfswggxtNS+Z
	73W4Nd0kk6Gh4MiQh9SwmBt+1NPSn/1TlEYhL3diHGTfQoQ3UY7I2bLslL7qPAdUDn55cx2iRUy
	iIXeQdPxDz0MhpcqxO0VnQRZ2PRXpaa4obGakc3zvz6ieV
X-Received: by 2002:a05:600c:1390:b0:4bd:d632:42bc with SMTP id 5b1f17b1804b1-4bdd63245cemr339016035e9.17.1798562083339;
        Tue, 29 Dec 2026 08:34:43 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:34:42 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 4/6] drm/bridge: fsl-ldb: Implement hw state readout
Date: Tue, 29 Dec 2026 17:34:11 +0100
Message-ID: <20261229163429.400131-5-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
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

Read out the state of the bridge from the hardware, so that the first
modeset can be skipped when the bootloader has already set up the
display.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/bridge/fsl-ldb.c | 69 ++++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/drivers/gpu/drm/bridge/fsl-ldb.c b/drivers/gpu/drm/bridge/fsl-ldb.c
index 3ac9fbc46343..5e37586de988 100644
--- a/drivers/gpu/drm/bridge/fsl-ldb.c
+++ b/drivers/gpu/drm/bridge/fsl-ldb.c
@@ -13,6 +13,8 @@
 #include <linux/regmap.h>
 
 #include <drm/drm_atomic_helper.h>
+#include <drm/drm_atomic_state_readout.h>
+#include <drm/drm_atomic_state_readout_helper.h>
 #include <drm/drm_bridge.h>
 #include <drm/drm_of.h>
 
@@ -254,6 +256,70 @@ static void fsl_ldb_atomic_disable(struct drm_bridge *bridge,
 	clk_disable_unprepare(fsl_ldb->clk);
 }
 
+static int fsl_ldb_readout_state(struct drm_bridge *bridge,
+				 struct drm_atomic_sro_state *state,
+				 struct drm_bridge_state *bridge_state,
+				 struct drm_crtc_state *crtc_state,
+				 struct drm_connector_state *conn_state)
+{
+	struct fsl_ldb *fsl_ldb = to_fsl_ldb(bridge);
+	struct drm_display_info *info = &conn_state->connector->display_info;
+	bool lvds_format_24bpp, lvds_format_jeida;
+	u32 mask, enabled, reg;
+	int ret;
+
+	ret = regmap_read(fsl_ldb->regmap, fsl_ldb->devdata->ldb_ctrl, &reg);
+	if (ret)
+		return ret;
+
+	mask = LDB_CTRL_CH0_ENABLE | LDB_CTRL_CH1_ENABLE | LDB_CTRL_SPLIT_MODE;
+	enabled = (fsl_ldb->ch0_enabled ? LDB_CTRL_CH0_ENABLE : 0) |
+		  (fsl_ldb->ch1_enabled ? LDB_CTRL_CH1_ENABLE : 0) |
+		  (fsl_ldb_is_dual(fsl_ldb) ? LDB_CTRL_SPLIT_MODE : 0);
+
+	/* The pipeline is active but the LVDS channels are not */
+	if ((reg & mask) != enabled)
+		return -EINVAL;
+
+	if (fsl_ldb->ch0_enabled) {
+		lvds_format_24bpp = reg & LDB_CTRL_CH0_DATA_WIDTH;
+		lvds_format_jeida = reg & LDB_CTRL_CH0_BIT_MAPPING;
+	} else {
+		lvds_format_24bpp = reg & LDB_CTRL_CH1_DATA_WIDTH;
+		lvds_format_jeida = reg & LDB_CTRL_CH1_BIT_MAPPING;
+	}
+
+	if (lvds_format_24bpp && lvds_format_jeida)
+		bridge_state->output_bus_cfg.format =
+			MEDIA_BUS_FMT_RGB888_1X7X4_JEIDA;
+	else if (lvds_format_24bpp)
+		bridge_state->output_bus_cfg.format =
+			MEDIA_BUS_FMT_RGB888_1X7X4_SPWG;
+	else if (lvds_format_jeida)
+		bridge_state->output_bus_cfg.format =
+			MEDIA_BUS_FMT_RGB666_1X7X3_SPWG;
+	else
+		return -EINVAL;
+
+	/* Rebuild the rest of the configuration the atomic helpers negotiate */
+	bridge_state->output_bus_cfg.flags = info->bus_flags;
+	bridge_state->input_bus_cfg.format = MEDIA_BUS_FMT_RGB888_1X24;
+	bridge_state->input_bus_cfg.flags = info->bus_flags;
+
+	return 0;
+}
+
+static void fsl_ldb_install_state(struct drm_bridge *bridge,
+				  struct drm_bridge_state *bridge_state,
+				  struct drm_crtc_state *crtc_state,
+				  struct drm_connector_state *conn_state)
+{
+	struct fsl_ldb *fsl_ldb = to_fsl_ldb(bridge);
+
+	/* Take the reference fsl_ldb_atomic_enable() would have taken */
+	clk_prepare_enable(fsl_ldb->clk);
+}
+
 #define MAX_INPUT_SEL_FORMATS 1
 static u32 *
 fsl_ldb_atomic_get_input_bus_fmts(struct drm_bridge *bridge,
@@ -299,6 +365,9 @@ static const struct drm_bridge_funcs funcs = {
 	.atomic_get_input_bus_fmts = fsl_ldb_atomic_get_input_bus_fmts,
 	.atomic_create_state = drm_atomic_helper_bridge_create_state,
 	.mode_valid = fsl_ldb_mode_valid,
+	.atomic_sro_readout_state = fsl_ldb_readout_state,
+	.atomic_sro_install_state = fsl_ldb_install_state,
+	.atomic_sro_compare_state = drm_atomic_helper_bridge_compare_state,
 };
 
 static int fsl_ldb_probe(struct platform_device *pdev)
-- 
2.43.0

