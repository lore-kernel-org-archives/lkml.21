Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319222;
	b=xnqiuPmJi1DHfj1yTeatQWbHTkGbdCSNTyY6Hl9Ma+5xagBfr+n8akaDBzrn05O4lfUh
	 MP4VxGANXozixN3fI9Mvzs2h19rANZK4q08kw26xIvXjFdlRnP4fBvzxL0dfGgscfYwVX
	 SbkvHHCfnd+fI0ql4ZEHS3FrXcTz6hOkpKlCtkYTwln8+gyvVBqmmENBzGgOcUVHSmQBd
	 0eZvp4Sg5biIsVLL4+TRC1Rh7Os0iXgpXEZy793Y6pmr2VpjLN1mkjjvPehrA0ChqUjpy
	 DR54pW3dgmsMWuhhPJgwAys5mbENPNwOGtRJpRQx9kFaapi8ffXap14AVB3qzrPKTeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=08InOcawRpsxYVM7zwSVXqbcMBbtWy9CufmG4rD1WbE=;
	b=CG2D1lCpd+xCwdcj8LYStIYTzYZ1YRyYGpLueyKuo0xofTo5+GvY5RnKGbKivdOMUpjP
	 d44+tuL2UkhdYB8zJCsoQOh47b4fRDSlcu+HL9SU8w33d/GGHOqhQy+Ln73ZrhTOEeJr4
	 URYrXTzuNTaDICZakE4k6KpbFReQ4GQRiAykg2CXp/3bNx50hcZk9iKH7senn2liSDqX6
	 QZK5ZZNyg8xrszETPdEnnKeeVK+PwA+lGg11PYxS89n7z5pn9pIDjJe2TXhvO8zIajLId
	 sjDcTRpTTG0jF9uLb61ZJ4rSW1jh1CQNS4EAJNlLvq9GuHP+dQIH3ZqUJpK4bUUpDTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHy45mQL;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 200A4606A6AC
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 200A4606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHy45mQL
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so38555e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319221; x=1796924021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=08InOcawRpsxYVM7zwSVXqbcMBbtWy9CufmG4rD1WbE=;
        b=tHy45mQLRt+lJVjxOJMvVT2vQB06O3SAknHD+iDpBZMhQDhHAf9vmbjq9oWFbjalua
         Th87goBDet149C5L+0G4wsONQzAqdy3ZzG6GQliv0Nc0iU4fGSUkwdcOvvRzUI/SOJof
         bHxYS9x32aDkvqluMmI6YHWVnwQsqeJ9VEvw8NBLTKSYY4/oQ7ud580zkm26KbHn9GHN
         VwzIrjiagMJ6QRes9f6n/wOO2/lgx05KoO7Gu3jW/IjKu4HSNP7QENkGdz22immKt+LW
         QHl9cn2nd/vYAcu+AYO8/4djI9b1Al7+BpzfjDkEfy5YOwWgxy35lEkwOUacO4N80L3D
         dJIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319221; x=1796924021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=08InOcawRpsxYVM7zwSVXqbcMBbtWy9CufmG4rD1WbE=;
        b=DrnGqH1ZQNmsCYO/UWq+m5E46yZE9m8c/qyxXRqOQNQFMSFcbXiz9bmRZE+ITabTE+
         SdB3KCvdKjwnJbtIjLE6TVq3sOol/7GRdFdsQPbq6FbqBCn8XQ6ZV1i6gT08DZCZGxbe
         J++/DtAB8d8zJnMc07byMA2uuM6PX5AitCVCtCL3huQr7m6MTtJ8yDAdS3zvOzowkBYI
         a+zgAORjsjCC/AYS1k8OiScuTwwCYdtOmCfP/pEJ0xqVAx32fmJD7ssxNNy9Q89zO2PI
         hq2HVf+R2c7V931QtnDC8giemF6ZSMuzNoWP/F2SlGFVGReqnMXN8kqaROO4WD+ePzmP
         Pb2A==
X-Forwarded-Encrypted: i=1; AL+hErE5Bo0Mxd25Z2AhbAR7bWQ4iL2x1HUdR4NZQCL9Gtg5rdnSja2CAO3rhp/MMYnLVMdWk2flo8NZwJ1d0yE=@vger.kernel.org
X-Gm-Message-State: APuU4Z89dru4Vhz/kfoTI7YMUWkrQ86cOb+539YsN+7W03lGF/K8KDfn
	qiedxIbcw0rk4FhfxRMIkEbxGlZBxp267WGpDW5IRif9VmIZDyQRjyH7c9DiGu8v
X-Gm-Gg: AZFdTZcXSvs06PbjXZC4XFJGT+PLWMAjL4XbwNtJ2cy5z+mb7JqD/HxKjMoMKou31Wy
	7Rab6nRe8L+Bvu8GHAMtes0uyfgLV9b/og5HRUH/PtBabnOWNZJxo4L0cDnUyb9btZkyuChGPQq
	v53CPD7OM7thF37PHnZN+nIn+pRIAC0t9+oPYC8BfQkC17q2ZGzgRHZRwfD1hpnVnsJ6i3wRe6u
	6c5+IHdqufNiLT1o1qim0yc90sDqTm793BvbKmQ4coVn/++bCc/SHlGPWhuHUtnqUzkIlIy1cJr
	ABWr27Id6LRRdVU9gaDP3C1vFsADuRnHxpFHaSn8jD69jNSJrgPl3cKpXqKbiEJiNwfLLTcnapR
	Um/tFlV34icVg1eL5irxTKcnOydi1z/lN806FHyycNRbtakO/jZxz9CR/OlYWMq3p5GDAAxkwBj
	/FDCH4ALKvYalBIyvJ105qULB1TETZv3OTcr/Z8H2wM9pgufX7CucApsCc7HCDLuSoGsGBtPScZ
	20H1I2z91Ok2fSoXKFwLlR9x/6KoD/Rhk1UavISfJr/H9Ea4DZ8dzZJaFmrirZQQGNzSldjRxrc
	+ne1SLrsO4rrOJJf2CJ+clrr9SUUg0d7GwrBJZq8OYVv4bgWW034Wt6qGz217fP015gXhW+nOw=
	=
X-Received: by 2002:a05:600c:848d:b0:4a5:1cf1:b7bd with SMTP id 5b1f17b1804b1-4bb88810b2dmr847256445e9.16.1796319220603;
        Thu, 03 Dec 2026 09:33:40 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:40 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:10 +0200
Subject: [PATCH v6 6/8] iio: adc: at91_adc: pass struct device to
 at91_ts_register()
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
Message-Id: <20261203-at91-adc-v6-v6-6-bfa754299f54@gmail.com>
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
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=1803;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=yZQairxRAnrh74wF69BT1z8ce95dC1Ta/QZFoaIeEAQ=;
 b=c1fsf8Mkq/UsApOvD5RBFF38SHfB5Swq33u2dN5Rnbc5xWoOtl7CsrxvnyjK1390H30scF33J
 m16SPXsAb9nBNFC9Uv6QiMGYGaUkd+yUxv8uGsys3I9wqivj+ZYz+c2
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

at91_ts_register() only needs the parent struct device.  Pass it
directly from at91_adc_probe() and drop the platform_device round-trip.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 2d49fb98fa47..ca998dc91af4 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -939,8 +939,7 @@ static int at91_ts_hw_init(struct iio_dev *idev, u32 adc_clk_khz)
 	return 0;
 }
 
-static int at91_ts_register(struct iio_dev *idev,
-		struct platform_device *pdev)
+static int at91_ts_register(struct iio_dev *idev, struct device *dev)
 {
 	struct at91_adc_state *st = iio_priv(idev);
 	struct input_dev *input;
@@ -954,7 +953,7 @@ static int at91_ts_register(struct iio_dev *idev,
 
 	input->name = DRIVER_NAME;
 	input->id.bustype = BUS_HOST;
-	input->dev.parent = &pdev->dev;
+	input->dev.parent = dev;
 	input->open = atmel_ts_open;
 	input->close = atmel_ts_close;
 
@@ -969,7 +968,7 @@ static int at91_ts_register(struct iio_dev *idev,
 		input_set_abs_params(input, ABS_PRESSURE, 0, 0xffffff, 0, 0);
 	} else {
 		if (st->touchscreen_type != ATMEL_ADC_TOUCHSCREEN_4WIRE) {
-			dev_err(&pdev->dev,
+			dev_err(dev,
 				"This touchscreen controller only support 4 wires\n");
 			ret = -EINVAL;
 			goto err;
@@ -1173,7 +1172,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 			return ret;
 		}
 	} else {
-		ret = at91_ts_register(idev, pdev);
+		ret = at91_ts_register(idev, dev);
 		if (ret)
 			return ret;
 

-- 
2.56.0

