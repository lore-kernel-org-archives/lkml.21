Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839632;
	b=bXT8xuBYE3sBvbZg4Tqf0hEfrARtFjeEO/frzPJ6OtcqlGRty0Z7GhJ3/9LWyNHEr5rU
	 6//VApPekWWmCl5vWA8WQJTE/EtGg2b2GYERKMHW9yMyjQsWoZZEXLFu3fYtPDGzM6Fb/
	 KQQ8kLntd8GjAVRofWAqmBpFj23G94w5OIL22TNJahS7fGuLRMzCFwLtjmOslgswkZRew
	 A4dvfmqG9HkinekzPKrzaQWcCdaIo+rp4Dzu4rnrPZiyVUgy6WPIBryAoD3kH0R0+SzaK
	 poRnM9Yq0tuq0EdGNR+qW/ApVMRnzpw1Q0cC+bb4bi6ZTEvI5aBcUIBp/5FyAR/Ec1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yv/7fBksZMQ7vHnQA+duBz9r4o6FtYVxS12n6izPvus=;
	b=r17dIrxmsKORfmnpK6AJ8e/oo3RYfkERn/FWEfAYuWoSQGDJEaAWuZ0Qgmd1AafK1fnK
	 yHxasQoIuyJGfcyjwqXu1q+9ngJm/VQbOvnSWkrl1upAnlgVykxsOfA6BGuyK2cTSAGND
	 2VPQfLEauz+Bk4qm/fyS31PCIaulWdcsimYGu2s/Koqj1Ei0ysQDpUd++qbsqtP7Vp6tx
	 q8FWgdXQR6YM+g9LuAkRVUS43rdSY3/ueSwAhX9s9oUplLVe/azl7he1p4Ldi0i7Hbdhr
	 QJSDDbThRnhGIICvgG/wyqZIXpFHMKXm6k11rTm2WHO0vAr01UhH+9b8gXn1KZo+U2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pow5AOeD;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB02606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pow5AOeD
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso1720600a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839630; x=1797444430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yv/7fBksZMQ7vHnQA+duBz9r4o6FtYVxS12n6izPvus=;
        b=Pow5AOeDIlmAc3pC3BGEDLXNQJI8ASI6ADBPeDPWSmhEVn3YHQx86dgitZPhJYzPIu
         Ex44WEVimmqMU0dZmjfaoV4khzlyab8kmmUssF9QFp/Z3P0gwOKD1G8/Bmae/XC2iZ0K
         pv4EYQ33QdwW+9Ky4r7qfYY8HB2YjKfQ8i9/qMk538WO1go7e1kRkwJtUDF58pBgIw6r
         x7QoFl98rxytgm6d5Q/t2wSc1QqtGAtajkdOc6TwAQAe7i1cdmZFbuoaA0/MQs8gaEFK
         YjAhzlFmxHUAKjlb6qyypOsP8+EY+Ne8CpBhk8dPU4UYa9Il9LYIYoPtYH+OP4comeK8
         055w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839630; x=1797444430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yv/7fBksZMQ7vHnQA+duBz9r4o6FtYVxS12n6izPvus=;
        b=kvWHPhBabHyJCMtxGfwtMX+7F9L+2411lq7j5hA2v3yP6MmyXbnxga6re1kzYmrEZA
         NCXYTVasgYmAOdFVJw9FbbZ9tPJYsKBscEIGLctrkGSKr4gN8TdbnkuUd394QBdYokp7
         vPbCAFA3KgSPmnRc6iGaoqVR6ziQYsrs2Cesc/JzzB0HEU2x5pu1DhrmIU7Whw7zXdpW
         +k+kk7hcbQ6M590ASvSN8sVIjhRrkbEeBgX7ew1hLcdN/PxYXBPxkjRa1T8EPwgnvvZx
         llyh4jeqFSclmQ0RjneEEg0ei3Pvh/iO/4gwI/4LsHIlLAw68CcqQbSLlx/5YHPosGRk
         vPiA==
X-Gm-Message-State: AB4q+uF/RujreF0S6o65HGRY62jF/jjIFC08WjAW8WmLCbbSA9dxsmHk
	YIqBV7JTGev+3d0pHlptVVHBh2rjnJQZ/PPmAD/iaEAPhkq7QEDMG8pI
X-Gm-Gg: AZFdTZdOMnsHGm4utgbQE1lP58Tad8yQ104zaUmWrjlQSeNjlaYaMaA5f6HtieZlh12
	q4gNcX7a2c9JM9y0jsayGZ6NBdrjYuErxUPl5jKw3ZB7CmRGBC1FfFh2FFWZeZDsX0vSBEK8v48
	sswap8AOf2mO8u9vjThonG+EeC3ZXvT3yHyw75yyBPhZ3EUR4TnWFN8jlips0TTADk7tlwZVB+b
	CuK/o7sCiRLda7HetvdbvJdCZaCyYz/FF2EBZcvt2f6UusCBatB83vZl/2J62bde1aDGuK/6F3G
	v+fVaTw7Rd8f/DTHuDbbWqyWbHpxzKoKDIzFAKYtcviOjdiTKifxznIuBhzQeVgJxsjkAKMytCD
	GntFR+IX/F62VwyeNzKWXL4gUfm7EEYk0T0EpMLdlAkhBtyv2MDUGY53Ii/L+vg1Pzg4xZkPOnb
	c24VrCBfKEaxllnVvMBg1XT3ixOfPDUy5wntLEDhQf8TWtP6KUV5UKPZUr5YtpEjSn3fDKhULiv
	rsjFL+D/Ne2MPETgkjVAWYao+zNJNkt2OmFa6SdMaIfe1RuRbKkoTr7fslzDRzH/eeolN5gBRNN
	6HQDSEhn0N27MBvtwiexCN8qDNbDzPJR3pOsR1sq1Y0dWszZXuu1z8CWn4UaUgJlMy5KrCnPMZh
	7UqWNnezcGg==
X-Received: by 2002:a05:6402:280f:b0:6b8:854:da16 with SMTP id 4fb4d7f45d1cf-6be65f94959mr2148656a12.18.1796839630287;
        Wed, 09 Dec 2026 10:07:10 -0800 (PST)
Received: from xeon ([188.163.112.66])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm885245a12.24.2026.12.09.10.07.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:07:09 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v2 1/6] mfd: max8907: Remove platform_data based probing
Date: Wed,  9 Dec 2026 20:06:40 +0200
Message-ID: <20261209180645.22996-2-clamor95@gmail.com>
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

There are no in-tree users of this driver, but it supports devicetree
based probing, which means external dtb files may exist that work with
this.

Remove the unused legacy code and make this a DT-only driver.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/max8907.c                 | 8 +-------
 drivers/regulator/max8907-regulator.c | 8 +++-----
 include/linux/mfd/max8907.h           | 5 -----
 3 files changed, 4 insertions(+), 17 deletions(-)

diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
index e781ea9b029a6..2f6e370bca7a6 100644
--- a/drivers/mfd/max8907.c
+++ b/drivers/mfd/max8907.c
@@ -189,13 +189,7 @@ static int max8907_i2c_probe(struct i2c_client *i2c)
 {
 	struct max8907 *max8907;
 	int ret;
-	struct max8907_platform_data *pdata = dev_get_platdata(&i2c->dev);
-	bool pm_off = false;
-
-	if (pdata)
-		pm_off = pdata->pm_off;
-	else if (i2c->dev.of_node)
-		pm_off = of_property_read_bool(i2c->dev.of_node,
+	bool pm_off = of_property_read_bool(i2c->dev.of_node,
 					"maxim,system-power-controller");
 
 	max8907 = devm_kzalloc_obj(&i2c->dev, struct max8907);
diff --git a/drivers/regulator/max8907-regulator.c b/drivers/regulator/max8907-regulator.c
index fd227fd136121..84de0c443c945 100644
--- a/drivers/regulator/max8907-regulator.c
+++ b/drivers/regulator/max8907-regulator.c
@@ -274,7 +274,6 @@ static inline struct device_node *match_of_node(int index)
 static int max8907_regulator_probe(struct platform_device *pdev)
 {
 	struct max8907 *max8907 = dev_get_drvdata(pdev->dev.parent);
-	struct max8907_platform_data *pdata = dev_get_platdata(max8907->dev);
 	int ret;
 	struct max8907_regulator *pmic;
 	unsigned int val;
@@ -312,10 +311,9 @@ static int max8907_regulator_probe(struct platform_device *pdev)
 		struct regulator_dev *rdev;
 
 		config.dev = pdev->dev.parent;
-		if (pdata)
-			idata = pdata->init_data[i];
-		else
-			idata = match_init_data(i);
+
+		idata = match_init_data(i);
+
 		config.init_data = idata;
 		config.driver_data = pmic;
 		config.regmap = max8907->regmap_gen;
diff --git a/include/linux/mfd/max8907.h b/include/linux/mfd/max8907.h
index 82e195fefc6d7..35b2ede54f856 100644
--- a/include/linux/mfd/max8907.h
+++ b/include/linux/mfd/max8907.h
@@ -227,11 +227,6 @@ enum {
 	MAX8907_IRQ_RTC_ALARM0,
 };
 
-struct max8907_platform_data {
-	struct regulator_init_data *init_data[MAX8907_NUM_REGULATORS];
-	bool pm_off;
-};
-
 struct regmap_irq_chips_data;
 
 struct max8907 {
-- 
2.53.0

