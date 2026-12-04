Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365020;
	b=W3/2WqGr32iLtznM+iWbT7SKTTcZsC9jKaB+Amx6fMbVNE8OTVf9qq45Ub1acPKKpMgj
	 7WeRTZDj0KIWQJZnFLSdRVRjuXt7023OtgOHJMYdE2kMqLcnOfu+CKtLA2jkOkQzYg7cK
	 ifzc5jPGOFq20YC6XEY9pfK4UJm7FmkLqfchzLK7lMJrOYX0U+F7Y+EP8qlXArN8RZyhb
	 r+Tjmz1s73b3NjG9O8gK9y3rFn2raNW0PJN/Vey2XL+QEoxNlAz1uXMBQKML2Ig6z69Lt
	 4P993pjssJuMywHMlH59xOKyHqBuKj1N/peSNqpCE1eUMYQIMq2n6gXoTNjtwCz0uug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zhIXIYYbQbzVvYA1NZGd/UmPPibYnsS/1HbSLpiIdRo=;
	b=rL9hDGNiueSBmQYf/uVsRksgkISWfInewxfsOFKn8eof3X6oQbcfnFCrUBofjxoCtbkV
	 JHvsZe7Cm8C6xY8PT/cxsB1l78Mu7/FpcH7WYzcOQ3RkL40w34aKkcjav0TAZwtSW3a3S
	 YYHIqe34mr75TpCniNruquGL5VPmmAIh5FvahxO3PJLeXkAenX41gVREaKsuUb9Ux3kRK
	 brrr3a10XaiA4ZRs2omsw5H5vnSwVBunOWVaoHHPNQMV0GSvRy+mG4cQZdAyDbrHwyIjq
	 cL+xyXd/PfpOhwBK+prstA+HPvQxyNP50bcywABF3DwBxo4INdgxKpsattfp8Gvbd/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=locYbASi;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8664606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8664606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=locYbASi
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3aff917a861so5343201fa.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365018; x=1796969818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zhIXIYYbQbzVvYA1NZGd/UmPPibYnsS/1HbSLpiIdRo=;
        b=locYbASiG/AKAaRNlzg5avWIbSyv4KmR8wV71HvTs3LU7jvbbSjvY6WK8p2R+T/LId
         wFXTjb1iWGmFom2ItNEPnKnqE3fkQFkBuWk7hrfbIa0u5QRZl24oiE58+4pWfMk+lEx6
         1+XYVuZGKX9YczduaA9AKkQojliT7DEKiiI/K0Yezwxogs9/N8Ephqpnh3TU6iAl0jdV
         n/IGcvT/WgdvFpf98vAhr93gUhe6BvabMFhkQEj+7rYzgQBwWSmrGw055BJfCKSm7pgk
         jRq2uQcPqYhES/9XxeCZKO7qvVJBVBsz3XeIB6aMP7WJAeqyIVYR9daOYM3NRCHVV29Z
         Z0Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365018; x=1796969818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zhIXIYYbQbzVvYA1NZGd/UmPPibYnsS/1HbSLpiIdRo=;
        b=bPK+anA6x/hD9WWqZfpFgnlzuhbzHZmGFgAv4Sed+4esWAIwolU5OdcLQuYBvZViPU
         m0JvCY2FVIcL3AvXqgtjhvr14uHw5h5jNfWSlzlUZz4n4kSTyjLg59R0iafycg6ZELNv
         ELoK2G8FcYmxENW7sn5wFU548RpBvujN4eKTEH+gKyrAzY/joeT18imEgAmbQaEbHqwn
         oKKO0CuSXF62hkP3pSA0a1LrpWjK11SoXEFKbY/xCVY66txm6SViDf0i2PD50/zJOVcf
         DRq2X5HL5AUbaHInWe1anjwAkudctW7s5f6lS92poYC0gOGguAm8C8OwDpPC0IwNJx2o
         EmLQ==
X-Forwarded-Encrypted: i=1; AL+hErGw5FGNUdTGzi3TNdp3zN6FRsrstjln9ohSMzA+vZjFet4LAFnPlpiqFBa87bxmVSyW0E43/t3NNzI0Ggc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D3gZLr0U7qUvbP3esUFSobMw/wlTGLYTCU9M2XO5DOaIzFamB
	ZPlWRZhXwbgp6r1SLSSwAjO5Rh7DRVuEvK2+sjSH5kU8cEHJwriQ+Vmz
X-Gm-Gg: AZFdTZeCmskMxHdarNFrBVtJwwSY8QuEzEHpK7M0wzO/7ngDKdyyyYIieTOCWqbC2QQ
	lAe46NJsd96hf2jQ2jnHY7BeyMope/m+kXPM1ZuZgxQ3hH5mdaPsuVt4RHUjduUHc22Lp8Dx50P
	ObH4DDof7LJ8J3rw0+UWUoPOJVhIhgZOTawZR9QxlIFlDUNsa6oyQC25wnLTh2s8SaZ5QWUyMiG
	0jvuyjCMpXFDzjF+yQlB6cJg9sHvHL3/NRPqqPU3y+cCk2PdmaIikWOgXRYt78ZOSxDKu6diull
	S4h4rmSlsAivJeoxHBJ+BUvNl4/SQhaCuWzpuXGPSgdu4lRWgazImkXTzqT1ljjlaLb9JEofrLg
	UlwU86OtHYVXmegHkS/q/GxbuI9CkA6eY6Yf8/VCGm/744vRgy2nHJlGPd5dwF2tW2m2hRq47zO
	ApBv55m9PVkbeWpy9eVizYkG+yJZ4rwby5pAmn78XVmNnUCRZi0uy6O7WvXF3m25sP+VllDgnB2
	8JbR46AKpd9ClRhKTSk3gF7w0Ss/KZCRXGbv4AOYP/+tlWGcb4zyPnz4LSlTZZ5KIRpZgAYNEkh
	UbjQcmO1podBHX6d7GIml6b8V9uQ9i+4SiA1cxc3Dyh7ffmZMZhKoYKA/pGvzx09L6fx20/7wyD
	LtcA3MnnXlQ==
X-Received: by 2002:a05:6512:6c3:b0:5be:4754:2297 with SMTP id 2adb3069b0e04-5c3861b6fffmr215073e87.58.1796365017798;
        Thu, 03 Dec 2026 22:16:57 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a91aa8sm358569e87.61.2026.12.03.22.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:16:56 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] leds: lm3533: Clean up probe and use managed helpers
Date: Fri,  4 Dec 2026 08:16:41 +0200
Message-ID: <20261204061642.40608-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204061642.40608-1-clamor95@gmail.com>
References: <20261204061642.40608-1-clamor95@gmail.com>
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

Clean up the lm3533 LED driver probe and remove routines by adopting
managed device helpers and modernizing error handling:

- Introduce a local `struct device *dev` variable to clean up repeated
  `&pdev->dev` references.
- Use `dev_err_probe()` for cleaner error handling on invalid IDs and
  LED class registration failures.
- Switch to `devm_led_classdev_register()` to automatically handle LED
  class device unregistration, removing the need for manual cleanup in
  error paths and the `remove` hook.
- Remove redundant `dev_dbg()` statements and cleanup unused cleanup
  labels.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/leds/leds-lm3533.c | 58 +++++++++++++++-----------------------
 1 file changed, 22 insertions(+), 36 deletions(-)

diff --git a/drivers/leds/leds-lm3533.c b/drivers/leds/leds-lm3533.c
index d5997cbd88dfc..25b2a9225af9e 100644
--- a/drivers/leds/leds-lm3533.c
+++ b/drivers/leds/leds-lm3533.c
@@ -631,24 +631,26 @@ static int lm3533_led_setup(struct lm3533_led *led)
 	return lm3533_ctrlbank_set_pwm(&led->cb, led->pwm);
 }
 
+static void lm3533_disable_ctrlbank(void *cb)
+{
+	lm3533_ctrlbank_disable(cb);
+}
+
 static int lm3533_led_probe(struct platform_device *pdev)
 {
+	struct device *dev = &pdev->dev;
 	struct lm3533 *lm3533;
 	struct lm3533_led *led;
 	int ret;
 
-	dev_dbg(&pdev->dev, "%s\n", __func__);
-
-	lm3533 = dev_get_drvdata(pdev->dev.parent);
+	lm3533 = dev_get_drvdata(dev->parent);
 	if (!lm3533)
 		return -EINVAL;
 
-	if (pdev->id < 0 || pdev->id >= LM3533_LVCTRLBANK_COUNT) {
-		dev_err(&pdev->dev, "illegal LED id %d\n", pdev->id);
-		return -EINVAL;
-	}
+	if (pdev->id < 0 || pdev->id >= LM3533_LVCTRLBANK_COUNT)
+		return dev_err_probe(dev, -EINVAL, "Illegal LED id %d\n", pdev->id);
 
-	led = devm_kzalloc_obj(&pdev->dev, *led);
+	led = devm_kzalloc_obj(dev, *led);
 	if (!led)
 		return -ENOMEM;
 
@@ -662,14 +664,12 @@ static int lm3533_led_probe(struct platform_device *pdev)
 	led->cdev.groups = lm3533_led_attribute_groups;
 	led->id = pdev->id;
 
-	led->cdev.name = devm_kasprintf(&pdev->dev, GFP_KERNEL, "%s-%d",
-					pdev->name, led->id);
+	led->cdev.name = devm_kasprintf(dev, GFP_KERNEL, "%s-%d", pdev->name, led->id);
 	if (!led->cdev.name)
 		return -ENOMEM;
 
 	led->cdev.default_trigger = "none";
-	device_property_read_string(&pdev->dev, "linux,default-trigger",
-				    &led->cdev.default_trigger);
+	device_property_read_string(dev, "linux,default-trigger", &led->cdev.default_trigger);
 
 	mutex_init(&led->mutex);
 
@@ -683,14 +683,6 @@ static int lm3533_led_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, led);
 
-	ret = led_classdev_register(&pdev->dev, &led->cdev);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to register LED %d\n", pdev->id);
-		return ret;
-	}
-
-	led->cb.dev = led->cdev.dev;
-
 	device_property_read_u32(&pdev->dev, "led-max-microamp",
 				 &led->max_current);
 	led->max_current = clamp(led->max_current, LM3533_MAX_CURRENT_MIN,
@@ -700,28 +692,23 @@ static int lm3533_led_probe(struct platform_device *pdev)
 
 	ret = lm3533_led_setup(led);
 	if (ret)
-		goto err_deregister;
+		return ret;
 
 	ret = lm3533_ctrlbank_enable(&led->cb);
 	if (ret)
-		goto err_deregister;
-
-	return 0;
-
-err_deregister:
-	led_classdev_unregister(&led->cdev);
+		return ret;
 
-	return ret;
-}
+	ret = devm_add_action_or_reset(dev, lm3533_disable_ctrlbank, &led->cb);
+	if (ret)
+		return ret;
 
-static void lm3533_led_remove(struct platform_device *pdev)
-{
-	struct lm3533_led *led = platform_get_drvdata(pdev);
+	ret = devm_led_classdev_register(dev, &led->cdev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to register LED %d\n", pdev->id);
 
-	dev_dbg(&pdev->dev, "%s\n", __func__);
+	led->cb.dev = led->cdev.dev;
 
-	lm3533_ctrlbank_disable(&led->cb);
-	led_classdev_unregister(&led->cdev);
+	return 0;
 }
 
 static void lm3533_led_shutdown(struct platform_device *pdev)
@@ -747,7 +734,6 @@ static struct platform_driver lm3533_led_driver = {
 		.of_match_table = lm3533_led_match_table,
 	},
 	.probe		= lm3533_led_probe,
-	.remove		= lm3533_led_remove,
 	.shutdown	= lm3533_led_shutdown,
 };
 module_platform_driver(lm3533_led_driver);
-- 
2.53.0

