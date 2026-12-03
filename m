Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319220;
	b=2D1lEzE6aqRH4d8Mjo6Ouu+c9S+naDmBM9tAwUZ9BmZyVuo1emp1/cWtGP9HyqApen52
	 sBxduNGG+R77+6/OCmo9I9COjcpg13EYAEETIFepOFKXDj2gdl9dZ/iNF7ME+veByjfJI
	 wSnhKN2GCgrVYje5THEDz4kWUuJ3Pt772y4Qcpzd6bUOjvZyoMDUVgKgZl5OcoXSG3E3W
	 1Fmfm9kl6WAAonITW1vW+B1co+VzKDFy6SWz2Up/DqLMTkDdqunyuFQpFMg4uY4gwqM5U
	 tqImjtxlsFRkX7BiLdOttu3JiqGLsxx5lld9SSUd3FDMrPvxVj+lmU41vf6yB5O0d/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=iu8XMUPNqiSfje3PNtu41S7LelUuj7ndSbDM3jrt8To=;
	b=AL+abvrftA8BUSMvu/Ob5tDFOdKEgASL2MUvyGVf/DUOR5SCUCoCY/GlX9/ZTicC4BYD
	 8Uzk9FkNoAEHkKIH8T4Tffv3okppBL8AFPf1flQDOSYPSv7ZnoqJAVzy2FR+/5NY2qKHk
	 sDYP4NaFMip1qyH8ow/3wn11YbWIQosdcytbn4urims8cwfQkfO2eEXeAzwDJ60LPXHqA
	 YOjMdoC8W1/o9ScO1xumW2X4ClC1aFjFDufXmZV3JE9HvRcM9w9RPldl9KmEPJrKDZeGj
	 fxzPJOq4vfn/TnyZn6xMUFlQLIq3/IFpCSFL0L2F9x8G8OVVr4JjCzfV46opqBDxM1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKsha3eZ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F77606A6A5
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9F77606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKsha3eZ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so263695e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319218; x=1796924018; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iu8XMUPNqiSfje3PNtu41S7LelUuj7ndSbDM3jrt8To=;
        b=PKsha3eZjaN8nYmDNf4WtPgfANmJMf4QyEyF/hforP/bW3YzJrg6Ft5aTaBUKxtJQl
         MIeq5uuHNfws+nU+U74E/OOoUiGYaBTA4ugCOBxP+nxNevuXSjZApCfnXyJuW5mxJZM5
         MZY+SYe1CUcbJwl7uZKfFsh34G8IjdXoDIU/ctJ9tu4pg85yqjVamCO43o3sHojRZCjH
         D2TkDMJAfxw+ReeXG8E9CFn5Gb/nykdCzD8OQkhZ8WXulqZh5lNTw3GepYx8g5jc6F8h
         JwoV7AWaAL9NPt8KkbgZC7QbSZPO5pZsWf7QbctUs5i7aUZGZ0xLM3kCKASC5xqCb4Wc
         QMDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319218; x=1796924018;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iu8XMUPNqiSfje3PNtu41S7LelUuj7ndSbDM3jrt8To=;
        b=e+usFTI902PINWM/RJBgmW3OiYSFvYLenzeleJAe0ve099xdtLk2IzC87Q3cUfD57z
         8PJvRLQyUi8drzFdS5CDq++2pt0m8Q/KDsdb9iBc/mJPk10Vw44HtuNFpJ/rPdRNPyPC
         m7+t6sox2nKDWHvAANUbwmqRlKgHF3muKgoNQy2EFY62Lp1nLgRbJkLr4jDR85XX7fgX
         fvvVQopRw0ufNbUPfDnE5v/7HsY5u/FhEoagBcGhvwVoxGPbya3tIA3xoK/ZOJs901Kc
         pwsKsZ/dJj9TZXvF/85j+uXVVobEioCYND1P90ceQ2ltnIOExzXVqwTqbXn9Qq9GjCCc
         5GoA==
X-Forwarded-Encrypted: i=1; AL+hErGI5HueROlV5Z3QyINEIy4rzfEMB9hI2t29tdtFst1vw/FEBnBs2PUOULugkdClR/23yqTtXhcyEaCkKDw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WA+XtJHZIqRUVrkA1MJbiit2zSW/oT6L2e1bVjHOYd/f3NOp6
	rZ2ttUE4jkt4KPfKsonNmcl3mNZv8xMG/J/OEBEZxa8gU2U82apWbj98
X-Gm-Gg: AZFdTZfRK2/XJqduIoAyptcKrbGGYS2F5DCuzIfgPP+Z9+rWVBmpNU+gBdgJUOiVM8T
	YWAVWU7dBe6AV2/f9oAOHU7hQlnAs0kR7cd5NZZrhJAYX+43sWV7ZmfAc8gY55Kz8Qt8Fp+xubl
	isO1uwfx9expwh21hbeofGNTe8oQXRXfBQWr7tMjdfSsbOMKWERb1bX+Q8ixae2VtHBS4S0xh3p
	E/Apbei0oiGI19iMoIieWx3ii7v3FDO7h2wGLjltxvvAdVN4zbmdKxuGIy+uAZ6Rfgi5MOpteZr
	6cBx/4imC88/VNkJ2kg/O30sB7okKk3Yj89fAGNsrKFFvzSsWRDtjFhSzEgUl4iATMEYnlsjXw+
	eBraoF0CSrqIQN5lRdwFur3FBxMkbBIlROkYi8WECzrXx8mbs6rB+/N7mLqzx1gbaYHO/L4hX72
	gOXyVpRrum8EluiB5/Khc7cjgU8L+6Fg9nWzxGlbkQrwCYPvtsDErVjzsVmGARtII9KWRh9t6sB
	UuwA73XhyVUQNGoG8F3fi4p7ZpUIXOskCwz2BTWZROGBL2OEwwHD3p2t53d742TknOZmwifKGQs
	8RuCu1dY7U+xvIdb79cA1uVTwjWIvSVs1L0DPgbn3utbhzWKUAbI
X-Received: by 2002:a05:600c:c092:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bba5e187bamr483763835e9.15.1796319218134;
        Thu, 03 Dec 2026 09:33:38 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:37 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:09 +0200
Subject: [PATCH v6 5/8] iio: adc: at91_adc: use local struct device pointer
 in probe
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
Message-Id: <20261203-at91-adc-v6-v6-5-bfa754299f54@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=4812;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=rYD3qIrBz2/dEsdAm3Yp8CUAxmwrNxiXAyZgSP3llco=;
 b=pjP+CXpVTLHN/iyFf/gQiVU/0K/T6teZXgH/8UkUA0jTdBc6EMMbdRaJvuuVEces2huUt4HaX
 yUnnx5EJ8uSCwtfMSzp/CnwmQSCeSW7rRSjsOC0DvuDaobSHlLsKZYY
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Convert the remaining &pdev->dev and &idev->dev uses in at91_adc_probe()
to the local dev pointer, and pass sizeof(*st) to
devm_iio_device_alloc().

Diagnostics that previously used &idev->dev now use the platform device.

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index cbaad9473239..2d49fb98fa47 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -1010,13 +1010,13 @@ static int at91_adc_probe(struct platform_device *pdev)
 	struct at91_adc_state *st;
 	u32 reg, prop;
 
-	idev = devm_iio_device_alloc(&pdev->dev, sizeof(struct at91_adc_state));
+	idev = devm_iio_device_alloc(dev, sizeof(*st));
 	if (!idev)
 		return -ENOMEM;
 
 	st = iio_priv(idev);
 
-	st->caps = device_get_match_data(&pdev->dev);
+	st->caps = device_get_match_data(dev);
 	if (!st->caps)
 		return -ENODATA;
 
@@ -1054,7 +1054,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 	    device_property_match_string(dev, "atmel,adc-use-res", "lowres") >= 0)
 		st->res = st->caps->low_res_bits;
 
-	dev_info(&idev->dev, "Resolution used: %u bits\n", st->res);
+	dev_info(dev, "Resolution used: %u bits\n", st->res);
 
 	st->registers = &st->caps->registers;
 	st->num_channels = st->caps->num_channels;
@@ -1068,7 +1068,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, idev);
 
-	idev->name = dev_name(&pdev->dev);
+	idev->name = dev_name(dev);
 	idev->modes = INDIO_DIRECT_MODE;
 	idev->info = &at91_adc_info;
 
@@ -1087,24 +1087,24 @@ static int at91_adc_probe(struct platform_device *pdev)
 	at91_adc_writel(st, AT91_ADC_IDR, 0xFFFFFFFF);
 
 	if (st->caps->has_tsmr)
-		ret = devm_request_irq(&pdev->dev, st->irq,
+		ret = devm_request_irq(dev, st->irq,
 				       at91_adc_9x5_interrupt, 0,
-				       pdev->dev.driver->name, idev);
+				       dev->driver->name, idev);
 	else
-		ret = devm_request_irq(&pdev->dev, st->irq,
+		ret = devm_request_irq(dev, st->irq,
 				       at91_adc_rl_interrupt, 0,
-				       pdev->dev.driver->name, idev);
+				       dev->driver->name, idev);
 	if (ret)
 		return ret;
 
-	st->clk = devm_clk_get_enabled(&pdev->dev, "adc_clk");
+	st->clk = devm_clk_get_enabled(dev, "adc_clk");
 	if (IS_ERR(st->clk))
-		return dev_err_probe(&pdev->dev, PTR_ERR(st->clk),
+		return dev_err_probe(dev, PTR_ERR(st->clk),
 				     "Could not prepare or enable the clock.\n");
 
-	st->adc_clk = devm_clk_get_enabled(&pdev->dev, "adc_op_clk");
+	st->adc_clk = devm_clk_get_enabled(dev, "adc_op_clk");
 	if (IS_ERR(st->adc_clk))
-		return dev_err_probe(&pdev->dev, PTR_ERR(st->adc_clk),
+		return dev_err_probe(dev, PTR_ERR(st->adc_clk),
 				     "Could not prepare or enable the ADC clock.\n");
 
 	/*
@@ -1116,13 +1116,13 @@ static int at91_adc_probe(struct platform_device *pdev)
 	adc_clk = clk_get_rate(st->adc_clk);
 	adc_clk_khz = adc_clk / 1000;
 
-	dev_dbg(&pdev->dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
+	dev_dbg(dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
 		mstrclk, adc_clk);
 
 	prsc = (mstrclk / (2 * adc_clk)) - 1;
 
 	if (!st->startup_time)
-		return dev_err_probe(&pdev->dev, -EINVAL,
+		return dev_err_probe(dev, -EINVAL,
 				     "No startup time available.\n");
 	ticks = (*st->caps->calc_startup_ticks)(st->startup_time, adc_clk_khz);
 
@@ -1149,7 +1149,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 	/* Setup the ADC channels available on the board */
 	ret = at91_adc_channel_init(idev);
 	if (ret < 0)
-		return dev_err_probe(&pdev->dev, ret,
+		return dev_err_probe(dev, ret,
 				     "Couldn't initialize the channels.\n");
 
 	init_waitqueue_head(&st->wq_data_avail);
@@ -1163,12 +1163,12 @@ static int at91_adc_probe(struct platform_device *pdev)
 	if (!st->touchscreen_type) {
 		ret = at91_adc_buffer_init(idev);
 		if (ret < 0)
-			return dev_err_probe(&pdev->dev, ret,
+			return dev_err_probe(dev, ret,
 					     "Couldn't initialize the buffer.\n");
 
 		ret = at91_adc_trigger_init(idev);
 		if (ret < 0) {
-			dev_err(&pdev->dev, "Couldn't setup the triggers.\n");
+			dev_err(dev, "Couldn't setup the triggers.\n");
 			at91_adc_buffer_remove(idev);
 			return ret;
 		}
@@ -1182,7 +1182,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	ret = iio_device_register(idev);
 	if (ret < 0) {
-		dev_err(&pdev->dev, "Couldn't register the device.\n");
+		dev_err(dev, "Couldn't register the device.\n");
 		goto error_iio_device_register;
 	}
 

-- 
2.56.0

