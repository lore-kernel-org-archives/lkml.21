Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038954;
	b=Nhft9reL9OS8XW239vCqkMWGwEo8C2tTfjAoMY+BdNN6S04GbpMx/cRSY6ERqxAva8Su
	 Q6RJqCXW8U8OXCXGs3/eCbnnUMbCwuMZybnN6sYgfn1ZDEcC2bcM+1RlCMJWNp1jayXuV
	 73QZ0/4nw9ARiEnut4B5Pg88TiQ+xB/Ew3gogav2TZPswW+GR3mCtxkKnjrvmbu64ZJkN
	 oU+Hu6KIFc+FgS+9H5CMaJuJc/zSvY5xQuXvxryWnayb5YJsqWH5ZaLCs8dUEEbAXiL1p
	 esSyJ74iJgeeEE9empMzCwd/JO8ym2Mji35Z9+fBdFfPgJXoXPxPrwsoy37X2SPgw7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QFIStcsP7f/KiObi46QK0YUyJR9QjJrdXMKBTjSmqao=;
	b=Ln3wk98fCtOnQGkKhn5rLHhDGxy9iNqqJDUWRID25SZWOfujrkEsipvYwNmvuhuEPmjz
	 hMtmXTxMKBbdxcPE4ftHIEOaqFGv7pIs6qEkOhh3EfQpCy8S2ibkiNnDgN3dGAmOjjKxA
	 BcKExJwbDbyVfbSUOuAyYcm3CMFIePoyc6loti+906TLpOmUsklDr7NGCmLswWyMaJNe7
	 DkbHKpmguoODBRU4q9SwqyLz81XQVxB4NvdSadrBAtehmNPUhloQNDlXJuGoYGKinfD8Q
	 9KdHtZcqlYMg3rrU1pxGDL01/7xM8qIftMfT95HiVMlFAxb+wZbl/aXhRqsHOlgfJmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WG4QByEQ;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B28C606A693
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B28C606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WG4QByEQ
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c51bf011392so593616466b.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038953; x=1796643753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFIStcsP7f/KiObi46QK0YUyJR9QjJrdXMKBTjSmqao=;
        b=WG4QByEQn1Dy4bkP03INmEAQE49QNdpjLA67vV25Qgamav3alP5BZjooxPQP4zoxHx
         4G6IJCPUQmAZV7OWMJkztQJ+PYNcCH4arQ28OeYO4lmBlMGBXdO7V2eNs+1nZRUK9jmX
         WYllOxT1vNeuooGOlUzk95swi4R9angWvLsNvusrUnbSX/xyr7mFKj6OMU8DN5Xqi6vE
         PDeu8vAgYJDPqjGzscGRRl0XPOVwiltrLZh6cUTZ/Fmjgy+h2ml2OQzl8hYKWjmWLece
         6wk3N9QPeMH9PAljSlH8cYo9E0l+AjLhSXXagR44zo9/426goVU2mjSlPr+4fhjPAOEs
         dlZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038953; x=1796643753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QFIStcsP7f/KiObi46QK0YUyJR9QjJrdXMKBTjSmqao=;
        b=KXhQqWHLDVPxb8ps+CWj/mMVTR8jmViw2xx6L8sYPcWoPk5BpdsuD8zBnctxUL0WMS
         vAHv3bfu4l1Ho5gY/Zohu4gJrWuKDizogZ8hd8Vix6jHWptdQPUjKMgpB4VAlb3hXLV5
         uFQtIhkPAjd4zmMKYpLYmba/QO/925EK3OrKcDk/2qV+mk7J+sJmVfnkXl/Wi3pSMODk
         hkDPsGlwYUPxa7LIScG24P7mOmgACwpV2qkYoqVwqBdJelvZ/5pQtLCYTTihcDSUEBiY
         OU+rYu8obuUz6yLCT6wTyiKZuEdo7xVlXFZOjmTgEJbf6eTUhWdOq/obGgyXyET9RTOf
         PkEw==
X-Forwarded-Encrypted: i=1; AL+hErFLG1C+Or8cbG5OiJ8trD8GbAbe7ahctey0vbCjMnKvMgYmxhNJsRXrXlmIVSAX80A9dOBuTv06HwmXmHg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+IdgpLnzhFQ0WRVq7aRZJsYxxoia1GO9GT15N2H0S3g8IM0VI
	bibo20OpA2Xvn7mcrkoSJHnZ82E9CENEaGMkGnD0tv0Ol0Wm7B/3o4Mo
X-Gm-Gg: AZFdTZeVTZhLG660dKG+VmN3KASp3EsY7yqhiHK0Iet0OkgJUucmpMJ6Y8LmTw7hcr4
	3/msr6/KjgC4DJFW6BzFnbvnIqibgUeyelxyMYBti9YPdTKrEUhSur/PULsDLnMoD7lBJmCWrPX
	HU1B4ZjO3UYB7/V9thGEj2ZDxQb6brvTghR2rZrcByDcraAD/CDHuvJZprSJgYQObLyTOGxVLHo
	K3b48oPCFhnFzlHd5dYK5cBjA3bc5L0XfgJT6em9dhPUDXHvPfB+vH0/MK+T64N1HVUdd1V2fAY
	lXYzDW+3CE6PPPZKeCH7h+mQy4aULcSNikspD+BxORq4NND1lsVJ+3g4XLxX7EXsxz1GXWDjFmg
	VrlCfBi0sKKCezPyf6fD6Np3EFBIRMRXnXXNQ8xMHEZXX5rXgPuZq1qtwwf8uc7v3wywyiGcSZI
	BlL4iC+tISkFg7QfYDVwUlZVBDlXXdGHLTa8W5kyJ5zHSqixBVXhi2OR6IEbn/EoRp9u3KDz8Sw
	JsLrVh01kuRiQpStyT799hKw240SyBiDPjGiTFjBnzPLWqsPYNnSEjUvRJw2r+fG7qphZj7YtO4
	1YtzYXYGaz8yD2Wjdicq2PZaZZD9YAU271mD8ONN3kaFYG2CSaFLiXNQJumW7jocsURiKgX8KNT
	eYVMJBQ2LAg==
X-Received: by 2002:a17:906:d7a5:b0:c51:249f:7250 with SMTP id a640c23a62f3a-c513ac66e13mr1962402566b.39.1796038952620;
        Mon, 30 Nov 2026 03:42:32 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:32 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 11/13] drm/tegra: rgb: Parameterize configuration based on bus flags and DT property
Date: Mon, 30 Nov 2026 13:41:52 +0200
Message-ID: <20261130114155.72920-12-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130114155.72920-1-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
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

Parameterize configuration based on bus flags passed from the bridge or
panel. The supported flags now include pixel clock polarity and display
enable (DE) polarity. In addition, the panel wiring type is adjustable
via a Device Tree property.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/rgb.c | 43 +++++++++++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index d48d498068ac8..c311f4e2c44bb 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/media-bus-format.h>
 #include <linux/of.h>
 
 #include <drm/drm_atomic_helper.h>
@@ -24,6 +25,8 @@ struct tegra_rgb {
 	struct clk *pll_d2_out0;
 	struct clk *clk_parent;
 	struct clk *clk;
+
+	bool has_contiguous_rgb_pins;
 };
 
 static inline struct tegra_rgb *to_rgb(struct tegra_output *output)
@@ -106,6 +109,7 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
 	struct drm_connector_state *conn_state;
+	struct drm_bridge_state *bridge_state;
 	struct drm_crtc_state *crtc_state;
 	struct drm_connector *connector;
 	struct drm_display_mode *mode;
@@ -117,12 +121,20 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	crtc_state = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
 	mode = &crtc_state->adjusted_mode;
 
+	/* Get but flags from the bridge state. */
+	bridge_state = drm_atomic_get_new_bridge_state(state, output->bridge);
+	if (bridge_state)
+		bus_flags = bridge_state->input_bus_cfg.flags;
+	else
+		bus_flags = DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
+			    DRM_BUS_FLAG_DE_HIGH;
+
 	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
 
 	value = DE_SELECT_ACTIVE | DE_CONTROL_NORMAL;
 	tegra_dc_writel(rgb->dc, value, DC_DISP_DATA_ENABLE_OPTIONS);
 
-	/* configure H- and V-sync signal polarities */
+	/* configure H- and V-sync and pixel clock signal polarities */
 	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(1));
 
 	if (mode->flags & DRM_MODE_FLAG_NHSYNC)
@@ -135,11 +147,31 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	else
 		value &= ~LVS_OUTPUT_POLARITY_LOW;
 
+	if (bus_flags & DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE)
+		value |= PIN_POS(PIN_LSC0);
+	else
+		value &= ~PIN_POS(PIN_LSC0);
+
 	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(1));
 
-	/* XXX: parameterize? */
-	value = DISP_DATA_FORMAT_DF1P1C | DISP_ALIGNMENT_MSB |
-		DISP_ORDER_RED_BLUE;
+	/* configure DE signal polarities */
+	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(3));
+
+	if (bus_flags & DRM_BUS_FLAG_DE_LOW)
+		value |= PIN_POS(PIN_LSPI);
+	else
+		value &= ~PIN_POS(PIN_LSPI);
+
+	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(3));
+
+	/* configure DATA order and alignment */
+	value = DISP_DATA_FORMAT_DF1P1C | DISP_ORDER_RED_BLUE;
+
+	if (rgb->has_contiguous_rgb_pins)
+		value |= DISP_ALIGNMENT_LSB;
+	else
+		value &= ~DISP_ALIGNMENT_LSB;
+
 	tegra_dc_writel(rgb->dc, value, DC_DISP_DISP_INTERFACE_CONTROL);
 
 	tegra_dc_commit(rgb->dc);
@@ -287,6 +319,9 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
 		}
 	}
 
+	if (of_property_read_bool(np, "nvidia,contiguous-rgb-pins"))
+		rgb->has_contiguous_rgb_pins = true;
+
 	dc->rgb = &rgb->output;
 
 	return 0;
-- 
2.53.0

