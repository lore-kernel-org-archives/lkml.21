Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952095;
	b=ES8scuD3czPF0hQ/L365j9Nan86Hhnshyh1RqmAS/yhup4Gyc6JeHKbIu9XANlpUOyNI
	 6Kzis+O4qI+soePxKnZM2rjtQazVmBGiVipAzV/TihuTnffUYDu+MMJgril7sLoHa1JwX
	 1lvHVKygu+U29mupFoWUIoZN4TnYTwv5wj0z3zTwKrZVXWMiaLdOPzR4Qlt/JOXh5W27G
	 RKJZ/xd1IivrnyLhdRwRZWxsb6QpYpaHtq88X2bFbRi5VhzOaPdwMEPS4OaQNx0VcNoXS
	 rN2zBHCU0nd0mrEtqHSK9V0XVStW5rRrtwnDmjf5T9K8df7fRAsehWNjlUG0ra+EvLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XyMflN/M3hML/v1bt2MRlK3wRy9R4610oyW/VOB4PQI=;
	b=hgrudZjtPPCVH2370aaD+soXu+aWMzeXP5GaB+hj/evLaM6Ad63PNUQWDre1AVvWBIHM
	 P/k/6ueMgFYs2xlrOSAixBGEjKsdJQiIyu//KXfjlTzMfi6TY8o/W69VfHDeGpTuhlQXE
	 jhAsGyj1QTgjvovy8xzbEI/0xq5moKVZm4NHcbm7msMMFxLPfiR0P2pzyioYNLYhhzZXA
	 JL0KKBy4dxzIhDA6NRpAiv3vY5AUHivhHtDhZypCBTv8T0zvcjzZtbL+mYVUoET2bFgWh
	 aggRo8oUPUb87MS2SqgQnBRfa6ds0S36cdxWqXDsmUJiDWQGE+uRCkJAe8OduyLZ0Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YESR181M;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E69606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E69606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YESR181M
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so121009505e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795952093; x=1796556893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XyMflN/M3hML/v1bt2MRlK3wRy9R4610oyW/VOB4PQI=;
        b=YESR181MDEWr9jEnDVX62JJpQTR1x1PqNSAR6RKLAVjY7Xkcqud/BHlekgsNVbx72o
         K0qqFX0v55HN3ks5ytDZlL+60mHcdK8zXCwp3eBYeomJU8AxVk+28lOC5Y6n4OSAj6xP
         5asRXpveJcqdLQohO1aagMIjupsj3soxcv8PdDmtY8WP7o6EEXvD6HABtLMH9f/XnNke
         KIEQtiopTHpeyZLP9P5gk6f2D21kKQYfeW1yFlLBnuAhRQofLR6tuaMjoxpNnBpqobhM
         o5xyJ00kyQS7cnmQ0WXAkYfssEn8ONeUZUwAmPiiSSqc87U74LNvuvduJyug08uippf/
         66SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952093; x=1796556893;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XyMflN/M3hML/v1bt2MRlK3wRy9R4610oyW/VOB4PQI=;
        b=hPEDlW8GPdb/GxiJaHkwYdNhRrY523Hn+rr5CobeAoidiG/nFm9R3o4mmwCOLdhMEY
         hQErnBZUee4+alQD0YEGUdIIvsTQKFUx7gOqGXSrQM5ptYzOnH5f3l4bTlwB/34RR+Mg
         F9QzntU8jLGiUTqm4h1T8AzKVBxb6S+7UMndoqO4M0fmVgfpwhM5RTjoIyCumiS4DYLZ
         Q+MP5KaL8ctaK4Wj/LL6u/F4hLMMOEcJnATEmh4wPinSiD1YxmTa0oF9vubiU6SC+cpx
         z/kl8wIUyGp6uVtITqunlHaWZihhUdsDAivJCrq2ucxyUDp0tfNfjzLGZqeUIIdF/dM+
         6byg==
X-Forwarded-Encrypted: i=1; AL+hErHKPgp5CeT38t5B4Qgb+xR0pRrsDYtPv2Zz8QOZ5LVLEdRujf3WK77F9mkvVglGMRidoOU/B7xqTP1Zlkw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+icz61s47pu1Z7O/0uR8vH9RweuVt1bcxqdR46AUbJ0K9cavPp
	QYf+pRRLNBGJs6Xs5az23/474sLYNhQZWxx6bXYMkD75GbGoRCWk854mmkQtKaDitbc=
X-Gm-Gg: AZFdTZcn1xeSNgDJRQm1bl9Sy+AK1+x28TTcyMhtE2CMvVKuqP10NM1kcVbmqkPZ/t+
	g56UMeX2jdZp6uyPHYTJEwb+fXNB/2rlCipjJzUHJx/QdZUMptXEESqlfT5jOFh4x6YFwfdLuUu
	o9yBlUZpQQWpjPZoliqsaNPNeFEs8M2aFOYb4DNor+p1XjkIW2PFByyUmKvJr8gXZyYvFDShpON
	dTN+Z5GWGBXQwMlio7ctBm3jV4CgH6t3V2QH2Pj1z0GJjcxqUlx+UQw1xphSaOMYOlQ1ysLewka
	8nZb5E5blvCAi8a7IjAlZ9/mJv22U6ZAyy/2H56tjFDiP6Q0foLxTwdOBxxOaD/nKxmdc2uer5C
	6o0c17Ni5JF2CKVi+S1ZJLFSrDLDZQ80vEYgeAOxqpWz5FQJ/bHA+l6buftmqz7rz6L6Fy3Ucnw
	eiFpipfNb3pqeYoOb9Eo2i9D/GRKSTAdqxQbLeFhcU1TULXz3Jq+/Bgd0STV7WKB5/2Fytpv380
	5VhxIZOm1mTEwueOVZwCvqg24iFax/gJkY4RWwqAPjHjCj72iL9xJFtxEgZtSgBext/a+SjQ2a+
	UvAmJUAvqWIwYxHsdbKBvYnRH8GG7Pu9Aa/pGpY=
X-Received: by 2002:a05:600c:154c:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bb887c3428mr602303165e9.1.1795952093302;
        Sun, 29 Nov 2026 03:34:53 -0800 (PST)
Received: from mint ([46.232.156.224])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm529858705e9.2.2026.11.29.03.34.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:34:52 -0800 (PST)
From: Ivaylo Ilchev <iltchevi@gmail.com>
To: linux-media@vger.kernel.org,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>,
	linux-kernel@vger.kernel.org,
	Ivaylo Ilchev <ivaylo@iltchev.com>
Subject: [PATCH] media: hi556: Add support for powerdown GPIO
Date: Sun, 29 Nov 2026 11:34:33 +0000
Message-ID: <20261129113433.15279-1-iltchevi@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Ivaylo Ilchev <ivaylo@iltchev.com>

On the Lenovo IdeaPad Duet 3 11IAN8 the INT3472 discrete power
controller for the Hi-556 sensor describes a powerdown GPIO (type 0x01)
in addition to the reset GPIO. The int3472 driver maps it to the
"powerdown" con_id, but the hi556 driver never requests it, so the line
stays asserted. The sensor then does not respond on I2C and probe fails:

  hi556 i2c-INT3537:00: failed to find sensor: -5

Request the optional powerdown GPIO, deassert it on power-up before
releasing reset and assert it again on power-down.

Tested on a Lenovo IdeaPad Duet 3 11IAN8 (82XK): with this change the
sensor is detected (chip ID 0x0556) and streams through libcamera.

Signed-off-by: Ivaylo Ilchev <ivaylo@iltchev.com>
---
 drivers/media/i2c/hi556.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/media/i2c/hi556.c b/drivers/media/i2c/hi556.c
index 8750786..e4353ab 100644
--- a/drivers/media/i2c/hi556.c
+++ b/drivers/media/i2c/hi556.c
@@ -647,6 +647,7 @@ struct hi556 {
 
 	/* GPIOs, clocks, etc. */
 	struct gpio_desc *reset_gpio;
+	struct gpio_desc *powerdown_gpio;
 	struct clk *clk;
 	struct regulator_bulk_data supplies[ARRAY_SIZE(hi556_supply_names)];
 
@@ -1284,6 +1285,7 @@ static int hi556_suspend(struct device *dev)
 	struct hi556 *hi556 = to_hi556(sd);
 
 	gpiod_set_value_cansleep(hi556->reset_gpio, 1);
+	gpiod_set_value_cansleep(hi556->powerdown_gpio, 1);
 	regulator_bulk_disable(ARRAY_SIZE(hi556_supply_names),
 			       hi556->supplies);
 	clk_disable_unprepare(hi556->clk);
@@ -1308,6 +1310,11 @@ static int hi556_resume(struct device *dev)
 		return ret;
 	}
 
+	if (hi556->powerdown_gpio) {
+		gpiod_set_value_cansleep(hi556->powerdown_gpio, 0);
+		usleep_range(2000, 2200);
+	}
+
 	if (hi556->reset_gpio) {
 		/* Assert reset for at least 2ms on back to back off-on */
 		usleep_range(2000, 2200);
@@ -1343,6 +1350,12 @@ static int hi556_probe(struct i2c_client *client)
 		return dev_err_probe(hi556->dev, PTR_ERR(hi556->reset_gpio),
 				     "failed to get reset GPIO\n");
 
+	hi556->powerdown_gpio = devm_gpiod_get_optional(hi556->dev, "powerdown",
+							GPIOD_OUT_HIGH);
+	if (IS_ERR(hi556->powerdown_gpio))
+		return dev_err_probe(hi556->dev, PTR_ERR(hi556->powerdown_gpio),
+				     "failed to get powerdown GPIO\n");
+
 	hi556->clk = devm_v4l2_sensor_clk_get(hi556->dev, "clk");
 	if (IS_ERR(hi556->clk))
 		return dev_err_probe(hi556->dev, PTR_ERR(hi556->clk),
-- 
2.53.0

