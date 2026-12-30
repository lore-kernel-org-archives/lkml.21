Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619077;
	b=lN5cnYIp6HSlpB0HP5usv8JtblBcQLiJUxE8iydImoAbdC/FQW0ngQL+RgFSVV4Bu2t6
	 PpKqabAr3B9mpCbHQ1W75yl5NXKxn4KIDJhX39CeE4xqrOzOZDWBh7i9q0l/iXEuBEocc
	 vWzdSF1qnLrJHvPN+I+7W72ZMODLppFzkSFU3tVmnx2pWIHjJOdte4Km6/DxYCkz1TbHc
	 WUg+ojZgPoyzm1+059/m/LD1WuOx/PR31JQVpE6BNp50hk/WrrORkyovt/F7VwJm6oid0
	 0CnbPty3Xb4xXyw3sZ7lZhJ5ib0+lesVwI9CCkvayQ/6eiGQ5ckNHzd0nufk+Om4KVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6mlHx36ma5kcrqPJ0UNbSlzCsKYZqWyZ6l2jzzUiLU4=;
	b=Is6sPcRtLsCOVGlGFxzoPK9U5FtJaX2jIWaSXGvB/CFVwqCSyxeVR/ESQITSUGCTk3fP
	 zMZg2B0bzwG2eN9T4mxx4ZhxHb6Adxpc7q2DfKqDbtl6EFW7mG8ZXr5UwiYMQB4ptfGRU
	 gXyUBXyJT7u3ueqTvOEwhFdw6yfKCpJP8q8DHOFix/p1DGEg56DKHNBw8pu/GkKpYFpy6
	 0AEfas0jc8saAZ02nQGTxEX0/7gWoFjx1haxCcLIMZovAM0coGQfjB7h8GARXlsYxEfas
	 wLBbcuG08+dI6Zcg0Blacxt0VnSyzmNKkBBpX2HjirOdweaacmx4w17rOPDRgcrtB4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGRO88dw;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA957606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA957606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGRO88dw
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f59f770a06so39710535ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619076; x=1799223876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6mlHx36ma5kcrqPJ0UNbSlzCsKYZqWyZ6l2jzzUiLU4=;
        b=aGRO88dwITi83wZJVwZxXCRdbqtQaDw7SX4b5935ZwmH6JrIEK46db+Et2OBX3evM0
         Ikqccff++yjkK29Stwys8ZZi5HOOR32QsB7vqkNx9/n17bywW0knFmrbBJ7NPtxyMCGq
         PkHLWVQzld/HCx+LWZ7Sm6aFdq2J4QAJdCQbfZj9LzJUX+zgBkX+jFFffjuUo3OHzmgP
         SJ5Uqfbw8YbQbDPHjTVreeblRiZ8JwCKL+kHS+FDCQwQz/dFQ0cHJIrtbE4j0KaY27O2
         jG5+flXT7km9c2fJa0rQ8IMyrhGZWUbaei37NAdzlTylJag8MXVAVHOodBT5nEf6YLbe
         xIYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619076; x=1799223876;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6mlHx36ma5kcrqPJ0UNbSlzCsKYZqWyZ6l2jzzUiLU4=;
        b=z+igb8sjAcLKd3dQ65P2quMUVjEv7YXPRiTbQXuSUhoDhiRPeO+CpRDZJ7jIGDReRu
         wBOKmTMaici4nDOCjy5+zLyj+VX9yqZAGyMzECCuhunW+Vm97XNBM/jpB2hbqu1OranB
         fYQHW2BVGw5wp111aCzD/znawef/RTCXiYhIR6rnU8YHRvYz/vY+SkcqGMiAlrum91aE
         6AGR+3ybCuMakqBjo0nIlJMrmERZWQlgO5nfMAtACKwRf+37nqDtH7FqpFwQ2eDsxyh/
         pHvVG2ExGXQJEshVU1BaCyg3bRNSe7sgSfvIq7l5oHRXIIvXuJb8KZ/BNHIucFyN0iLD
         gKKA==
X-Forwarded-Encrypted: i=1; AL+hErFCas6mtKkrqHtBW5GZk2bW1JhWSKQRNo2gUGcI+qSwGBJURscLI0W3mu3nyQsg53P2JapJKkvrosJrdXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAiwav5r5Y10kYb3dSEotgdl4UP4wUn+nTWoz8anqB+roitXAK
	HA3c+gVtekBE50g6P2+AKcVlkjrdMhDRgut1evQDQnr4nEf0uiMrcUY7
X-Gm-Gg: AZFdTZca+gH9y5UrKUOJjmRhZqdrh3m1h+D5WNwUw88lLuy2Icq3bm8uvDAMk7rZvBZ
	OUXffTCrBvNxLwITyN9LbS3p/Ne+FBYPp5zIz07EfnbpUxzs+uOXViEnp8u63qSS2mVjjzcSpa9
	bG9Q/pBP5prHkpMsmrTjXdX01pSl1m2yiLCN9XSTU08szHiKmf5jCjlNKZp2XfTbpYsHZdYBR+g
	NES0RZbVS9fQsH1GNjBQBjfX7+NetAOG0SibaOecEvB41xcNu5t/SVAYE97XX2KOdc07lVeB3h1
	eR/iq/dmUbesnGLxv5XG9Flt/6euMfidSCn2ITr/+3GdfBkDWr1sfCT5tEhNnYnlgIUrNPzRxLM
	lKwx0AgzGXlYfhkEWMW5Cq6KUxWYsnPLcSNz2sC6LyHUISBAPR0gguLu1Ydir5GwFUolEIFG+4a
	dbEYdxD9j5jKNn6v7wNb97xEm6GvL8+AZ4iUEEs+32+1zPV13mcIRGd2yjUaqwN8ksIxnXmPpQg
	+0o4ukuBgD+HuiaFTtN00WNGpw3GVWWTQ+W3Nm6+KiMGHlAvbpoQ3mtWcSEzEtme++RSUUC+KQS
	EczIHMkmP4oDNYUPteZ8HaQzwUV/CJcYF1DempuFCW1/O4W9MnkIInslL1AQCR+MaBNrVUrFMdL
	Ig8qyG/tP59Byi2KVH6/kfg==
X-Received: by 2002:a17:903:94b:b0:2f7:672d:bc79 with SMTP id d9443c01a7336-2f77210e773mr178884775ad.15.1798619075889;
        Wed, 30 Dec 2026 00:24:35 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:35 -0800 (PST)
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
Subject: [PATCH 04/12] iio: accel: bmi088: add data-ready trigger support
Date: Wed, 30 Dec 2026 16:23:25 +0800
Message-ID: <20261230082334.1664618-5-jerrysteve1101@gmail.com>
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

The BMI088 accelerometer driver only supported direct sysfs reads,
which prevents using the sensor with a triggered IIO buffer.  Add a
data-ready trigger and a triggered buffer so samples can be captured at
the sensor output data rate.

The data-ready interrupt is mapped to INT1 and the pin is configured as
an active-high push-pull output.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/accel/bmi088-accel-core.c | 174 +++++++++++++++++++++++++-
 1 file changed, 173 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bmi088-accel-core.c
index 995eaba4784a..ea4c4acc5eed 100644
--- a/drivers/iio/accel/bmi088-accel-core.c
+++ b/drivers/iio/accel/bmi088-accel-core.c
@@ -11,7 +11,11 @@
 #include <linux/bitfield.h>
 #include <linux/delay.h>
 #include <linux/iio/iio.h>
+#include <linux/iio/buffer.h>
 #include <linux/iio/sysfs.h>
+#include <linux/iio/trigger.h>
+#include <linux/iio/trigger_consumer.h>
+#include <linux/iio/triggered_buffer.h>
 #include <linux/interrupt.h>
 #include <linux/module.h>
 #include <linux/pm.h>
@@ -126,6 +130,12 @@ struct bmi088_accel_data {
 	struct regmap *regmap;
 	const struct bmi088_accel_chip_info *chip_info;
 	u8 buffer[2] __aligned(IIO_DMA_MINALIGN); /* shared DMA safe buffer */
+	struct {
+		__le16 chans[3];
+		aligned_s64 timestamp;
+	} scan;
+	struct iio_trigger *dready_trig;
+	bool dready_trigger_on;
 };
 
 static const struct regmap_range bmi088_volatile_ranges[] = {
@@ -443,6 +453,12 @@ static int bmi088_accel_write_raw(struct iio_dev *indio_dev,
 	.info_mask_shared_by_type_available = BIT(IIO_CHAN_INFO_SAMP_FREQ) | \
 				BIT(IIO_CHAN_INFO_SCALE), \
 	.scan_index = AXIS_##_axis, \
+	.scan_type = { \
+		.sign = 's', \
+		.realbits = 16, \
+		.storagebits = 16, \
+		.endianness = IIO_LE, \
+	}, \
 }
 
 static const struct iio_chan_spec bmi088_accel_channels[] = {
@@ -494,6 +510,133 @@ static const unsigned long bmi088_accel_scan_masks[] = {
 	0
 };
 
+static int bmi088_accel_set_new_data_irq(struct bmi088_accel_data *data,
+					 bool status)
+{
+	return regmap_update_bits(data->regmap, BMI088_ACCEL_REG_INT_MAP_DATA,
+				  BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY,
+				  status ?
+				  BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY : 0);
+}
+
+static int bmi088_accel_config_irq(struct bmi088_accel_data *data)
+{
+	unsigned int mask;
+
+	/* Enable the INT1 output driver, active high push-pull */
+	mask = BMI088_ACCEL_INT1_IO_CONF_BIT_ENABLE_OUT |
+	       BMI088_ACCEL_INT1_IO_CONF_BIT_LVL;
+
+	return regmap_update_bits(data->regmap, BMI088_ACCEL_REG_INT1_IO_CONF,
+				  mask, mask);
+}
+
+static irqreturn_t bmi088_accel_trigger_handler(int irq, void *p)
+{
+	struct iio_poll_func *pf = p;
+	struct iio_dev *indio_dev = pf->indio_dev;
+	struct bmi088_accel_data *data = iio_priv(indio_dev);
+	int ret;
+
+	ret = regmap_bulk_read(data->regmap, BMI088_ACCEL_REG_XOUT_L,
+			       data->scan.chans, sizeof(data->scan.chans));
+	if (ret)
+		goto out;
+
+	iio_push_to_buffers_with_ts(indio_dev, &data->scan,
+				    sizeof(data->scan), pf->timestamp);
+
+out:
+	iio_trigger_notify_done(indio_dev->trig);
+
+	return IRQ_HANDLED;
+}
+
+static int bmi088_accel_data_rdy_trigger_set_state(struct iio_trigger *trig,
+						   bool state)
+{
+	struct iio_dev *indio_dev = iio_trigger_get_drvdata(trig);
+	struct bmi088_accel_data *data = iio_priv(indio_dev);
+	struct device *dev = regmap_get_device(data->regmap);
+	int ret;
+
+	if (state) {
+		ret = pm_runtime_resume_and_get(dev);
+		if (ret)
+			return ret;
+	}
+
+	ret = bmi088_accel_set_new_data_irq(data, state);
+	if (ret) {
+		if (state) {
+			pm_runtime_mark_last_busy(dev);
+			pm_runtime_put_autosuspend(dev);
+		}
+		return ret;
+	}
+
+	data->dready_trigger_on = state;
+
+	if (!state) {
+		pm_runtime_mark_last_busy(dev);
+		pm_runtime_put_autosuspend(dev);
+	}
+
+	return 0;
+}
+
+static const struct iio_trigger_ops bmi088_accel_trigger_ops = {
+	.set_trigger_state = bmi088_accel_data_rdy_trigger_set_state,
+};
+
+static irqreturn_t bmi088_accel_data_rdy_trig_poll(int irq, void *private)
+{
+	struct iio_dev *indio_dev = private;
+	struct bmi088_accel_data *data = iio_priv(indio_dev);
+
+	if (data->dready_trigger_on)
+		iio_trigger_poll(data->dready_trig);
+
+	return IRQ_HANDLED;
+}
+
+static int bmi088_accel_trigger_probe(struct bmi088_accel_data *data,
+				      struct iio_dev *indio_dev, int irq)
+{
+	struct device *dev = regmap_get_device(data->regmap);
+	int ret;
+
+	ret = bmi088_accel_config_irq(data);
+	if (ret)
+		return ret;
+
+	ret = devm_request_irq(dev, irq,
+			       bmi088_accel_data_rdy_trig_poll,
+			       IRQF_TRIGGER_RISING,
+			       "bmi088_accel_event",
+			       indio_dev);
+	if (ret)
+		return ret;
+
+	data->dready_trig = devm_iio_trigger_alloc(dev,
+						   "%s-dev%d",
+						   indio_dev->name,
+						   iio_device_id(indio_dev));
+	if (!data->dready_trig)
+		return -ENOMEM;
+
+	data->dready_trig->dev.parent = dev;
+	data->dready_trig->ops = &bmi088_accel_trigger_ops;
+	iio_trigger_set_drvdata(data->dready_trig, indio_dev);
+	ret = iio_trigger_register(data->dready_trig);
+	if (ret)
+		return ret;
+
+	indio_dev->trig = iio_trigger_get(data->dready_trig);
+
+	return 0;
+}
+
 static int bmi088_accel_chip_init(struct bmi088_accel_data *data, enum bmi_device_type type)
 {
 	struct device *dev = regmap_get_device(data->regmap);
@@ -579,14 +722,38 @@ int bmi088_accel_core_probe(struct device *dev, struct regmap *regmap,
 	pm_runtime_use_autosuspend(dev);
 	pm_runtime_put(dev);
 
+	if (irq > 0) {
+		ret = bmi088_accel_trigger_probe(data, indio_dev, irq);
+		if (ret)
+			goto err_pm_cleanup;
+	}
+
+	ret = iio_triggered_buffer_setup(indio_dev,
+					 iio_pollfunc_store_time,
+					 bmi088_accel_trigger_handler,
+					 NULL);
+	if (ret) {
+		dev_err(dev, "Failed to setup triggered buffer\n");
+		goto err_trigger_unregister;
+	}
+
 	ret = iio_device_register(indio_dev);
 	if (ret) {
 		dev_err(dev, "Unable to register iio device\n");
-		goto err_pm_cleanup;
+		goto err_buffer_cleanup;
 	}
 
 	return 0;
 
+err_buffer_cleanup:
+	iio_triggered_buffer_cleanup(indio_dev);
+err_trigger_unregister:
+	if (indio_dev->trig) {
+		iio_trigger_put(indio_dev->trig);
+		indio_dev->trig = NULL;
+	}
+	if (data->dready_trig)
+		iio_trigger_unregister(data->dready_trig);
 err_pm_cleanup:
 	pm_runtime_dont_use_autosuspend(dev);
 	pm_runtime_disable(dev);
@@ -602,6 +769,11 @@ void bmi088_accel_core_remove(struct device *dev)
 
 	iio_device_unregister(indio_dev);
 
+	iio_triggered_buffer_cleanup(indio_dev);
+
+	if (data->dready_trig)
+		iio_trigger_unregister(data->dready_trig);
+
 	pm_runtime_disable(dev);
 	pm_runtime_set_suspended(dev);
 	bmi088_accel_power_down(data);
-- 
2.56.1

