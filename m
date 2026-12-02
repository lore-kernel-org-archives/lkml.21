Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206172;
	b=wGyge9KcoBymR/mNb5GEDnpVzyKevySaacI+Mc6KckGBsrJRQKwp+SjRURlsYFeKQzJ5
	 q5GJX7o6fM78jroXrkh/bzZunRH6N5y4gMTX5Me55kEXNmRkIBMbZ8Ao7YmMhm19icUsJ
	 T66is5cINurKhyY5RQipWAzlQeoQ9QgmlGPrQ445xwiVhT3862nb1JGQ7EQWlL99XwTSo
	 M7qE6jbj1dalYmmVfx13mczXAKNCmYj+tJKdd50sfAd9xu/2oiKCclmzIfzSTrrVO1dYo
	 rrQtpElVrSKx1E76i1S2wY+NAP88BBanVvGlvA68qWZ81C9zHxb8FUD3QVPwycuUmuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZCE6FzoZ5EUlaw6PaOIxwXQbL2SwAr/w5KRqreYS39U=;
	b=OCBtkm10/R+Uki7v6PSVafmEYMiYYDMUgV7S0n2Nz9STy0aL9EHFrKWdI/Snd7CYLoWs
	 BnvHRdq6iKHURO71gfxh9not1jyfcUBTC0q+SqJpf2fG4Epjts6PGT+5h1zSVbJPzksg5
	 AUjIyH8JxwHE1q4xXsJCxyY7ytG4GhDKClWenp7vODdTJGbXuf6c+x6EsgZ3ZE0S4cK7g
	 DTQeDLGM+LiuQ6PPdY+KK2HnK+1n9cchlE0dO7+2KQbrfWMrti/tmYuweGG8LpPGXuL7S
	 h21F0ErU2CT9doeWSHKZyDDyZVgXUSj04FVOOc/ALH4bmv7AAmsIHk0rcp1K6Vymgeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnhJh367;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA7C606A6BB
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA7C606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnhJh367
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3869f03af6aso12195349eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206172; x=1796810972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCE6FzoZ5EUlaw6PaOIxwXQbL2SwAr/w5KRqreYS39U=;
        b=BnhJh367Vk9wd00O0I/mAPKVvjkcG188lZopg+rNqd1usRkI4hexLyZmVgrmcSMDXW
         MaIj5Y5VAP7uosXUwN81G2wjXWh7rhRmOdfvSz7/iEjpghk283WVFit4uBy40ByLpOjh
         LfGPFQBHd32E3stdciFxKWkBMV5dWgofyZ+7B5I9oToZyqIDQpPpkrisEpWsc0puDaK9
         CXblLA3BKtMe7QPTaVbIDRV4ucmCRNNNF9Jeo2w0JacouE5m882wEWuoN4qDukaHQVzY
         s8beYTLyPMtHFpAqTvf9Ck16rrc2JwkLBymdE7b4OubzLCQMj4prdrQyndZAmU8OEZrM
         odtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206172; x=1796810972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZCE6FzoZ5EUlaw6PaOIxwXQbL2SwAr/w5KRqreYS39U=;
        b=qWhAKPNOwEApDCgOguKtflK1yOEp4M5YpYPrYWMeJOUV4ZmtG1AgsK16ubQgvqt7Ee
         AdecwhshJxCJvVbI0T7W9K0U4eg90XJ71ieej2jl2BcWr6UKqDtcf8po2pu3p1xHhjG7
         KCvgGv+IA2U1eT+PEpaZWc4yG4N4U3CWawq9/9CqQPvUljKYdP6vrQ7gLIZIjxxqc3vk
         0em3NyKVC0/KcIOcJBd0Lff//6+54gtzpy3+zUA9SWZGOKmChCb7B0u6M9whfPGdYtL+
         8P0QGfW4UN4hLC6QB8b+U1YGAQJhpCPqU8EkON8GxIrKwI78FYmf3BtGTbnn1GCWqvml
         bAJA==
X-Forwarded-Encrypted: i=1; AL+hErFn/BQzaJZyS9iE5TpmnEhuiJCmi0fxjsAZYEixukI0XP6ehqbx6O4P52KutSaYERtHoRPA0FxVP1mbawE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+boWYCpyHB7yRIftZvopSwBrMKlTCiJywKt0oSkuopHNJZPPWp
	y/jtPFA5BQwk0Q/VZ7ttX4GBl3B2X0KXQdqpeHArVEN2YejCysqbnqo=
X-Gm-Gg: AZFdTZfHYZbjXfeNAbAjmrH5cgkjMUonqEk7u8ZGQWebJbftxlLZ4LF7DMFv5UfIjOl
	mCh5tl8620+g/Y61Q+9x/L9350UN+6SlY1WSe2o1RuiMqZSBYf3MvcaPFjmwnolM6cvHqexOm9I
	YjjAp6jzuQqUvH5Jt548OB/Q8467Ap5nWV9zeGBcgB4SvCeMJxXlyFE0ekHwLQilfxLFiEwjWO0
	jzSFZo2JsTOks3vwAiSTJGL5FiuWor4wQmG1dnWUi5lF8EDVDE5dcrk/rbERArLVmp6Ou+jt0Qn
	0hXUNwRpF6cu1I01nHIco27UABYoKSwNxUrx5oxiiIrXTxSlPDqeU02r7PwcOEDvcnKhxTSc93j
	vG4QG6WBN1sKI2tIPerg+LwE04+tPSnrYxB2ypYAD8Lbj243bbu3YhO4gIG2eEEtPq7Kjx+TqwU
	pVEZr/HzrkadQqesLAqnCdBQCLKftmhQbLNyfoZmSWvjEInpQBchKuOC8Q4RfyiZ49pD+ECYlKX
	M0hCmOys/wTL9ZHa0CBtcx9gJpF6UCE1EcwysIdl53CpkQLNEGSFyo46yrXccey8+WGb/5bWjS9
	vgY54MoAjpC7WoBTUNIRNbaW2I0/sbzF8jU2SoVUWgz5FCDSIou5oqeJRx9yrgHdQd+GDaO4RG8
	EXNJ3PfGfqz0DiA==
X-Received: by 2002:a05:7301:7309:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-384b3e788a3mr38980002eec.13.1796206171625;
        Wed, 02 Dec 2026 02:09:31 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cd04:33e8:ca6f:ad5e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm134764015eec.5.2026.12.02.02.09.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 02:09:31 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Leo Yan <leo.yan@arm.com>,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/3] coresight: tpda: Fix fwnode reference leak on probe failure
Date: Wed,  2 Dec 2026 18:09:20 +0800
Message-ID: <20261202-coresight-fwnode-v3-3-0a96d911fa55@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202-coresight-fwnode-v3-0-0a96d911fa55@gmail.com>
References: <20261202-coresight-fwnode-v3-0-0a96d911fa55@gmail.com>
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

tpda_probe() gets the platform data before allocating driver data,
mapping the registers, reserving a trace ID and allocating a device
name. Failure at any of these steps leaves the destination fwnodes of
the output connections referenced because the core has yet to take
ownership of the platform data.

Allocate the name before reserving the trace ID, then get the platform
data immediately before registration. Return the ID if either the
platform data lookup or registration fails.

Fixes: 5b7916625c01 ("Coresight: Add TPDA link driver")
Suggested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/hwtracing/coresight/coresight-tpda.c | 29 +++++++++++++-------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tpda.c b/drivers/hwtracing/coresight/coresight-tpda.c
index 63a97931246302f74c0d2fb5e70f43d31f0475b9..62e15fc9b6ec9ad7801257ff706778abd2487fa3 100644
--- a/drivers/hwtracing/coresight/coresight-tpda.c
+++ b/drivers/hwtracing/coresight/coresight-tpda.c
@@ -566,11 +566,6 @@ static int tpda_probe(struct amba_device *adev, const struct amba_id *id)
 	struct coresight_desc desc = { 0 };
 	void __iomem *base;
 
-	pdata = coresight_get_platform_data(dev);
-	if (IS_ERR(pdata))
-		return PTR_ERR(pdata);
-	adev->dev.platform_data = pdata;
-
 	drvdata = devm_kzalloc(dev, sizeof(*drvdata), GFP_KERNEL);
 	if (!drvdata)
 		return -ENOMEM;
@@ -585,13 +580,21 @@ static int tpda_probe(struct amba_device *adev, const struct amba_id *id)
 
 	spin_lock_init(&drvdata->spinlock);
 
+	desc.name = coresight_alloc_device_name("tpda", dev);
+	if (!desc.name)
+		return -ENOMEM;
+
 	ret = tpda_init_default_data(drvdata);
 	if (ret)
 		return ret;
 
-	desc.name = coresight_alloc_device_name("tpda", dev);
-	if (!desc.name)
-		return -ENOMEM;
+	pdata = coresight_get_platform_data(dev);
+	if (IS_ERR(pdata)) {
+		ret = PTR_ERR(pdata);
+		goto err_put_id;
+	}
+	adev->dev.platform_data = pdata;
+
 	desc.type = CORESIGHT_DEV_TYPE_LINK;
 	desc.subtype.link_subtype = CORESIGHT_DEV_SUBTYPE_LINK_MERG;
 	desc.ops = &tpda_cs_ops;
@@ -600,13 +603,19 @@ static int tpda_probe(struct amba_device *adev, const struct amba_id *id)
 	desc.groups = tpda_attr_grps;
 	desc.access = CSDEV_ACCESS_IOMEM(base);
 	drvdata->csdev = coresight_register(&desc);
-	if (IS_ERR(drvdata->csdev))
-		return PTR_ERR(drvdata->csdev);
+	if (IS_ERR(drvdata->csdev)) {
+		ret = PTR_ERR(drvdata->csdev);
+		goto err_put_id;
+	}
 
 	pm_runtime_put(&adev->dev);
 
 	dev_dbg(drvdata->dev, "TPDA initialized\n");
 	return 0;
+
+err_put_id:
+	coresight_trace_id_put_system_id(drvdata->atid);
+	return ret;
 }
 
 static void tpda_remove(struct amba_device *adev)

base-commit: b7d7462c7f973b65de511db6bebb99fb29946ed8
