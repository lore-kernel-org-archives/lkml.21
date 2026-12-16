Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436229;
	b=HDjXtROonqQAK1ha/NbJUg3tJOVKSnJVQsuilOhdlnQZlHmrR0nsrlu5r2mS+ZgAQYjz
	 wFGE/7HYMQRiwILKN7mxJ2sEfOu9a/g9xkU1CEV4Eb1ag5YUgyjnX9Ul4+0FnTzGc7Kkl
	 B9kTSOMaVrWyEbe7uCpIkmImUbn4jcPAlQB+DqwmuTb4tKW55IZLKDzL55jy0JAcGhw4p
	 1OJLGnY0ZDxgW7K2OKskZGo/a4A3liXixSdBSux92p9LZYFLd1EAn85DukXeeAvEEZMP9
	 iS/8ORp8Kw9KSQB2mTga4hv4JAlTuVwz5LmfFUF6GFJI5j1pQKt6h4QJ3C/VtUNBKDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b9Gwm2YQJQO9pNF8F0/iCgF3GCpKU0JSC09B8+3Q+eE=;
	b=Zkaik17XKyjC+lyZgSZcY9Hwi81NmtYDuAPtMG4ES54WtM21AgPIdV0eYfe2kizmanQb
	 PhoH7+0dlxb15lLdrA+SO9eP57BcBW5fYgNbe6CpYB4f+drYwDeTUGSbnneW5yQCWyb/I
	 9DpRU6Gec21JFydW7x4Spe0m7inVgAUV77cDSLgXyIQMcy4aT0ERedTWPlthEqeZGTVD/
	 i59GjRiYtFVci7Nee2/TxIKDCkW6hmsZuyv6P8ZKFcBnkA9TSnCI/4yNG1eb9wOMh5zBq
	 JqaDpKiUhwnV2BhcYhYo1HPIAoD5CakivdDAUkC8ax91MWA5MDKaGAun37jNf7PC7Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=past6Tpo;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9678B606A6A0
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9678B606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=past6Tpo
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso19822701fa.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436227; x=1798041027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9Gwm2YQJQO9pNF8F0/iCgF3GCpKU0JSC09B8+3Q+eE=;
        b=past6TpoI89iTTmo3RP5bI2du/QsX92IZj57GrvQqwsxGytu1sBPE6HMHhohYoxvVF
         eI0fCF3hTMNbm79hf1mTyNfL7vqeyFPBMaLuSSjSZgNoR0ii00Khfq9Btw+VyouGiFOH
         oN2+6htsmCu3LRPt6p3jLMJ5rfQjaRcPnJXxzfb9IEdycDSCYkf2joOREuKwqxMG1JcO
         CAPWsorktTWlt9GtBBKpf9/hfJ5EICFbWqjYXcYelqfr6Kq4HvIf100+jBBmus4mRY9/
         CSrkRnVcBqgSPBBmAAmuQUHZYOFKXrKUNkl1E7oV8w0Djw5pQkXC0om/fnmoC3qkn0b5
         Ra1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436227; x=1798041027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b9Gwm2YQJQO9pNF8F0/iCgF3GCpKU0JSC09B8+3Q+eE=;
        b=mNcA5hlfob8PVz54taQDqYx25PoCqknmJWLsYlzrMbgboGaDHLM0/q0ob0qrEnACXL
         RIBXo9Ow9RDnPhBkEkOZX0Fz2WwT7M7lRwLwqIaixzFKShleX4n8gAejAiI8pYz0XR/U
         9n5CyFtOIcv3xrJFS7NjEnV+JnA/7Fo8dSUG0c5nbgpiTdyLk0HCTaBFBt2epx9RL7ZP
         yku0MXM82kSJSnLi0POW/iu14cJq1OeF6Uu9iZSgSsQuPZ8Hw7WUkJe2cUVYwDqm6mmb
         DOQ4s0y97H83XOVDUzdTjqa5WZdmMBljCur/h3CDu3AoL5DRlP6EIAP5uLRRyR+V3vir
         EncA==
X-Forwarded-Encrypted: i=1; AL+hErEY3mXCy0n5sZF+5Ja3S5fcFiu+ug6+ohUoM7EairCtRcm4OpdT2t0dXzbpocfgj7m4wY8P/UP6Jc/RJo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZEWsZt/tRPOVTW/NQxHayRA12Y1ZidG0S2uBuuJhFS3Ynbb2o
	Bm6VUM2w4LINfyyFO4a4c1CmK1Ab3asw0omTEWJ2o7Nak+/3rQDWibro
X-Gm-Gg: AZFdTZda9pZKVxy0dCkLocgOoD+58qwjtpgzZwqL6DilezBoCrwwCxyKCg4woFEIDmg
	uIijcmHr8YV9iM26MGq83czNyDe1QwtyeFzud1+2Za4KY3UfhEEvspadQ5X5QLr10YihjS7MQBa
	HcWFHvZEPTA5/dyz5vL/HdH2UXBBE1Kdc0gQ8xjgneMDNuc8fUEmJXPxfplWRc5Va3bX3jk39Y5
	aedLrX9ExoVYqM4rzYUFSUuIE0JbGhpvEnG2dBR7PMWcZi+RytoCtKeH7SobhYx5AaiDQ+y88O1
	+oEutQXeYKJ9Xz0/Z44PCisgYwbgGdGYZa4B4nFQaBCoYu8AWIjWdnAre+2pAwOZXzHPJ8ys6ji
	XD68XjmtsvCEOztzA1Z6jcv8lYSX2mrl3w9kH6UGxcMFb65jpVSgciOq5KFMTFgKDhygOojQpjh
	F2bnI3bqazU/8mkJM5/IMMqT0E5jYuGt8mJZCDM1dXdVz4zIyuHSb+/lOfn/pVnGwfOr/m4ukwD
	37wkyx/km9sizBpHDjwQzWw7GdFKredNq8qcetryEPWzDIhMWkrwX1yM7T1/atj/hawKNXzdjjk
	HkSprxHRFuc2htZc7E+y53ihep3dC3iTMZRUKmrKVIbgV2C2EuBRBXWjoPOHdmzFHMmOC5tk7UE
	pybfC1p3m2uV0U1ynBrOUcGoF0B9zJqPA9ZQ5Motxlo8E3JQPNJy9
X-Received: by 2002:ac2:4c52:0:b0:5c4:fead:5f44 with SMTP id 2adb3069b0e04-5c54dd3ceb7mr889723e87.57.1797436226800;
        Wed, 16 Dec 2026 07:50:26 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:26 -0800 (PST)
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
Subject: [PATCH v11 04/13] drm/panel: panel-lg-lh400wv3: Convert to use MIPI DBI bus
Date: Wed, 16 Dec 2026 17:49:47 +0200
Message-ID: <20261216154956.405944-5-clamor95@gmail.com>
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
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 34 ++++++++++-------------
 1 file changed, 15 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
index 557bcb6f2ca70..6fe9654a7c3e8 100644
--- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
+++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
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
 
@@ -25,7 +23,7 @@ static const struct regulator_bulk_data lg_lh400wv3_supplies[] = {
 
 struct lg_lh400wv3 {
 	struct drm_panel panel;
-	struct mipi_dbi *dbi;
+	struct mipi_dbi_device *dbidev;
 
 	struct regulator_bulk_data *supplies;
 	struct gpio_desc *reset_gpio;
@@ -40,9 +38,10 @@ static inline struct lg_lh400wv3 *to_lg_lh400wv3(struct drm_panel *panel)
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
@@ -54,10 +53,6 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
 	struct device *dev = panel->dev;
 	int ret;
 
-	priv->dbi = dev_get_drvdata(dev->parent);
-	if (!priv->dbi)
-		return -ENODEV;
-
 	gpiod_set_value_cansleep(priv->reset_gpio, 1);
 
 	ret = regulator_bulk_enable(ARRAY_SIZE(lg_lh400wv3_supplies), priv->supplies);
@@ -73,7 +68,7 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int lg_lh400wv3_enable(struct drm_panel *panel)
 {
@@ -129,7 +124,7 @@ static int lg_lh400wv3_disable(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int lg_lh400wv3_unprepare(struct drm_panel *panel)
 {
@@ -182,9 +177,9 @@ static const struct drm_panel_funcs lg_lh400wv3_panel_funcs = {
 	.get_modes = lg_lh400wv3_get_modes,
 };
 
-static int lg_lh400wv3_probe(struct platform_device *pdev)
+static int lg_lh400wv3_probe(struct mipi_dbi_device *dbidev)
 {
-	struct device *dev = &pdev->dev;
+	struct device *dev = &dbidev->dev;
 	struct lg_lh400wv3 *priv;
 	int ret;
 
@@ -203,6 +198,9 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
 				     "Failed to get reset gpio\n");
 
+	priv->dbidev = dbidev;
+	mipi_dbi_set_drvdata(dbidev, priv);
+
 	ret = drm_panel_of_backlight(&priv->panel);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get backlight\n");
@@ -211,9 +209,7 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to add panel\n");
 
-	platform_set_drvdata(pdev, priv);
-
-	return 0;
+	return devm_mipi_dbi_attach(dev, dbidev);
 }
 
 static const struct of_device_id lg_lh400wv3_of_match[] = {
@@ -222,14 +218,14 @@ static const struct of_device_id lg_lh400wv3_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, lg_lh400wv3_of_match);
 
-static struct platform_driver lg_lh400wv3_driver = {
+static struct mipi_dbi_driver lg_lh400wv3_driver = {
 	.driver = {
 		.name = "panel-lg-lh400wv3",
 		.of_match_table = lg_lh400wv3_of_match,
 	},
 	.probe = lg_lh400wv3_probe,
 };
-module_platform_driver(lg_lh400wv3_driver);
+module_mipi_dbi_driver(lg_lh400wv3_driver);
 
 MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
 MODULE_DESCRIPTION("LG LH400WV3-SD04 MIPI DBI Type B panel driver");
-- 
2.53.0

