Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267980;
	b=vOZMgk9nOaJyTLhs6PhiJkHiY3XoPhwTVW5sDR2aVGvpzDGe1dZvGwVfPonqylCOyEU8
	 aTxGBr6T6nor5kp7Ja0c5SlKOkNNasqFA5oDokcRbcardkLPEryp06SdRNb6udGf8AJEV
	 rO2EoLI2WsEZjIVctsX4WOOd3dEfgsM7Q4ILU4EkVPJHlYGpxD6E5Q/GKfVLYmLm1pHyT
	 Ns20cHMYtMF75i3e3WdAXOugi4eMQg4jYo75C4Giqhs07OJAFQira9oimgjafUsyKGlVs
	 4OlnisSaTjGc++hAEuBlzclEI4HJYPKafmX2IpkP77JFU+KFdPcHWKwANfpXoKKJsaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1OnUg7HU5AEmshJ/ka789dSErQnWiewuXr1vZZkWuqA=;
	b=di03sXO6aV1buyElplK8sl1OMANlw4dqhwa/6rtSQ7Dj8VqySCjIdruGkUA02YVVA+uB
	 N+1u9FCKP2GeltT64pkVkpiywWBtHnI4mI6NJkn5e74f/yA27Uc3nriKmCscLSq8t88rl
	 bpI2MdtMRfurNx9mKwiYuGjSjQ58sFHxh4bQCR0O0iwWAZPJCJZ1W2t91DehQnwYzRQLD
	 ojej9hzJP7bwrGQZo7BpH5emLK0aKQsaIc3j48jR8eP98/5XHI364uMNZ5ZHyO0VqwMBu
	 mFITfDVguvIuZG4t6INftW6Z4WoFl57sogGH7pIL/DXiDm0z0xv8cvTV1FczN27Utmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9ZDyIKe;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34803606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34803606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9ZDyIKe
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so2275405e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267979; x=1797872779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1OnUg7HU5AEmshJ/ka789dSErQnWiewuXr1vZZkWuqA=;
        b=H9ZDyIKe5RjCGo+UzrOFjajf/NRswGhTvv10ihpGaa51OMbW4ZehTFeVjyKLR+w562
         z83kMjev8FWhz4hf95whMIxIGYuxtoDN4w79GtRH5i6/VG/VeW1F23TefkA5hpKikJxm
         YLntC+eOeT9eGIQLEcpBjMFSR1bXoeKgkQ/Ie831pOfU8kN1XqB+j/Kcb5AaeYVfCO9s
         sN5a/dz80Yd7bUEGiVx/hhmjxogiKPiCE+bO0dho9JZw5oSHWajlnDEul/8PVyUxaVPz
         231xibqVczwmmO/jWErXOyhD+V/TYijV2eF68+Z9XMuCcl2t63RkKUUKSfO+Y/RSjQHX
         asqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267979; x=1797872779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1OnUg7HU5AEmshJ/ka789dSErQnWiewuXr1vZZkWuqA=;
        b=UpotmQMLst5qNvsW+Luy8Wa8kyuMpRbG9YLiU+8DdTeF2qHBJe4Dp6tkubJOa09Z1U
         UQ6ZP0+5dser3EOQNfq868AoS5wkLWoWqVYNd0pkvVxfX3hZ1+l9QHUQRFORV9L8bOtR
         9FJ3YmBTNRCMSeQxHsAqW0caxCj4OVPUeDcM8oOJ96BUhdNZZMjvZQWifVperNaN95YW
         YDhZQ+XNB46mWPdF92hrb9NAajQRLCSc4jKHu6wZoYImU8NXREVi5vufAA6r+CGwQkof
         pwZVXH5eHC6nWqVt91WMzNDVGojgPrdmyVqOPEDCZSHqSUl8T1+fIqbrguABf2rwRCc6
         cMXw==
X-Forwarded-Encrypted: i=1; AL+hErHSX4LJJBOsKDQ3zTPWtx+dmwBG+yWdG+Aea4aLl4Hn7v72U8tSmugei44mtWoJWs3eOwUlLHLYEbTsJaA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jOyOC0s0zitcEn16eSDhLCp4gWUZdxOlHLlgGMY6X2Q/ocLI0
	3i/m+63xACh2dTU8ZxvIzq9VF/mSN1732ybngXOT71OOrRzusDWqEOk=
X-Gm-Gg: AZFdTZe7h2qqKGt8tU0yu87ptPtE/UAQaVYWVyxhdT9b4U2DNDs8IcGqqZG29IUTTSQ
	7GQgRyqp9qrT3zsFeFA0EFdwFHxGtDhu582r6kgyyov0mSXVMBs/YlLb1gQrr98eGuCuuPmcALA
	kEUVx/W+5x5xd7DQbtfowos3QfuuS/LTJ/pHjC85M4QRLgKpP25hFxSSam74KL0WS9Kl6GVHLhR
	u3eYfkHAOuwTUjOCBEpEfLaD7dZuZyE060gBt5DDkyVgsD8LKMpF/OR1ZrWDXVQoENI+sVNqB7Z
	tJWCeolji5/SIO6ccJFh1j9PHVNtvd2rUSUBSGnlqGM2UXyBL6QoJQORkSr53k7BfkxhZwe52I2
	bN4GDHWj8myAkCRlp3t8Eh0YL5/xCPwtYUhuFgyxyWDDh25n7fj3VsnefJFa0YjMMPHsHBo5/jv
	M4+xo59+5BzNF5xehDkKf0X1gwCHaOiB1YQuqxsMzpV0O0H7LQwMJtvcii5hmZShl3uQlaGBRC3
	6xUdst7vy9U0yXc3FVUbM6jB1pybmEBI3dX1xc9ORv2lIIn86jJDGbZeDUd3HkGCRTMBwjnOeGR
	ZsTH4eN6kXzD0DBkN6O+TouxPwpXlsvBWu5rbCsVUoOpo6CaG0nzXHdu2r2QE1k4e20pdQFg1yv
	ihEDzFD17mmFwcEM+jw==
X-Received: by 2002:a05:600c:4896:b0:4bd:8165:d03a with SMTP id 5b1f17b1804b1-4bd896dc3fbmr9187415e9.13.1797267978473;
        Mon, 14 Dec 2026 09:06:18 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm11242040f8f.28.2026.12.14.09.06.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:06:18 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Michael Walle <mwalle@kernel.org>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
Date: Mon, 14 Dec 2026 18:06:02 +0100
Message-ID: <20261214170603.121255-5-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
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

The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programmable
pull-up / pull-down resistor selection (register 0x0d) and enable
control (register 0x0b).

Expose both registers in the regmap access tables and wire up the
gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpio/gpio-fxl6408.c | 47 +++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/drivers/gpio/gpio-fxl6408.c b/drivers/gpio/gpio-fxl6408.c
index 7a5b078c395b7..05fb0a0d1eade 100644
--- a/drivers/gpio/gpio-fxl6408.c
+++ b/drivers/gpio/gpio-fxl6408.c
@@ -7,6 +7,7 @@
  * Author: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
  */
 
+#include <linux/bits.h>
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/gpio/consumer.h>
@@ -14,6 +15,7 @@
 #include <linux/i2c.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/pinctrl/pinconf-generic.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
 
@@ -33,6 +35,12 @@
 /* Bits here make the output High-Z, instead of the OUTPUT value. */
 #define FXL6408_REG_OUTPUT_HIGH_Z	0x07
 
+/* Bits here enable either pull-up or pull-down according to FXL6408_REG_PULL_UP. */
+#define FXL6408_REG_PULL_ENABLE		0x0b
+
+/* Bits set here (when PULL_ENABLE is set) select pull-up instead of pull-down. */
+#define FXL6408_REG_PULL_UP		0x0d
+
 /* Returns the current status (1 = HIGH) of the input pins. */
 #define FXL6408_REG_INPUT_STATUS	0x0f
 
@@ -51,6 +59,8 @@ static const struct regmap_range rd_range[] = {
 	{ FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
 	{ FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
 	{ FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
+	{ FXL6408_REG_PULL_ENABLE, FXL6408_REG_PULL_ENABLE },
+	{ FXL6408_REG_PULL_UP, FXL6408_REG_PULL_UP },
 	{ FXL6408_REG_INPUT_STATUS, FXL6408_REG_INPUT_STATUS },
 };
 
@@ -59,6 +69,8 @@ static const struct regmap_range wr_range[] = {
 	{ FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
 	{ FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
 	{ FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
+	{ FXL6408_REG_PULL_ENABLE, FXL6408_REG_PULL_ENABLE },
+	{ FXL6408_REG_PULL_UP, FXL6408_REG_PULL_UP },
 };
 
 static const struct regmap_range volatile_range[] = {
@@ -95,6 +107,38 @@ static const struct regmap_config regmap = {
 	.cache_type = REGCACHE_MAPLE,
 };
 
+static int fxl6408_gpio_set_config(struct gpio_regmap *gpio,
+				   struct gpio_chip *chip,
+				   unsigned int offset, unsigned long config)
+{
+	struct regmap *regmap = gpio_regmap_get_drvdata(gpio);
+	unsigned int mask = BIT(offset);
+	unsigned int enable = 0, pullup = 0;
+	int ret;
+
+	switch (pinconf_to_config_param(config)) {
+	case PIN_CONFIG_BIAS_DISABLE:
+		break;
+	case PIN_CONFIG_BIAS_PULL_UP:
+		enable = mask;
+		pullup = mask;
+		break;
+	case PIN_CONFIG_BIAS_PULL_DOWN:
+		enable = mask;
+		break;
+	default:
+		return -ENOTSUPP;
+	}
+
+	if (enable) {
+		ret = regmap_update_bits(regmap, FXL6408_REG_PULL_UP, mask, pullup);
+		if (ret)
+			return ret;
+	}
+
+	return regmap_update_bits(regmap, FXL6408_REG_PULL_ENABLE, mask, enable);
+}
+
 static int fxl6408_identify(struct device *dev, struct regmap *regmap)
 {
 	int val, ret;
@@ -126,6 +170,7 @@ static int fxl6408_probe(struct i2c_client *client)
 		.reg_set_base = GPIO_REGMAP_ADDR(FXL6408_REG_OUTPUT),
 		.reg_dir_out_base = GPIO_REGMAP_ADDR(FXL6408_REG_IO_DIR),
 		.ngpio_per_reg = FXL6408_NGPIO,
+		.set_config = fxl6408_gpio_set_config,
 	};
 
 	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(fxl6408_supplies),
@@ -148,6 +193,8 @@ static int fxl6408_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(gpio_config.regmap),
 				     "failed to allocate register map\n");
 
+	gpio_config.drvdata = gpio_config.regmap;
+
 	ret = fxl6408_identify(dev, gpio_config.regmap);
 	if (ret)
 		return ret;
-- 
2.50.1

