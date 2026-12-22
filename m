Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797912166;
	b=0Uxh4doFeVmKvAjh0ReR39RAS9dN2cbMShi60e8xcDK2xHf8/WDVIDHgw/1mRpfR8J/j
	 QoxWqPL7Y+naomrwnFZFYqagFi6Hjga+wXJ6sfGMMhwxvejUihtbO3oaAJaZac0gubXqx
	 ZM8RUYcOS45aIVUZs02TJpP7fFMu+4LEzHye7bON3hm7hpEFW8bhTM87V2HKl4ntwhnd1
	 VQ+3rP774jfradTV0C+H8Gjhda20OOz8Y+a5pgweo7JvTDz2NfLvemmFMIJhFK76geWt3
	 D15qs5FpSoNHVJwl9LDjAnNiVJlHviOEnlvLMkHIovmHItFa60lhLjLMdvEvBu/ZrmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GIUHYcpOHL3eYbqi+a1q1YbJbGGb2k3foByDhxeySxQ=;
	b=NEkLSox8psz8XjmwJ6lRH4mSFOpc/F1T8sMSMSHUCSpb+VbWUVMFmwPTHeeO1QrdZtSK
	 Y7FIMHFg2ASm98AKHvEeUN2+5kRsPxutVRmPFeFLptzPxyZ/XwqvMr1guKYddzaYBhjae
	 P87rKYiencXPef/gXftN2sy5VkK535aX4w2+jm1WqR4D8xeLhadRb5k89r4wGJrS8Vx2K
	 DR2CfocbmkxnWYIY3a7Ad4hyalcjAE6b1aCVDNqNfmbuMqpdmcwZWlbLVkK4uqgHJGSq0
	 SoDBwPZkL+IXa8OHthh4DcBpxxrDSUTLnoJJXWDlOwrf9fsK/SMgwQl0jL2JUhCM/+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hqjxPgtL;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371AE606A6B5
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 371AE606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hqjxPgtL
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8fb9dcb2fso4283527b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797912165; x=1798516965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GIUHYcpOHL3eYbqi+a1q1YbJbGGb2k3foByDhxeySxQ=;
        b=hqjxPgtLIL9SyWelTevtX5pl6Qlp6MsSR/9zjtEXN12ZJ+OpeSIe9uvzHjg3/mTYJl
         XfB7IXJ37IYSRtnKUmHcwWeNLrbHl8wacCSVP4PPk5wdgG8LMBvBFTcl/rh4V29mGBVY
         1I8zscEJmnhQMs/RQpOt5D4vWXzEFXzcUqHdPs7BbIz8f7/bdH4zhTaAVlsBpH93R4g/
         uY8PScHhHkuHSwaxYKwsVl0rwTAGfTlnPpzAoFx4J+tdvTGzH7aEfzHel3jhuQlzs6zh
         XEJtFNsW6FzAElap9BRgoyQZtsnud3DWN3gT1XwDiA2OnPunyrDcCdNrbiL3nD6ZUIJ6
         N+HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912165; x=1798516965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GIUHYcpOHL3eYbqi+a1q1YbJbGGb2k3foByDhxeySxQ=;
        b=CZUYv3ESbyrOSHEcgEZHsX7RvVsfAS/tZ0GO+cMbykStAnPTwXp9uW3i0SgE1E1ezw
         NAuK3kIHbJARjOwKyKT8fbBeuOiYvOrULDu/jC0iwp0MmoZRUJrwZpl8a9hHSW0gpk/E
         cxQ0COXKeAXjz/Pc2u5RdMfdlktG7wU8P/vNiMX+I9HMQhmQNJCDuAo7l/fYbce6qpdy
         MuM5CymWYVteEZuNTkE1EeIW/3Tps5a1S/pjqqIMsZ76I5YHcV2TOl6F65eHk9xcJerJ
         EoyLki3WxL/DqWx6wBBmwQfY1efzs2vIN6hErFvRSeDTTrpmHo55z5cRgFjWfmVsVS0N
         AChg==
X-Forwarded-Encrypted: i=1; AL+hErF4kDHr2czRfkWfFGpSPBxkgRFUZ8VuK6ipwkJHjM5qav9GLCy1FipgyN2MMaD6MBXYWWC0PVwUfIL+anU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8CBw0Ha8njB0gtQD35VJ7/SeVCmYt/hBhGGCZLjIKR675HGO3
	0H2mn1+wmPZY9HjdPuhuE7oM0MgCY5LQUWCwPteFm3Oou7THqk49AHIV3Ab/B3MH
X-Gm-Gg: AZFdTZcaDp2QIV4p6mlRnpk6PFlboB92HHwKmSASttIfnmG5a0/d2SM0b1rqi1MnEHb
	pVdNDBNBsNRarU+9/DYW8LDhgyXLuyxAc0WSpKWjreB6E9rYFEXMfjmVJ3CjF0zDw4vBaPCFSFz
	2LzGTUK63uFEIi0whnaToL7K+syVwv1reuCUYK17NX5zxE9dZg3wvDYJgiyhU/1RQzDn37YavPm
	Hb7mnsUayCDiB9FR84w/HtLeLsn6j8gvQ9AUO1uilth10c9NoYa9BHI1tC+PPM/HN0PRoukfQcP
	BLLVAWsW82egZlI/qdnDZPV1RUYmEU2g25qzqVBXGYVPINryGKTqbiePwb/WTDzmg8CHr8nQEoe
	h8xWzfV2/hlLOP+E2w3eToXW253ZJL0X4R1sfvOjftzBriliFrQTN28tUolAFS4n1EN+hXCRUBG
	N4yIVzk1k1szsHt7vJvdbmP/YVt8KmYE40/G9NLuQn6mvzSV+GiYl89mXHBlrL9YBYJG/JgrTQo
	fMvCWHXjj9H/CKvTsjQerDHWSG15SiHlTBS5jkTWpEI5gnZ69xmKZiQEuwRpfa2d5h2/jC5BiE9
	erPal9zEEcBQqIJoS80hF4pAGQ5fzD32YA==
X-Received: by 2002:a05:690c:10d:b0:8b8:fb9d:a48e with SMTP id 00721157ae682-8b9192a9e6cmr2592477b3.33.1797912165159;
        Mon, 21 Dec 2026 20:02:45 -0800 (PST)
Received: from localhost ([2600:1700:5431:250::3e])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eca28c3fsm36310907b3.39.2026.12.21.20.02.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:02:44 -0800 (PST)
From: Chang Yu <marcus.yu.56@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Chang Yu <marcus.yu.56@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] iio: light: as7343: add support for configurable gain
Date: Mon, 21 Dec 2026 20:02:41 -0800
Message-ID: <20261222040241.11023-1-marcus.yu.56@gmail.com>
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
Changes in v2:
 - Consolidate as7343_gain_table and as7343_gain_avail into one 2d
   array.
 - Make the logic for verifying gain input more readable.

 drivers/iio/light/as7343.c | 145 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 141 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/light/as7343.c b/drivers/iio/light/as7343.c
index aff0cba2239c..cec16662a808 100644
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
@@ -158,9 +163,41 @@ static int as7343_astep_x2780ns(unsigned int n, __le16 *astep)
 	return 0;
 }
 
+static const int as7343_gain_table[][2] = {
+	[AS7343_CFG1_AGAIN_X0_5] = {0, 500000},
+	[AS7343_CFG1_AGAIN_X1] = {1, 0},
+	[AS7343_CFG1_AGAIN_X2] = {2, 0},
+	[AS7343_CFG1_AGAIN_X4] = {4, 0},
+	[AS7343_CFG1_AGAIN_X8] = {8, 0},
+	[AS7343_CFG1_AGAIN_X16] = {16, 0},
+	[AS7343_CFG1_AGAIN_X32] = {32, 0},
+	[AS7343_CFG1_AGAIN_X64] = {64, 0},
+	[AS7343_CFG1_AGAIN_X128] = {128, 0},
+	[AS7343_CFG1_AGAIN_X256] = {256, 0},
+	[AS7343_CFG1_AGAIN_X512] = {512, 0},
+	[AS7343_CFG1_AGAIN_X1024] = {1024, 0},
+	[AS7343_CFG1_AGAIN_X2048] = {2048, 0},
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
+	*val = as7343_gain_table[again][0];
+	*val2 = as7343_gain_table[again][1];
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
 
@@ -208,11 +245,91 @@ static int as7343_read_raw(struct iio_dev *indio_dev,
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
+		u8 reg_val;
+
+		/* HW doesn't accept negative values */
+		if (val < 0)
+			return -EINVAL;
+
+		/*
+		 * Gain is calculated as 2^(AGAIN - 1).
+		 * Therefore AGAIN is log2(gain) + 1.
+		 */
+		if (val == 0)
+			reg_val = AS7343_CFG1_AGAIN_X0_5;
+		else if (is_power_of_2(val))
+			reg_val = ilog2(val) + 1;
+		else
+			return -ERANGE;
+
+		if (reg_val >= ARRAY_SIZE(as7343_gain_table))
+			return -EINVAL;
+		if (as7343_gain_table[reg_val][0] != val)
+			return -EINVAL;
+		if (as7343_gain_table[reg_val][1] != val2)
+			return -EINVAL;
+
+		FIELD_MODIFY(AS7343_CFG1_AGAIN, &data->cfg1, reg_val);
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
+	/* Must enter IDLE state before configuration */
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
@@ -260,9 +377,29 @@ static int as7343_read_label(struct iio_dev *indio_dev,
 	return sysfs_emit(label, "%s\n", as7343_channel_labels[channel]);
 }
 
+static int as7343_read_avail(struct iio_dev *indio_dev,
+			     struct iio_chan_spec const *chan,
+			     const int **vals, int *type, int *length,
+			     long mask)
+{
+	switch (mask) {
+	case IIO_CHAN_INFO_HARDWAREGAIN:
+		*length = ARRAY_SIZE(as7343_gain_table) *
+			  ARRAY_SIZE(as7343_gain_table[0]);
+		*vals = (const int *)as7343_gain_table;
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
@@ -356,9 +493,9 @@ static int as7343_setup_device(struct device *dev, struct as7343_data *data)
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

