Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839635;
	b=nUyd50Vk54hGlFlhOQxQUsbeZsTt06J6lX2ynDHeaS+sb5NAZmOeQP9uNQrLQoMIGmF8
	 QYLFuLizLRYp1OtgoAnC/n4XHum9gC4kurNwDzNTrOLFur/B7tIc3WZBmxNmBJptC8zVe
	 laeSC6ItThkaMynBxshJ5SzMhUu4P+AIECAE8Sh2QL2vgFVnrirjPyDG0vlvZtayzyagD
	 dqa+3uhkntf9PqWx5QWCUsRl/iSZUW8Kgd5CzuAXe9NwoM2ktMiGQ1lnv020OW/Wt5EuE
	 hZYN2M3QNa3fdQWyffhLrtFH4kOuAjkzymuNSYhLYegc70Mp5KFP4JpYQa8V1//J1fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jNvoK06qtflyj5e5Dwj83C/tBpbpkbYWk+oARLJkdIc=;
	b=buxeAKPeeawN7cH/stANummTO008mn+hyhpJwVQZqD+x1gM2HW+r4+k9iyzC/YLmShKT
	 5JV9zE3xutUkHWc+03ny0/aN7Bovgg03GelkeswRj83RLfDlB8qyUDpTb6IAo/Y+1p+Ii
	 vA6s+mAqsCtcMc9l9Z06sGvXQAEZu3srGIAG/5q0w41Hg/PHS+vjYLAQtNrYrkT/MqVYm
	 v6NsQGy+kMwN3Ue86uqZ5cbkXqMathvu5dJC27aRume0o+6RGIz1/dylc1/I+b6bY91cj
	 YbmUyG668LGgdP9Zv31yv0kbGnKi6yq3sQhoGL4T6Vt93nAJPegUxGVo2Ya28MwSP1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vU8HMqo9;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC280606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC280606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vU8HMqo9
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1531135a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839633; x=1797444433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNvoK06qtflyj5e5Dwj83C/tBpbpkbYWk+oARLJkdIc=;
        b=vU8HMqo9rKgdpz+T1+ueBcDs1Teea0KrbhuvTRRlIKGQrC4/RellAZuijbZLV/B3iv
         CXWWeELekeu2QUr3BNLYEKeNBLlcDPRaI3jxQgVc0NJe2PGhrG/3VMvTczSsJCDpseQf
         A8G4F1XeilszkKycCtwSp67LqhTTeYR74GjRF74rJuPQHYPXy803gYVOunDwyJ4LYMn7
         7IX9lAvE+EeHLEUENS/YF8bbajOaGDLrSRHptTJt4hpnqaJ0/Ob1fi75it0PHE7hPrAm
         7Q2i7tO3BKeAmVR7rL/ZAVFifdQLa7wYG+EWEy+SJJItLU1T83jAoh5zXSXujHLLl1Ye
         pAtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839633; x=1797444433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jNvoK06qtflyj5e5Dwj83C/tBpbpkbYWk+oARLJkdIc=;
        b=Bj3zUOutrTQHJa94Nk/UO9tW9rRxwY0nDsTle6GXuJTAb+utg2zcEZ2NS1FcmHs2xk
         jesYUzUUcEPYsXUQVhG+zWw/Xw4eZozYbHR38MCBIH51SDR33KX6ZaxJEEU4JKUadsi7
         LCFQM0BZ6ATPAw7O+2W4Girm0ICDPLzo3E5tR+5E/mVVlpK/S3HEmtfuAf2WEGxcDmsu
         KCdcW6qVtFimlOZEiFdJFdnkmzrHIICn0Z5AHrSsCAxtrmllg3Kzl+Gwqx0YSWsgWsQe
         Rqzpxmpl2eZSpV+SNlvB4eKr/oHsIzqOmrXPJMmS5I4eVmCrem72PPD1YIjPBXGBX5LK
         o6Aw==
X-Gm-Message-State: AB4q+uGD7zKpQWj9MemWMk2Nuvji0OK/4LJAH6s46Mp/jp2eA0VGa7Ka
	5S/jx1P8cfvX+4eDJIG0YTk5fkHIjLWnzVcjeSegqdPxDPG2xo1HVH1k
X-Gm-Gg: AZFdTZfu2BOKJUl2A63ERpwStmYEHZLklys8Q64NrtydDKj9imZ7eW9Mng8REMXKGgI
	x9OzIExhjb2rGnx2kkPq2VXw2nfbc9L3kiroDRt/c9NrDDb1BVly2MPbJyg/7hXjaGk80TQOLVd
	41vlIv240lepUFpW8OEraaeSoiSTd8LPdS8JvQqbvME7Z8qk4oRWZlKpTVXcEx1bnIkxqYcEc5W
	wJkvvASsPYDKQkcLX+ymRBcPlLd/GnqutU65QN232u6zgKTQTr2j4WrLgRGVROw5krDitFOodqY
	24XvATtAyJaYctCiW8dBHxAbuq+FWrI5HyG8XZdxHV9kQ98Slg8rxQ31Ymi4WBVYWdNI4dvzHfA
	hmCKRgPudpmtirNQ5xjXzp5vwYVErnEKFGqjPUk3hhG0j/P6owsRQMItl5wVGrIpsRBAWcIYGeU
	eAyUXTeQ8vUpXr8fxbMDoub1zMCd85QVeWTkqIQacU+seofpD4M5g+i07GkYak5x5yZOAKRlprM
	+O0qQ/7INsfZzVRfuSWI2b6qfoHyQtQ7DygFo4v8FhhWr4/zRQP2eZopXhJ6SqFEVnCBrWWT0V1
	bIZurYeGCE5VzAq32ptjp4Kcw7SFgPKZCO6tIVbt9ocEEWd7sKyo+nZLB3IUv9mKozcYzqV2WNO
	ru2rVq7JOIA==
X-Received: by 2002:a05:6402:1e88:b0:6b8:f674:e099 with SMTP id 4fb4d7f45d1cf-6be65ff7480mr2141247a12.34.1796839632573;
        Wed, 09 Dec 2026 10:07:12 -0800 (PST)
Received: from xeon ([188.163.112.66])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm885245a12.24.2026.12.09.10.07.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:07:12 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v2 2/6] mfd: max8907: Switch to resource-managed versions of helpers
Date: Wed,  9 Dec 2026 20:06:41 +0200
Message-ID: <20261209180645.22996-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209180645.22996-1-clamor95@gmail.com>
References: <20261209180645.22996-1-clamor95@gmail.com>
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

Switch to resource-managed versions of regmap_add_irq_chip() and
i2c_new_dummy_device(). This involves probe refactoring in order to
remove jumps and allows to drop the .remove callback.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/max8907.c | 140 ++++++++++++++----------------------------
 1 file changed, 46 insertions(+), 94 deletions(-)

diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
index 2f6e370bca7a6..81664f21ab1f5 100644
--- a/drivers/mfd/max8907.c
+++ b/drivers/mfd/max8907.c
@@ -187,117 +187,70 @@ static int max8907_power_off(struct sys_off_data *data)
 
 static int max8907_i2c_probe(struct i2c_client *i2c)
 {
+	struct device *dev = &i2c->dev;
 	struct max8907 *max8907;
 	int ret;
-	bool pm_off = of_property_read_bool(i2c->dev.of_node,
+	bool pm_off = of_property_read_bool(dev->of_node,
 					"maxim,system-power-controller");
 
-	max8907 = devm_kzalloc_obj(&i2c->dev, struct max8907);
-	if (!max8907) {
-		ret = -ENOMEM;
-		goto err_alloc_drvdata;
-	}
+	max8907 = devm_kzalloc_obj(dev, struct max8907);
+	if (!max8907)
+		return -ENOMEM;
 
-	max8907->dev = &i2c->dev;
+	max8907->dev = dev;
 	max8907->i2c_gen = i2c;
 	i2c_set_clientdata(i2c, max8907);
+
 	max8907->regmap_gen = devm_regmap_init_i2c(i2c,
-						&max8907_regmap_gen_config);
-	if (IS_ERR(max8907->regmap_gen)) {
-		ret = PTR_ERR(max8907->regmap_gen);
-		dev_err(&i2c->dev, "gen regmap init failed: %d\n", ret);
-		goto err_regmap_gen;
-	}
+						   &max8907_regmap_gen_config);
+	if (IS_ERR(max8907->regmap_gen))
+		return dev_err_probe(dev, PTR_ERR(max8907->regmap_gen),
+				     "GEN regmap init failed\n");
 
-	max8907->i2c_rtc = i2c_new_dummy_device(i2c->adapter, MAX8907_RTC_I2C_ADDR);
-	if (IS_ERR(max8907->i2c_rtc)) {
-		ret = PTR_ERR(max8907->i2c_rtc);
-		goto err_dummy_rtc;
-	}
-	i2c_set_clientdata(max8907->i2c_rtc, max8907);
-	max8907->regmap_rtc = devm_regmap_init_i2c(max8907->i2c_rtc,
-						&max8907_regmap_rtc_config);
-	if (IS_ERR(max8907->regmap_rtc)) {
-		ret = PTR_ERR(max8907->regmap_rtc);
-		dev_err(&i2c->dev, "rtc regmap init failed: %d\n", ret);
-		goto err_regmap_rtc;
-	}
+	max8907->i2c_rtc = devm_i2c_new_dummy_device(dev, i2c->adapter, MAX8907_RTC_I2C_ADDR);
+	if (IS_ERR(max8907->i2c_rtc))
+		return PTR_ERR(max8907->i2c_rtc);
 
-	ret = regmap_add_irq_chip(max8907->regmap_gen, max8907->i2c_gen->irq,
-				  IRQF_ONESHOT | IRQF_SHARED,
-				  -1, &max8907_chg_irq_chip,
-				  &max8907->irqc_chg);
-	if (ret != 0) {
-		dev_err(&i2c->dev, "failed to add chg irq chip: %d\n", ret);
-		goto err_irqc_chg;
-	}
-	ret = regmap_add_irq_chip(max8907->regmap_gen, max8907->i2c_gen->irq,
-				  IRQF_ONESHOT | IRQF_SHARED, -1,
-				  &max8907_on_off_irq_chip,
-				  &max8907->irqc_on_off);
-	if (ret != 0) {
-		dev_err(&i2c->dev, "failed to add on off irq chip: %d\n", ret);
-		goto err_irqc_on_off;
-	}
-	ret = regmap_add_irq_chip(max8907->regmap_rtc, max8907->i2c_gen->irq,
-				  IRQF_ONESHOT | IRQF_SHARED, -1,
-				  &max8907_rtc_irq_chip,
-				  &max8907->irqc_rtc);
-	if (ret != 0) {
-		dev_err(&i2c->dev, "failed to add rtc irq chip: %d\n", ret);
-		goto err_irqc_rtc;
-	}
+	i2c_set_clientdata(max8907->i2c_rtc, max8907);
 
-	ret = mfd_add_devices(max8907->dev, -1, max8907_cells,
-			      ARRAY_SIZE(max8907_cells), NULL, 0, NULL);
-	if (ret != 0) {
-		dev_err(&i2c->dev, "failed to add MFD devices %d\n", ret);
-		goto err_add_devices;
-	}
+	max8907->regmap_rtc = devm_regmap_init_i2c(max8907->i2c_rtc,
+						   &max8907_regmap_rtc_config);
+	if (IS_ERR(max8907->regmap_rtc))
+		return dev_err_probe(dev, PTR_ERR(max8907->regmap_rtc),
+				     "RTC regmap init failed\n");
+
+	ret = devm_regmap_add_irq_chip(dev, max8907->regmap_gen, max8907->i2c_gen->irq,
+				       IRQF_ONESHOT | IRQF_SHARED, -1, &max8907_chg_irq_chip,
+				       &max8907->irqc_chg);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add chg irq chip\n");
+
+	ret = devm_regmap_add_irq_chip(dev, max8907->regmap_gen, max8907->i2c_gen->irq,
+				       IRQF_ONESHOT | IRQF_SHARED, -1, &max8907_on_off_irq_chip,
+				       &max8907->irqc_on_off);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add on off irq chip\n");
+
+	ret = devm_regmap_add_irq_chip(dev, max8907->regmap_rtc, max8907->i2c_gen->irq,
+				       IRQF_ONESHOT | IRQF_SHARED, -1, &max8907_rtc_irq_chip,
+				       &max8907->irqc_rtc);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add rtc irq chip\n");
+
+	ret = devm_mfd_add_devices(dev, -1, max8907_cells, ARRAY_SIZE(max8907_cells),
+				   NULL, 0, NULL);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add MFD devices\n");
 
 	if (pm_off) {
-		ret = devm_register_sys_off_handler(&i2c->dev,
-						    SYS_OFF_MODE_POWER_OFF,
+		ret = devm_register_sys_off_handler(dev, SYS_OFF_MODE_POWER_OFF,
 						    SYS_OFF_PRIO_DEFAULT,
 						    max8907_power_off, max8907);
-		if (ret) {
-			dev_err(&i2c->dev,
-				"failed to register sys-off handler: %d\n",
-				ret);
-			goto err_sys_off;
-		}
+		if (ret)
+			return dev_err_probe(dev, ret, "failed to register sys-off handler\n");
 	}
 
 	return 0;
-
-err_sys_off:
-	mfd_remove_devices(max8907->dev);
-err_add_devices:
-	regmap_del_irq_chip(max8907->i2c_gen->irq, max8907->irqc_rtc);
-err_irqc_rtc:
-	regmap_del_irq_chip(max8907->i2c_gen->irq, max8907->irqc_on_off);
-err_irqc_on_off:
-	regmap_del_irq_chip(max8907->i2c_gen->irq, max8907->irqc_chg);
-err_irqc_chg:
-err_regmap_rtc:
-	i2c_unregister_device(max8907->i2c_rtc);
-err_dummy_rtc:
-err_regmap_gen:
-err_alloc_drvdata:
-	return ret;
-}
-
-static void max8907_i2c_remove(struct i2c_client *i2c)
-{
-	struct max8907 *max8907 = i2c_get_clientdata(i2c);
-
-	mfd_remove_devices(max8907->dev);
-
-	regmap_del_irq_chip(max8907->i2c_gen->irq, max8907->irqc_rtc);
-	regmap_del_irq_chip(max8907->i2c_gen->irq, max8907->irqc_on_off);
-	regmap_del_irq_chip(max8907->i2c_gen->irq, max8907->irqc_chg);
-
-	i2c_unregister_device(max8907->i2c_rtc);
 }
 
 #ifdef CONFIG_OF
@@ -320,7 +273,6 @@ static struct i2c_driver max8907_i2c_driver = {
 		.of_match_table = of_match_ptr(max8907_of_match),
 	},
 	.probe = max8907_i2c_probe,
-	.remove = max8907_i2c_remove,
 	.id_table = max8907_i2c_id,
 };
 
-- 
2.53.0

