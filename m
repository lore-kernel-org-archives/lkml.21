Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596555;
	b=M/0FASe6rMa9yniS0gXu9yUz3L3ClcDMUfq/x9IO3mnyUvWbYNOtBWjDaLfw3n+0LNWq
	 J21YpiAYclVbAxFkYrhd9jN4Imh8G1v2Ww7ijFSzxdlA1KQuVfQ8Ot4EXNpMcxsb3kMOn
	 S0M1hydLXUQDzIxGrgeDEdigczoTEB9kMfkueuIMIPNDIUwdLwkM0EkPoTgNzUu/hMqSt
	 q7okLKsRC9caEWIlhYuyMCmLxunSqFTB3rQ3rndFVwNNDQYgtaCzlXga3eV89BCZIVsfg
	 fRB8TsnVH8xF0Y7bjF/KkB9fNjaIUgQ62MHiofNhtvT8sVILk/udNrqpXSgJum2Kzug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hW1gqSnHI7njlpWXtO26HMQjyVnrQRcOp1S7lojpSxo=;
	b=wrfozzIRbtKbquJUX9oUJWB/pDCtAemUZfgJe9TCEFjl18l8yttgUiUDL+f/4tolavv1
	 lRY4SI+kRZ3YDKEubsXOcg7sHgLkaUVZ+w5k79LKhdDxnMjvBsvmcMzYFaqq4KA43z66j
	 mFsPYFhlV+tFU18n98V/rfklnENB23cXBiYKkKqHVeTlEcZ7/RUQq+7lkNZcT8bx0bhm8
	 We08NS9ZrCLLwnBOvoozWs2XVlM6pajMCyIYBZHlSkntfhRs9TEgT0Yh3DEu4I2vm4cUL
	 WRgfj+tOA8ZP0c49flHue6xd5wl59CSa2v/vfetvVuqKBIxnCTF+y0lmBGGwp3ZxCkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUBF+bFt;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C230606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C230606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUBF+bFt
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf36e63so4111991eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596554; x=1797201354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hW1gqSnHI7njlpWXtO26HMQjyVnrQRcOp1S7lojpSxo=;
        b=rUBF+bFtdIUIotAxmInxNMyHAQWplfLS5JHMwMvp4vzlmv5CIsOn6LWiMbE8f7CCjd
         IXf6M3RbBNf/tLWPOupvTQiWoLpcdWX8FJlrfViEc5Z1L9OitOUWIZCVF1rZJcBFK+/6
         pckLPLKbyTQ36EehlX8K9ZcvuAYrheiJDgvlHpEgOMkJcOFAbLT/CsZDv+w8zDjyj9wK
         58caiLnFMG2GvoPcfNBkricqI7gPvPq59XaX+VU2gnEx6zeH0xX3pNvnr6C/kdShj0F/
         3zm8MpM+GN3rw7buaMH5QpLXPYqSXmddDdgEhKYlAc5S/ZPI+gt2W7OYQleKJoYkgRPv
         ZZpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596554; x=1797201354;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hW1gqSnHI7njlpWXtO26HMQjyVnrQRcOp1S7lojpSxo=;
        b=0k+r2tPRfp5GSiHLCWU6f+KcGtBUUvhImt1CKCXb5Ll84KQOgKXiWwnK3pqDPYa+vP
         lGPOtRrKfxlFa5TGLvIbJkOFfK1raqDeCHBK29mxfN7IbT8kyHg9BG5h1r5GY2qUkVC5
         6a9bPjO30xgh2fu+Z4ttMZ2Mfu5uSY2kNNFmWk88+9EMtgi9/EycvSynJ+uzrne9lIxR
         Nmnpj5AJY3eOqYhy5bYNzYSQinHZWwMwSDXr3mBMu0sRgqPI3iehy4kefRT6f/KJHb+y
         jSxc5poPL+OP7zjCtZYxGpmvrxkt5yK49evKGA/O4qMBvTKzsunuWmDcBw7gvKGVRZOj
         AtBA==
X-Forwarded-Encrypted: i=1; AL+hErEcM1oj7K/PdL7jJEXKY8JaUyifOzFY3+PJLBrR4Qa7EsXFMgg3A2NtrAM194mKQjO/2qQudiMelR187YI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz+AHcjLv6YA/yMw9aMNjcEIEK4/U6bfocdG0A+rEaqsGb0oI3
	CcQfK0OK/qF6lRFRWLx/4r/1L0Dj8/V8niHBHxFmclT06rXKeZ61Uut9
X-Gm-Gg: AZFdTZfuAIcM76Stoa2eOYW57MfJRQHri6xkHryL/Uq39kJdGvOal94/NacQOdVZFJ2
	AP38zGvpceMdR2KtkyVKqYA4G9MPD8JqxHmwK0cRpOgwCI11PoKnN6+pKY6yTwZBNJHzkGzmRga
	5RZCXYFeT0qCRP68RPQwFHkN1mDI/LB9rmdd2zHzWIBmOq2JcbyWi546hiIKV8GFiwvuSNRjCNN
	j6pvXAnN7sLXibHfgtnjJoNMoWZrFS04wjfNRKoOGGiC+TAqxboqj5P0HO3cWSsIc7Lfjs0XIDp
	MqY8yHtLrmBhH7GPbxOO6i/ECUgsfzxG2Zof91AM/iSs5m/IFVaMPuwI62qCh8Wi3JOTsh8H0JQ
	571PbvGXBRJkLU4l8K3tFvYhWkZ31q8ISJqQDMTqvfDru3zPbNrGfyRw+oEqAfQxienir78+n6P
	m9MbcQghugxcfEwdO88nXvIOj+L8cMkWnm0BfyAEqtlA0sOMc5gOyx0rfvUjqU8uZPuRWFM+nDf
	pxiuRtr/DOUuBIcjVQquNl980bh6Vi+5rrnBK4S+KcVJ7z+eYhIGwjE9pY/xrQ7KkxJ3biBoxia
	44bWZCzk9p9i6hkJ0/QVYBMi0u2vxeHXjIuoLAjIKFxvwbOFZYfvXPMKCHLStqE7gu/+2mAW5/j
	Yhe+SndYn2rFMs/8mhWvH4g2HiehWlQ==
X-Received: by 2002:a05:693c:69c9:b0:387:6fdc:9e45 with SMTP id 5a478bee46e88-3876fdca6b5mr4421498eec.31.1796596554334;
        Sun, 06 Dec 2026 14:35:54 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:e468:4155:5271:1f1f? ([2607:f598:b3da:290:e468:4155:5271:1f1f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm35905223eec.13.2026.12.06.14.35.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 14:35:54 -0800 (PST)
Message-ID: <79755c8e-f3f0-43e8-b549-3f1885434e45@gmail.com>
Date: Sun, 6 Dec 2026 14:35:53 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Bozhen Peng <bozhenpeng93@gmail.com>
Subject: [PATCH v5 4/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO
 HPT
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
Content-Language: en-US
In-Reply-To: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

My WUJIE15 PRO HPT uses performance (0), balanced (1) and low-power (2).
It has only USB-C power input, so I use the existing quirk to skip the
circular-hole adapter check.

I leave the resume profile to the firmware, which preserves the
selected profile on AC and switches performance to balanced when
I unplug the charger during sleep.

I expose its two fans in Fan 2/Fan 1 order, omit the unimplemented CPU
temperature input and leave the unsupported GPU mode, RGB mode and
fan-boost controls hidden. Keyboard backlight brightness stays available.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 44 +++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 1ba7375ae025261122797ca87b4a71ee0d4d5fa1..cbcc7670d0d0f9e3552db1d5d6216c622f27bc51 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -101,6 +101,7 @@ struct bitland_hwmon_config {
 };
 
 static const struct bitland_hwmon_config default_hwmon_config;
+static const struct bitland_hwmon_config hpt_hwmon_config;
 
 enum bitland_feature {
 	BITLAND_FEATURE_GPU_MODE = BIT(0),
@@ -195,6 +196,21 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
 	.skip_ac_type_check = true,
 };
 
+static const struct bitland_profile_entry hpt_profile_entries[] = {
+	{ PLATFORM_PROFILE_LOW_POWER,   0x02 },
+	{ PLATFORM_PROFILE_BALANCED,    0x01 },
+	{ PLATFORM_PROFILE_PERFORMANCE, 0x00 },
+};
+
+static const struct bitland_mifs_quirks hpt_quirks = {
+	.profile_entries = hpt_profile_entries,
+	.num_profile_entries = ARRAY_SIZE(hpt_profile_entries),
+	.supported_features = 0,
+	.hwmon = &hpt_hwmon_config,
+	.skip_ac_type_check = true,
+	.skip_profile_restore = true,
+};
+
 static const struct dmi_system_id bitland_mifs_dmi_table[] = {
 	{
 		.matches = {
@@ -225,6 +241,14 @@ static const struct dmi_system_id bitland_mifs_dmi_table[] = {
 		},
 		.driver_data = (void *)&tm2424_quirks,
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "WUJIE15 PRO"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "WUJIE15 Series-HPT"),
+		},
+		.driver_data = (void *)&hpt_quirks,
+	},
 	{}
 };
 
@@ -629,6 +653,9 @@ static const char * const default_fan_labels[] = {
 	"SYS", /* 2 */
 };
 
+/* The HPT firmware returns Fan 2 before Fan 1. */
+static const char * const hpt_fan_labels[] = { "Fan 2", "Fan 1" };
+
 static const struct bitland_hwmon_config *
 bitland_hwmon_config(const struct bitland_mifs_wmi_data *data)
 {
@@ -699,6 +726,12 @@ static const struct hwmon_channel_info *laptop_hwmon_info[] = {
 	NULL
 };
 
+static const struct hwmon_channel_info *hpt_hwmon_info[] = {
+	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_LABEL,
+			   HWMON_F_INPUT | HWMON_F_LABEL),
+	NULL
+};
+
 static const struct hwmon_ops laptop_hwmon_ops = {
 	.visible = 0444,
 	.read = laptop_hwmon_read,
@@ -710,12 +743,23 @@ static const struct hwmon_chip_info laptop_chip_info = {
 	.info = laptop_hwmon_info,
 };
 
+static const struct hwmon_chip_info hpt_chip_info = {
+	.ops = &laptop_hwmon_ops,
+	.info = hpt_hwmon_info,
+};
+
 static const struct bitland_hwmon_config default_hwmon_config = {
 	.chip_info = &laptop_chip_info,
 	.fan_labels = default_fan_labels,
 	.num_fans = ARRAY_SIZE(default_fan_labels),
 };
 
+static const struct bitland_hwmon_config hpt_hwmon_config = {
+	.chip_info = &hpt_chip_info,
+	.fan_labels = hpt_fan_labels,
+	.num_fans = ARRAY_SIZE(hpt_fan_labels),
+};
+
 static int laptop_kbd_led_set(struct led_classdev *led_cdev,
 			      enum led_brightness value)
 {
