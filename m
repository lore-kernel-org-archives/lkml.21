Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267979;
	b=E7rxkzHWcAcRXB/hKgzOKwzyFPA/xJUtgX5cbGzeuWtyEjP1umZ7JUR8xRKELGyjh+mK
	 0C6jUp9o5SF6FuF7FQLvEm15oLMTcq+O5U9OW2cPgeFcJ2A2pepc0lCM/tE8tlVb8UKGc
	 IEsTzsQpUEg+2sDlfTzjV9VqRkqEvzDEJFdqfSaMHKvcvKV4NzQzQtuRg9QiYoHRS9Bbo
	 JXVQDodhXdlEdV8RmZWD9Ibl1kPd6cPhutD/B3t7hT4hoWeiDjLGZcZYGxC0Y9Ak/yWqu
	 OFW/yi/NaQhTQNs3oRjrJcwI0zW8wTa9WEnUK9dH3zwjFXwqzU0+V5NEZBmFGMMloIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jGJLSMs1y716YdvO5b8FSvKVvuoIj1o9wovBrm9hMxc=;
	b=OKi34pHLaF7i9QwZ3O7iHLjsnTBTqzxcfPc7pC3/x+igGSpC2aIRq9yjopuhzPR00SNN
	 MEa7DAxFekOaxLkh1Hwqg3AhS7TyVAm5/LvsOhoqCgjlSryfxs+AEDHVcb8hPOboJk2uS
	 4yzw8UzEGRRiF2YUUNFFuP/ZBW7XRYRcrkl58XmrzGrIcHxlqCpDwqSlAK0zWCvIdGEPs
	 NIGrcu/eNyaHtMoBuUErLMlIZAJidoZ7pMy/iROiDPfKFP3IAlNxa6XQLn2ztB/0PBuzy
	 mdizNDM695cilhqEavNQfVyIsjuKHUjpbdixUhX6sou5XRvwkA+PprUHpg4J6Y4tN7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QYLyW/kf";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6471F606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6471F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QYLyW/kf
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2669681f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267977; x=1797872777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGJLSMs1y716YdvO5b8FSvKVvuoIj1o9wovBrm9hMxc=;
        b=QYLyW/kfhBqYRPwnCLyuNzhG7GldYokiPk4CvIrEXqXlBxMSvPfUOtCgYZwFIRp2pz
         T7VNWHnhgs5ohDUabrpgO8CBzbpN89pQ+bMNBNQfIk+FlAQZlAb+oW4rBiPBxFX+3Kss
         KvXFoqmdGIgGxZKrjRdTR66kd7qN6bwdp4LSfW/7PHnKcfSKVOuJJITm7/dunRF0U0aE
         V1Vpt140j61ySATc2xLxIsuDJGYzEjKUnKb2Ld7y2agfEXihMwS15ULSIQbQzLPfAr+w
         /5erOrBLeg6+YxND1ULI+PmNxrLveKs7T/TsITm/KeaNF3RTfn0RHCJ2qqQ1NN2JYfI+
         229w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267977; x=1797872777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGJLSMs1y716YdvO5b8FSvKVvuoIj1o9wovBrm9hMxc=;
        b=oR6sikGjryl4LuNPaBtAKWWUtTNY3s0JbauoRHbSaUMr/vX9fvnlfQiqDpgIZWtf5o
         RPE/z1gWQ33+x9hCbGGPu55HjjHU2kE4DprCZpZpfTyrgmI5WcMtoUrxcAQ4ugJnHd7x
         w4BqxBvnLTQe7lm6UOLfFOBjiM3Npq8Mfi57Tc4nAp/qkpO9ByknG+vrTmyAes96QVUB
         8pw1CZ/XdMhqPheQA997t+RskFfd9xJHNZE84fYX+bj6CGHZQsKsCWYKyNzLOHOquHD0
         +EDX2hmK6Nfb/lHWV86ftFJcrvrWFBK/XbDKXY/5D6wlcntn6VgrQ0+sdt6hIZj3uM5v
         JOeg==
X-Forwarded-Encrypted: i=1; AL+hErF7P/OJ8ZoxeIkFanH6umTeN0sxyAqtSYQLgYJTulGYncRhiqlr9FCit8DVnvfzoFlrtjs9P7UHQTP++sQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFavs1yl8k5Ekpw5LVlFKQkaPQ4zFQdljQTr6hPvvlu1vypPEcC
	kDvPYEZ6VcbXCwQ12U+/SQpklMcJxSJ4LyKaEa4kqhyTIofzrAaRM/w=
X-Gm-Gg: AZFdTZd/Fl8g4feiwO+ktlsqSKqIN/IK8X5Y2RxZLkAOdL5kqe4v4QHUKdVULuaQm/i
	nBsQHgbhYWnGCJTOIRY0EMM8hJiRxcUW7vz6tG3+s5nZWbYEusVpbvGX5RtrvLJnYRyco3ksnEp
	stV53BR+8/iZf8uXTLswH6/tY1FjHZocq1udj7izXqdlfszbvc8npfI61yUU+z+zgngC/ablalq
	l7eDOr2xh3l5PQlWezSlBda/xfu3krrm5sLfd+gYyRZV6O9uihLqDngSTnzhARscncZwlgCpu/e
	H2BftEwesix8nIeF/Uh/6fcZT8sVPVXf0ar2BRJR0ggL7RaV3dbAwli7t+KGQVBsYxFVdzTpzHI
	vs24MPCNq3DQdSqXisdlwZnD7/NmyIZ3uPGY6Ctr6/Mm2UYZ2iJf5Jc2D6Mk+sXEiQuRZ9kbz4G
	sD8zja/d/48pMNxWXbVueot+Q1iuj51HqOFeHZ43Uve4BzdGc2OGcBVrzO1C0XoWJWbnAjCB9t/
	jhMg1hO0ppJKjcR8cQbCah6wcjXgM7Y2XKc4RxepqNsGS8uXVFWkV1iiy6gC3V/SQcufeaZNCYA
	BORsu171zDpbganCmpxFfj7gFxSwbGS+XJZWeRAA7zR+OVw7AdeaiO66F6TUEGOfOxDjDhye
X-Received: by 2002:a05:6000:4211:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4e4e5586cd6mr14555840f8f.11.1797267976480;
        Mon, 14 Dec 2026 09:06:16 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm11242040f8f.28.2026.12.14.09.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:06:16 -0800 (PST)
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
Subject: [PATCH v2 3/5] gpio: fxl6408: Support optional power supplies and reset GPIO
Date: Mon, 14 Dec 2026 18:06:01 +0100
Message-ID: <20261214170603.121255-4-gianfranco.mariotti94@gmail.com>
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

Enable the optional vcc and vddio power supplies and pulse the optional
reset GPIO (minimum pulse width and recovery time of 150 ns according to
the FXL6408 / PI4IOE5V6408 datasheets) prior to initializing the I2C
regmap and reading the device ID.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpio/gpio-fxl6408.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/gpio/gpio-fxl6408.c b/drivers/gpio/gpio-fxl6408.c
index c82a5242dcedc..7a5b078c395b7 100644
--- a/drivers/gpio/gpio-fxl6408.c
+++ b/drivers/gpio/gpio-fxl6408.c
@@ -7,12 +7,15 @@
  * Author: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
  */
 
+#include <linux/delay.h>
 #include <linux/err.h>
+#include <linux/gpio/consumer.h>
 #include <linux/gpio/regmap.h>
 #include <linux/i2c.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 
 #define FXL6408_REG_DEVICE_ID		0x01
 #define FXL6408_MF_FAIRCHILD		0b101
@@ -105,9 +108,15 @@ static int fxl6408_identify(struct device *dev, struct regmap *regmap)
 	return 0;
 }
 
+static const char * const fxl6408_supplies[] = {
+	"vcc",
+	"vddio",
+};
+
 static int fxl6408_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
+	struct gpio_desc *reset_gpio;
 	unsigned int val;
 	int ret;
 	struct gpio_regmap_config gpio_config = {
@@ -119,6 +128,21 @@ static int fxl6408_probe(struct i2c_client *client)
 		.ngpio_per_reg = FXL6408_NGPIO,
 	};
 
+	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(fxl6408_supplies),
+					     fxl6408_supplies);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable supplies\n");
+
+	reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
+	if (IS_ERR(reset_gpio))
+		return dev_err_probe(dev, PTR_ERR(reset_gpio),
+				     "failed to get reset GPIO\n");
+	if (reset_gpio) {
+		fsleep(1);
+		gpiod_set_value_cansleep(reset_gpio, 0);
+		fsleep(1);
+	}
+
 	gpio_config.regmap = devm_regmap_init_i2c(client, &regmap);
 	if (IS_ERR(gpio_config.regmap))
 		return dev_err_probe(dev, PTR_ERR(gpio_config.regmap),
-- 
2.50.1

