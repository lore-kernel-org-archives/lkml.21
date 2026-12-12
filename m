Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100019;
	b=WsbrDA7yM1ohRRyXBiPjz6wP9iUP7AhUuIa02IY483J/Ki2xrsCC6Oo0HQZjXViKP9jq
	 JViTyLskHJ14dg3UBcD/8eFPbn4mvuL2MKfF4kyi3FkRHLe3f00faQy4Sxgfq6xV49oTp
	 MHDKBpfDFE9OLPldtnHFvNOat8n3/VoIDfoY6P0oscSjCLYLIcdBxcrp2iauvhugocJel
	 MyBxuC/JTdK4E4KSXDUeIA4npjfmKIJ3MctAChd3SugZuDDex7P/AeSc1nbHPhTcdFVqY
	 kAH+sSJhV5NFF1hMB1tG8IO9GOz+8r5c/JADQ8vinrBeoDgqkIW3tsZqFvZjNFtdFIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hf5unCLcCaTUFOWdSbo8mUbdRfhPV/R6pmEGc+0hpZs=;
	b=uKpBo3+B2E2eJ4smJK0Nwpoz3iX2zje9AFk4koWlygKlyhZooNlDi7+zjH8U/SQlWpzm
	 qMOvjGJ8GeV98xwXg+vxxVHOUObXT4vaEF542249Rh8DNy5Ej103uWgvtfIuoP16lka1k
	 z/DKM3kre4a8N6eTFA6vHNalU6YC8aqLgEpE0ah8Z2jTFDk2cvjujxqiULMqzw8W8/O5f
	 3+OrJY9P0fxSF5WPK1rKQAwxKbFNQdggqYczJu0OaW6GqnRkvfgyeKhjht0IGMomecwm5
	 djkp7+yNs01ZlPc/ravYwCPfLPykbzvgJTKYw+t/ANuLI1/dmzTTZ2xrfjGttYhDedw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUe3uIr2;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 155C6606A329
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 155C6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUe3uIr2
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-170135e43c7so3996054c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797100018; x=1797704818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hf5unCLcCaTUFOWdSbo8mUbdRfhPV/R6pmEGc+0hpZs=;
        b=RUe3uIr2xxsy+yIHr7omdJRv4IqMpFIRZz5DXINSp6xNLX35iOuwEgVXZRMhdcm/4P
         QuTw/y5LUtKus4ddouXikaOUDWnAAgOq41HRcbxtEHZRoua+lhnP5ZRg94o6ASmTWzBA
         m/OncX4JUk1ZK6+NveMivsG0m71ZrP1vCj4UsfBjJfXSoukoHs1pu2P76qdO78ZxSRDN
         wUtvGGZ3ENMYvInSphf36/1DkorGVhaGtDTbGRW8AYa0B5qnJMFy7+eNjYv4lw4r2iqv
         3VkUZXzwSm32Rz2qqJPfyJynhLRicso3gcReUaf3L2EL96IfEww18UKRA2Xql93La5cb
         mFZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797100018; x=1797704818;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hf5unCLcCaTUFOWdSbo8mUbdRfhPV/R6pmEGc+0hpZs=;
        b=z4DR45/bVplKirkxNLbrTTklPsC0QJ7QZK/UmlPOzFa2UySz5P5JEN+st9lhCIz3nA
         k6KnJgrjYY6RCtMPN1HRe3uiKuHesVs2U6piEnR1cGSMAFLpiX+zCBUPxl0QSotU3UYD
         BKGSSwKHMcNQAj0eV9zxX9JtKpd/PJ8pBbYJmOrJxIYXP8Tp5RAFwKW+7D0RqWoCQJ9A
         MTwGqK3LOmBu+d3GDi2zIL12GECCcewo/5b/W7RIMRb8CkzO1aeEtFTqR1rB7pj53jiU
         6F2fkj1TFdQNKX+ltblm0mU+BoIHm5CRO/I1dhJ1o0bv0dLW0ORroEXLWYP62Fq0QEk+
         z4Hg==
X-Forwarded-Encrypted: i=1; AL+hErE/P1DlbI8jEoASwKqftrcM/gAeCJ8WdicVFOm2wa7ogWPL/YQ+n3o5C2iJZNJ4ilK2sRPNwuzg/YuLehA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aYpoT6hcoVPe29BAbSMcSaosBU1LTjihM2RIbMy+p+UQ/x+nI
	7c8zlRekAgFoQQVLBvbmivNk/YqnJVt3o5W5CY2e6DoJGNZxBkQtvFgk
X-Gm-Gg: AZFdTZeiFUdKaour9AsbQKvg6MdGkSvqPShuJq2+5P9GtIsOiiBA1QVm+9DM1i+f/EZ
	jQ6g/PycfxOUh+hr8jCe2eo1k+9czEiTgA98xjGOTq8+hcYwXNjRIo75QvqU01EPEcYUOMoCXxu
	ca39KqUf5ZZdIFyXf0yCG/NCapiyzk8IDUjt8cXBhbha/vgsN3GpUvuHO7izdfq7FwgzbmzSYPo
	2wJYu83o4Ew9gpboVs4SahcjvPTNPaFjr2NrFTOSgouCt/9AwnstzDPMMGNtxxXGsHc0thpomq0
	3NMrLb4z/959Z8wYpoC++yLsdO6OOLllzq2PmsrArE4trkVNmNT/UcOMoX4NDwxWUNnB80gEifn
	0aX+Uu7rnbXNP8cCWBS64/LKzvG+M13dv+bHBzgTcYcbuVNaNe8ebeo5aoowyUEml7VW8CqEUZQ
	c5eX58Sc4XU73uaclZvYQRcYLYMFYFTUc1PLPf6NYdRd+pTGDMi49oZVTrDW/0W8pESxNZKqbHf
	6i0BkUqajoUH06AWEh4hLwAN2IO+70V9BmS2OCwvEerdBbqRvMmMeSfcJdWXjj5tEbC2Gf3QZsj
	8vOEznpzR2wkD6+M2RcJLXqPHuJbvLSdj9c/MYd0uyOoo+hNQgGuIGsdwnM93QqvEN/3zuXGX9r
	DH+ruhbL27aM9HJpolZ8y2b2eDPNvOs7R6pqFonX1Jd3s4t/z0qR8l/tzg7UHbTuWvUDYJ4SUKN
	F8m53j8+tGYxGTxLJdA0FwTLiWT52HtvSrBzAaUyIUlMJx5MXvlNBqFLMI4oZnDd1aX7EzmKgLZ
	wqMOIt3l1JA5rNX
X-Received: by 2002:a05:7300:4305:b0:387:4b50:f109 with SMTP id 5a478bee46e88-389fc936630mr1536573eec.18.1797100017886;
        Sat, 12 Dec 2026 10:26:57 -0800 (PST)
Received: from seppy (wsip-184-191-139-12.ph.ph.cox.net. [184.191.139.12])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm10682305eec.26.2026.12.12.10.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:26:57 -0800 (PST)
From: Ethan Jimmy <duhxu0@gmail.com>
To: linux-hwmon@vger.kernel.org
Cc: linux@roeck-us.net,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ethan Jimmy <duhxu0@gmail.com>
Subject: [PATCH] hwmon: (acer-aspire14-ec) Add platform profile support
Date: Sat, 12 Dec 2026 11:26:54 -0700
Message-ID: <20261212182654.221643-1-duhxu0@gmail.com>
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

The embedded controller has a performance profile setting that selects
the firmware fan curves. The EC reports one of three modes: silent,
normal or performance.

Register a platform profile handler with quiet, balanced and
performance profiles, mapped to those modes. Reading the profile sends
a GET command for the performance mode; writing it sends a SET command
with the mode as argument.

Fan and profile access both talk to the EC with a SET_REPORT followed
by a GET_REPORT, and their callbacks can run concurrently. Move the
exchange into a shared helper and serialize it with a mutex.

The new code depends on ACPI, so add that dependency and select
ACPI_PLATFORM_PROFILE.

Runtime tested on an Acer Aspire A14-52MT.

Signed-off-by: Ethan Jimmy <duhxu0@gmail.com>
---
 Documentation/hwmon/acer-aspire14-ec.rst |  30 ++++-
 drivers/hwmon/Kconfig                    |   8 +-
 drivers/hwmon/acer-aspire14-ec.c         | 139 +++++++++++++++++++++--
 3 files changed, 164 insertions(+), 13 deletions(-)

diff --git a/Documentation/hwmon/acer-aspire14-ec.rst b/Documentation/hwmon/acer-aspire14-ec.rst
index 73acfb181c39..fd81b441cba6 100644
--- a/Documentation/hwmon/acer-aspire14-ec.rst
+++ b/Documentation/hwmon/acer-aspire14-ec.rst
@@ -28,7 +28,35 @@ Aspire A14-52M and A14-52MT this driver provides both the keyboard and
 the fan sensor.
 
 Fan speed is reported in RPM through the standard hwmon attribute
-``fan1_input``. The driver does not change fan speed.
+``fan1_input``. The driver does not set fan speed directly.
+
+The driver also exposes the performance profile of the embedded
+controller as a platform profile handler. The available profiles are
+``quiet``, ``balanced`` and ``performance``, mapped to the EC's
+``silent``, ``normal`` and ``performance`` modes. The mode selects the
+firmware fan curves used by the EC.
+
+Platform profile
+----------------
+
+The handler is registered as a platform profile class device named
+``acer-aspire14-ec``. Its ``choices`` attribute lists the supported
+profiles and its ``profile`` attribute reads or changes the active
+one::
+
+  /sys/class/platform-profile/platform-profile-X/choices
+  /sys/class/platform-profile/platform-profile-X/profile
+
+The platform profile core also exposes the registered handlers
+through the ACPI interface::
+
+  /sys/firmware/acpi/platform_profile_choices
+  /sys/firmware/acpi/platform_profile
+
+When more than one handler is registered, the ACPI interface only
+lists the profiles common to all of them, and shows ``custom`` while
+they are set to different profiles. See
+Documentation/userspace-api/sysfs-platform_profile.rst for details.
 
 Sysfs entries
 -------------
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index cd1478ada259..287f8dcb2465 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -68,11 +68,13 @@ config SENSORS_ABITUGURU3
 	  will be called abituguru3.
 
 config SENSORS_ACER_ASPIRE14_EC
-	tristate "Acer Aspire 14 AI EC fan sensor"
+	tristate "Acer Aspire 14 AI EC fan sensor and performance profile"
 	depends on HID
 	depends on X86 || COMPILE_TEST
 	depends on DMI || COMPILE_TEST
 	depends on I2C_HID_ACPI || I2C_HID_OF || COMPILE_TEST
+	depends on ACPI
+	select ACPI_PLATFORM_PROFILE
 	help
 	  If you say yes here you get support for reading the fan
 	  speed from the embedded controller on the Acer Aspire 14 AI
@@ -80,6 +82,10 @@ config SENSORS_ACER_ASPIRE14_EC
 	  device (vendor 0x1025, product 0x174b) that also provides the
 	  keyboard. Fan speed is read-only.
 
+	  The embedded controller also provides the performance profile
+	  (quiet, balanced or performance), which selects the firmware
+	  fan curves.
+
 	  The same product id is used by other Acer keyboards. This driver
 	  registers only on the Aspire A14-52M and A14-52MT, where it also
 	  provides the keyboard. Other machines stay with hid-generic.
diff --git a/drivers/hwmon/acer-aspire14-ec.c b/drivers/hwmon/acer-aspire14-ec.c
index 58a60f1c6d4d..d3ccffcb6251 100644
--- a/drivers/hwmon/acer-aspire14-ec.c
+++ b/drivers/hwmon/acer-aspire14-ec.c
@@ -13,10 +13,13 @@
  * reply carries a little-endian status word, command id, and RPM.
  */
 
+#include <linux/bitops.h>
 #include <linux/dmi.h>
 #include <linux/hid.h>
 #include <linux/hwmon.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/platform_profile.h>
 #include <linux/string.h>
 #include <linux/unaligned.h>
 
@@ -24,30 +27,39 @@
 #define ACER_ASPIRE14_PID 0x174b
 #define ACER_ASPIRE14_REPORT_ID 0xa0
 #define ACER_ASPIRE14_PREFIX 0xa0
-#define ACER_ASPIRE14_CMD_MARK 0x02
 #define ACER_ASPIRE14_RPM_OFFSET 8
 #define ACER_ASPIRE14_MIN_REPLY (ACER_ASPIRE14_RPM_OFFSET + sizeof(u16))
 #define ACER_ASPIRE14_STATUS_OK 0xe000
+#define ACER_ASPIRE14_CMD_PERF_MODE 0x0001
 #define ACER_ASPIRE14_CMD_FAN_RPM 0x0008
 
+#define ACER_ASPIRE14_OP_SET 0x01
+#define ACER_ASPIRE14_OP_GET 0x02
+#define ACER_ASPIRE14_FAN_TACH 0x02
+
+#define ACER_ASPIRE14_MODE_PERFORMANCE 0x00
+#define ACER_ASPIRE14_MODE_NORMAL 0x01
+#define ACER_ASPIRE14_MODE_SILENT 0x02
+
 struct acer_aspire14_data {
 	struct hid_device *hdev;
 	struct device *hwmon_dev;
+	struct mutex lock;	/* prevents concurrent fan and profile requests */
 	u8 *buf;
 	u32 report_len;
 };
 
-static int acer_aspire14_fan_rpm(struct acer_aspire14_data *data, long *val)
+static int acer_aspire14_exchange(struct acer_aspire14_data *data, u16 command,
+				  u8 op, u8 arg)
 {
-	u16 status, command_id;
 	int ret;
 
 	memset(data->buf, 0, data->report_len);
 	data->buf[0] = ACER_ASPIRE14_REPORT_ID;
 	data->buf[2] = ACER_ASPIRE14_PREFIX;
-	put_unaligned_le16(ACER_ASPIRE14_CMD_FAN_RPM, &data->buf[3]);
-	data->buf[5] = ACER_ASPIRE14_CMD_MARK;
-	data->buf[6] = ACER_ASPIRE14_CMD_MARK;
+	put_unaligned_le16(command, &data->buf[3]);
+	data->buf[5] = op;
+	data->buf[6] = arg;
 
 	ret = hid_hw_raw_request(data->hdev, ACER_ASPIRE14_REPORT_ID, data->buf,
 				 data->report_len, HID_FEATURE_REPORT,
@@ -67,13 +79,29 @@ static int acer_aspire14_fan_rpm(struct acer_aspire14_data *data, long *val)
 	if (ret < ACER_ASPIRE14_MIN_REPLY)
 		return -EIO;
 
-	status = get_unaligned_le16(&data->buf[1]);
-	command_id = get_unaligned_le16(&data->buf[3]);
-	if (status != ACER_ASPIRE14_STATUS_OK ||
-	    command_id != ACER_ASPIRE14_CMD_FAN_RPM)
+	if (get_unaligned_le16(&data->buf[1]) != ACER_ASPIRE14_STATUS_OK ||
+	    get_unaligned_le16(&data->buf[3]) != command)
 		return -EIO;
 
-	*val = get_unaligned_le16(&data->buf[ACER_ASPIRE14_RPM_OFFSET]);
+	return 0;
+}
+
+static int acer_aspire14_fan_rpm(struct acer_aspire14_data *data, long *val)
+{
+	u16 rpm;
+	int ret;
+
+	mutex_lock(&data->lock);
+	ret = acer_aspire14_exchange(data, ACER_ASPIRE14_CMD_FAN_RPM,
+				     ACER_ASPIRE14_OP_GET,
+				     ACER_ASPIRE14_FAN_TACH);
+	if (!ret)
+		rpm = get_unaligned_le16(&data->buf[ACER_ASPIRE14_RPM_OFFSET]);
+	mutex_unlock(&data->lock);
+	if (ret)
+		return ret;
+
+	*val = rpm;
 	return 0;
 }
 
@@ -106,6 +134,83 @@ static const struct hwmon_chip_info acer_aspire14_chip_info = {
 	.info = acer_aspire14_info,
 };
 
+static int acer_aspire14_profile_probe(void *drvdata, unsigned long *choices)
+{
+	set_bit(PLATFORM_PROFILE_QUIET, choices);
+	set_bit(PLATFORM_PROFILE_BALANCED, choices);
+	set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
+
+	return 0;
+}
+
+static int acer_aspire14_profile_get(struct device *dev,
+				     enum platform_profile_option *profile)
+{
+	struct acer_aspire14_data *data = dev_get_drvdata(dev);
+	u8 mode;
+	int ret;
+
+	mutex_lock(&data->lock);
+	ret = acer_aspire14_exchange(data, ACER_ASPIRE14_CMD_PERF_MODE,
+				     ACER_ASPIRE14_OP_GET, 0);
+	if (!ret)
+		mode = data->buf[5];
+	mutex_unlock(&data->lock);
+	if (ret)
+		return ret;
+
+	switch (mode) {
+	case ACER_ASPIRE14_MODE_SILENT:
+		*profile = PLATFORM_PROFILE_QUIET;
+		break;
+	case ACER_ASPIRE14_MODE_NORMAL:
+		*profile = PLATFORM_PROFILE_BALANCED;
+		break;
+	case ACER_ASPIRE14_MODE_PERFORMANCE:
+		*profile = PLATFORM_PROFILE_PERFORMANCE;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int acer_aspire14_profile_set(struct device *dev,
+				     enum platform_profile_option profile)
+{
+	struct acer_aspire14_data *data = dev_get_drvdata(dev);
+	u8 mode;
+	int ret;
+
+	switch (profile) {
+	case PLATFORM_PROFILE_QUIET:
+		mode = ACER_ASPIRE14_MODE_SILENT;
+		break;
+	case PLATFORM_PROFILE_BALANCED:
+		mode = ACER_ASPIRE14_MODE_NORMAL;
+		break;
+	case PLATFORM_PROFILE_PERFORMANCE:
+		mode = ACER_ASPIRE14_MODE_PERFORMANCE;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	mutex_lock(&data->lock);
+	ret = acer_aspire14_exchange(data, ACER_ASPIRE14_CMD_PERF_MODE,
+				     ACER_ASPIRE14_OP_SET, mode);
+	mutex_unlock(&data->lock);
+
+	return ret;
+}
+
+static const struct platform_profile_ops acer_aspire14_profile_ops = {
+	.probe = acer_aspire14_profile_probe,
+	.profile_get = acer_aspire14_profile_get,
+	.profile_set = acer_aspire14_profile_set,
+};
+
 static const struct dmi_system_id acer_aspire14_dmi_table[] = {
 	{
 		.matches = {
@@ -145,6 +250,7 @@ static int acer_aspire14_probe(struct hid_device *hdev,
 {
 	struct acer_aspire14_data *data;
 	struct device *hwmon_dev;
+	struct device *ppdev;
 	long rpm;
 	u32 report_len;
 	int ret;
@@ -179,6 +285,7 @@ static int acer_aspire14_probe(struct hid_device *hdev,
 	data->report_len = report_len;
 
 	data->hdev = hdev;
+	mutex_init(&data->lock);
 	hid_set_drvdata(hdev, data);
 
 	ret = acer_aspire14_fan_rpm(data, &rpm);
@@ -187,6 +294,16 @@ static int acer_aspire14_probe(struct hid_device *hdev,
 	else
 		hid_dbg(hdev, "initial fan speed %ld RPM\n", rpm);
 
+	ppdev = devm_platform_profile_register(&hdev->dev, "acer-aspire14-ec",
+					       data,
+					       &acer_aspire14_profile_ops);
+	if (IS_ERR(ppdev)) {
+		ret = PTR_ERR(ppdev);
+		hid_warn(hdev, "failed to register platform profile: %pe\n",
+			 ppdev);
+		goto stop;
+	}
+
 	hwmon_dev =
 		hwmon_device_register_with_info(&hdev->dev, "aspire14_ec", data,
 						&acer_aspire14_chip_info, NULL);

base-commit: a0206908803175ddfeed4aff7aba930418c7a438
-- 
2.56.1

