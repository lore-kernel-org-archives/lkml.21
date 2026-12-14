Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261288;
	b=TWFS69kClIef00ijnG5LTFL13AN3Q30OC5p1UV4VvhAcMzweTzNPQfv1zTIKOFt8hty/
	 u7ISf8N5PdstrxrggfCHmUYFowWfmqiwrhshaRy82WqLkQevJdFgq+qonJFpGTrXG+Ea+
	 wYE5Q1LIn/cz3Epw9xPXrtzxjq5kAhFf1sBVDLl0+IRWz4qhqyXviK9Z9nS15oAxn05Mn
	 xZzpORA5t5oNREz+h37bFC95NWOhsT32atUkZhBOb1aolLpvkYwHsQ4oQD9XPc67Qf9hn
	 kDWAosBtvgm3JxW4+rWyr5t/NpTR4NUq7T2MOjmVfPby2i/OQJsKDUh4eBrjXCXNVHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cs5GJOFF57rL81XMrIenG4JCEOLF9haocbkICwAINoU=;
	b=XLw0BrQereMFgTU485bh5yIzJ3R0FsVptZXo2n1cvzdO7uBAkmfXCAg1x5KpbumheTK/
	 Mo7l4xvIGGTXIB11TRlEib5ZK9jBhPtPhuSkqPeckAseFLXgXFx3kTFOOiAf4kpWY1TuH
	 UUvl9vphF3iaIqRJAlHqvufUUgkBQINb768/xddLyq1XQYMTD6fC9ye3/go028qjfcWQy
	 crYduNsCzQ/wClTRZj07E/ELWA3RMjIQ3gX+bfZ7w1rs1YU3ictMcSnq8PPpAX6UKnpfH
	 PiZeuwUw1hmSu19XjvAT1JCAcN91uOL4vEGAw4v/rnYA24DqusDfZAmdhdtggxBUlwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pl1KUacc;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19830606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19830606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pl1KUacc
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55d67e5a29so519791966b.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261286; x=1797866086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cs5GJOFF57rL81XMrIenG4JCEOLF9haocbkICwAINoU=;
        b=pl1KUacc2glDMpwUBxikHFRs9yu05cewfQ+ePGP+xDarmodqE6jqL1NiSgV1gL9v1u
         0tc7zgqu2qnNV7rLCO+LOyRN5FWNeqoZOObuCVIeiHasbkXr34y3bn3hl5HS1tPmlzvt
         OUy/PAdGw2QB+coZg1zt48HrhVuLSnjUHqfmv8YpKhaIruNDjalkLeV5qUhOrE67gOV7
         K5v4AwgHLVUzsFqKw1+ZQvhJbI1sU9sqg4bP/7OMORNvRcQkL5HpOPJkiqK1TvP18caY
         u14d6c570cWMNA67M52yJRYCE1jfO/gkGr1NsjR2IyL1r7/9mUR4rgbR+i6fA04FsPe0
         SiqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261286; x=1797866086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cs5GJOFF57rL81XMrIenG4JCEOLF9haocbkICwAINoU=;
        b=ceC8dxm/jWHvPbWEpSY0Wll9uGqIpg/G3r5ViCnjB8bt+ybId7Teg1P3xM2lzSFrw7
         WIlaDzSTOPU7eJ7KOBQ+/rE2CPMPik4BUxfAfBor2kMWNXlCqZ/YoKO+bc01+oM1PpU1
         nujJED+W8s7xL77Wmb1F/DheyhUU6i0aY3ZzQLgvtCM0hHM1eu9EmBpJ3od8fhJ0IAWW
         x3vmtuNexkzv8gNv96rOCofrztJgxd4tL6oeWxr5TeM8W/Xlh4wdXJBUkb6WH8V01aHB
         KsfEIcInt7v78V4f1BjAvzJ1+73uUmSoNDJeMn0Bh7PJWoq7X9VYbWXkCKe6y/1gpf6X
         XzGQ==
X-Forwarded-Encrypted: i=1; AL+hErH1iWFmw7UOZo/EvOFxg60uTLjPt7MyMCE7t9eIemX7GI2n5Mp4POWwtTw7RKQ0opD/wSEH1a+OCGMYKM8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TxmviCpZFQGlsC+B/zgpkI3C4+o7Lu+uOIWPWPuKSVn8YSwxB
	sqnPTcs4t0vAxTNA2JA00xtAmQxRSQrXbxpALWvsklhZbvNJYQx5cUFL
X-Gm-Gg: AZFdTZcU+r3quVraJJyPbNv8lXNG71+w/RYMuPvKnJ5QTG3JfJ1bmQPTOG8ev78tUqF
	V9Fps4tAPpmVaHEQVKjn+lDtjiYrbEKL+9tQAASdwZY+qmymK7hjC6PMt9QYTa9ZxqzTYVKm8rP
	dGgRQl0ZyFpib/4/W+KONHWar74ZckjjXCFRCbxXnJabBaDlVekjpLUS7/VQVnQDlX1TBYiJANc
	c5G13vsV93Jqr/hTC+UcycYEVIpo3IB3HXnLMw7jbI5dx+HGRQhEyK3xC/CBuQRtzRvDIxie9iQ
	DGp7RJA24qGd6u8Qha465/p1BifbI26M5wRykGL78V5zQm0yiBYmJ/XtG4n/xJr+44l6yWl2POS
	gWq8VX/iIWhhc+gfc8puCVLagqEyo6FSRsi+26r1m32G6MXkd90cMmvA05JI9JwFDwa4hGjdgYu
	N7EE5IgcNjq0joCuHmY7lU1FkYY8+qXRrs+p2ION0yrtzraqwyXbHUxBbSC214RF7/JOiV4aq21
	cIsIrYeRWhmigAyuoCwQKsXMOkCu5bT1fSFHNvB+gwac3ogXn2G9CXO3aleUq0vKBKIC9Lxj7Pu
	b3vNt2EUtVv7YpdszpKXYjvnJfx3ND7bMiY2raGgxUId+z5BYvK9BOZmu7lwiuak9twkGn+p555
	+CVWEcaUKPr8=
X-Received: by 2002:a17:907:c613:20b0:c55:f8b6:dff7 with SMTP id a640c23a62f3a-c55f8b6e1d4mr258888166b.47.1797261286255;
        Mon, 14 Dec 2026 07:14:46 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b7413sm192069766b.59.2026.12.14.07.14.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:14:45 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] leds: lm3533: Clean up probe and use managed helpers
Date: Mon, 14 Dec 2026 17:14:31 +0200
Message-ID: <20261214151432.57753-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214151432.57753-1-clamor95@gmail.com>
References: <20261214151432.57753-1-clamor95@gmail.com>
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
- Use `dev_err_probe()` for cleaner error handling.
- Switch to `devm_led_classdev_register()` to automatically handle LED
  class device unregistration, removing the need for manual cleanup in
  error paths and the `remove` hook.
- Remove redundant `dev_dbg()` statements and cleanup unused cleanup
  labels.
- Move lm3533_led_setup() and lm3533_ctrlbank_enable() ahead of
  devm_led_classdev_register().
- Add the devm_add_action_or_reset() action for lm3533_disable_ctrlbank().

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/leds/leds-lm3533.c | 61 +++++++++++++-------------------------
 1 file changed, 20 insertions(+), 41 deletions(-)

diff --git a/drivers/leds/leds-lm3533.c b/drivers/leds/leds-lm3533.c
index d5997cbd88dfc..bafa2e6115bbb 100644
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
 
@@ -683,45 +683,25 @@ static int lm3533_led_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, led);
 
-	ret = led_classdev_register(&pdev->dev, &led->cdev);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to register LED %d\n", pdev->id);
-		return ret;
-	}
-
-	led->cb.dev = led->cdev.dev;
-
-	device_property_read_u32(&pdev->dev, "led-max-microamp",
-				 &led->max_current);
+	device_property_read_u32(dev, "led-max-microamp", &led->max_current);
 	led->max_current = clamp(led->max_current, LM3533_MAX_CURRENT_MIN,
 				 LM3533_MAX_CURRENT_MAX);
 
-	device_property_read_u32(&pdev->dev, "ti,pwm-config-mask", &led->pwm);
+	device_property_read_u32(dev, "ti,pwm-config-mask", &led->pwm);
 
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
-
-	return ret;
-}
-
-static void lm3533_led_remove(struct platform_device *pdev)
-{
-	struct lm3533_led *led = platform_get_drvdata(pdev);
+		return ret;
 
-	dev_dbg(&pdev->dev, "%s\n", __func__);
+	ret = devm_add_action_or_reset(dev, lm3533_disable_ctrlbank, &led->cb);
+	if (ret)
+		return ret;
 
-	lm3533_ctrlbank_disable(&led->cb);
-	led_classdev_unregister(&led->cdev);
+	return devm_led_classdev_register(dev, &led->cdev);
 }
 
 static void lm3533_led_shutdown(struct platform_device *pdev)
@@ -747,7 +727,6 @@ static struct platform_driver lm3533_led_driver = {
 		.of_match_table = lm3533_led_match_table,
 	},
 	.probe		= lm3533_led_probe,
-	.remove		= lm3533_led_remove,
 	.shutdown	= lm3533_led_shutdown,
 };
 module_platform_driver(lm3533_led_driver);
-- 
2.53.0

