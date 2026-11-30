Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038944;
	b=HXa2GfAh3b7yijtbkurJsJa3ZWWqrfPMCP1aX06o1wYbKhrVKQmoWgNSujNbctSHbyoT
	 iMh2+bFoLPT10QQ2vF5FFTYUXxCqJ/f6FnVv9220mvlSsC3hd1hk1QUZVfzk+EF6HvXLY
	 lfJzZdKj/OBOZ4sFOktnqN8UWt2ln8dV2yTOTtV2CLUT7bvZuFVl/RjryQO5hiB5gh6Ks
	 IzryO0SC2qTTrZhIY+THgrGAdMfy5IVQC37Ys6oZhHDZmsCEdcGF/MrwuMiDCK10aGslR
	 0dPfPFDbSU34aJkJFSV72m/WJhdt9Zfp86SFlJ4cfKJAjW2+4YhoMjzGZZM4arj/6Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zk35XQqLuKwwcsgeCMoX+XXihrQcIaE5/Eyz4bwd/bQ=;
	b=BYoViyJeMqbGZlIXmZbzqJKq95ye52cSGlp11e5GOG446QKwVJPy/PfifEBnc/c2YnOB
	 6duUh2VhAm/GUHqPxgu48upso0ZJlG5SwZJQOkRM5ljyy249XUbjBUDkA+el18q7bU5YR
	 xywjCYGeZnDtqt3GHjobkXQamBKzSd1xrBT2gIQlVx6aFw1NHP2gHBus9NUQCHJYdmsz4
	 4Dq6/zOX2MiTJOS5kUzGGbnRhjpJe8UMBCvt4tUaPQ6p/Dbd1HaD+qiezI/cvY5V8d0eC
	 9C/mlXVlDwNJclNBcgsExjc6AjjydvYtXay/Cz7e7Kijym+w+Vkc/7VWRslQam+uZxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1niP9wu;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A8B606A699
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A8B606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1niP9wu
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so1739773566b.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038943; x=1796643743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zk35XQqLuKwwcsgeCMoX+XXihrQcIaE5/Eyz4bwd/bQ=;
        b=k1niP9wuZfV0XCOy8YxNsadl/5hcYhu3FTdLUKUSk9wl5TE0opWExFEhZvg6zw7uWE
         FKXc3LQR9dqULNvzIWFfcurWNlCy8s1arcfvTfGem/Z2ag+yYRkPYiQMdxn8TfAYI+KU
         499qoPIhqInSu3F+ZReW488JiU0jo7WtVaR4aQcZqmagLnIf4iE7x4kOO3Ms/5czbISm
         QI5Uto6ArWfkIQ0rH3Kl7BqXxBJacAmXn2n0IVLhiNo3P1pusPOaPRjKTwba2wYNwJCp
         XIsxviCOxmimHAGhD0FYelSZpSg4bJwQ9WPsLIsi+0C0iFqdQ/flCE/1KGCAV6VASYEX
         90Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038943; x=1796643743;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zk35XQqLuKwwcsgeCMoX+XXihrQcIaE5/Eyz4bwd/bQ=;
        b=mKQXWyJNuDgajTPeCWj1RBdayvIim6dNqKZ7nIu0jizdKz+rpm39rYsALxOFAlypPl
         1zOvaX1Og2glBsDyuQdpLl5VCpitZaQef0I3Oha+eF1PZHoS1LS9oEi3Rh4T6EY0Z3ey
         XYjA5HOSOWfo5orv9o3aO4fdyREIPrIbZAqDvDX0Hm73UQEwbLCzV41etIhyd8ilkVPA
         H5ShCkn7rddNiX0/zZmlZeFzAuCnEgMRH178HeRG31xTolXqXKnq/5RHhQ6YssoWQ9Ik
         79YNZoXCVB4rvl8dH5CJVdFVCMevCcGzRfmNSeXlFJN3xodLbbz9utCRj5yGxNcOmrH2
         hyTg==
X-Forwarded-Encrypted: i=1; AL+hErEKo40d/EdQiKYDpVgrceBMtcgffaazHRw3jgqeU7KGey1DeXVZ4gOJtcSH6Fta5gznpIAt1HTZ/0J3jZk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ktivLJ7S+qfdW7uwKfNZlmnO467YZO7Iz0l/ecjez+6556xpO
	v9cWd1VbUOCwcJeZcjhg1ORTlp8Gv6rUGPMwJ5cy9Hm1KDJiWb78GaPI
X-Gm-Gg: AZFdTZdTBO3d7vtipXG9KvQjaU/zGr3XP9Nstx36vlmzMiw5wjRFjKtwK2iSIE9uf1O
	6NOfmkL/+EIkFWaTCgc1UQsHKSFuB3Y7Y5zGN73tbRCDfZMeA+0LND128oxwxxvECpQLeb9Vtgs
	PsIA07gP7U2pvyJTVKshy0Ib7XAXGblUxcSVkQdCWMXXvEFlP/euYatnsy1n1YdhJ2IGPb+B44G
	DI2Af80+L4QX8ZQ2zViTeKyH8e3CAxglKywZy2RtgtYqpaDrN09PVvqrmAAgLBr+eA5xWMBubKu
	dNnYuKAhcAb1HTy8K14TXAN7ZGDlDz0xkqth75spWX3Ve0vCrjEaeMBvIx9k9ZT5w5I+7hrqkT4
	yrlRMMHkT7/GSWq+ylbZ9JOzN3Hv/vtV+OrpkffN15QPsBlQqh3KPFyenwAJgNIBj3rxmeZtCnP
	YSO0uaWfnFURJMaM/uTNnOu8TxLRx7gGL4WS3cTu4gnxh8qlqp0YUorFC3KmiMQl8Xa4SsCa06b
	9MLowaTaT8Yz6laeAe3l7COVgkD14SMScS/Ibz27va2uIe0/+A/BxB3haUjUB49IkaOEp6sZJ6n
	jS1p3WBF71NcLARXa/RT19JwpYnYyrjSmCiD4lxAtfg5GjjWWB89xWI86Dun3r+OSwgjuzSvOeU
	SfvS2qOpiqA==
X-Received: by 2002:a17:907:7403:b0:c51:36d6:d96d with SMTP id a640c23a62f3a-c513a39efcemr1967582166b.4.1796038942724;
        Mon, 30 Nov 2026 03:42:22 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:22 -0800 (PST)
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
Subject: [PATCH v9 04/13] drm/panel: panel-lg-lh400wv3: Convert to use MIPI DBI bus
Date: Mon, 30 Nov 2026 13:41:45 +0200
Message-ID: <20261130114155.72920-5-clamor95@gmail.com>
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

Switch from a generic platform driver to a dedicated MIPI DBI Type B
driver.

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

