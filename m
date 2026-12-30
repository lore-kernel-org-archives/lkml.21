Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619082;
	b=j7x2ELSHZu7vOWci8cAb7b3sqzNsaeNqKgkiGxGyE2Y8+IJ7qFT2g7L4Vd5NWKwJHm8y
	 H7nhbLf+Vyp68pMVph6NcSgL8edAN7ETkHoMNAOYKmVZdkHvJWue955l5y7b9nUkScXT5
	 QrQYJES+Ybpvp2WgeUbKFJzNf90Kk5g30GTYGnrmXmrdb+oqT0XStzl1XcbLd8QHNbnE9
	 zarEz3XebZXK7B0SLrzch/qWZVzxunX2cS9ZZ9ID7bnn6LMNza0RO1u2hKmun1QAiRT0P
	 g0fKJwDZYHkeQAj8wssvj028wQVckU4Dkh9hUiIQdRMlkIhFV9coYwcPrMWoeuviwPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8qhZJKJBpQKpAua/TmMUJI4GCKwDsllrJ1d7fy9euI4=;
	b=a2pWPsR3y8Fc7nygvO5EQgW91d9Gu9t51Z9a6RomodTpQnugZLeUpGIi37WZ2mxA3g1z
	 ZHpDd1L2Wb7ZqS9eVKDrmSHErNDcWsWZwW0GueayjPLd41nHNF+QMTmf/UW6DnUFN4Lbm
	 4mNNPAZ36HblZElOUCKvMoXt4UAenTYilsyKQMht37KbUXYsgDdUhsLZ4kZS+shuC0fdh
	 4pGnfWbR5nD0CZnhENup/xJci+6KKkm61GX7B8Mp8exTjL8Hx9ukmjOF9FtWRu4zZoM8d
	 C41GnGBNlnpXTEQFqnFfl55PXcpedVYMfl4eisLIz3wY9JL9bw2AbAdP+oMtnvVXWFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YeaveiD5;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CA5606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5CA5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YeaveiD5
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f7470ce351so64983325ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619081; x=1799223881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8qhZJKJBpQKpAua/TmMUJI4GCKwDsllrJ1d7fy9euI4=;
        b=YeaveiD56YIwX6EIb4Qi7VWoi8VKM9dnHe35bRUqjd8ISDLpz5HoakmoW2BfHsstJo
         m5xAsQ59p256lFcGqkf9jqfG/6O+rP5LHcQQ/VuLQVy1t0wXyHOWg681BIyGw8FMhfy9
         Q05JXvninfiM1Lxz39179sQ/83ZfX2LMLBTj/bEDgPmG84TJsMEh/IJ75Sw+rQnDs6d9
         6Qg4WBLFg2gj07utmqRFOdswKbNqN+dCq2FVsVMkivIgajvCh4NVBe0yrvUs9cigOGFS
         /PUzcruBXrdOlb74z0PzexrwKJSJOunuwlJnHgDLnRAQrgvKfXGOPiqf5Ph48EkHK0qb
         tPLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619081; x=1799223881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8qhZJKJBpQKpAua/TmMUJI4GCKwDsllrJ1d7fy9euI4=;
        b=KnwQfj0PAVECQCFQYKOeHwtX7UT7mrOEZbRgV5XT0P1H1hYpQ3VQ67Srk09gHVcHUj
         s/gw+9LueLDTJk1udPLy0PAujPcd1p0lb448wHL4dI1DdjSFxmiLvnsNY7HZ24yp/SSB
         J2w3b5sK/nSadJqY7evqg4h4LtivLPT14/d4E62FJRCtFdqs4KrYrn1YKlM9vx+Ne5mb
         iMdOnueA2MlddOSIISXu0NqTMB7UfCKeS5ul5vIdaghIcLwhkKBsIkZWb7hS3Y0sgUfO
         cFjE0iZVYnvILnGZ+VNi0ghNTFDL0PzFSEGrlGBOLrg5vkQ26FrtUD0V6jAyy+bFamic
         5ifA==
X-Forwarded-Encrypted: i=1; AL+hErF1CrgWRGXmYkV+TrMfgC6j7EVKJh9h0QhjCLD3OG0+N7YD/cC3FHb9m5QmvNaGe4iIE89JohM7goxKd8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiaviroKA/f3Bkj1kiYi0BD40vfH+J43jWtpOVivcfdQSm3W80
	J2BeFU01+7/271g0UbiT4hSAr73Yc4VuhTAlFIISLu5D//5KQblFa+YJ
X-Gm-Gg: AZFdTZe+b8PppcStIs5s6x4EQ2xUzGzBg1EKFPfFSQRNhml4XzfbWe/tUuluRe0R+Bj
	cY0eClPDxTvTQHguT6qDh3XXXHN6P0zek5Mo7EcO0uX26OMj+/KxjY/3Zbl96vdBsnt2ldD3ZPY
	vAfSli9zTlZLAUxsZXVAIu+W2pINdPu1bj+EAt9mEtEn+PExS5j3Lo1jQEzazZINdy2BwXSEFLc
	s3DJY+1F7lhGKMYNUsU3IAvBRhZA1VyKcY/kJZpVhh2KiwrdOTFnHCBmk79NSY+p/QOxIoBZboX
	aCD2zapGXNS2Cxmg/0OMMiKlPTKSKJnYzSPcYx7p/RwqnSkPUHtREcjEVTL2uejOTGAB0Y+wdam
	+WoTJ8cfFy2AFrqrSfLEcL69bBsjzoS4Kgu5IPwlNDPmOw/QM3NhzBJbrxV1OUNiqNrkKeWYKTW
	u8djPfuQllRjBmZtdBFpO74CatMavrqMIgtOCmYAvPPG15Uu3GKA+Hf20XVqxzxq8ULImu9Wnb+
	NvsQDBar7E/mJQGiQDeyQ23sGfgRcJZYmnUzGm1lRVHsFL7DY52ggEav9SzAxYy/PzdrjD+Grrl
	GEenWRy1OBz+TAQnsKouahHBWs69g2OKI107+tIfEvi2/i0y46Dwr6/IFJ5yh7MrGa4dRQfyLdB
	GQShEstccAWNlHQELG3xz5g==
X-Received: by 2002:a17:902:e805:b0:2f7:4352:8b91 with SMTP id d9443c01a7336-2f77238f322mr220821435ad.52.1798619081005;
        Wed, 30 Dec 2026 00:24:41 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:40 -0800 (PST)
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
Subject: [PATCH 05/12] iio: accel: bmi088: support INT1/INT2 interrupt pins
Date: Wed, 30 Dec 2026 16:23:26 +0800
Message-ID: <20261230082334.1664618-6-jerrysteve1101@gmail.com>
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

The BMI088 accelerometer can route its data-ready interrupt to either
INT1 or INT2, and boards wire different pins.  Always configuring INT1
means a board using INT2 gets no data-ready interrupts.

Select the wired pin through interrupt-names, defaulting to INT1, and
map the data-ready interrupt to the selected pin.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/accel/bmi088-accel-core.c | 70 ++++++++++++++++++++++++---
 1 file changed, 63 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bmi088-accel-core.c
index ea4c4acc5eed..e428c0b52f1b 100644
--- a/drivers/iio/accel/bmi088-accel-core.c
+++ b/drivers/iio/accel/bmi088-accel-core.c
@@ -20,6 +20,7 @@
 #include <linux/module.h>
 #include <linux/pm.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 #include <linux/unaligned.h>
@@ -40,6 +41,7 @@
 
 #define BMI088_ACCEL_REG_INT_MAP_DATA			0x58
 #define BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY		BIT(2)
+#define BMI088_ACCEL_INT_MAP_DATA_BIT_INT2_DRDY		BIT(6)
 #define BMI088_ACCEL_INT_MAP_DATA_BIT_INT2_FWM		BIT(5)
 
 #define BMI088_ACCEL_REG_INT1_IO_CONF			0x53
@@ -88,6 +90,16 @@ enum bmi088_accel_axis {
 	AXIS_Z,
 };
 
+enum bmi088_accel_int_pin {
+	BMI088_ACCEL_PIN_INT1,
+	BMI088_ACCEL_PIN_INT2,
+};
+
+static const char * const bmi088_accel_int_pin_names[] = {
+	[BMI088_ACCEL_PIN_INT1] = "INT1",
+	[BMI088_ACCEL_PIN_INT2] = "INT2",
+};
+
 static const int bmi088_sample_freqs[] = {
 	12, 500000,
 	25, 0,
@@ -135,6 +147,7 @@ struct bmi088_accel_data {
 		aligned_s64 timestamp;
 	} scan;
 	struct iio_trigger *dready_trig;
+	enum bmi088_accel_int_pin irq_pin;
 	bool dready_trigger_on;
 };
 
@@ -513,22 +526,61 @@ static const unsigned long bmi088_accel_scan_masks[] = {
 static int bmi088_accel_set_new_data_irq(struct bmi088_accel_data *data,
 					 bool status)
 {
+	unsigned int mask;
+
+	/* Map the data ready interrupt to the selected INT1/INT2 pin */
+	mask = (data->irq_pin == BMI088_ACCEL_PIN_INT1) ?
+		BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY :
+		BMI088_ACCEL_INT_MAP_DATA_BIT_INT2_DRDY;
+
 	return regmap_update_bits(data->regmap, BMI088_ACCEL_REG_INT_MAP_DATA,
-				  BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY,
-				  status ?
-				  BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY : 0);
+				  mask, status ? mask : 0);
+}
+
+static int bmi088_accel_get_irq(struct device *dev, int irq,
+				enum bmi088_accel_int_pin *pin)
+{
+	int pin_irq;
+
+	*pin = BMI088_ACCEL_PIN_INT1;
+
+	/*
+	 * Prefer INT1, then INT2.  Without interrupt-names, keep the bus
+	 * IRQ and default to INT1.
+	 */
+	pin_irq = fwnode_irq_get_byname(dev_fwnode(dev), "INT1");
+	if (pin_irq == -EPROBE_DEFER)
+		return pin_irq;
+	if (pin_irq > 0)
+		return pin_irq;
+
+	pin_irq = fwnode_irq_get_byname(dev_fwnode(dev), "INT2");
+	if (pin_irq == -EPROBE_DEFER)
+		return pin_irq;
+	if (pin_irq > 0) {
+		*pin = BMI088_ACCEL_PIN_INT2;
+		return pin_irq;
+	}
+
+	return irq;
 }
 
 static int bmi088_accel_config_irq(struct bmi088_accel_data *data)
 {
-	unsigned int mask;
+	struct device *dev = regmap_get_device(data->regmap);
+	unsigned int reg, mask;
+
+	dev_dbg(dev, "using interrupt pin %s\n",
+		bmi088_accel_int_pin_names[data->irq_pin]);
 
-	/* Enable the INT1 output driver, active high push-pull */
+	reg = (data->irq_pin == BMI088_ACCEL_PIN_INT1) ?
+		BMI088_ACCEL_REG_INT1_IO_CONF : BMI088_ACCEL_REG_INT2_IO_CONF;
+
+	/* Enable the interrupt output driver, active high push-pull */
 	mask = BMI088_ACCEL_INT1_IO_CONF_BIT_ENABLE_OUT |
 	       BMI088_ACCEL_INT1_IO_CONF_BIT_LVL;
 
-	return regmap_update_bits(data->regmap, BMI088_ACCEL_REG_INT1_IO_CONF,
-				  mask, mask);
+	return regmap_update_bits(data->regmap, reg, mask, mask);
 }
 
 static irqreturn_t bmi088_accel_trigger_handler(int irq, void *p)
@@ -606,6 +658,10 @@ static int bmi088_accel_trigger_probe(struct bmi088_accel_data *data,
 	struct device *dev = regmap_get_device(data->regmap);
 	int ret;
 
+	irq = bmi088_accel_get_irq(dev, irq, &data->irq_pin);
+	if (irq < 0)
+		return irq;
+
 	ret = bmi088_accel_config_irq(data);
 	if (ret)
 		return ret;
-- 
2.56.1

