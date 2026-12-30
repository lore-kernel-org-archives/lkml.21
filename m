Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619111;
	b=k7y5niunLcvgwGnPA1CJX7Ge0FLLnyelyAdB/MgHRzs5XwvGuprrsptZdjoCEQyYwmHc
	 rCEKjacyGZCgS2PTx7eBrAnCEK282uKBO6OQnYaxL2a4u47me2NN3JX0G2QL4KD13fPE2
	 en3jaUR0yMB/kIfMQ9UVqXRAQU2UkTVx9fuUIH0X20hrSrBCrzOwNv8gju+Eh0CHLJAr4
	 IwGt1RJuMBaXY4iJKNUcKtj1jFVpgp9CQ0542C3etXQwD/MV4anCdPtkrk+hJhd+fInsx
	 A7pY4nHGCb6QN7GFcluCCWnSFN4t6DEfiw3tpKI1KYXf1EATRYWIltyTUbcDiOWkJTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AwX3RGlWtO/8zqNVrdBbrPhnGpMOveV9mwrVtN8okfA=;
	b=rji5JSYCU8yWbQjQS5obGLo9oHF5h5pwElhSjedjXfztWt3jdM1j/rkn0IhkGQJlJiVe
	 83Z2TqXtQhgfog6iJ3UrBf7u48anx72prn5mPCyOhYL1EOS4E0ZeEMib4Y6lmtFlM92jW
	 KOQ2hT5wLHw6G5bZ+VGrvuSbkMg0fyt/929jeXNNN8NcUYhT4J6KDg29o2Lul0jp0N1Ox
	 DoHEZDcWM2gGwb8TNE0OQfuKrmIXrrnw+s2CV4Z6QxQCcmZbUawTSYmbnhPcEedxdA340
	 KYMJytWNdjS7jojwRXSkHx67tHPABppbaYfyPMvsUXkYouCgP34265gaxWICyVf3aEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EH97L/68";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF9D606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF9D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EH97L/68
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f5a03b2257so42834355ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619111; x=1799223911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwX3RGlWtO/8zqNVrdBbrPhnGpMOveV9mwrVtN8okfA=;
        b=EH97L/68OmdMcgOcmq8bWpVTEGDrDTInnSjTGTBvCW8ssl3j8tVbQb6yvHMxcti4gW
         UqBonKDzVzaY2ULdhcKz2bMhnAcE4pqX6kC+EbEf6NZ9Fhkm91aZaT9tsYKNGiTu+T0Q
         21GIIcbAl+o8irGjYDzjtldMmAyK75bHgYBziX9zq49lEheLvMGwQTYeVrEYaiLPfjuT
         /MN42bU854vGVk4jI6/HdF3yQ5tbMuWQ/xxqziOQlafMwd2WsYVTSNga27NscvSoKC+B
         mED6f6pqoB366C4BCMHRLPtC46oR08nuhiveIOaGYJSEG950uAXaeb2AxzieoD5owZbz
         CYoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619111; x=1799223911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AwX3RGlWtO/8zqNVrdBbrPhnGpMOveV9mwrVtN8okfA=;
        b=1qH5yra0UF2HbTqGCCSjTuSlQhv4c9qu0R9CluAi1J5/xGs5T5PKqw79Nwx58RvJlj
         WNLSbJazJU7cE3rcPPWpoYquFO/dcfVXlqWx5hGEYIlcm6YfWZ6VIlQd+wlGSL2Usxph
         r8r0rvcn/f+MWbCvBaDO4ahsiajYFDDXtSvFYA5/rOuKBBp8l8+hJdsUH7j+Df45a/pc
         G1ckeDNENavyjEr1LY0Fj2d+nzSuyN5uB/kRGppiIUDfH3LV9ElBuAoCG4NEMzy+nxRW
         1HS0bUvHM98O+zgIcDN03NWYYRmjXU297QBY++FpXo6UwPmi8407Ms5hL/wTkblYxha3
         9mFg==
X-Forwarded-Encrypted: i=1; AL+hErGWbFh8IFq9yNtyHztSwdxm+5W9dtIGEbq0OvmAtXp8guInJVktFwoHsemFDDYM03hEjKSrleW8QySxVpU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM25rs5w16Ktl12h0X8u2v9LFBJcVIEhmVbOegxhnz+FoTOBjX
	Ph+C6svFFqb+l5HNTqtiOlm88Jc8oTi2akVzkzg1Blf1B8lLopjSk80S
X-Gm-Gg: AZFdTZdkRhoo2hX2iok2VMEZEiAPOyE4gi5hA7XgDOj55tvAWvta5dUoUbFsp8Me/GU
	HjcYF6bj1LdOwE94zVfWYP/ClNh3Ka8T6GKzybxCyy77zZ1gBK/OXKVw+06lM/Y70shMoAFjUKF
	IbpirwV0If+628xYVwAOxjRuKe3ACnxC+ru+aO9slitX3zSy8bf6xvmhDNPcpq72rb5fYevQowu
	3nX2UxbwBKA2Ozh1c6qAp0kgM5f/nVGtqy9ulBeYxsamF6IWxPNQq7G9TZ9KP3wbvXRQfWeEM6M
	0/b5VTRcsk01vLPvt+/ay5LEY1K6K90wrvl0/VHxr74dUQ5kH0n0NC+wMHPKja37lL//Guk9tyJ
	c0HPXGvqrHiRNCOUt8xbi9m6X0bxT4uTuVV2lEpWngsADRU51S2ijPHHc8YZKDHWTMzMKKLkVB2
	26YKPfcBuh3wsq/SD0KdxOR37HoVNxrly5EC+DRTHdxrMGPaNmhuf9JF8bBxzeh9pR13Lkerrx7
	M4dKMopel/nDCqmBDabmy4sKhfD+EGetQSQ2EF7PWxVKkgFw0bvYkkJ1F1Vsz3IJddPieUUjPrt
	ikbJnXaA5EggeyOIdPmkSKhcXXiRKRdK2t107CR1XcfcpH6NgwPzes6CR+YAv10+Pkn0GUtkLD9
	NY6RBaKUibqdKaa1TyoEijg==
X-Received: by 2002:a17:902:fc85:b0:2ef:cf8a:622f with SMTP id d9443c01a7336-2f7722ff482mr251905865ad.17.1798619110866;
        Wed, 30 Dec 2026 00:25:10 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:25:10 -0800 (PST)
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
Subject: [PATCH 11/12] iio: gyro: bmg160: add INT1/INT2 interrupt pin support
Date: Wed, 30 Dec 2026 16:23:32 +0800
Message-ID: <20261230082334.1664618-12-jerrysteve1101@gmail.com>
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

The BMG160 can route its interrupt sources to INT1 or INT2, and boards
may wire either pin.  The driver only configured and mapped INT1, so a
board using INT2 would not receive interrupts.

Select the wired pin through interrupt-names, defaulting to INT1, and
configure and map the matching pin.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/gyro/bmg160_core.c | 127 +++++++++++++++++++++++++++------
 1 file changed, 107 insertions(+), 20 deletions(-)

diff --git a/drivers/iio/gyro/bmg160_core.c b/drivers/iio/gyro/bmg160_core.c
index cb2c9393aa46..8686d748b1e4 100644
--- a/drivers/iio/gyro/bmg160_core.c
+++ b/drivers/iio/gyro/bmg160_core.c
@@ -10,6 +10,7 @@
 #include <linux/slab.h>
 #include <linux/pm.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
 #include <linux/iio/buffer.h>
@@ -46,10 +47,14 @@
 #define BMG160_GYRO_RESET_VAL		0xb6
 
 #define BMG160_REG_INT_MAP_0		0x17
-#define BMG160_INT_MAP_0_BIT_ANY	BIT(1)
+#define BMG160_INT_MAP_0_BIT_INT1_ANY	BIT(1)
 
 #define BMG160_REG_INT_MAP_1		0x18
-#define BMG160_INT_MAP_1_BIT_NEW_DATA	BIT(0)
+#define BMG160_INT_MAP_1_BIT_INT1_NEW_DATA	BIT(0)
+#define BMG160_INT_MAP_1_BIT_INT2_NEW_DATA	BIT(7)
+
+#define BMG160_REG_INT_MAP_2		0x19
+#define BMG160_INT_MAP_2_BIT_INT2_ANY	BIT(1)
 
 #define BMG160_REG_INT_RST_LATCH	0x21
 #define BMG160_INT_MODE_LATCH_RESET	0x80
@@ -60,7 +65,10 @@
 #define BMG160_DATA_ENABLE_INT		BIT(7)
 
 #define BMG160_REG_INT_EN_1		0x16
-#define BMG160_INT1_BIT_OD		BIT(1)
+#define BMG160_INT1_LVL			BIT(0)
+#define BMG160_INT1_OD			BIT(1)
+#define BMG160_INT2_LVL			BIT(2)
+#define BMG160_INT2_OD			BIT(3)
 
 #define BMG160_REG_XOUT_L		0x02
 #define BMG160_AXIS_TO_REG(axis)	(BMG160_REG_XOUT_L + (axis * 2))
@@ -88,6 +96,16 @@
 
 #define BMG160_AUTO_SUSPEND_DELAY_MS	2000
 
+enum bmg160_int_pin {
+	BMG160_PIN_INT1,
+	BMG160_PIN_INT2,
+};
+
+static const char * const bmg160_int_pin_names[] = {
+	[BMG160_PIN_INT1] = "INT1",
+	[BMG160_PIN_INT2] = "INT2",
+};
+
 struct bmg160_data {
 	struct regmap *regmap;
 	struct iio_trigger *dready_trig;
@@ -104,6 +122,7 @@ struct bmg160_data {
 	int slope_thres;
 	bool dready_trigger_on;
 	bool motion_trigger_on;
+	enum bmg160_int_pin int_pin;
 };
 
 enum bmg160_axis {
@@ -292,14 +311,6 @@ static int bmg160_chip_init(struct bmg160_data *data)
 	}
 	data->slope_thres = val;
 
-	/* Set default interrupt mode */
-	ret = regmap_clear_bits(data->regmap, BMG160_REG_INT_EN_1,
-				BMG160_INT1_BIT_OD);
-	if (ret < 0) {
-		dev_err(dev, "Error updating bits in reg_int_en_1\n");
-		return ret;
-	}
-
 	ret = regmap_write(data->regmap, BMG160_REG_INT_RST_LATCH,
 			   BMG160_INT_MODE_LATCH_INT |
 			   BMG160_INT_MODE_LATCH_RESET);
@@ -337,14 +348,21 @@ static int bmg160_setup_any_motion_interrupt(struct bmg160_data *data,
 					     bool status)
 {
 	struct device *dev = regmap_get_device(data->regmap);
+	unsigned int reg, mask;
 	int ret;
 
-	/* Enable/Disable INT_MAP0 mapping */
-	ret = regmap_update_bits(data->regmap, BMG160_REG_INT_MAP_0,
-				 BMG160_INT_MAP_0_BIT_ANY,
-				 (status ? BMG160_INT_MAP_0_BIT_ANY : 0));
+	if (data->int_pin == BMG160_PIN_INT2) {
+		reg = BMG160_REG_INT_MAP_2;
+		mask = BMG160_INT_MAP_2_BIT_INT2_ANY;
+	} else {
+		reg = BMG160_REG_INT_MAP_0;
+		mask = BMG160_INT_MAP_0_BIT_INT1_ANY;
+	}
+
+	/* Enable/Disable any-motion interrupt mapping */
+	ret = regmap_update_bits(data->regmap, reg, mask, status ? mask : 0);
 	if (ret < 0) {
-		dev_err(dev, "Error updating bits reg_int_map0\n");
+		dev_err(dev, "Error updating any-motion interrupt mapping\n");
 		return ret;
 	}
 
@@ -401,14 +419,18 @@ static int bmg160_setup_new_data_interrupt(struct bmg160_data *data,
 					   bool status)
 {
 	struct device *dev = regmap_get_device(data->regmap);
+	unsigned int mask;
 	int ret;
 
-	/* Enable/Disable INT_MAP1 mapping */
+	mask = data->int_pin == BMG160_PIN_INT2 ?
+	       BMG160_INT_MAP_1_BIT_INT2_NEW_DATA :
+	       BMG160_INT_MAP_1_BIT_INT1_NEW_DATA;
+
+	/* Enable/Disable new-data interrupt mapping */
 	ret = regmap_update_bits(data->regmap, BMG160_REG_INT_MAP_1,
-				 BMG160_INT_MAP_1_BIT_NEW_DATA,
-				 (status ? BMG160_INT_MAP_1_BIT_NEW_DATA : 0));
+				 mask, status ? mask : 0);
 	if (ret < 0) {
-		dev_err(dev, "Error updating bits in reg_int_map1\n");
+		dev_err(dev, "Error updating new-data interrupt mapping\n");
 		return ret;
 	}
 
@@ -1058,12 +1080,77 @@ static const struct iio_buffer_setup_ops bmg160_buffer_setup_ops = {
 	.postdisable = bmg160_buffer_postdisable,
 };
 
+static int bmg160_get_irq(struct device *dev, int irq,
+			  enum bmg160_int_pin *pin)
+{
+	int pin_irq;
+
+	*pin = BMG160_PIN_INT1;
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
+		*pin = BMG160_PIN_INT2;
+		return pin_irq;
+	}
+
+	return irq;
+}
+
+static int bmg160_config_int_pin(struct bmg160_data *data,
+				 bool irq_active_high, bool irq_open_drain)
+{
+	struct device *dev = regmap_get_device(data->regmap);
+	unsigned int lvl, od, mask, val;
+	int ret;
+
+	dev_dbg(dev, "using interrupt pin %s\n",
+		bmg160_int_pin_names[data->int_pin]);
+
+	if (data->int_pin == BMG160_PIN_INT2) {
+		lvl = BMG160_INT2_LVL;
+		od = BMG160_INT2_OD;
+	} else {
+		lvl = BMG160_INT1_LVL;
+		od = BMG160_INT1_OD;
+	}
+
+	mask = lvl | od;
+	val = (irq_active_high ? lvl : 0) | (irq_open_drain ? od : 0);
+
+	ret = regmap_update_bits(data->regmap, BMG160_REG_INT_EN_1,
+				 mask, val);
+	if (ret < 0)
+		dev_err(dev, "Error updating bits in reg_int_en_1\n");
+
+	return ret;
+}
+
 static int bmg160_trigger_probe(struct bmg160_data *data, int irq)
 {
 	struct device *dev = regmap_get_device(data->regmap);
 	struct iio_dev *indio_dev = dev_get_drvdata(dev);
 	int ret;
 
+	irq = bmg160_get_irq(dev, irq, &data->int_pin);
+	if (irq < 0)
+		return irq;
+
+	ret = bmg160_config_int_pin(data, true, false);
+	if (ret < 0)
+		return ret;
+
 	ret = devm_request_threaded_irq(dev, irq,
 					bmg160_data_rdy_trig_poll,
 					bmg160_event_handler,
-- 
2.56.1

