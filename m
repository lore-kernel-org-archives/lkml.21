Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097640;
	b=CchDKVzesEjFbVJ/VZ7RGOAiA9w8UBW+W0jOGN2wDgEArA7YAgmpZVTG9Xwg7u4czT7W
	 djD3t60C7LMdRmdMWd//ChdZ4lkH6GjRtgZjNne/5xz/R2DAQ/e05m85nUZD04ws43BSM
	 2CT1GnLyuDLstZH9My58849LWwr0whdSetEzfY/dYBbhCJfsDbKDGMXPk5u/kZfb8MV0G
	 ayM+rrQO5LYM3D+PIunt8MH04KUBAvr3eugEhxlxLD8J7ON5HhFyDdutuDnYlKUXv3Kkq
	 Xu5DujCd1BgMkZzMnoM2uzm3FUPqsKkS93I1PnpnZBRnSkMwYsRtUTOn168GsDtPnEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i587rbj+I1bgOAQapgX+N/H8bZJHSHwMkHXjrbTWbNk=;
	b=JrUNAp5UJ0ZCMAQ3Ur4wJj+oGaq49pNUD7t55aczSexgTf3Y9mA6VW68WPSHzIFHTnmg
	 +/3PpX8GsXbfrkwL7RH/K514ettKeqbZXUWMo0dzDq4WdXprCR9xuMqag+CFDJSYhmaUL
	 n70zePcxWvBwoVeW8PSHWIWqtL7q2sHetqqmAc7EtsO1cib3RNe0aSqCDrnXqcjfuDxQz
	 QfQ2ZYn5/5IdW/N+9/fSc6Vp1DYw8TjDDs0Lvy7fgz4iGmb+IaaBmjFDGPL8lCu/sNLiJ
	 q+e3FqhISwcj23qihBHx3M5OHWZXlA08IqBojml6SDl5AvGJkufnTSxdenJcTiKRmEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glAVKRUW;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEB2606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEEB2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glAVKRUW
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so2041753eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097639; x=1798702439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i587rbj+I1bgOAQapgX+N/H8bZJHSHwMkHXjrbTWbNk=;
        b=glAVKRUW72BEAHvte/9fKjuRd3lTZ0JMHAmqk37pZJ1WhHLa6qMWPk7CiPf/zhz5ZC
         7tQjktxHuvkop4kKKtqSEinlMG9l093vhLTmoaijWNh1lCv9yHLVqDlLSAVH8LzSYI5L
         tNqSpot1gIyNDv9ta6iNgNDTHg01PJIKuezJJh+nIZ7t93DlcFqybplf+zepEaplccsi
         c8qSzvfCms+laUklBxGPpphY5T52QY2xeSWo3aIdPNovufirtkBf3fCDQoR7rgPhld30
         MYS/iFKoHYYIL52vC4LnBRb+ohZ0WocWTyvaTyTt6LnR6gVGOspu54A/oV8ug7wC5iQj
         3Kmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097639; x=1798702439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i587rbj+I1bgOAQapgX+N/H8bZJHSHwMkHXjrbTWbNk=;
        b=Hq9PVc3PdcJBBrlT+dJn0uLsErlk/VdOvvSd4Kvvb6A+EnXsgwIYrB2msM6Dtm8dul
         I3svqDP0hdXT/qE6yLxFubWjunUr0nQtYZbGd/kau19KS+Bl2tQalSHgig3QKtaILXl8
         Da4mvdd8CUlbjXEfVYQbVftY79mRGDDJh636/Xt0yxsa5SH66DvEI2YNBgrKW5LRu9TE
         9tGL2h8eh112bsNC6w7+IZj20AMmpxhYtKOhNFeZrgmwQB593o5ApzYnM9wWHet2z6KX
         3XIR3F1zGXGwXKGSIt3HQGQrpGj9PMTtg8qabBwqUxBFXRooxrmZHfto4eRcJib+yMSm
         2GXQ==
X-Forwarded-Encrypted: i=1; AL+hErG3OzQgTz/i/DI6Al7id25nqqXI1oSlIMYA376ZoRxni8PncgwFIfc3JTek/MMFeDoreVr1rFYhVC48RGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu1CAauD0Y1cz01sPIURyLWB/VjqU8OQDaKvej7b1KuzIrlMnY
	Rpuo6zef7GV5GXCQCvZ7NmuuOm4W3ThVM8CqQAD6iOHVq9tG/FTDayqp
X-Gm-Gg: AZFdTZeemI8iHyFbJ3OgljiX/56Av3i3z/m9gyL49Exd4tzkynctitBIX3DUJVNgew3
	iTo7szljpPF00shEgI/m9L+KaMsE388IUkBGbeiB1P36CgD7O1CTLfz4et1YadRSXeswGsJ6+WW
	4d8Xzm4OxcYWhK194LO/l9j9CxNQlDi3iTx3SR+RGaOwusm0+ZJ+zvEfcs/3g1cAebW+FJ1FrfR
	u8IIRSznAD4MU9EFFGBi/wa753aQD0uwP1/3YepA5M3pT5gxvKlvoSRqxXfcth7uBkeo7un3iOk
	ucZGzJWQ+ik4UskJdI6AsVd8CDdEXtPvxLOIQtfROqzriow/2MoR5+QV4hU5p2ir7FfB0vFmdg4
	fYv8zhoLL8QdEnm5H19QMXr84i49u6rArA/RP2omQmqyDQrZP7q5wU0PmYZEJzgEY2QEL0nfHDh
	vz+0Cs756qSFxbb4REeAH9aVQ2irzZEb3u778ri4fbttAgFL09S8R69oUFWGZbszGf0b+F3Os2c
	cLZXkP947QiaJHN5oZk7BeknmgY9diBMPutcudtpeaZvHmQwaGf8433Y0U6b0PF1bPaR2cHspiW
	QI5v+ruXI1DYQlwL5ueGGYpf5IocRZWvRZ0nqv9oox6CrlH1bdgazhFhcEGGhGPZCqZC3dxyj19
	5hPlR8iygm0YL61raQFLuj5hSazqL4xsxRNNFaUKqZesVNXHJtlVGvAGet3RptBmTrA==
X-Received: by 2002:a05:7300:d505:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38b27967c3dmr11661489eec.20.1798097639059;
        Wed, 23 Dec 2026 23:33:59 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:58 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 3/7] pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:55 +0800
Message-ID: <20261224073316.285601-4-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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

The BCM47622 uses the same zone control layout as the BCM6846.

Move the domain table to match data and add BCM47622 specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/pmdomain/bcm/Kconfig      |  5 ++--
 drivers/pmdomain/bcm/bcmbca-pmb.c | 42 +++++++++++++++++++++++++++----
 2 files changed, 40 insertions(+), 7 deletions(-)

diff --git a/drivers/pmdomain/bcm/Kconfig b/drivers/pmdomain/bcm/Kconfig
index fb0c2baea156..66b92e875490 100644
--- a/drivers/pmdomain/bcm/Kconfig
+++ b/drivers/pmdomain/bcm/Kconfig
@@ -38,8 +38,9 @@ config BCMBCA_PMB_POWER
 	default MFD_BCMBCA_PMB
 	select PM_GENERIC_DOMAINS
 	help
-	  Provide power domains for BCM6846 blocks through the shared PMC3
-	  Power Management Bus regmap, including the XRDP packet processor.
+	  Provide power domains for BCM6846 and BCM47622 blocks through the
+	  shared PMC3 Power Management Bus regmap, including the XRDP packet
+	  processor of BCM6846 and the SPU crypto engine of BCM47622.
 
 config BCM63XX_POWER
 	bool "BCM63xx power domain driver"
diff --git a/drivers/pmdomain/bcm/bcmbca-pmb.c b/drivers/pmdomain/bcm/bcmbca-pmb.c
index 9a631b7b0360..d95a4a52b265 100644
--- a/drivers/pmdomain/bcm/bcmbca-pmb.c
+++ b/drivers/pmdomain/bcm/bcmbca-pmb.c
@@ -1,16 +1,18 @@
 // SPDX-License-Identifier: GPL-2.0-only
-/* Broadcom BCM6846 BPCM power zones, accessed through the PMC3 PMB regmap. */
+/* Broadcom BCMBCA BPCM power zones, accessed through the PMC3 PMB regmap. */
 
 #include <linux/bits.h>
 #include <linux/mfd/bcmbca-pmb.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 
+#include <dt-bindings/power/brcm,bcm47622-pmb.h>
 #include <dt-bindings/power/brcm,bcm6846-pmb.h>
 
-/* BCM6846 BPCM zone control, in PMB words, with eight words per zone. */
+/* BCM6846/BCM47622 BPCM zone control, in PMB words, with eight words per zone. */
 #define BCM6846_ZONE_CONTROL(zone)	(32 + (zone) * 8)
 #define BCM6846_ZONE_DPG_EN		BIT(8)
 #define BCM6846_ZONE_POWER_DOWN		BIT(9)
@@ -33,6 +35,11 @@ struct bcmbca_pmb_power_data {
 	unsigned int flags;
 };
 
+struct bcmbca_pmb_power_variant {
+	const struct bcmbca_pmb_power_data *domains;
+	unsigned int num_domains;
+};
+
 struct bcmbca_pmb_power_domain {
 	struct generic_pm_domain genpd;
 	struct device *dev;
@@ -86,6 +93,26 @@ static const struct bcmbca_pmb_power_data bcm6846_domains[] = {
 	},
 };
 
+static const struct bcmbca_pmb_power_variant bcm6846_power_variant = {
+	.domains = bcm6846_domains,
+	.num_domains = ARRAY_SIZE(bcm6846_domains),
+};
+
+static const struct bcmbca_pmb_power_block bcm47622_crypto[] = { { 0, 1, 1 } };
+
+static const struct bcmbca_pmb_power_data bcm47622_domains[] = {
+	[BCM47622_PD_CRYPTO] = {
+		.name = "crypto",
+		.blocks = bcm47622_crypto,
+		.num_blocks = ARRAY_SIZE(bcm47622_crypto),
+	},
+};
+
+static const struct bcmbca_pmb_power_variant bcm47622_power_variant = {
+	.domains = bcm47622_domains,
+	.num_domains = ARRAY_SIZE(bcm47622_domains),
+};
+
 static unsigned int bcmbca_pmb_zone_reg(const struct bcmbca_pmb_power_block *block,
 					unsigned int zone)
 {
@@ -205,6 +232,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	const struct bcmbca_pmb_power_variant *variant;
 	struct bcmbca_pmb_power_domain *domains;
 	struct genpd_onecell_data *onecell;
 	unsigned int i;
@@ -213,11 +241,14 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
 	if (!regmap)
 		return -ENODEV;
+	variant = device_get_match_data(dev);
+	if (!variant)
+		return -ENODEV;
 
 	onecell = devm_kzalloc(dev, sizeof(*onecell), GFP_KERNEL);
 	if (!onecell)
 		return -ENOMEM;
-	onecell->num_domains = ARRAY_SIZE(bcm6846_domains);
+	onecell->num_domains = variant->num_domains;
 	onecell->domains = devm_kcalloc(dev, onecell->num_domains,
 					sizeof(*onecell->domains), GFP_KERNEL);
 	domains = devm_kcalloc(dev, onecell->num_domains, sizeof(*domains), GFP_KERNEL);
@@ -229,7 +260,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
 		pd->dev = dev;
 		pd->regmap = regmap;
-		pd->data = &bcm6846_domains[i];
+		pd->data = &variant->domains[i];
 		pd->genpd.name = pd->data->name;
 		pd->genpd.flags = pd->data->flags;
 		pd->genpd.power_on = bcmbca_pmb_power_on;
@@ -260,7 +291,8 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_power_of_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-power" },
+	{ .compatible = "brcm,bcm47622-pmb-power", .data = &bcm47622_power_variant },
+	{ .compatible = "brcm,bcm6846-pmb-power", .data = &bcm6846_power_variant },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_power_of_match);
-- 
2.53.0

