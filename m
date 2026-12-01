Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104766;
	b=QObkssmemyNXe5Rm5KbKkhY71rj2dT/xo4+992VkyIAjfzYIJ3byO/+dHTG/z4gUCl5d
	 hUIq3WeqiB0DLRJafCnUzRXHKlCB+47kLYq4DQMUGIzKGfK0yDtbJQnhkusEwqioqcMjS
	 S/R5EDmAOsi4f/CV5w0bmO+6sbM8smPR+ntw7gH92aERS6QEF83/LD0LC21HREyPGH5N9
	 WQ/KnzNoNtfmCURs2/uCAnIlNmNSgcm70ZNixFc3uKaWXoi6WZR/sLhxGTEUZNPaNMZOm
	 1tXhC7v0HMVZG+SHP2cJAFufa8BCBu0d/fdUxMC3zL6pr0hPKUO556bSdsp++t0sd/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fa6LqaLChUy/O3MW/ZiXe1K39CWO0nlM1v4eSPwFUIc=;
	b=S0fkSKmvVlJOdYdM4udO1zd72Zkqg3VO2oxgeXGk7VZHxXlsRuyv0vHx2NwXHQhh97fd
	 EdnRsXUO1FZinLaSMwm90+Y7inPfA5yrq2fv3wJjMHsz41A/ZzNJy0f09oZBMbKiISLup
	 7xExmdscFNieZJz+AQVqw/w9iu0S498R4DeyUmuEX4SATHFU/ZzTs8YCk+U9ofFu52sAA
	 VAByAHE0TPRahICdrVDQQcSlYU9SW+vzaLUU2NTqAvsEBmF6p93YxB1Tgo+7+gf/LYVuo
	 SzjRCJqZG75optDEXa8ci9aysqJOaNQOM4gusgcf4Wv4vHZZ86TZ7w+drwTDD4a3Xmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qPcr0/DO";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D20A9606A68D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D20A9606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPcr0/DO
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso11066318eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796104765; x=1796709565; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fa6LqaLChUy/O3MW/ZiXe1K39CWO0nlM1v4eSPwFUIc=;
        b=qPcr0/DOK1BuUCd4Ch++4odi/Va5TRaJR2dFrCfHuktE9GsYtNUX4+vBvMsuuOhYxi
         qb1WK2hfECJi9UiRSO5ybxiNe0llnZCNS3lVigq6326eGIldO5xQae/tp2VPmEl05bBZ
         vxCL+c9W1VH92YDi6f/K8zmiz6VrMwPP6dxhHpQCJ/tqOf245CJwNCPFD7ROqQ19hHGZ
         pavKka5w/GzCSCvTTN8I+49w8DH8yP7x8VK85cDf1segaAd+TCR4JXNVZG4cqG4yA1Fl
         rsiAu6QeMSij4UElD7Kpl59exP+q6B8PHUX+eC39fizH999kSrtQFRjaHCGDlDgkua9v
         7ShA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104765; x=1796709565;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fa6LqaLChUy/O3MW/ZiXe1K39CWO0nlM1v4eSPwFUIc=;
        b=1pI8/lYhwE+Pr5UGDvvNncFHwMdH6Egs9/isPFGrQ1oNz7N0T5ei4jxcJtNipUBbrK
         KwQRpAh/f7qBijKQSZuMSTrNqFIfvOJXCUyRFtdQMXGrW0XMtNzC3+fIPR1o7h+F2be9
         TSjm/nQtYye96mEFMu9OG+7XYstIaobXgMSrPqtvgvbh29nVDNaZp6x/d2HTf1g/iea4
         ng3w3kuTK1CJYL/8nHbw6lC14BfRTuAEG3nURT6WLqtkYeScpWLcUPvcyiCfmP9/JOXW
         Efa2Z+Z4nVM59/zRE2YEJl45HZ1QCWa9fiDm3tIP5JQDT6cPk6FfEdMB0GkhSSbeKiCo
         A+5g==
X-Forwarded-Encrypted: i=1; AL+hErEVzvA4Y6ytDds3XhIPGRd2qyTCnObxAmTkACao58Op+jLgjCrTYVT5+l2xhpYyca7B8RtmK5NCcTt7Duo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MiaLYyXOuLUfL9GzqiL5oBREgtBeL1Ku+1+5Ak1RL22hM2k8x
	yIwFGmtTp76OVF+1OIFP4Sr9W/j/RJnN44qJvt2A+U6Upn9T4s2yTMdr
X-Gm-Gg: AZFdTZdhVvTivKqOnk1weBcd5CL1Yn+pPQfoUhhpAieLCUZ+a1LZsTdPR3EcYNiVF6x
	SAT1l+6hlywzIsoCaBEe0MO+s5FX547cnVnLsy+2u4suDw0wMB1sVTBb+C/mb3wWX/hZpenB3Gt
	rNBHN3d8wwJUmhQj9q740fZEVGWrfp5QFRoCELRyEkQP35r2twMEQhkskUyblXmC1XUCiRwr6zT
	k5y4ZUPKbTzNlTUB7zHuRFKs9pRRlmuJYh4EcoFqKiyLQ5U5A5V+DTo93W5agH7hCI70U4tnZGr
	I+uDbxTK4MqpqgDZ+utuwe3CZiieapWlQl4lUFL1YLVcgFNqu1tZaT62Ikm5KyX7JnU4yREQDd2
	hx9DJDkxMDakZM+RWACt0RBqzy1HZ7v+TiokjT4YRb2WwTHELsek3mOyLs7ApE243XEn0KULsiD
	jm3AB+ZgUxLTU1TCBj4FFeTPRYu87VlPcqhazcBMhSvUpiB03pT1G65WZ6QUqjHVSYPDkwzoDx0
	1iPcZ2TZdP9GTPJWeuzPL18heiPJtcVIdEkb7iiEYHxFEiRfRXxGySIa8/p7ClGILIUUJIRW/0H
	4iX8gG/4gpEuhcRlbZ2lSHX7j8bMUZkDZnvmYdg0P4o3BJ7wkZrlTPBCv5krSuKHSqcLrZj5JcU
	cAVJewvu/i6Xw2TPI1Q5YUy9cvL1oHWf3cJx8CQ==
X-Received: by 2002:a05:7300:d58b:b0:387:235e:da0a with SMTP id 5a478bee46e88-387235edee9mr688233eec.22.1796104764857;
        Mon, 30 Nov 2026 21:59:24 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm68633957eec.0.2026.11.30.21.59.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:59:24 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Mon, 30 Nov 2026 21:58:37 -0800
Subject: [PATCH 3/5] regulator: arizona: stop using platform data for
 init_data
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-arizona-regulator-v1-3-727bc83b897c@gmail.com>
References: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
In-Reply-To: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Neither Arizona nor Madera board code populates regulator init_data in
platform data. Both drivers only used the platform data field as
temporary storage between Device Tree parsing and regulator
registration.

Assign the default init_data directly to the regulator configuration and
let Device Tree parsing override it when present, dropping the unused
platform data parameters and headers from both regulator drivers. Also
remove the now-unreachable zero consumer supply check in
arizona_ldo1_common_init(), as all default templates and Device Tree
init_data unconditionally specify one consumer supply.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/regulator/arizona-ldo1.c    | 44 +++++++++----------------------------
 drivers/regulator/arizona-micsupp.c | 38 ++++++++++----------------------
 2 files changed, 21 insertions(+), 61 deletions(-)

diff --git a/drivers/regulator/arizona-ldo1.c b/drivers/regulator/arizona-ldo1.c
index 73abdf344a95..388400a34470 100644
--- a/drivers/regulator/arizona-ldo1.c
+++ b/drivers/regulator/arizona-ldo1.c
@@ -19,14 +19,10 @@
 #include <linux/regulator/of_regulator.h>
 #include <linux/slab.h>
 
-#include <linux/regulator/arizona-ldo1.h>
-
 #include <linux/mfd/arizona/core.h>
-#include <linux/mfd/arizona/pdata.h>
 #include <linux/mfd/arizona/registers.h>
 
 #include <linux/mfd/madera/core.h>
-#include <linux/mfd/madera/pdata.h>
 #include <linux/mfd/madera/registers.h>
 
 struct arizona_ldo1 {
@@ -185,10 +181,9 @@ static const struct regulator_init_data madera_ldo1_default = {
 	.num_consumer_supplies = 1,
 };
 
-static int arizona_ldo1_of_get_pdata(struct arizona_ldo1_pdata *pdata,
-				     struct regulator_config *config,
-				     const struct regulator_desc *desc,
-				     bool *external_dcvdd)
+static void arizona_ldo1_of_get_pdata(struct regulator_config *config,
+				      const struct regulator_desc *desc,
+				      bool *external_dcvdd)
 {
 	struct arizona_ldo1 *ldo1 = config->driver_data;
 	struct device_node *np;
@@ -197,7 +192,7 @@ static int arizona_ldo1_of_get_pdata(struct arizona_ldo1_pdata *pdata,
 
 	np = dev_of_node(config->dev);
 	if (!np)
-		return 0;
+		return;
 
 	init_node = of_get_child_by_name(np, "ldo1");
 	dcvdd_node = of_parse_phandle(np, "DCVDD-supply", 0);
@@ -214,21 +209,18 @@ static int arizona_ldo1_of_get_pdata(struct arizona_ldo1_pdata *pdata,
 			if (dcvdd_node && dcvdd_node != init_node)
 				*external_dcvdd = true;
 
-			pdata->init_data = init_data;
+			config->init_data = init_data;
 		}
 	} else if (dcvdd_node) {
 		*external_dcvdd = true;
 	}
 
 	of_node_put(dcvdd_node);
-
-	return 0;
 }
 
 static int arizona_ldo1_common_init(struct platform_device *pdev,
 				    struct arizona_ldo1 *ldo1,
 				    const struct regulator_desc *desc,
-				    struct arizona_ldo1_pdata *pdata,
 				    bool *external_dcvdd)
 {
 	struct device *parent_dev = pdev->dev.parent;
@@ -244,10 +236,9 @@ static int arizona_ldo1_common_init(struct platform_device *pdev,
 	config.dev = parent_dev;
 	config.driver_data = ldo1;
 	config.regmap = ldo1->regmap;
+	config.init_data = &ldo1->init_data;
 
-	ret = arizona_ldo1_of_get_pdata(pdata, &config, desc, external_dcvdd);
-	if (ret < 0)
-		return ret;
+	arizona_ldo1_of_get_pdata(&config, desc, external_dcvdd);
 
 	/* We assume that high output = regulator off
 	 * Don't use devm, since we need to get against the parent device
@@ -260,18 +251,6 @@ static int arizona_ldo1_common_init(struct platform_device *pdev,
 		return PTR_ERR(config.ena_gpiod);
 	}
 
-	if (pdata->init_data)
-		config.init_data = pdata->init_data;
-	else
-		config.init_data = &ldo1->init_data;
-
-	/*
-	 * LDO1 can only be used to supply DCVDD so if it has no
-	 * consumers then DCVDD is supplied externally.
-	 */
-	if (config.init_data->num_consumer_supplies == 0)
-		*external_dcvdd = true;
-
 	ldo1->regulator = devm_regulator_register(&pdev->dev, desc, &config);
 
 	of_node_put(config.of_node);
@@ -302,8 +281,8 @@ static int arizona_ldo1_probe(struct platform_device *pdev)
 
 	/*
 	 * Since the chip usually supplies itself we provide some
-	 * default init_data for it.  This will be overridden with
-	 * platform data if provided.
+	 * default init_data for it.  This will be overridden from
+	 * Device Tree if provided.
 	 */
 	switch (arizona->type) {
 	case WM5102:
@@ -324,9 +303,7 @@ static int arizona_ldo1_probe(struct platform_device *pdev)
 		break;
 	}
 
-	ret = arizona_ldo1_common_init(pdev, ldo1, desc,
-				       &arizona->pdata.ldo1,
-				       &external_dcvdd);
+	ret = arizona_ldo1_common_init(pdev, ldo1, desc, &external_dcvdd);
 	if (ret == 0)
 		arizona->external_dcvdd = external_dcvdd;
 
@@ -349,7 +326,6 @@ static int madera_ldo1_probe(struct platform_device *pdev)
 	ldo1->init_data = madera_ldo1_default;
 
 	ret = arizona_ldo1_common_init(pdev, ldo1, &madera_ldo1,
-				       &madera->pdata.ldo1,
 				       &external_dcvdd);
 	if (ret)
 		return ret;
diff --git a/drivers/regulator/arizona-micsupp.c b/drivers/regulator/arizona-micsupp.c
index c8ff49e44427..a887b899cf6c 100644
--- a/drivers/regulator/arizona-micsupp.c
+++ b/drivers/regulator/arizona-micsupp.c
@@ -22,15 +22,11 @@
 #include <sound/soc.h>
 
 #include <linux/mfd/arizona/core.h>
-#include <linux/mfd/arizona/pdata.h>
 #include <linux/mfd/arizona/registers.h>
 
 #include <linux/mfd/madera/core.h>
-#include <linux/mfd/madera/pdata.h>
 #include <linux/mfd/madera/registers.h>
 
-#include <linux/regulator/arizona-micsupp.h>
-
 struct arizona_micsupp {
 	struct regulator_dev *regulator;
 	struct regmap *regmap;
@@ -222,9 +218,8 @@ static const struct regulator_desc madera_micsupp = {
 	.owner = THIS_MODULE,
 };
 
-static int arizona_micsupp_of_get_pdata(struct arizona_micsupp_pdata *pdata,
-					struct regulator_config *config,
-					const struct regulator_desc *desc)
+static void arizona_micsupp_of_get_pdata(struct regulator_config *config,
+					 const struct regulator_desc *desc)
 {
 	struct arizona_micsupp *micsupp = config->driver_data;
 	struct device_node *parent_np, *np;
@@ -232,7 +227,7 @@ static int arizona_micsupp_of_get_pdata(struct arizona_micsupp_pdata *pdata,
 
 	parent_np = dev_of_node(config->dev);
 	if (!parent_np)
-		return 0;
+		return;
 
 	np = of_get_child_by_name(parent_np, "micvdd");
 
@@ -245,17 +240,14 @@ static int arizona_micsupp_of_get_pdata(struct arizona_micsupp_pdata *pdata,
 			init_data->consumer_supplies = &micsupp->supply;
 			init_data->num_consumer_supplies = 1;
 
-			pdata->init_data = init_data;
+			config->init_data = init_data;
 		}
 	}
-
-	return 0;
 }
 
 static int arizona_micsupp_common_init(struct platform_device *pdev,
 				       struct arizona_micsupp *micsupp,
-				       const struct regulator_desc *desc,
-				       struct arizona_micsupp_pdata *pdata)
+				       const struct regulator_desc *desc)
 {
 	struct regulator_config config = { };
 	int ret;
@@ -272,15 +264,9 @@ static int arizona_micsupp_common_init(struct platform_device *pdev,
 	config.dev = micsupp->dev;
 	config.driver_data = micsupp;
 	config.regmap = micsupp->regmap;
+	config.init_data = &micsupp->init_data;
 
-	ret = arizona_micsupp_of_get_pdata(pdata, &config, desc);
-	if (ret < 0)
-		return ret;
-
-	if (pdata->init_data)
-		config.init_data = pdata->init_data;
-	else
-		config.init_data = &micsupp->init_data;
+	arizona_micsupp_of_get_pdata(&config, desc);
 
 	/* Default to regulated mode */
 	regmap_update_bits(micsupp->regmap, desc->enable_reg, desc->bypass_mask, 0);
@@ -321,8 +307,8 @@ static int arizona_micsupp_probe(struct platform_device *pdev)
 
 	/*
 	 * Since the chip usually supplies itself we provide some
-	 * default init_data for it.  This will be overridden with
-	 * platform data if provided.
+	 * default init_data for it.  This will be overridden from
+	 * Device Tree if provided.
 	 */
 	switch (arizona->type) {
 	case WM5110:
@@ -336,8 +322,7 @@ static int arizona_micsupp_probe(struct platform_device *pdev)
 		break;
 	}
 
-	return arizona_micsupp_common_init(pdev, micsupp, desc,
-					   &arizona->pdata.micvdd);
+	return arizona_micsupp_common_init(pdev, micsupp, desc);
 }
 
 static int madera_micsupp_probe(struct platform_device *pdev)
@@ -356,8 +341,7 @@ static int madera_micsupp_probe(struct platform_device *pdev)
 
 	micsupp->supply.supply = "MICVDD";
 
-	return arizona_micsupp_common_init(pdev, micsupp, &madera_micsupp,
-					   &madera->pdata.micvdd);
+	return arizona_micsupp_common_init(pdev, micsupp, &madera_micsupp);
 }
 
 static struct platform_driver arizona_micsupp_driver = {

-- 
2.56.1.911.g883d8bcb20-goog

