Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733713;
	b=sGH+lU2UQZLVRe7D1GNVkK66JOYYJLnC/llAfET7AsnDI1ahK1pQ0Au0vpW3L3BU3srv
	 S4J9M7zc7N8KD6xfXYhbsO2GB+5Hpa3VhpjlAX06iBeoTNeGlKAn6vBekA8qQhpieADlH
	 m2ckleH1j97S19GogacJX6XKFX57dRUcvsjD0JpyB53QEYb+HGS/+BnCLu4xg5B6odR/6
	 /GAQtqBm4FxeBedA7Xglt7hV7oqad8QdsvHwRvy8noJaUaq/gu6wvUUcc0oS6gnh4z6bK
	 6suDCI8P0lku37VA+ORECHngZQ9gNZ4F+SL0IkkGI7RTNG1LAi72K3QDi0SVMEiH1gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
	b=W/v9wLrZOibNPhIJHT18QyC/0W7aSsedbxlMASoFIajuLckGDo5xdlWe85OSFF8vJD7S
	 k95E3sdWh6ZG8wUZU+NDYnX2B97vECbPCetzPoiDYCNXoXMaW37w0P8EIAQEQ4QVT6+OH
	 pt4y0fb6Hs339m1arUdnPWh4P6N0GRcKQISr4+uGGi8VAbkpTPKkYrGoxE8zvfSkB7Rq2
	 VxRWzw+zfQXtlJhMNIH/W0om0V4Ess+Jfb4T3GXo4iQDIB/goJPuY68zPZAIrg89g/PpX
	 5fRdtb+pQ4SPF2h46G8BKtdoQdBHGvKIVQNoth+d7X/J2Qs1K9xnzKjXIJeLHeeqxjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tI1Au0td;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E8E606A33E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E8E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tI1Au0td
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c521de65d01so140779466b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733712; x=1797338512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
        b=tI1Au0tdpDANaMfmBlv2cgTHDE+iYdeXDnscdYhnefynxMPVfNhYmlLMyWTVoymX14
         W/C+Gnr+iNOqrvC9AG3+oLbs4JKYWOcUCg2moQ7FofQTMyfY/c/JqxPBGS3Kb5t9AZtf
         QjYiv/TDis5O4ThwgGyxEV84U//2GfWrTpSOO6OEH9S2YGFOX+xBwRYl6dP9pOSQ9d3J
         FdpyySdtxdSg/6CxcXYW1bH8v7cZMls7ZaLWm5EXGNwzAbKQ7+cdJtnS3uMHqV3Gkje6
         EkxH4OqMMODoED8dUqKGRGhlt849PgZMSadQ3gzMm7StHFLqvnBCCJxydYRs29Obk8ON
         Gl/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733712; x=1797338512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
        b=H/gLH0jXYuSaZINNKtQniUFe5/To0pvCsHpInShppD0/pf2B9xP5x6KMz0iLHWWFml
         +/4RV85lDALusOjoGUk/khWv4EAedoaooYfXfoV+2ieYIlMG7rarKOOQKcJCD9RSUnuT
         T5iNxbjzbgSgO/bGDFsXaastqRw2X84v5j+vvivdyBATB6fxMdpnetVny7tKthhB/R/Q
         B1DIitAnBo3rTFoKdC+JRu100y6f4t97O/fwD/LLaUgeANTz/zlDup0BKMtFx7CSkpCr
         PPk7fp+E5ZxIHXTPKXuIlF36a90Xx383Ber+ZDx/q3eUrDD4qpyCrcakR4t7pQ1pAmDW
         qNVg==
X-Forwarded-Encrypted: i=1; AL+hErFz3gvWVxA7rsdH8j6g6gBZ3q8gyxa8ZpIZLTeIxlF0tQfZ6o0XiPpS6NkcatFMIvoPW+Une8iofrnz28M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qOPejqFkOqyP4lz4/+0it/6O+sLDCGKDopGYIBwEp9ZWfDTXL
	zjAN5sLDeNzkVwVZcyzYrZzMPf80HnXKKCAy56mAvHw/MlvMPVNazF2W
X-Gm-Gg: AZFdTZdfWklduO473m0E34jdM+XVo5HmHbhXLckXI8BSMq3idvb0L+ILHeFgmlU+NHx
	w2EeTR7+6oY4zgvYrSxvQ6cChRkl5WQ1qatvBzvUe+jeEzkrez4L4djgc6XE1SM+iB0wf6DSGBj
	pbA0ScoSZlmIoI1M90uDReCDXtne4aPS2gPApfbcFxX8SmY2y4HtJx3m5DNnCvTLwn4p9HJ71pb
	fdsMIyRlwjsaFIOcSFpBjneW+UM2MQQvt52YXOellGVr0jwplPmLZoOySiS+aVf+s9zkVxs1O1N
	yjgTlNXXBMufz1ugaSEGoM/ewG/RsfY75NjPjuSYDVaoSIL77QBseI9IwM0/68LvXCPYqmp6/Ez
	hFOJ73ryS1jhjdwCN4xpe5U/p/UEy269pLECQQipwwbCAbDp+iZxjMHEAbcPsYSXKyN53Cv9Pih
	D7wICntiED1In9cTTc8lU0knmYrRc8OhtUMFoOac7kkYAIioPcyT4htJyZ3WMp+AofggBshzBtB
	jtIDXfe3hsiDJ35g5IycNKKJ68alBftaMhcwqv0Vkuz8Bh16AumBHK0a8RFFgZd8zc6soRsboa4
	dI5niFUburSfpLP6jqtOZgD0a1AXYMlrMFDUSdlJ7nZm1cukowQa9cuiBoyaJshm3OBtmjfqQVr
	z7UxUJDIQmg==
X-Received: by 2002:a17:906:3b52:b0:c55:8c17:379f with SMTP id a640c23a62f3a-c558c173e0bmr47455266b.2.1796733711585;
        Tue, 08 Dec 2026 04:41:51 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:41:51 -0800 (PST)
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
Subject: [PATCH v10 02/12] drm/panel: panel-hitachi-tx10d07vm0baa: Convert to use MIPI DBI bus
Date: Tue,  8 Dec 2026 14:41:31 +0200
Message-ID: <20261208124141.181932-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208124141.181932-1-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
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

