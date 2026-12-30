Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619087;
	b=QddycHjkxzFrUYIYjyG5QBtxtnwH4AdpO8JG86l4mTph+/RMEiPqkYldn+P1Dj/4WDYv
	 +H/XpfH0EKYEBUXODKDOIgdIluTscq+vkMXQqgS9aBPf84Q3c6j7pdpXQ7s2luBo8vqI2
	 B30NmbTelSlzg2nnFSjWkbiyVlzQWopcpLjXanc3jkJYtzzAeohYaJGposQ7wC9eCTaDG
	 DQlBoPg9BHIRDqX4cgocx7QIc6GA+3Dpoy9v2KyP8f/kproXrsf6Hq5bZ4k7GFeduP6qJ
	 UiZ/kHX1sZOcBc+osGQMMdIb90+z+ZRn4j6Qfdq+6Snh9Z+9PcXSmQWY8iZ2ObkWrrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I4apGqIeo/QNK4eJ1cAHcfI5M/VR3mpW6yY7g2GbMrU=;
	b=HsgR0ebTdIHYoXRO8eXeto4tYaktxl07dnAI4SbLHBwCxRyhdHyI29E1Vv2SXmjZtcUy
	 0bm7cOQIoFxvrYMdanA2riYJu2H9JTU1S4W2CjpK819bGyT1mOaPipy12Ubizp3su5UtU
	 ymey3g4rqWiT07UoHCtUDT4heF5njiakvUPR4kQ0i13KWrdbIkfE13+p4E9q9/6As1SCT
	 +pXy0qly9lCGVfF6MnVEm3FZk3Aghaa/gAqsseUcF0fc89OgKWj+bQsksmNHPpTanLuxY
	 zjOiIZMuznqwR/uye+u2nT+F/5Y7bML2J5KsvyQiR5SSROtqYPqEEar/3BtXjpGdvkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8kBbGjN;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFFE3606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFFE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8kBbGjN
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7726a6457so32832815ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619086; x=1799223886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I4apGqIeo/QNK4eJ1cAHcfI5M/VR3mpW6yY7g2GbMrU=;
        b=A8kBbGjNIa2S8VV4cll+HVYoKMVMMTHifhZ2ayhigdF47pMUiLRVtNAkIG+uZw8lZs
         gbaSD2wgxz+BS1uZIwf//EdMYTxApBO/p9tm0dlmLPoT2HYAwA5f+2KNZZqUyijejWUk
         CshpwuBT6D3JGmbEV7l/37swY2jkzdYUdmGKH34R8y1TsliCNdGnDUXcojTybnX+tpZs
         pJMZYtzacX+Zwq2wL0GNWkjiQpIOzceeQm2gubhxqCmvloD/m5T1NKtJUD5JdxewDJt2
         lqvGUTQ2oJihLTDoIVoQIt/efCP5a+62B8CphPFsdCTLuLp4s7RO7mvyX41SgYH8/eq/
         NqnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619086; x=1799223886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I4apGqIeo/QNK4eJ1cAHcfI5M/VR3mpW6yY7g2GbMrU=;
        b=1PwpDtyn4KPsiij0O3lKIjSXrP3aOjb4Pai0m7YjOJtCtnq++oUHBwiTxsfE/VZm1O
         g0aqN3EVYgW6QGaYyYdy2YcqD+8wk+QCd5myNoFIcklYtvl7dZgpMxXdwpKZMLil0v0a
         9CaSMXcDfu1WKK9z9s/VOs5R2QnRebQ7IkCGH3NxS9VW2wD2VXsLgmYrpArQJ0a5nvvm
         NAeYQma+1CqFFqTimhjRd478qsEO1DV6tsD2kAJ6wvQmVDPmOWPgB+SVp36Sli/uVQwO
         sYFtjsWtOK4zmlxt1U2ZOww+SbVehDjr/TIXpFbmDLMlJOSafr821N6nJ1pVO5glYkHc
         Re9Q==
X-Forwarded-Encrypted: i=1; AL+hErFIK6XESG6/36nqv+VgVjjp1a/87jis5EfW4FYwoPXuARkVao53X42r/cfRbh6nQ1oAgiG5bZfgWap5Umw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG06rXJY+jCvuv7AQd8QewIV+P88St/Pp7mOFZCDP2QVolfsGKO
	sFmI7HnmwWJvCbdhrg0JOykP2S+iRISycmhjpWNh11TgP2/cHwaw4aN8
X-Gm-Gg: AZFdTZfTZh8ZGtfqEQGA07y8V/HK4OaiskuA6JsmxDGazbzwP858NNdlGX02CyXcJfK
	VdZ/shq2hUPaIZ0ESlARcf+eyLgXnJdCraMOF8vF8DAuoDGNZ9S1UyAPKsd2Ehar6JRwlSsLJBF
	Kl+JfMcYAHyVcMKPSwyziWi5kzc6B07wSCAK8TcQwid0p0wDNTbTzUB1dd6PVmiJihwhJUWB81h
	cLmEc+p/AHBNyXKCDE1TE6OcqHR4Gwd1I3DY/xH36kvYUn21jXVyUrbknJ0Yn+0uFFkkQdysCCw
	X4+AIOVu8fgjLeBOGJ0pYO13I6Omdeuvnq10deww3dKWyl9lxOCGy2eqtexNZvU6nve0K+Ws5Qq
	RCzbVWvDnAYQIetcCmV6E35K8El0gMMBE9LauPqusDgRdFVGplFssBDyy8Qwp75+BI6iZp1Dfns
	vWtgw1JiQR8NMd73nv0R60q0b23e/lVii8oFQ3OnbnyD8pFNj65B3hBoSz3H6DAmyBur60Be5Ic
	0sanOIoMalD4xwZZRDrHIgCp+/zbvwMM7H10KT3SehpsL09GSgkNQjAiq2R5vpeG6kbCpmHCdat
	7rBE7dDRYxmkqd5qIlSC/wUclKHWc98DerZidUnG9gP4tcHxFrg+iNKMvAfayJNfHl9o8Gy1ZUi
	K4CbBnliuFcpoiQB3uLei6w==
X-Received: by 2002:a17:903:2f85:b0:2f7:58be:d904 with SMTP id d9443c01a7336-2f7722eb14emr216656785ad.42.1798619086163;
        Wed, 30 Dec 2026 00:24:46 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:45 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 06/12] iio: accel: bmi088: support interrupt trigger type and open-drain
Date: Wed, 30 Dec 2026 16:23:27 +0800
Message-ID: <20261230082334.1664618-7-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

The BMI088 accelerometer interrupt pins support active high or active low
polarity and push-pull or open-drain drive, but the driver always
configured them as active-high push-pull.  Boards using active-low or
open-drain interrupt lines could therefore fail to deliver interrupts.

Parse the DT trigger type and drive-open-drain property to configure the
pin and request the matching IRQ flags.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/accel/bmi088-accel-core.c | 48 +++++++++++++++++++--------
 1 file changed, 34 insertions(+), 14 deletions(-)

diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bmi088-accel-core.c
index e428c0b52f1b..888ea7bd3b26 100644
--- a/drivers/iio/accel/bmi088-accel-core.c
+++ b/drivers/iio/accel/bmi088-accel-core.c
@@ -45,12 +45,10 @@
 #define BMI088_ACCEL_INT_MAP_DATA_BIT_INT2_FWM		BIT(5)
 
 #define BMI088_ACCEL_REG_INT1_IO_CONF			0x53
-#define BMI088_ACCEL_INT1_IO_CONF_BIT_ENABLE_OUT	BIT(3)
-#define BMI088_ACCEL_INT1_IO_CONF_BIT_LVL		BIT(1)
-
 #define BMI088_ACCEL_REG_INT2_IO_CONF			0x54
-#define BMI088_ACCEL_INT2_IO_CONF_BIT_ENABLE_OUT	BIT(3)
-#define BMI088_ACCEL_INT2_IO_CONF_BIT_LVL		BIT(1)
+#define BMI088_ACCEL_IO_CONF_BIT_ENABLE_OUT		BIT(3)
+#define BMI088_ACCEL_IO_CONF_BIT_OD			BIT(2)
+#define BMI088_ACCEL_IO_CONF_BIT_LVL			BIT(1)
 
 #define BMI088_ACCEL_REG_ACC_CONF			0x40
 #define BMI088_ACCEL_MODE_ODR_MASK			0x0f
@@ -565,10 +563,11 @@ static int bmi088_accel_get_irq(struct device *dev, int irq,
 	return irq;
 }
 
-static int bmi088_accel_config_irq(struct bmi088_accel_data *data)
+static int bmi088_accel_config_irq(struct bmi088_accel_data *data,
+				   bool irq_active_high, bool irq_open_drain)
 {
 	struct device *dev = regmap_get_device(data->regmap);
-	unsigned int reg, mask;
+	unsigned int reg, mask, val;
 
 	dev_dbg(dev, "using interrupt pin %s\n",
 		bmi088_accel_int_pin_names[data->irq_pin]);
@@ -576,11 +575,17 @@ static int bmi088_accel_config_irq(struct bmi088_accel_data *data)
 	reg = (data->irq_pin == BMI088_ACCEL_PIN_INT1) ?
 		BMI088_ACCEL_REG_INT1_IO_CONF : BMI088_ACCEL_REG_INT2_IO_CONF;
 
-	/* Enable the interrupt output driver, active high push-pull */
-	mask = BMI088_ACCEL_INT1_IO_CONF_BIT_ENABLE_OUT |
-	       BMI088_ACCEL_INT1_IO_CONF_BIT_LVL;
-
-	return regmap_update_bits(data->regmap, reg, mask, mask);
+	/* Enable the interrupt output driver with the requested polarity */
+	mask = BMI088_ACCEL_IO_CONF_BIT_ENABLE_OUT |
+	       BMI088_ACCEL_IO_CONF_BIT_OD |
+	       BMI088_ACCEL_IO_CONF_BIT_LVL;
+	val = BMI088_ACCEL_IO_CONF_BIT_ENABLE_OUT;
+	if (irq_active_high)
+		val |= BMI088_ACCEL_IO_CONF_BIT_LVL;
+	if (irq_open_drain)
+		val |= BMI088_ACCEL_IO_CONF_BIT_OD;
+
+	return regmap_update_bits(data->regmap, reg, mask, val);
 }
 
 static irqreturn_t bmi088_accel_trigger_handler(int irq, void *p)
@@ -656,19 +661,34 @@ static int bmi088_accel_trigger_probe(struct bmi088_accel_data *data,
 				      struct iio_dev *indio_dev, int irq)
 {
 	struct device *dev = regmap_get_device(data->regmap);
+	bool irq_active_high, irq_open_drain;
+	unsigned int irq_type;
 	int ret;
 
 	irq = bmi088_accel_get_irq(dev, irq, &data->irq_pin);
 	if (irq < 0)
 		return irq;
 
-	ret = bmi088_accel_config_irq(data);
+	irq_type = irq_get_trigger_type(irq);
+	if (irq_type == IRQF_TRIGGER_FALLING) {
+		irq_active_high = false;
+	} else if (irq_type == IRQF_TRIGGER_RISING) {
+		irq_active_high = true;
+	} else {
+		dev_err(dev, "Invalid interrupt type 0x%x specified\n",
+			irq_type);
+		return -EINVAL;
+	}
+
+	irq_open_drain = device_property_read_bool(dev, "drive-open-drain");
+
+	ret = bmi088_accel_config_irq(data, irq_active_high, irq_open_drain);
 	if (ret)
 		return ret;
 
 	ret = devm_request_irq(dev, irq,
 			       bmi088_accel_data_rdy_trig_poll,
-			       IRQF_TRIGGER_RISING,
+			       irq_type,
 			       "bmi088_accel_event",
 			       indio_dev);
 	if (ret)
-- 
2.56.1

