Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400378;
	b=0OIdp5bH0YEeUxDYqAYm5QJtNticQVF0ux1rbLaDTeb8KrYJLq2b8l9fo+rWDit0zNOf
	 Yo8LMpsRMj2rJs0HrG4fDd/2jhEIOj9G9DOOcsXZjbhbB+yheUvJ5hhkQcwIdTD+v4i4U
	 /kkAKCvApVJd8cvgvc1S8JhHtdmVO+4gET2G8GQktidZjT9/gQ2xXBE5dxkhwCAJodKAm
	 l6MSWIoFaTRSmnIx3lkvjuTsbF/Zr/2LFJbtAugq2riFPkNnrYxdI7zqfu/XlxuO2BH8e
	 204zsarOy/wCA4gHI1OHOvaB2+YDHn1PJwecLx4/Djr13U9oZoYpU48N1j7TAtZ7VnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lIEkRfGEltGqYYroaiU8wsCq5WNZeWMRskdm5RyMQ8M=;
	b=rcelpus9bHb3OMLz+uDic1eDuiMkKFFVH/p1S7vy8V51gypiOQon1mBYO03jibPHn+Jr
	 3uZQTQm0pncEhCgSdkXFmHd93e/zT2RbZsh8nzapjPlgzRIImxB8WS4eYEfLBqyg+MQ2Z
	 VF1xFx25c4Glnec+1w1NQ0tpRrdjFlGC9i+jHwJ39+TVo3n+aTr+v3c+C/pr0vPaNfgPF
	 xqJrExUWjWpBc6RMJblZMK+eTWoXgMmgXnZYJy4OhXf4TwpEmcT5/qXLNZ5qsWDex7B9W
	 rPmnQdF3i49zcIzFfito+Efmck8u2gPqd3URBNRgd85osjFc4YqAktf41UIHg9dR5eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2cgZ3o4;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B245606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B245606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2cgZ3o4
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4f4095a7aso18694277b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400377; x=1798005177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lIEkRfGEltGqYYroaiU8wsCq5WNZeWMRskdm5RyMQ8M=;
        b=E2cgZ3o4RXyee22ziCBuG98IhyuJLEI3+LAeL1uVok+YQORgiDPnLBJUEjRdJ0o8/X
         l3NBaT9eiZcs6YqRleHI5zju8nNaiqF8rKF9FfsQKd7JutqRJpYBzqlRJQQ1MP/WFRVT
         VmehhPN7STITx1YYCU8ii3fkgIrEKV1a3H30Ni2+gGAkGkn5D7exkKmt9ITDu6JA1lw8
         snPUW9Q2av9NG6AgnPMKmjkXLmZBmWWyw6BOrniYMSSLRbCvhBTn/5ebXyNF+Iac6yGJ
         me2nbqA9JvPkSjWesdnpSmPd5Cid2e8LtoUPaBX/u4OyT/QkwobX/1nazJsmW7Ebbdq4
         /IRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400377; x=1798005177;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lIEkRfGEltGqYYroaiU8wsCq5WNZeWMRskdm5RyMQ8M=;
        b=G9HIWpE/EyHNeRqy8pp0GBvQR0zpgOpOa4nuLEcaO/UcJ+XEdvCbcHoCJs7sZtQV84
         iI1WH3HJKPPZ64jgjjeLKfJyYHvTC2cLZpoZN/Py3o/Ntbxfb7/wUTjH57t2GnVfisWC
         uqX5jB+araAIUMhyP1cM7nmo9KLkbjWNdqDdcN5UUP12X72CPFcVLXa9DSkR2PT8H12t
         FLRH7sHhkLsM5I7x1Wc5RP1g5lOnKaCRE+J3NNoKFxj0jKg62s6yfxNQj8mrCEV0R+Io
         MqpRyfCd/bqKPLOVeLO2pppnz8Zep9RQZ23ZyBSbMkq/g3R/utt6ECkNSjaA8xUHDNNe
         tM7A==
X-Forwarded-Encrypted: i=1; AL+hErEdIxuypKN0KhDVOxhzD1moD7AwLH8OaydTIXVax0fHavQv9HPtvXXg9ByibO0I5TRW6OF2kfshJU1WZ2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdYeETd55urWhEN5aCyIyoW5k3PRcHe3DdlzAOoOZ2Me1aouY9
	0HWS4XrvGajoexBfQLf5zR08zW43c2EmY4Q3BFP8yX6xO6INw5W8CDXG
X-Gm-Gg: AZFdTZfjjIxid0lzVsX1XKA522QXy3Xuucumu3d8IWxD7y8dnJtekQCyABwqhaCjX70
	buxzSOzddGndt43lOwsP9oIJWItLomQbvg9Ky4MPlJGGkzAd7EHee1LJOnWpYveY0ny/mN/9ske
	l4S23a0N9Wj9wTWP7w1agAIN7cM6w453/yaHv4YVEaOKtnQcFpK4a2ajgoUqvDAdY9byMWLebKc
	ycGPY3u4aOSTKXXbRFyEhLpgA7tcPd8gZodDPyDVFP16yp0EbfWCWdKXBm5ufGG75LCJh/w3tYX
	i12Sc6rwonwasPx72B/2fqkGOqrEgVyy6mEylvyalViMv9LY4JYw85TaZuCrzdT4ymVT96UusrA
	nYBQfYHa58sKJwVxqlzHq4Vz1ICSAtTEQaF+HboXLrIdWtNdUFbG0UYDlToUlqLY7wTBYXUdNji
	oNTzJXIPjFBKpomAVp80TdvNnxTGZ1cNUGwvlMpDkcdgMhHSu88W42E2MmXOXM20hZLDNTyYGbT
	ohR0UZVxrNwfCrq5c58wHaS3GSnjm3/knJA9rPUbiB4tIa+qYtkzUeBckRwhX2CTdi32zuaEPNu
	nk/nbZTIN+VcrBblnCwCbMW3FH6gVGc6uQ==
X-Received: by 2002:a05:690c:a404:20b0:8b2:e27b:95db with SMTP id 00721157ae682-8b7baed0857mr6272157b3.2.1797400377223;
        Tue, 15 Dec 2026 21:52:57 -0800 (PST)
Received: from localhost ([2600:1700:5431:250::3e])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a844da64sm20019547b3.24.2026.12.15.21.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:52:56 -0800 (PST)
From: Chang Yu <marcus.yu.56@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Chang Yu <marcus.yu.56@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iio: light: as7343: add support for configurable gain
Date: Tue, 15 Dec 2026 21:52:53 -0800
Message-ID: <20261216055253.33825-1-marcus.yu.56@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The AS7343 sensor supports 13 gain settings ranging from 0.5x to
2048x, controlled by the AGAIN bits of the CFG1 register. The driver
currently hardcodes the gain to 64x during device setup and does not
expose it to userspace.

Implement IIO_CHAN_INFO_HARDWAREGAIN for reading and writing the gain,
along with the corresponding available attribute listing all supported
values. The gain is calculated as 2^(AGAIN - 1), with AGAIN values
from 0 to 12.

Store the CFG1 register value in the driver's private data so that the
current gain can be reported without issuing an I2C read on each query.

Signed-off-by: Chang Yu <marcus.yu.56@gmail.com>
---
 drivers/iio/light/as7343.c | 164 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 160 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/light/as7343.c b/drivers/iio/light/as7343.c
index aff0cba2239c..5a435893493f 100644
--- a/drivers/iio/light/as7343.c
+++ b/drivers/iio/light/as7343.c
@@ -12,7 +12,7 @@
  *   https://look.ams-osram.com/m/5f2d27fff9a874d2/original/AS7343-14-Channel-Multi-Spectral-Sensor.pdf
  *
  * TODO:
- *   - Support for configurable gain and integration time
+ *   - Support for configurable integration time
  *   - Interrupt support
  *   - Add support for reading the VIS channel
  *   - Flicker detection
@@ -26,6 +26,7 @@
 #include <linux/dev_printk.h>
 #include <linux/err.h>
 #include <linux/i2c.h>
+#include <linux/log2.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -120,6 +121,10 @@
 	{							\
 		.type = IIO_INTENSITY,				\
 		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),	\
+		.info_mask_shared_by_type =			\
+			BIT(IIO_CHAN_INFO_HARDWAREGAIN),	\
+		.info_mask_shared_by_type_available =		\
+			BIT(IIO_CHAN_INFO_HARDWAREGAIN),	\
 		.address = AS7343_DATA_##_chan##_REG,		\
 		.indexed = 1,					\
 		.channel = AS7343_CHAN_IDX_##_chan,		\
@@ -158,9 +163,47 @@ static int as7343_astep_x2780ns(unsigned int n, __le16 *astep)
 	return 0;
 }
 
+struct as7343_gain_entry {
+	int val;
+	int val2;
+};
+
+static const struct as7343_gain_entry as7343_gain_table[] = {
+	[AS7343_CFG1_AGAIN_X0_5]  = {.val = 0,		.val2 = 500000},
+	[AS7343_CFG1_AGAIN_X1]    = {.val = 1,		.val2 = 0},
+	[AS7343_CFG1_AGAIN_X2]    = {.val = 2,		.val2 = 0},
+	[AS7343_CFG1_AGAIN_X4]    = {.val = 4,		.val2 = 0},
+	[AS7343_CFG1_AGAIN_X8]    = {.val = 8,		.val2 = 0},
+	[AS7343_CFG1_AGAIN_X16]   = {.val = 16,		.val2 = 0},
+	[AS7343_CFG1_AGAIN_X32]   = {.val = 32,		.val2 = 0},
+	[AS7343_CFG1_AGAIN_X64]   = {.val = 64,		.val2 = 0},
+	[AS7343_CFG1_AGAIN_X128]  = {.val = 128,	.val2 = 0},
+	[AS7343_CFG1_AGAIN_X256]  = {.val = 256,	.val2 = 0},
+	[AS7343_CFG1_AGAIN_X512]  = {.val = 512,	.val2 = 0},
+	[AS7343_CFG1_AGAIN_X1024] = {.val = 1024,	.val2 = 0},
+	[AS7343_CFG1_AGAIN_X2048] = {.val = 2048,	.val2 = 0},
+};
+
+/*
+ * Gain is calculated as 2^(AGAIN - 1).
+ * AGAIN must be between 0 and 12, inclusive. Note this implies that when AGAIN
+ * is 0, gain is 2^(0-1) = 0.5, as shown by the table above.
+ */
+static int as7343_gain(u8 again, int *val, int *val2)
+{
+	if (again >= ARRAY_SIZE(as7343_gain_table))
+		return -EINVAL;
+
+	const struct as7343_gain_entry *entry = &as7343_gain_table[again];
+	*val = entry->val;
+	*val2 = entry->val2;
+	return 0;
+}
+
 struct as7343_data {
 	struct regmap *regmap;
-	/* Ensures reads don't stomp on each other */
+	u8 cfg1;
+	/* Ensures reads and writes don't stomp on each other */
 	struct mutex mutex;
 };
 
@@ -208,11 +251,89 @@ static int as7343_read_raw(struct iio_dev *indio_dev,
 		return IIO_VAL_INT;
 	}
 
+	case IIO_CHAN_INFO_HARDWAREGAIN: {
+		ret = as7343_gain(FIELD_GET(AS7343_CFG1_AGAIN, data->cfg1),
+				  val, val2);
+		if (ret)
+			return ret;
+
+		return IIO_VAL_INT_PLUS_MICRO;
+	}
+
 	default:
 		return -EINVAL;
 	}
 }
 
+static int as7343_write_config(struct as7343_data *data, struct regmap *map,
+			       int val, int val2, long mask)
+{
+	switch (mask) {
+	case IIO_CHAN_INFO_HARDWAREGAIN: {
+		const struct as7343_gain_entry *entry;
+		u8 reg_val;
+
+		if (val < 0 || (val != 0 && !is_power_of_2(val)))
+			return -EINVAL;
+
+		/*
+		 * Gain is calculated as 2^(AGAIN - 1).
+		 * Therefore AGAIN is log2(gain) + 1.
+		 */
+		if (val == 0)
+			reg_val = AS7343_CFG1_AGAIN_X0_5;
+		else
+			reg_val = ilog2(val) + 1;
+		if (reg_val >= ARRAY_SIZE(as7343_gain_table))
+			return -EINVAL;
+
+		entry = &as7343_gain_table[reg_val];
+		if (entry->val != val || entry->val2 != val2)
+			return -EINVAL;
+
+		data->cfg1 &= ~AS7343_CFG1_AGAIN;
+		data->cfg1 |= FIELD_PREP(AS7343_CFG1_AGAIN, reg_val);
+		return regmap_update_bits(map,
+					  AS7343_CFG1_REG, AS7343_CFG1_AGAIN,
+					  data->cfg1);
+	}
+
+	default:
+		return -EINVAL;
+	}
+}
+
+static int as7343_write_raw(struct iio_dev *indio_dev,
+			    struct iio_chan_spec const *chan,
+			    int val, int val2, long mask)
+{
+	struct as7343_data *data = iio_priv(indio_dev);
+	struct regmap *map = data->regmap;
+	struct device *dev = regmap_get_device(map);
+	int write_ret;
+	int ret;
+
+	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(dev, pm);
+	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (ret)
+		return ret;
+
+	guard(mutex)(&data->mutex);
+
+	// Must enter IDLE state before configuration.
+	ret = regmap_clear_bits(map, AS7343_ENABLE_REG, AS7343_ENABLE_SP_EN);
+	if (ret)
+		return ret;
+
+	write_ret = as7343_write_config(data, map, val, val2, mask);
+
+	ret = regmap_set_bits(map, AS7343_ENABLE_REG, AS7343_ENABLE_SP_EN);
+	if (ret)
+		return ret;
+
+	return write_ret;
+}
+
 /*
  * Channel names and wavelength ranges as defined in the datasheet
  * (Figure 7, "AS7343 Optical Channel Summary"). Values are the
@@ -260,9 +381,44 @@ static int as7343_read_label(struct iio_dev *indio_dev,
 	return sysfs_emit(label, "%s\n", as7343_channel_labels[channel]);
 }
 
+static const int as7343_gain_avail[] = {
+	0, 500000,	/* 0.5x */
+	1, 0,		/* 1x */
+	2, 0,		/* 2x */
+	4, 0,		/* 4x */
+	8, 0,		/* 8x */
+	16, 0,		/* 16x */
+	32, 0,		/* 32x */
+	64, 0,		/* 64x */
+	128, 0,		/* 128x */
+	256, 0,		/* 256x */
+	512, 0,		/* 512x */
+	1024, 0,	/* 1024x */
+	2048, 0,	/* 2048x */
+};
+
+static int as7343_read_avail(struct iio_dev *indio_dev,
+			     struct iio_chan_spec const *chan,
+			     const int **vals, int *type, int *length,
+			     long mask)
+{
+	switch (mask) {
+	case IIO_CHAN_INFO_HARDWAREGAIN:
+		*length = ARRAY_SIZE(as7343_gain_avail);
+		*vals = as7343_gain_avail;
+		*type = IIO_VAL_INT_PLUS_MICRO;
+		return IIO_AVAIL_LIST;
+
+	default:
+		return -EINVAL;
+	}
+}
+
 static const struct iio_info as7343_info = {
 	.read_raw = as7343_read_raw,
 	.read_label = as7343_read_label,
+	.read_avail = as7343_read_avail,
+	.write_raw = as7343_write_raw,
 };
 
 static const struct regmap_range as7343_volatile_ranges[] = {
@@ -356,9 +512,9 @@ static int as7343_setup_device(struct device *dev, struct as7343_data *data)
 	if (ret)
 		return ret;
 
+	data->cfg1 = FIELD_PREP(AS7343_CFG1_AGAIN, AS7343_CFG1_AGAIN_X64);
 	return regmap_update_bits(map, AS7343_CFG1_REG, AS7343_CFG1_AGAIN,
-				  FIELD_PREP(AS7343_CFG1_AGAIN,
-					     AS7343_CFG1_AGAIN_X64));
+				  data->cfg1);
 }
 
 static int as7343_suspend(struct device *dev)
-- 
2.56.1

