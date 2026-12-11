Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000642;
	b=NL6TeFRBW9VCDj/7h6oaLIZgcVPe16BA+4jxSmiLYm8w72TKb8GlXV9abS1X3dyaXVns
	 092Y7J0/6uAMFEQDptcu73Pp4PRcIKT71m1/2SQ3YB+lpdFR3AeVtqjhzdDN+J1hTq6VM
	 hFtzqYVWe/dBzsAeBqALolqycIasItRIWzs/68AcKAaa4WUnJaKdz1fSzLQ2K43542BZv
	 kjbQ9+UZK/z8mtQ9hrdDvXDOxx1O3PU4C+pjXS1qT9sl5MUFfqvH4KLcv4iDXZVAN+JyC
	 pXeAUyPt4/DK6QPMJaJScStgc8Cee+CTJzCRdWoGWvXZbJ4Sf4AM5v4n9WxQe/IcBfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+x4/IuXtyehvQLOoB7tw+f2P+ibWCkGI/0az8o3uDpU=;
	b=ZhXpvvGrnEuvZbP1Kgve8lvIyQ/Gh5qo5IhK2sPe7aX69NGSosHvif+OhKapJBzkN4eF
	 PDEOj98x3Fx0LTfFGXWTY2MzDuJNHNQfZaI0whxpES8vfGc310LYXjo77Z6MvY+PS6gmW
	 ArmexNSMf18GsK5j35zd5VIaORz70z4FW7N/q5b+OU1YAQJaKUEeyMUAngsU4xnzo+/6O
	 pAIt8i4rNHD3IjClvn1bkuUgXO6yfCpW5Fc0aDVuEDeDkeEEFbYRJpcxZ2HYA0hQmCFaH
	 960TC7RkMt/h39iq5wApcsv6hbt81L6ZWdzNRsSMfY4HTfEOH1GyhDqQXW68XwKgezA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfMoNIgI;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF4A606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfMoNIgI
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a2af4c8d00so2023268c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000641; x=1797605441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+x4/IuXtyehvQLOoB7tw+f2P+ibWCkGI/0az8o3uDpU=;
        b=vfMoNIgI6AN8WiTMpC2EFlmTzW8Kb0d3yn+Vbv+VVfGDoqcblPE4MFIDA5JqFO4m45
         GqWQOg0kLCVxvXm2GcsoRy1QygXLZV6U/8mFz+D+KuposQH3gNxfy3NNQjGzDO7gimkW
         3q47xf1fbAzJJ6gqrwBDI2xtjWcSIwGU6dNH9K7zSGIZaDxknXUZj2rRSiO6Vo5Itx3Z
         QHMOq9mfwizpTt8gvp1gBHlc19iRL9/lkvExdOR4WORLpH/WB6xh4kdiuRLLGa0BG4qH
         Zp9utkqmd6yVw3UxpCzc2FofYS8Kd/KgQeJOYnBXtS0bDYgYTE4UNe5x74wDlEPqxvix
         mI2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000641; x=1797605441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+x4/IuXtyehvQLOoB7tw+f2P+ibWCkGI/0az8o3uDpU=;
        b=IaenjUbH6hXthul4I/OhZqwXDd+v9XrTPz8pdi9sXerbt6CR5RRMXpxUlqGRhVxNbx
         z3+PenQkydcIWj9Ehs7+HzVBbZakRyUYfJ4Q16/UPDVuAAlYI6ewAPXxiUWKv/lxf0au
         pjVoI4avnX696LGAkFKgJFnlVDzCI6RKv+0y9bxSRL5sclOqk+32YLX8X2JUGJLV8WEB
         bvnWNVvok3NMW/mV5w7CVNCob0ZTIeWu9qXSNilwxWV4GfB3hUdCBD8peG0/zFmHGqsx
         jb15RHbsvv0J2uwqPjBJaWp+0IWfmJA1HIUQg+pHRxf4VkfkYOPiWEYMEiqZkCGlTi4G
         XyuQ==
X-Gm-Message-State: AB4q+uHIqZY7hJXgUZc5hiHnAYrE5aT9t8ykPqoUq3LvnZE767CVlJZG
	E84PGjzDheDdzjH/favd/+6N7WI90oOWXf4a9JNBb/HJtIlmiNe8DFI=
X-Gm-Gg: AZFdTZemPVfbQy6fzByFK+EQW4Lyy3pNe8fDxgvaEJZQ1BLniThcY/6brrZbY/i9O+1
	q/czXZDYEXUYX8WXOvkRC2TYhbJmh0DQTSwFPcjVbdjIq+UJ1AFP4yMhsy7JVDy3ziGMBobwFb4
	+t96Rzd+ZtSejDus0DRBnUx1EYZnhvOLYChHX5rlYC7n66HbKRj/PBhY5CgeAAztBudLlrLb3/c
	TTGyBEin0vnXhTgd0ZqcP9+DqwzE5UliErzXjsnqSwdU6Or7O3FLT/ZNPA6Z2cfkRQA5nZwOSPU
	FXtMS7331E76dX5Gj7NUXbfUS1Twe7WmjM+FeIkDiLYqwOn6WmZbpdCppYKkMQMzPh8em2qEhyu
	tRhTnOfod5CTrsZrzocGVkBgZVny4hnZepQnBeO5cLjo8kZlbh8SgmFKMtcgKwU7CgPnfJZITEu
	LRo1toOshLRM6XTw4P5LTikPKC+LkPVpOUG1nmtKiPECHXrSOVKKFGkYeM9b3/t8h4J9ri1dPwT
	kXjL71n20Z89DQ2JKcx52J8oE4qtKduBaZPq6Za6LOM2ANk2tIGvqosbKG7nxUBLjk74DdKAeOH
	8kkeNmPac2EH4+8ol+0XdPnO6rY61lxxJij4Klq3O5Fi3Df9pXtP8XSutXZscljAvYhU
X-Received: by 2002:a05:7300:1894:b0:386:b826:3f9 with SMTP id 5a478bee46e88-389e35bba23mr2927320eec.7.1797000640673;
        Fri, 11 Dec 2026 06:50:40 -0800 (PST)
Received: from localhost.localdomain ([101.0.63.177])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460b94sm9714409eec.3.2026.12.11.06.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:50:40 -0800 (PST)
From: Nikhil Gautam <nikhilgtr@gmail.com>
To: linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	andriy.shevchenko@intel.com,
	Nikhil Gautam <nikhilgtr@gmail.com>
Subject: [PATCH v6] iio: chemical: ccs811: Make sampling frequency configurable
Date: Fri, 11 Dec 2026 20:20:31 +0530
Message-Id: <20261211145031.6897-1-nikhilgtr@gmail.com>
X-Mailer: git-send-email 2.39.5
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

Allow userspace to configure the CCS811 IAQ measurement rate through
the IIO sampling_frequency attribute.

Support the three IAQ measurement modes with sampling frequencies of
1 Hz, 0.1 Hz, and approximately 0.016667 Hz, corresponding to
measurement intervals of 1, 10, and 60 seconds.

Preserve unrelated bits in the MEAS_MODE register when updating the
drive mode, and cache the selected mode after a successful register
write. Expose the supported frequencies through
sampling_frequency_available.

Signed-off-by: Nikhil Gautam <nikhilgtr@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
---
Changes in v6:
- Add braces around the IIO_CHAN_INFO_SAMP_FREQ case in ccs811_write_raw()
  to scope the IIO_DEV_ACQUIRE_DIRECT_MODE() variable. This fixes the GCC 8
  and Clang build errors reported by the kernel test robot.
- Drop ccs811_write_raw_get_fmt(), as IIO_VAL_INT_PLUS_MICRO is the default.
- Add a blank line before the final return in ccs811_setup().
- Pick up Reviewed-by tag from Andy.

Changes in v5:
- Add an index enum shared by the sampling frequency and drive mode tables.
- Make loop counters unsigned and use reverse xmas tree declaration order.
- Use a local i2c_client pointer in ccs811_update_sampling_freq().
- Drop the redundant ret variable in ccs811_write_raw().

Changes in v4:
- Move the changelog below the cutter line.
- Use a two-dimensional sampling frequency table with a matching
  drive mode table, and look entries up with simple loops.
- Use IIO_DEV_ACQUIRE_DIRECT_MODE() in write_raw().

Changes in v3:
- Reuse the sampling frequency array instead of duplicating frequency values.
- Separate register updates from locking and wakeup handling.
- Use a separate variable for the updated MEAS_MODE register value.
- Simplify the sampling frequency getter.
- Mark the completed drive-mode configuration TODO as done.

Changes in v2:
- Fix the Clang build error caused by guard() in the switch statement.

drivers/iio/chemical/ccs811.c | 145 ++++++++++++++++++++++++++++++++--
 1 file changed, 139 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/chemical/ccs811.c b/drivers/iio/chemical/ccs811.c
index d126ee12ffe5..5f4fe94687b8 100644
--- a/drivers/iio/chemical/ccs811.c
+++ b/drivers/iio/chemical/ccs811.c
@@ -9,7 +9,7 @@
  * IIO driver for AMS CCS811 (I2C address 0x5A/0x5B set by ADDR Low/High)
  *
  * TODO:
- * 1. Make the drive mode selectable form userspace
+ * 1. DONE. Was: "Make the drive mode selectable form userspace"
  * 2. Add support for interrupts
  * 3. Adjust time to wait for data to be ready based on selected operation mode
  * 4. Read error register and put the information in logs
@@ -54,6 +54,7 @@
 #define CCS811_STATUS_FW_MODE_APPLICATION	BIT(7)
 
 /* Measurement modes */
+#define CCS811_MODE_MASK	GENMASK(6, 4)
 #define CCS811_MODE_IDLE	0x00
 #define CCS811_MODE_IAQ_1SEC	0x10
 #define CCS811_MODE_IAQ_10SEC	0x20
@@ -64,6 +65,24 @@
 
 #define CCS811_VOLTAGE_MASK	0x3FF
 
+enum {
+	CCS811_MODE_IAQ_1SEC_IDX,
+	CCS811_MODE_IAQ_10SEC_IDX,
+	CCS811_MODE_IAQ_60SEC_IDX,
+};
+
+static const int ccs811_samp_freq[][2] = {
+	[CCS811_MODE_IAQ_1SEC_IDX]  = { 1, 0 },
+	[CCS811_MODE_IAQ_10SEC_IDX] = { 0, 100000 },
+	[CCS811_MODE_IAQ_60SEC_IDX] = { 0, 16667 },
+};
+
+static const u8 ccs811_drive_mode[] = {
+	[CCS811_MODE_IAQ_1SEC_IDX]  = CCS811_MODE_IAQ_1SEC,
+	[CCS811_MODE_IAQ_10SEC_IDX] = CCS811_MODE_IAQ_10SEC,
+	[CCS811_MODE_IAQ_60SEC_IDX] = CCS811_MODE_IAQ_60SEC,
+};
+
 struct ccs811_reading {
 	__be16 co2;
 	__be16 voc;
@@ -79,6 +98,7 @@ struct ccs811_data {
 	struct iio_trigger *drdy_trig;
 	struct gpio_desc *wakeup_gpio;
 	bool drdy_trig_on;
+	u8 drive_mode;
 	/* Ensures correct alignment of timestamp if present */
 	struct {
 		s16 channels[2];
@@ -103,6 +123,8 @@ static const struct iio_chan_spec ccs811_channels[] = {
 		.modified = 1,
 		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
 				      BIT(IIO_CHAN_INFO_SCALE),
+		.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SAMP_FREQ),
+		.info_mask_shared_by_type_available = BIT(IIO_CHAN_INFO_SAMP_FREQ),
 		.scan_index = 0,
 		.scan_type = {
 			.sign = 'u',
@@ -163,16 +185,22 @@ static int ccs811_start_sensor_application(struct i2c_client *client)
 	return 0;
 }
 
-static int ccs811_setup(struct i2c_client *client)
+static int ccs811_setup(struct ccs811_data *data)
 {
 	int ret;
 
-	ret = ccs811_start_sensor_application(client);
+	ret = ccs811_start_sensor_application(data->client);
+	if (ret < 0)
+		return ret;
+
+	ret = i2c_smbus_write_byte_data(data->client, CCS811_MEAS_MODE,
+					CCS811_MODE_IAQ_1SEC);
 	if (ret < 0)
 		return ret;
 
-	return i2c_smbus_write_byte_data(client, CCS811_MEAS_MODE,
-					 CCS811_MODE_IAQ_1SEC);
+	data->drive_mode = CCS811_MODE_IAQ_1SEC;
+
+	return 0;
 }
 
 static void ccs811_set_wakeup(struct ccs811_data *data, bool enable)
@@ -188,6 +216,55 @@ static void ccs811_set_wakeup(struct ccs811_data *data, bool enable)
 		usleep_range(20, 30);
 }
 
+static int ccs811_update_sampling_freq(struct ccs811_data *data,
+				       int val, int val2)
+{
+	struct i2c_client *client = data->client;
+	unsigned int i;
+	u8 drive_mode;
+	u8 mode;
+	int ret;
+
+	for (i = 0; i < ARRAY_SIZE(ccs811_samp_freq); i++) {
+		if (val == ccs811_samp_freq[i][0] &&
+		    val2 == ccs811_samp_freq[i][1])
+			break;
+	}
+
+	if (i == ARRAY_SIZE(ccs811_samp_freq))
+		return -EINVAL;
+
+	drive_mode = ccs811_drive_mode[i];
+
+	ret = i2c_smbus_read_byte_data(client, CCS811_MEAS_MODE);
+	if (ret < 0)
+		return ret;
+
+	mode = (ret & ~CCS811_MODE_MASK) | drive_mode;
+
+	ret = i2c_smbus_write_byte_data(client, CCS811_MEAS_MODE, mode);
+	if (ret < 0)
+		return ret;
+
+	data->drive_mode = drive_mode;
+
+	return 0;
+}
+
+static int ccs811_set_sampling_freq(struct ccs811_data *data,
+				    int val, int val2)
+{
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	ccs811_set_wakeup(data, true);
+	ret = ccs811_update_sampling_freq(data, val, val2);
+	ccs811_set_wakeup(data, false);
+
+	return ret;
+}
+
 static int ccs811_get_measurement(struct ccs811_data *data)
 {
 	int ret, tries = 11;
@@ -215,6 +292,24 @@ static int ccs811_get_measurement(struct ccs811_data *data)
 	return ret;
 }
 
+static int ccs811_get_sampling_freq(struct ccs811_data *data,
+				    int *val, int *val2)
+{
+	guard(mutex)(&data->lock);
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(ccs811_drive_mode); i++) {
+		if (ccs811_drive_mode[i] != data->drive_mode)
+			continue;
+
+		*val = ccs811_samp_freq[i][0];
+		*val2 = ccs811_samp_freq[i][1];
+
+		return IIO_VAL_INT_PLUS_MICRO;
+	}
+
+	return -EINVAL;
+}
+
 static int ccs811_read_info_raw(struct ccs811_data *data,
 				struct iio_chan_spec const *chan,
 				int *val, int mask)
@@ -249,6 +344,25 @@ static int ccs811_read_info_raw(struct ccs811_data *data,
 	}
 }
 
+static int ccs811_write_raw(struct iio_dev *indio_dev,
+			    struct iio_chan_spec const *chan,
+			    int val, int val2, long mask)
+{
+	struct ccs811_data *data = iio_priv(indio_dev);
+
+	switch (mask) {
+	case IIO_CHAN_INFO_SAMP_FREQ: {
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
+			return -EBUSY;
+
+		return ccs811_set_sampling_freq(data, val, val2);
+	}
+	default:
+		return -EINVAL;
+	}
+}
+
 static int ccs811_read_raw(struct iio_dev *indio_dev,
 			   struct iio_chan_spec const *chan,
 			   int *val, int *val2, long mask)
@@ -293,13 +407,32 @@ static int ccs811_read_raw(struct iio_dev *indio_dev,
 		default:
 			return -EINVAL;
 		}
+	case IIO_CHAN_INFO_SAMP_FREQ:
+		return ccs811_get_sampling_freq(data, val, val2);
 	default:
 		return -EINVAL;
 	}
 }
 
+static int ccs811_read_avail(struct iio_dev *indio_dev,
+			     struct iio_chan_spec const *chan,
+			     const int **vals, int *type, int *length,
+			     long mask)
+{
+	if (mask != IIO_CHAN_INFO_SAMP_FREQ)
+		return -EINVAL;
+
+	*vals = (const int *)ccs811_samp_freq;
+	*type = IIO_VAL_INT_PLUS_MICRO;
+	*length = ARRAY_SIZE(ccs811_samp_freq) * 2;
+
+	return IIO_AVAIL_LIST;
+}
+
 static const struct iio_info ccs811_info = {
 	.read_raw = ccs811_read_raw,
+	.write_raw = ccs811_write_raw,
+	.read_avail = ccs811_read_avail,
 };
 
 static int ccs811_set_trigger_state(struct iio_trigger *trig,
@@ -460,7 +593,7 @@ static int ccs811_probe(struct i2c_client *client)
 		return -ENODEV;
 	}
 
-	ret = ccs811_setup(client);
+	ret = ccs811_setup(data);
 	if (ret < 0) {
 		ccs811_set_wakeup(data, false);
 		return ret;
-- 
2.39.5

