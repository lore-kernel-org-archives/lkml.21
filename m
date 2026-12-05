Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431897;
	b=RWZJmPTevc28dCSqxutNAImk52jSrjcFOf87e5+n7nUDg/FZHzQhDahoo6FN8EkpM20u
	 Zlx2iUrSkJuuZARBe5B4DE8rOST7C5CtWswPSu+wVI8Q2jlXD7yQOsURuSz2KUG9DI3ME
	 EWVAqfdvlQKAw2jztYRP6b8NhLqm1HRWuPk3J2g9a2uBaDX74/N7Ru2KGio/ywYMSmbue
	 hxRyoMk70PmF9auYaGCIqGMNh+40sFbsv8CF21wxg72KPhC+ET7JBGJjOMpp9oNsJAFW2
	 S+mrUihrYPxuZDp2yQtKShFyt5Ah9tgrUieftUVaaz5eJMGIBiR92jxw7o+9gGywajg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9NxOPNTQIxvE2eMRd+LDzm7B5Kw7jG3bmhQ0dLcXWV8=;
	b=fkvVC5mbNGkbBiqil8X71keH9/GMzX9W5svqf2baGQ8JERhQVELGzJaP8d6lTOjuAJLv
	 ppe16wzmCQeySDZ9g+jdKOu4tiqws6adNrn16yS9TAzvQQYxOWk9J+SIzkuGTRGEKTekY
	 RaiKXfCXTpzKwbPhjG0xqNFWPk0DfE60FLW8/xBjaj8nn74tNuDAiYQEzmqUgMLAQwseS
	 Tl7vC83/pi81N1AUssqtj5ugZa2WD0SpdbVSnICV+TPUnhKlGWgI0KFyOjMT9mxjUTgvm
	 1KKCX1/giNQJkai+MXCEx5X/FjoMrIrt0au7lFeAXYI+qNznpBOwTgPSFE/HlzJzc9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OCfU/EPd";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF70606A334
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CF70606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCfU/EPd
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so9184255e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 16:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431896; x=1797036696; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9NxOPNTQIxvE2eMRd+LDzm7B5Kw7jG3bmhQ0dLcXWV8=;
        b=OCfU/EPdxM2y6uxIApihO4dwIvWIkf14KciS+X3Dru57D385KLe3nxaj/zri+AxrgV
         TCfkpPhIt/iPqOpOO4UkCi54fEA0hXXz+xgoeK96+efXlmURXJysQ4OBObwfHZMcoMze
         WyHuF2OV52fiYhyclP/AwAwF9g+ihwkoP6OOhwOt84ed7duiOanIBl7mrz+ZnaT1kjw5
         ZBWl1ECKiuh8fOv9xeggiq6Sjn2FZtG5zVumPjWGQifBha+qKuXuUwCL7maIhM3JTiOn
         NFQ2qAiRy36t4sKRKxvyKWta1UnGhQQcko/a/w7IBCimy+tIiX92nitcUK8gPoUTd0na
         fxkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431896; x=1797036696;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9NxOPNTQIxvE2eMRd+LDzm7B5Kw7jG3bmhQ0dLcXWV8=;
        b=y6Fl/Lq/mwHQ5U63EDmqbH3JIRFrTEphUaPOCrzXr24AnaAMnb7rTP7bwduoQ45NZ4
         KYVHu44i62VygPi6uyx246O0eru8jyEmP1TyoVi6cCc2F42I8MPaUyroDAdHjpslQ+6F
         nMo4saYwT4kG7AqmgUFANxdddfevXhbiW1XU9HqXqB+SJx+GXGwicjzJnvVh2iqIHv5q
         l+Ph9OyVOc1mmEfQQ1Qmb5ioVFU/Iax3jJ9CZP8hRXEWqRID+OdHeF0gbZ1yht2qXm1y
         E9sjPEi/6ZBOPUaTobSp4BgaWznS2fJDmnBP+lWGQUflKDOxmF6bQkTTFJLys76d9mZj
         GdjA==
X-Forwarded-Encrypted: i=1; AL+hErESfywmSU0QaFs0AbM2Cx/Q/GODcS2cm5PiDiqFq+MKQ72AwpACwZ5JIdP2SU6HkEPVmrFFD7myNvhyiKw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tBI2rGoIAAfeq+0FmHhCOBB/AL+ze1ZrgQqRX2gIhskAWNeek
	EKy6/r9ZEuYYBAVGIzmFcWPyx2LolO+wTdYLHg4QKIqvIi9Lw3jFJUm3
X-Gm-Gg: AZFdTZcrNljGjEslLxhzlZp6It1AUDr/4ysPQgOYRQdwe48tHeloFQg5NjqDm2O+6Ew
	Q5r7VZnL9cmShq9ePyWI/ALH1wxtioa5UeMZs8AdGDAuf0GKK0wWMZkGtfN5V+CmTv74GXey2DW
	6yX8R3g6ycUEexygVTJnuU0MDcbNtpu5LoA/Ji51il2wR8ILLjBsH1bkN7Irdlx80Ff60TXK6Bj
	cAJdCajqAQp/6LDYG4stsdRUHfn2Xk08i1+6d5LexLCc5yS2APjC/YIN3mlTPAsYJ3FPnNuPA2/
	UhCbJufE6ABCu2EH815kaSgRnOwtc55VNWDZkAzkTUb8fcc6sKwjSd+kKl7Nzif+iqbr+or2vjW
	2T8EUqwo2sau9fIPGcCYbKnnZsEJKXRmEbW7zTyMP/0DiPOx2S4fHokCldT5SxFs6QXP+jOJDpd
	HrgFkZda6mtF1tTYfhSYlVcU2eoRGlTWsnp83dD6j9IbKNGJ+5VKt3qPRI55UhRPCGdnWOCKmkz
	rWW5tfEVXTTYLvSb+VqKKpG03DuMvXI9VkiPUaZ+q9oWZnKsdbEbRAhhoYkkdCaEx1Hm8kwznvO
	TfIAO1U2ulBkFsECiTr4aZ2wjLosQO/ZgkK2IxRcbT3+spKcPvmUVEFQsui9tKAzqojB4Ats9FI
	Ee89P1ahzvHx2jfEvhfs/K/urJtUvljvs05018TwuunBTSDaOaTyumCkUiv0Y0lPWxnWCBe/LZ5
	Lga4Q=
X-Received: by 2002:a05:600c:1da2:b0:4bb:8701:a2df with SMTP id 5b1f17b1804b1-4bbeb895a79mr69866565e9.17.1796431895485;
        Fri, 04 Dec 2026 16:51:35 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:34 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 3/6] backlight: aw99706: Enable the chip before reading its ID
Date: Sat,  5 Dec 2026 01:51:15 +0100
Message-ID: <20261205005118.884885-4-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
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

The chip ID is read before the HWEN GPIO is requested, so the check only
passes if the chip was already enabled, e.g. by the bootloader. Request
and assert HWEN first, and de-assert it again if probe fails afterwards
so the chip is not left powered.

Fixes: 147b38a5ad06 ("backlight: aw99706: Add support for Awinic AW99706 backlight")
Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 drivers/video/backlight/aw99706.c | 33 ++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/drivers/video/backlight/aw99706.c b/drivers/video/backlight/aw99706.c
index 43f82c83f91a..c6b0d0122ad6 100644
--- a/drivers/video/backlight/aw99706.c
+++ b/drivers/video/backlight/aw99706.c
@@ -389,11 +389,6 @@ static int aw99706_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(aw->regmap),
 				     "Failed to init regmap\n");
 
-	ret = aw99706_chip_id_read(aw);
-	if (ret != AW99706_ID)
-		return dev_err_probe(dev, -ENODEV,
-				     "Unknown chip id 0x%02x\n", ret);
-
 	aw99706_dt_parse(aw, &props);
 
 	aw->hwen_gpio = devm_gpiod_get(aw->dev, "enable", GPIOD_OUT_LOW);
@@ -401,23 +396,39 @@ static int aw99706_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(aw->hwen_gpio),
 				     "Failed to get enable gpio\n");
 
+	gpiod_set_value_cansleep(aw->hwen_gpio, 1);
+
+	ret = aw99706_chip_id_read(aw);
+	if (ret != AW99706_ID) {
+		ret = dev_err_probe(dev, -ENODEV, "Unknown chip id 0x%02x\n",
+				    ret);
+		goto err_power_off;
+	}
+
 	ret = aw99706_hw_init(aw);
-	if (ret < 0)
-		return dev_err_probe(dev, ret,
-				     "Failed to initialize the chip\n");
+	if (ret < 0) {
+		dev_err_probe(dev, ret, "Failed to initialize the chip\n");
+		goto err_power_off;
+	}
 
 	props.type = BACKLIGHT_RAW;
 	props.scale = BACKLIGHT_SCALE_LINEAR;
 
 	bl_dev = devm_backlight_device_register(dev, "aw99706-backlight", dev,
 						aw, &aw99706_bl_ops, &props);
-	if (IS_ERR(bl_dev))
-		return dev_err_probe(dev, PTR_ERR(bl_dev),
-				     "Failed to register backlight!\n");
+	if (IS_ERR(bl_dev)) {
+		ret = dev_err_probe(dev, PTR_ERR(bl_dev),
+				    "Failed to register backlight!\n");
+		goto err_power_off;
+	}
 
 	aw->bl_dev = bl_dev;
 
 	return 0;
+
+err_power_off:
+	gpiod_set_value_cansleep(aw->hwen_gpio, 0);
+	return ret;
 }
 
 static void aw99706_remove(struct i2c_client *client)
-- 
2.55.0

