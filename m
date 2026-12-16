Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436224;
	b=KuerMXBGkYMTJFlvZH577gQRdIjuXXLsGU0hrymHX40v8fd9FXLDxUl4MKCqHvewYKXg
	 CLyGmHFGzhRjoYwaHnuoD4lB0MWzbSXb+/FOofnOasA6ZVl3NhJHnVijri9niMZ/dkd7R
	 Cz3+Vo11oz3x8iU7JIZ4XYB4TaJQcXpBrr8ECPGRVA8dc/AHvdtLFYVjRyczUjOuJd/2L
	 bH7JecCsnu1LCn+KCOxpPfMhrcHknHqCcO+XBVoIIu9FXqG2WNAtfBSGslnka/DeHJlfv
	 PqbqfjT55Ek6S/l4AhwK2RDHVk1RJg5DFv9pWNvnIxokARNk5/ZY2h9DHSKUMLr2OIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
	b=krAA2fgAuORSQ5zO6TC81D7rg9tzLNEeXh3FX7Wtvt0i/KXX9XenMVbdTepfXO4BfOvY
	 7D7S5wEPQf8qJTRF6p71vKxl2m4PxKUdjL5d36zGViEWM9v2QGc/+dqj/5RwUjIsSEE/P
	 8jq1oeLUhC2LlorO0G+5/TdjtKQ837OlByDd23eY7LN/N0zTW2gL7DYWutdtq2/IHMgst
	 pwOj/XCDA6ELxJXdlWWrBMQqSyff4ikgIt7cH2l75FpLirS9dkP1XjZRyfpSsAcCDJ4V5
	 q4IfVHX8KN1YYyy9xlARgZXnHyztjDSLZqXNVYXteZ8gD/+beTYL30RU612l3tyakQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lR8x7UZk;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18E7606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18E7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lR8x7UZk
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so1743066e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436222; x=1798041022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
        b=lR8x7UZk5WOZln5SrVcneYV5CZ87OEFpM8kHnifG8/MsrBn4aQZVHkGM1o4hssJvoj
         rAW2OlqZGC2D9+b20wFIZKr/xOIb5w5ttzRLivtaR8jGrh0Kt1GQ+Qd9iG/KUGdU0guN
         7MFbbGfh6v4az90FELSEungC1pgjGB8tRVjwVx0Z96c50afXiY0yMLDDJ/LBawy8fNX0
         eeMzSXBz2ItYFfKiKOvWRkQSO0OXjAvM8D63F2KCo+6jDkcd4dSyq3QofnCBPgdAkl2K
         a8Mwiok2M5VBwU2MCNQFEy67uM9uh2U7tyTSiuLW1FY6uqeGra/CafIHgTC/jWcpF6rt
         c6vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436222; x=1798041022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
        b=S/6cTQ/BA52MKd5hgqh6TIG8LUBWXYz4Rje0y3QRE87y4I9fAxK7Fhz6AplpErCq6e
         3fqe9sWbRKV3I91Xt/2Deg6gwYYd68/stmGzIPQ9QUugEOBkgG3XPvyHIb1VuPiDPZv3
         FZcIeblIceHJKluDSfbcMYU/y1nCur5sD7u/N7iqFesaUZkNMIxxdUiHDJCVLV6AJF3a
         ZbzK6mDoTu0OVEEy83wfY6wfG57AKdwkCfiBmilVDTbf8oIB6g2ai8tE4WNtrlLZ+Oqv
         /ScjBXvO7qYSVe55UOJX13OPlsTXCgPT18+fD+XwjbFfm6b189yfMJe3e0SmwMSypAnV
         YKsA==
X-Forwarded-Encrypted: i=1; AL+hErEAFzL6oTJD8muXATgeF9LP6npiciJ2/pqYUnpN9GzWcKd7HeLQuMX6aH+mP5mKqZ/7voblq4IFnrQuVLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3b1ceRaICJNZ97AhGxiq6F8Lw2Gq0gNfOi4jWgtAVNSebngbl
	FEt4V2borozxgLDSDPc4Td8LsdmM027kCXS7vwvmivk7ag81aUtTs9oc
X-Gm-Gg: AZFdTZeMQZgwYM7qUgGX8GcAOw/obiynNr4YIZzvLJYd2bg2buH13mSZJeLEkTetr/m
	LpaGPdRQ8uA2QJTJ7u+xKHx8tLLfCS6l7/a3+WcaqwBZpW1GRh/QjZq2/DuFcvBThtS/dJBGkHh
	SQj7d1f2taR9Bm7AqBqt+BWbtGrz2Oro4Hb6NCdnJLssx7KlwSVhx2sYkr6IWs+EMyXwu+g0CtS
	waYqxajTJzWURHJJPH+9hgw4dDSl1lfEFZB/Ep4JSvdiUeMruY7qJ64yBh1EMycwxFZ4OiobCFs
	kPwbPaUqMm2DDTnEUmRKu6cUchGyISI1HR541Ffd7R9IoFloNnQ8HfI332m9xowOqLwdbgEwK8j
	wCEx9M6zBJkgjezvWK1D+wVgIFFtBioIN8JnpBDul7HthGGcggYe7MxakG++GvTvfAeVMacCWbW
	TdmdWe9BKCj3Aq2jLjhh81vpqCDboj3nZ8VAiwfyjyQCb5gnuOMC/W01+hV5L2fUuALkrLhQoAP
	pMiEoFRW9Cnx8yy+bSUPg9ywOFZDmP3SKUfCGK2qoX0r64va1ikPdzomEJKn2JaUpYBZuMs55IH
	X9yp8ZWw/mZx2o8aXKxcQAgPgtBlLphz487UymJOg+nz/OCdxaD4qsWQ3+t68X7K/wTvkNFmOyM
	gEy5RTrfYelJJIFWYqnicWisRX+iuPwM=
X-Received: by 2002:a05:6512:3d26:b0:5c3:a7d4:3ad with SMTP id 2adb3069b0e04-5c54dd4789dmr898955e87.57.1797436221742;
        Wed, 16 Dec 2026 07:50:21 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:21 -0800 (PST)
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
Subject: [PATCH v11 02/13] drm/panel: panel-hitachi-tx10d07vm0baa: Convert to use MIPI DBI bus
Date: Wed, 16 Dec 2026 17:49:45 +0200
Message-ID: <20261216154956.405944-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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

Switch from a generic platform driver to a dedicated MIPI DBI Type B
driver.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../drm/panel/panel-hitachi-tx10d07vm0baa.c   | 32 ++++++++-----------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
index 83c2af1be9755..8c17132728807 100644
--- a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
+++ b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
@@ -6,16 +6,14 @@
 #include <linux/gpio/consumer.h>
 #include <linux/media-bus-format.h>
 #include <linux/module.h>
-#include <linux/of_platform.h>
-#include <linux/platform_device.h>
-#include <linux/property.h>
+#include <linux/of.h>
 #include <linux/regulator/consumer.h>
 
 #include <video/mipi_display.h>
 
 #include <drm/drm_mipi_dbi.h>
+#include <drm/drm_mipi_dbi_bus.h>
 #include <drm/drm_modes.h>
-#include <drm/drm_of.h>
 #include <drm/drm_panel.h>
 #include <drm/drm_probe_helper.h>
 
@@ -25,7 +23,7 @@ static const struct regulator_bulk_data hitachi_tx10d07vm0baa_supplies[] = {
 
 struct hitachi_tx10d07vm0baa {
 	struct drm_panel panel;
-	struct mipi_dbi *dbi;
+	struct mipi_dbi_device *dbidev;
 
 	struct regulator_bulk_data *supplies;
 	struct gpio_desc *reset_gpio;
@@ -40,9 +38,10 @@ static inline struct hitachi_tx10d07vm0baa *to_hitachi_tx10d07vm0baa(struct drm_
 ({ \
 	const u8 d[] = { seq }; \
 	struct drm_panel *panel = &(priv)->panel; \
+	struct mipi_dbi_device *dbidev = (priv)->dbidev; \
 	struct device *dev = panel->dev; \
 	int ret; \
-	ret = mipi_dbi_command_stackbuf((priv)->dbi, cmd, d, ARRAY_SIZE(d)); \
+	ret = mipi_dbi_command_stackbuf((dbidev)->dbi, cmd, d, ARRAY_SIZE(d)); \
 	if (ret) \
 		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret, cmd); \
 	ret; \
@@ -54,10 +53,6 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm_panel *panel)
 	struct device *dev = panel->dev;
 	int ret;
 
-	priv->dbi = dev_get_drvdata(dev->parent);
-	if (!priv->dbi)
-		return -ENODEV;
-
 	gpiod_set_value_cansleep(priv->reset_gpio, 1);
 
 	ret = regulator_bulk_enable(ARRAY_SIZE(hitachi_tx10d07vm0baa_supplies), priv->supplies);
@@ -73,7 +68,7 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int hitachi_tx10d07vm0baa_enable(struct drm_panel *panel)
 {
@@ -243,9 +238,9 @@ static const struct drm_panel_funcs hitachi_tx10d07vm0baa_panel_funcs = {
 	.get_modes = hitachi_tx10d07vm0baa_get_modes,
 };
 
-static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
+static int hitachi_tx10d07vm0baa_probe(struct mipi_dbi_device *dbidev)
 {
-	struct device *dev = &pdev->dev;
+	struct device *dev = &dbidev->dev;
 	struct hitachi_tx10d07vm0baa *priv;
 	int ret;
 
@@ -264,6 +259,9 @@ static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
 				     "Failed to get reset gpio\n");
 
+	priv->dbidev = dbidev;
+	mipi_dbi_set_drvdata(dbidev, priv);
+
 	ret = drm_panel_of_backlight(&priv->panel);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get backlight\n");
@@ -272,9 +270,7 @@ static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to add panel\n");
 
-	platform_set_drvdata(pdev, priv);
-
-	return 0;
+	return devm_mipi_dbi_attach(dev, dbidev);
 }
 
 static const struct of_device_id hitachi_tx10d07vm0baa_of_match[] = {
@@ -283,14 +279,14 @@ static const struct of_device_id hitachi_tx10d07vm0baa_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, hitachi_tx10d07vm0baa_of_match);
 
-static struct platform_driver hitachi_tx10d07vm0baa_driver = {
+static struct mipi_dbi_driver hitachi_tx10d07vm0baa_driver = {
 	.driver = {
 		.name = "panel-hitachi-tx10d07vm0baa",
 		.of_match_table = hitachi_tx10d07vm0baa_of_match,
 	},
 	.probe = hitachi_tx10d07vm0baa_probe,
 };
-module_platform_driver(hitachi_tx10d07vm0baa_driver);
+module_mipi_dbi_driver(hitachi_tx10d07vm0baa_driver);
 
 MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
 MODULE_DESCRIPTION("HITACHI TX10D07VM0BAA MIPI DBI Type B panel driver");
-- 
2.53.0

