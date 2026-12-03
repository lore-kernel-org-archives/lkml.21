Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319227;
	b=dUcQosy/8v5gXbXalIPvtQsBNHLv15ZiLszRYK9PaTU6vLZMexlmCRqWfqPq8Rfmf9B9
	 4kyz1ATR0enk1iblcFYfjOyYhC5gKE5lJAGHPfu02Pz8+R4L/ZNEyqv+ABCKmoLRx4t7H
	 nUY349JoqJUJYXo5wX/n5BUfWG/skNN+SYYtgwx7BTDAzF4q8i5OaxKPhKDKO+QKiy3LA
	 l9G4Idtm+Rrl5scyVXO62rzjQwNC01+GkA80PJPjrTZtKreyrgoDL3io8JEMshDaIZrw2
	 aYONeSVn5HSmW1emAw1601xMoyqsjuWdA+WAvtfOP1IRAkNtKKOQSDirtoAor126SJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=iUMyOfFJv8vskpAdzhWUbUIJQQQwiGuO6BIWdPZ743k=;
	b=ptvzxGZSCfMRw/K188OvsdN/8U4WMz31t17tGQjKIALjQpVQAWPprDiAGBPxZBqd3HtQ
	 4zbLlf1EIeIL+DCqTZtvyePZ5l21RiAe9msXz/yLe45nHVIb4mi6Jd16q3RY5uJI/tfVI
	 DVQdonPwI0plNGmFTtUqOzxPBHkDm402ZQqlpP5VFr0bOFNN/MruoRouhBURuahrcdu0p
	 lou/r8ixSWhfK+HxvmSAhAb+TMtrtft6tOhS4Z8fLntcWQSKSflrIQ2PoLS1NKzTKksVX
	 7DidQTZ6w7BiJLwjoeCrPXA9NowCWjqjvYqPCcuKIbbXviiAJol6L7BYJceBcP8gpMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePPxLYpm;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB2060A2610
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB2060A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePPxLYpm
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso290725e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319226; x=1796924026; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iUMyOfFJv8vskpAdzhWUbUIJQQQwiGuO6BIWdPZ743k=;
        b=ePPxLYpmLbaA1hItotiZwJXuWUFZSRLw+laMOpRSXvvh8WkbeCQ6Hw8wM+dBCOONAR
         FyzMOVsGYDSdASlfYaPj/eKGZoqRovfgO32MLTRDX5R8+4ek1Awb8Dpb5Q8SJdlHUD6U
         wgAGfGsj3UjdYLg/XjhebTRD9R5i/DMfej/0esJA5m0F7IvAWRwpR8uIZmwhPyyLVPjj
         lLSF7+IYE60tnr07TKWlwZdogNY9SHOPjQ122nrsiwG95u92cAa7TNCRhUDLayf5wCIN
         4amp9Ex0C0fxtvUN1jNOkFUbP7xhJgUXEJFW1yFw0SDphO634WSQHh5UT7Ob28Lgdui1
         JrmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319226; x=1796924026;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iUMyOfFJv8vskpAdzhWUbUIJQQQwiGuO6BIWdPZ743k=;
        b=A698+Bj5wyCKJ399LFw66ytjPBCl1DviWR0zLWNFs1Iz377L+QP2TWipDm3l7MoiGT
         9iLcppe4nP5P7hVamAU5ECFkrfYt7gAY6gzoioOG5Bqub4+paJa6WmQkZSGzsG5JZS/X
         prZkvoPDurEnFm7bbMfUu4uBAA10yqUiDEtceTHPt8ZBEe/sSUNqIGAzekY7YTbZqPbM
         A2h7nUmkHVH82EwXCUao66etdK0R0V87eXFz01v7q7dIB1Lh7pcPZNUhN4X0G7bkwYKD
         wTgM/1o1xb5Rw4oHhPgOxpmE18HePY0LClscj2YcspxkPCJFMkKxJbv2FbXbSHAOtllm
         qu7Q==
X-Forwarded-Encrypted: i=1; AL+hErFMjtN29l/hKlRFuMzgoazj7EMFDOBu0baFRUXSFIDif0jNG4Lu9ZFktF6d2S2cYTWGF84axVdZi725oa8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XaQC5SzM7Z584qKTLSZqe75BQ0hhkjm8tWzQyZQgP5k+rZM0n
	eAKQTW/+VuXlTWTdAYSrTPowaVMeG+tRQfEME4YBVUITaUqe/w7QNgLj
X-Gm-Gg: AZFdTZd4sQozm1xZG7Uy8zJADr2mO4vFRLfLzBJVQ/LhMG70KIhvW31iwWVFxSNUkPn
	1uOHeyy3hm6odP9hkF3rwUgiUMoXALub9gatw+TZV+iPy/cAOypM4Mi8sPZ+JU6TjFlBTbr9JP2
	OQnG6z6K4BpkwxXEyfPOdTTob1W7sLi2O4U2jd64wLEG9f+592HWPOLUhQ8FelZQsq2QfXGf4eY
	0xNR08FhhmISQs8NqPe/XFPzAsvoUMbtk+eSblc1Fg3i1MG5+BEqf5TzzJEBWj6fhHORLtZ8BiP
	CiYUmr6TuDXL1k/Smny87DcDoWNfpsbtOysigC8VwLOsIkZRK1HNEApgersHRnIvdYEY0NOZh6+
	xf1KElf4XTAH3j5KJJSrJ0vSLZZIBTNYFSiXrEAIe0MTg94JR8DVrGgO81PEDb1Iwjc5mBCIJen
	HpxK4Qg9kyaL8xBpMXTiGe7yro16bY2X14jhUOt0XPzdeU5/3IP+tzuu/hOlWCG57xwD96pgnzw
	7hqs2z4qsT0PWCV0BQveAE3ON47mNrLtcJx035KnN38XrLfmnLUonBH2HXwN//eX7OlxdGzF5JH
	fsyRZiO6jjKCD6KBmpFqftuN75Qxzo+5U9677JRckYS7LdBe5EGV
X-Received: by 2002:a05:600c:4f4a:b0:4bb:6752:8413 with SMTP id 5b1f17b1804b1-4bb8880015bmr1000040815e9.8.1796319225780;
        Thu, 03 Dec 2026 09:33:45 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:45 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:12 +0200
Subject: [PATCH v6 8/8] iio: adc: at91_adc: convert to device-managed
 resources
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
Message-Id: <20261203-at91-adc-v6-v6-8-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
In-Reply-To: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Maxime Ripard <mripard@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=7871;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=ZRxMbh1Ka+Du6V6V5H6Pdx2KeUAdlTcgxhHmYYuSBn4=;
 b=8YBDtqtxefaJmzJb4x1Q4b12fem0xszLMVJS7sZxHk7Mu75LDX2vGongE1kx2AeKiEoi76kEP
 fE/ZUkplVkJCSrPpIBw+WfZhiXc7iSynK2foOS7ZViYOsJkTOUvlmqn
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Convert the driver to device-managed APIs so that all resources are
freed automatically on probe failure or driver detach.

Includes dropping redundant error messages and helpers.
The triggers are now only directly referred to in probe() so drop the
pointers from struct at91_adc_state.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 195 ++++++++-------------------------------------
 1 file changed, 34 insertions(+), 161 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index ed3431b17ad8..6c1a09c4d9f2 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -229,7 +229,6 @@ struct at91_adc_state {
 	u32			startup_time;
 	u8			sample_hold_time;
 	bool			sleep_mode;
-	struct iio_trigger	**trig;
 	bool			use_external;
 	u32			vref_mv;
 	u32			res;		/* resolution used for conversions */
@@ -606,104 +605,6 @@ static const struct iio_trigger_ops at91_adc_trigger_ops = {
 	.set_trigger_state = &at91_adc_configure_trigger,
 };
 
-static struct iio_trigger *at91_adc_allocate_trigger(struct iio_dev *idev,
-						     const struct at91_adc_trigger *trigger)
-{
-	struct iio_trigger *trig;
-	int ret;
-
-	trig = iio_trigger_alloc(idev->dev.parent, "%s-dev%d-%s", idev->name,
-				 iio_device_id(idev), trigger->name);
-	if (trig == NULL)
-		return NULL;
-
-	iio_trigger_set_drvdata(trig, idev);
-	trig->ops = &at91_adc_trigger_ops;
-
-	ret = iio_trigger_register(trig);
-	if (ret) {
-		iio_trigger_free(trig);
-		return NULL;
-	}
-
-	return trig;
-}
-
-static int at91_adc_trigger_init(struct iio_dev *idev)
-{
-	struct at91_adc_state *st = iio_priv(idev);
-	int i, ret;
-
-	st->trig = devm_kcalloc(&idev->dev,
-				st->caps->trigger_number, sizeof(*st->trig),
-				GFP_KERNEL);
-
-	if (st->trig == NULL) {
-		ret = -ENOMEM;
-		goto error_ret;
-	}
-
-	for (i = 0; i < st->caps->trigger_number; i++) {
-		if (st->caps->triggers[i].is_external && !(st->use_external))
-			continue;
-
-		st->trig[i] = at91_adc_allocate_trigger(idev,
-							st->caps->triggers + i);
-		if (st->trig[i] == NULL) {
-			dev_err(&idev->dev,
-				"Could not allocate trigger %d\n", i);
-			ret = -ENOMEM;
-			goto error_trigger;
-		}
-	}
-
-	return 0;
-
-error_trigger:
-	for (i--; i >= 0; i--) {
-		/*
-		 * iio_trigger_unregister() is intentionally not NULL-aware so
-		 * unregistering an unallocated trigger fails loudly.
-		 */
-		if (!st->trig[i])
-			continue;
-
-		iio_trigger_unregister(st->trig[i]);
-		iio_trigger_free(st->trig[i]);
-	}
-error_ret:
-	return ret;
-}
-
-static void at91_adc_trigger_remove(struct iio_dev *idev)
-{
-	struct at91_adc_state *st = iio_priv(idev);
-	int i;
-
-	for (i = 0; i < st->caps->trigger_number; i++) {
-		/*
-		 * iio_trigger_unregister() is intentionally not NULL-aware so
-		 * unregistering an unallocated trigger fails loudly.
-		 */
-		if (!st->trig[i])
-			continue;
-
-		iio_trigger_unregister(st->trig[i]);
-		iio_trigger_free(st->trig[i]);
-	}
-}
-
-static int at91_adc_buffer_init(struct iio_dev *idev)
-{
-	return iio_triggered_buffer_setup(idev, &iio_pollfunc_store_time,
-		&at91_adc_trigger_handler, NULL);
-}
-
-static void at91_adc_buffer_remove(struct iio_dev *idev)
-{
-	iio_triggered_buffer_cleanup(idev);
-}
-
 static int at91_adc_read_raw(struct iio_dev *idev,
 			     struct iio_chan_spec const *chan,
 			     int *val, int *val2, long mask)
@@ -944,17 +845,13 @@ static int at91_ts_register(struct iio_dev *idev, struct device *dev)
 {
 	struct at91_adc_state *st = iio_priv(idev);
 	struct input_dev *input;
-	int ret;
 
-	input = input_allocate_device();
-	if (!input) {
-		dev_err(&idev->dev, "Failed to allocate TS device!\n");
+	input = devm_input_allocate_device(dev);
+	if (!input)
 		return -ENOMEM;
-	}
 
 	input->name = DRIVER_NAME;
 	input->id.bustype = BUS_HOST;
-	input->dev.parent = dev;
 	input->open = atmel_ts_open;
 	input->close = atmel_ts_close;
 
@@ -968,12 +865,9 @@ static int at91_ts_register(struct iio_dev *idev, struct device *dev)
 				     0, 0);
 		input_set_abs_params(input, ABS_PRESSURE, 0, 0xffffff, 0, 0);
 	} else {
-		if (st->touchscreen_type != ATMEL_ADC_TOUCHSCREEN_4WIRE) {
-			dev_err(dev,
-				"This touchscreen controller only support 4 wires\n");
-			ret = -EINVAL;
-			goto err;
-		}
+		if (st->touchscreen_type != ATMEL_ADC_TOUCHSCREEN_4WIRE)
+			return dev_err_probe(dev, -EINVAL,
+					     "This touchscreen controller only support 4 wires\n");
 
 		input_set_abs_params(input, ABS_X, 0, (1 << MAX_RLPOS_BITS) - 1,
 				     0, 0);
@@ -984,20 +878,7 @@ static int at91_ts_register(struct iio_dev *idev, struct device *dev)
 	st->ts_input = input;
 	input_set_drvdata(input, st);
 
-	ret = input_register_device(input);
-	if (ret)
-		goto err;
-
-	return ret;
-
-err:
-	input_free_device(input);
-	return ret;
-}
-
-static void at91_ts_unregister(struct at91_adc_state *st)
-{
-	input_unregister_device(st->ts_input);
+	return input_register_device(input);
 }
 
 static int at91_adc_probe(struct platform_device *pdev)
@@ -1161,16 +1042,34 @@ static int at91_adc_probe(struct platform_device *pdev)
 	 * trigger for classic adc.
 	 */
 	if (!st->touchscreen_type) {
-		ret = at91_adc_buffer_init(idev);
-		if (ret < 0)
+		ret = devm_iio_triggered_buffer_setup(dev, idev,
+						      &iio_pollfunc_store_time,
+						      &at91_adc_trigger_handler,
+						      NULL);
+		if (ret)
 			return dev_err_probe(dev, ret,
 					     "Couldn't initialize the buffer.\n");
 
-		ret = at91_adc_trigger_init(idev);
-		if (ret < 0) {
-			dev_err(dev, "Couldn't setup the triggers.\n");
-			at91_adc_buffer_remove(idev);
-			return ret;
+		for (unsigned int i = 0; i < st->caps->trigger_number; i++) {
+			struct iio_trigger *trig;
+
+			if (st->caps->triggers[i].is_external && !st->use_external)
+				continue;
+
+			trig = devm_iio_trigger_alloc(dev, "%s-dev%d-%s",
+						      idev->name,
+						      iio_device_id(idev),
+						      st->caps->triggers[i].name);
+			if (!trig)
+				return -ENOMEM;
+
+			iio_trigger_set_drvdata(trig, idev);
+			trig->ops = &at91_adc_trigger_ops;
+
+			ret = devm_iio_trigger_register(dev, trig);
+			if (ret)
+				return dev_err_probe(dev, ret,
+						     "Couldn't register trigger %u.\n", i);
 		}
 	} else {
 		ret = at91_ts_register(idev, dev);
@@ -1180,36 +1079,11 @@ static int at91_adc_probe(struct platform_device *pdev)
 		at91_ts_hw_init(idev, adc_clk_khz);
 	}
 
-	ret = iio_device_register(idev);
-	if (ret < 0) {
-		dev_err(dev, "Couldn't register the device.\n");
-		goto error_iio_device_register;
-	}
+	ret = devm_iio_device_register(dev, idev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Couldn't register the device.\n");
 
 	return 0;
-
-error_iio_device_register:
-	if (!st->touchscreen_type) {
-		at91_adc_trigger_remove(idev);
-		at91_adc_buffer_remove(idev);
-	} else {
-		at91_ts_unregister(st);
-	}
-	return ret;
-}
-
-static void at91_adc_remove(struct platform_device *pdev)
-{
-	struct iio_dev *idev = platform_get_drvdata(pdev);
-	struct at91_adc_state *st = iio_priv(idev);
-
-	iio_device_unregister(idev);
-	if (!st->touchscreen_type) {
-		at91_adc_trigger_remove(idev);
-		at91_adc_buffer_remove(idev);
-	} else {
-		at91_ts_unregister(st);
-	}
 }
 
 static int at91_adc_suspend(struct device *dev)
@@ -1359,7 +1233,6 @@ MODULE_DEVICE_TABLE(of, at91_adc_dt_ids);
 
 static struct platform_driver at91_adc_driver = {
 	.probe = at91_adc_probe,
-	.remove = at91_adc_remove,
 	.driver = {
 		   .name = DRIVER_NAME,
 		   .of_match_table = at91_adc_dt_ids,

-- 
2.56.0

