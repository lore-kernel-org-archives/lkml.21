Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611169;
	b=D/mWaHHf3f5LYoM5HY67Mous00bmL6GPnpCezyeHo2kvwS+cOUwQRRY4YoP5LjZpbTeK
	 616fIUIndtAG5oYirCsAjm9MxFpJR7fsiqQGzKaTugo3GUqhwmALP1T0wVZ6J2uxlz9Sb
	 mwZVyus3HNvQKB+m/1bA7Yq9s/4O/M5vrqNJbe2XUa+tcOIwf9SNjcDth4lzC2lOMmiph
	 w+vfSBb2q6J1KdNSfXilucH0JPkVB1mq4fI6P/jkcbUD/wX1hpqRuUl425CQBulV6GzLF
	 vyHinlkASslc6jS+Ldwmw2FPRkcCIZt7WPLzq7ytryj99kL50hdFwUowQ0cdrcjEpXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XsKUAMIjNDpAS7V6t5qD8dzCqCzsjSsPYZ9DQswNS54=;
	b=IwTVvLlREwm5aXzlfBJKifyn2PExH2MEIKPVR6MHu852jqy9nemVTBvr4AnQnyRpvh2A
	 CbizIC7w1VzWa2NQXWqZtQZoMIEsrDserg0PmQthk9GC8wI3MdlezJ00RmnXxbZRoxKoo
	 6VqpjHGYeRnLsyLocdjsuMxo9GFQ0bORGm55x9BBQHQn2p9oFoXWnjJ6mvwt224nsuZey
	 e4czAn40R79mojRcqMjH0KCeeMnnOQ4PJKc4QtWEBKj8i7vjLIzMAmCQnL/evDWAi60U1
	 W2yeteUtCm7lXAMEhTTVn66chGO68AYyNSewvp9HBLaRYpD37E0HGtkslv2g9Blz7tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGrdLQ3J;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85307606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85307606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGrdLQ3J
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so17695171fa.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611165; x=1798215965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XsKUAMIjNDpAS7V6t5qD8dzCqCzsjSsPYZ9DQswNS54=;
        b=lGrdLQ3JlBJ+7FZ0GivAQcwtzmknaMUjvDcKzQXrfRH0rqfp/6TO+VQ2t3lIL7cp6y
         2zVsNjlKAqo6LASEupSW+yl9rpPtQOHs0UrEhS649+/vd+Bb7nJecFasBRVWS+nivWLH
         1Em7qUiSTR8iU3Zd+LRkFfMHImYWtA0PWIGoF+GO8bRD/TZ2XmLoWSIr11ArFiHReXrA
         u0oDTmLCnxarRnJxEAMuXAP8VNA4xwpJGoaW9Xsq4eJinQeEQZW309/CUZo8wR3Gczfs
         B/9DZirfnlyxlxjLmQBGePr9OVksuvqyldNgZyfexsAOajm6LSlGxQfII/0JVxbLifZl
         LPPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611165; x=1798215965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XsKUAMIjNDpAS7V6t5qD8dzCqCzsjSsPYZ9DQswNS54=;
        b=uVy8mgW6WuHPb8aEBy9Z3FD6oBM+3sKrlD2EcEfD43jUnv78mzHWEycsEaJncOvSq0
         QH/RKFOXzS3cyG/65aqy3THDNVbupnyW04bpI6/6mQeunhH/mj7rRXewatqtI1SwM0AK
         GxhDbd0LWBUCYn/YnVSVlFfJvGgGW2FtqQ2L0dDlEqBjoXEhVymEP4mHPkMMdevgBsjj
         6e3+NX1KmW/smdwRvmJM94jz0AsrBzHBh6VzAlppxOkKNvWOpYkyckr0sNhtgGhSkoua
         5omZRdCxxrC5yGHg0PRNNnUt9fm/2Kx09sfHnCH555HIDR8bbvL1PsEfOkI11Q1NRm8b
         4Hcg==
X-Forwarded-Encrypted: i=1; AL+hErGfC7GmGUD3vmpFRz7dUj7PyQTOq1FmOa3TLPYW5LE0VzhLkhd3SMDMnj3AXkSSSSB0a5Eta8LcDu/VbVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt2yOg8Lng6uddVFphAdVxHExBy3B3FRSBaDOt4PNFwQG29YDP
	tEdZ7cb7ZGt53XtyyyGRMzeMKIk6xbg7diursG2YldZtzef8uzZbW3an
X-Gm-Gg: AZFdTZdkliiNHhidjAvnCnd8A3y8mJXgOjkC8cs4tbCQVcE5jeRADdcDBj/25RM+aOL
	98iIv7HnmGLCB61lCh4lRvS+8q4l3HCqA0Jl8G+UL6hOvyHXwQHWa79lhp11JVbB/zoAGIQOWVt
	7mdwqi7qg7nV4V5Io2TF1r0eeJyzCGVsXXrC+8SG/sUMh0VBLgIrTOCkpoOA25AqsbaMPkXEBum
	iXXZ6UZxSvi37AzTXMz4TRgRbmF/kNGj/jPvrST7jndqil2fUA/GsuBZJKb8ARZyR4bl6wN4t3I
	XFF5v6pd+jbgMY9EYC9IjIETwWIZuTdPm/7NlOB72EFS6U3Dd0Y0HPfwuLFBAVXvgVkPn5T9XUt
	6LAe8nm0Wn/aKFbWAm7KTxt0ke6KJELL9PKhLTOJRfqNAosca/qRjrtQQsNzkVr9dHSOb5j+7ry
	ELHYOnps9CCjUSb1h3yV8YIBoe+j3MIHyHtXBl5MOtceDILiudzy20GSljVlUdszb1oXDRWydrh
	XYJCUdpk6QZqd1f9bJxVhTrD/AT1WW+nW6o+KQt6TXRj1lHE03qRGK5fMUtpB2zbaM7t7c9dt3U
	GJS6x7bqmUTyPAub4XQh7SMuzyjACyhEd2Unel30AIMvNE1VzxjcrrGKtR9nbOaVpJxofEa3BRH
	6bNFS1L9PWGolvh9sIuE0FCbm7gRu5QYL
X-Received: by 2002:a05:651c:a1a5:b0:3b0:22b1:5f5f with SMTP id 38308e7fff4ca-3bba270f3a3mr14992151fa.2.1797611164564;
        Fri, 18 Dec 2026 08:26:04 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:26:02 -0800 (PST)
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
Subject: [PATCH v12 11/13] drm/tegra: rgb: Parameterize configuration based on bus flags and bus width
Date: Fri, 18 Dec 2026 18:25:05 +0200
Message-ID: <20261218162507.144870-12-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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

Read the RGB endpoint bus-width property during probe (defaulting to 24
bits) to configure base_color_size for 16-, 18-, or 24-bit output,
returning -EINVAL on unsupported widths.

In tegra_rgb_encoder_enable(), read input_bus_cfg.flags from the new
bridge state with defaults for pixel data sample edge (posedge) and
display enable polarity (active-high), and apply pixel data sample and DE
signal polarities to the DC pin output polarity registers.

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/rgb.c | 73 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 71 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index aed9705dbf53c..5b173295b7818 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -6,6 +6,7 @@
 
 #include <linux/clk.h>
 #include <linux/of.h>
+#include <linux/of_graph.h>
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge_connector.h>
@@ -16,6 +17,8 @@
 #include "drm.h"
 #include "dc.h"
 
+#define TEGRA_DEFAULT_BUS_WIDTH			18
+
 struct tegra_rgb {
 	struct tegra_output output;
 	struct tegra_dc *dc;
@@ -24,6 +27,8 @@ struct tegra_rgb {
 	struct clk *pll_d2_out0;
 	struct clk *clk_parent;
 	struct clk *clk;
+
+	u32 base_color_size;
 };
 
 static inline struct tegra_rgb *to_rgb(struct tegra_output *output)
@@ -106,9 +111,11 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
 	struct drm_connector_state *conn_state;
+	struct drm_bridge_state *bridge_state;
 	struct drm_crtc_state *crtc_state;
 	struct drm_connector *connector;
 	struct drm_display_mode *mode;
+	u32 bus_flags = 0;
 	u32 value;
 
 	/* Get mode flags */
@@ -117,12 +124,32 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	crtc_state = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
 	mode = &crtc_state->adjusted_mode;
 
+	/*
+	 * Read bus flags from the new bridge state during enable so hardware
+	 * polarity registers are programmed alongside the atomic commit state.
+	 */
+	bridge_state = drm_atomic_get_new_bridge_state(state, output->bridge);
+	if (bridge_state)
+		bus_flags = bridge_state->input_bus_cfg.flags;
+
+	if (!bus_flags && output->bridge && output->bridge->timings)
+		bus_flags = output->bridge->timings->input_bus_flags;
+
+	/* Default to DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE if nothing is set */
+	if (!(bus_flags & (DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
+			   DRM_BUS_FLAG_PIXDATA_SAMPLE_NEGEDGE)))
+		bus_flags |= DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE;
+
+	/* Default to DRM_BUS_FLAG_DE_HIGH if nothing is set */
+	if (!(bus_flags & (DRM_BUS_FLAG_DE_HIGH | DRM_BUS_FLAG_DE_LOW)))
+		bus_flags |= DRM_BUS_FLAG_DE_HIGH;
+
 	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
 
 	value = DE_SELECT_ACTIVE | DE_CONTROL_NORMAL;
 	tegra_dc_writel(rgb->dc, value, DC_DISP_DATA_ENABLE_OPTIONS);
 
-	/* configure H- and V-sync signal polarities */
+	/* configure H- and V-sync and pixel data sample polarities */
 	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(1));
 
 	if (mode->flags & DRM_MODE_FLAG_NHSYNC)
@@ -135,13 +162,33 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	else
 		value &= ~LVS_OUTPUT_POLARITY_LOW;
 
+	if (bus_flags & DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE)
+		value |= PIN_VALUE_BIT(PIN_LSC0);
+	else
+		value &= ~PIN_VALUE_BIT(PIN_LSC0);
+
 	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(1));
 
+	/* configure DE signal polarities */
+	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(3));
+
+	if (bus_flags & DRM_BUS_FLAG_DE_LOW)
+		value |= PIN_VALUE_BIT(PIN_LSPI);
+	else
+		value &= ~PIN_VALUE_BIT(PIN_LSPI);
+
+	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(3));
+
 	/* XXX: parameterize? */
 	value = DISP_DATA_FORMAT_DF1P1C | DISP_ALIGNMENT_MSB |
 		DISP_ORDER_RED_BLUE;
 	tegra_dc_writel(rgb->dc, value, DC_DISP_DISP_INTERFACE_CONTROL);
 
+	value = tegra_dc_readl(rgb->dc, DC_DISP_DISP_COLOR_CONTROL);
+	value &= ~BASE_COLOR_SIZE_MASK;
+	value |= rgb->base_color_size;
+	tegra_dc_writel(rgb->dc, value, DC_DISP_DISP_COLOR_CONTROL);
+
 	tegra_dc_commit(rgb->dc);
 }
 
@@ -224,8 +271,9 @@ static void tegra_dc_of_node_put(void *data)
 
 int tegra_dc_rgb_probe(struct tegra_dc *dc)
 {
-	struct device_node *np;
+	struct device_node *np, *ep;
 	struct tegra_rgb *rgb;
+	u32 bus_width = TEGRA_DEFAULT_BUS_WIDTH;
 	int err;
 
 	np = of_get_child_by_name(dc->dev->of_node, "rgb");
@@ -247,6 +295,27 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
 	rgb->output.of_node = np;
 	rgb->dc = dc;
 
+	ep = of_graph_get_endpoint_by_regs(np, -1, -1);
+	if (ep) {
+		of_property_read_u32(ep, "bus-width", &bus_width);
+		of_node_put(ep);
+	}
+
+	switch (bus_width) {
+	case 16:
+		rgb->base_color_size = BASE_COLOR_SIZE_565;
+		break;
+	case 18:
+		rgb->base_color_size = BASE_COLOR_SIZE_666;
+		break;
+	case 24:
+		rgb->base_color_size = BASE_COLOR_SIZE_888;
+		break;
+	default:
+		WARN(1, "%u bus width not supported\n", bus_width);
+		return -EINVAL;
+	}
+
 	err = tegra_output_probe(&rgb->output, true);
 	if (err < 0)
 		return err;
-- 
2.53.0

