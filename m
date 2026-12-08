Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702438;
	b=j5kBeaKL/nxfHud2k67vujjx6JdCs8CrgpxinEKhDA06tjSE8zdcYaf0IxVIREowO+pW
	 yOfol0OPY5LASmRdLQrjNaaVTJeqnOBVfWgF84hHzJ9lCNvEsBzmf7vBAAMBbY1waYcwS
	 qt++oM2vHhrQgZVl+rudc8z694NOa2q4iLCfZOaWJRP84RL1fGw+L7CWd3n7qaH4ysG+H
	 BO2rha4Vz/t48Y/Ntu0xkQ0IJbtXJqNuPUzTbXx5bggffzLVc81YgDTo5INVyI71KfvyQ
	 UMD+D+FmMrc8DzvQppZ2c1RqOEFxCHCnzcKikidaNHVU2bmluRiGPqH0h28h3o8n/dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=F11yvXMiNv9F39Qiuf4vAalmb8RlIMhQopkxAuW2hGM=;
	b=NW3ZPImsxQDKMKo2j8tTf5BzqyCM8TfRZbDnbQiQCJgBGedr09VWEAkvCalIIUJ3rGe8
	 +xHOV43q/AphLnTBfB9LIZXbeSJflqNg9DMTHxwdQIrOBBCBItg6hSLp50ys8pw0eq+uu
	 M+AaemPIqQ9dYnAkfG168zSDgYcb9+aEHwuSDRurrFRTueLW2rCDZsNYuMrGkPUFZvoxv
	 AwRpPJdbJ0Ju0qEe0430ZSx9AptW+n4eCCHOaj/5cSqNKq0s8KJSTJniixuaqarEvwT9Q
	 Pu6hG/mwnQWuDj4DR31k7AnKLDBjJxb02t1cwcjbWS4IZ3W6LdzcJwefy5Ky0efggJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Inv8O4KQ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33714606A336
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33714606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Inv8O4KQ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386ab9ab619so726944eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796702437; x=1797307237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F11yvXMiNv9F39Qiuf4vAalmb8RlIMhQopkxAuW2hGM=;
        b=Inv8O4KQvc4JZvk8bB+3zPJ47s7Y3HFAy2WAh7NdNfrfCrnvXpS7OPj3yl/XUsUBHb
         8ZSKU5VfWC5e6Qz1zm9pPvjZqLJ9sLiWkgVtHAoeJwPUdep14MHPwMCSAG3HYMLPq4YY
         mBY1EPKx1bVb8vefYqpi3jhKMQ5A2S2kyg5WuVgIkGDQXzINoOgWOcqFNMgsdblRE8ID
         oKR97g9iIsesVcRL/C7Wxce2svgEZvSKFspOuzhcFplDF0YPJlJuEgluFZn3GCOdd4MZ
         50fZs4BDljxdzrgYQxRZK90mI71b5UXb3Qtj3A0zSP40WpEq6rWul7twnRvqx8iR6b+f
         jCyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702437; x=1797307237;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F11yvXMiNv9F39Qiuf4vAalmb8RlIMhQopkxAuW2hGM=;
        b=oT5uIn0xPiOkQqcKjofuYk0LUdkOtaslnrVPnZEUPbme+JrHgTbyOceWiYkVHZGEf1
         muV43QgqLPuAGd4J9BkZ+fbKGghwLmrCjcKHjN50BwXhwCUAZ7kOT6gzxeXeF2XtfBJb
         jB8gMnVxJU0TCmkfTApmB+43zbY3ysQZ5MKgkoIQ+CeO/d+yP29lccDo0iufr2A33yQV
         Jqd+5yp3WTdPyZDGL4aNdUL1GcXeQQ9peu88ZyilnBUQQcQvdLlhlZzxE84LyV9ymp5f
         Q3I9NYjF+RFrZViPLCsx7Fu+oSNsYnnMUkKqkgNw9uTzLYSF5NWhdb/5w2YeWT0fJ3i+
         LYLQ==
X-Forwarded-Encrypted: i=1; AL+hErGB/jjP7IN4LBF2vgByq0WscPqP7O1kFCXLKuvNr2xUVhtk2gObeo4o/VP7KE0uMA+xhLaLywbYPWUbZ8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGHAUek3aIUACOYjPhZyBIm7m94hTSKL5PizdR8BvN0WHbUZFJ
	9AqWgKwDXizlnAtbhuczmbwlquKQDCoEbblFM7qnknFQurnVlnYY3D0D
X-Gm-Gg: AZFdTZfUJHFzoGa8BEnUaiufSICLzozXz/F7Qy+9I7FCJLxiJeDeEyV4OQkZsPcglh+
	/kwFc4hymOo/87Is7Ur5pV7fkeMAeOMgmV2JakGEI6wdmMiz1C7uGGxnyOQwgQM1SmPCd3rt985
	gkt3VxQPevdMUkyNLsazKDNxJlkuG/MbH+M/G08MUJ9jNAT7xdNje0oyDNKdKZDpdoUUHsZTARR
	owL9k7MoNkghoHMXZCIJxzyvDZOw0bca2VoNQfp6v17DnC6hAPr4u0uY/CW1XHPH9YpbB40Wz3i
	qNDRm8dJNs+slqEXzYWNrt/sbDVF7TgVF9ITpJQbwh7HrCtsg5A5CWZLqPSTmwuOX/R+Hf6gKoP
	qdg+EYlvqoJwyZZMjrAsHaDvxCLhVIghgOp7fI+Tq6KbsM78FukB0BEvDjzu4dGQLC2ZRUE3olD
	MVgwFXoYDuToQSGdLW3D+sC0ew+KYza7kYgO2tg308dVD/bw2mv3stCSY8yg8wEOIQo+e3uWtDq
	9jLRM3za3lwa+8gs+SM7h9hVbO7dHgIVlQzhG6PMJEF0E6A3+6B8J0T5W487SxyXZqlz6hIlcXz
	Bo+nRF/v1qHFZJHWpRY6EKPfhx6KDq0w2pKjhQ/uIBvbwnCQEq7wyYInl0MbBlCETOraQ4no2QI
	5Ob6kbZKd8yL72npa68GCHeUcfFSAZNs=
X-Received: by 2002:a05:7301:1a83:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38752153968mr13207201eec.31.1796702437094;
        Mon, 07 Dec 2026 20:00:37 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm45739461eec.15.2026.12.07.20.00.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:00:36 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 4/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT
Date: Mon,  7 Dec 2026 20:00:33 -0800
Message-ID: <179667650889.19611.9148605470025808819.wujie-hpt-v6-4@gmail.com>
In-Reply-To: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
References: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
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
index 5300dd1245f6fb3649676bd8b6ab0136ab2284ac..30de72926ff9906be7b818bb68a7b5f15dedb079 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -101,6 +101,7 @@ struct bitland_hwmon_config {
 };
 
 static const struct bitland_hwmon_config default_hwmon_config;
+static const struct bitland_hwmon_config hpt_hwmon_config;
 
 #define BITLAND_FEATURE_GPU_MODE BIT(0)
 #define BITLAND_FEATURE_RGB_MODE BIT(1)
@@ -193,6 +194,21 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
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
@@ -223,6 +239,14 @@ static const struct dmi_system_id bitland_mifs_dmi_table[] = {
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
 
@@ -627,6 +651,9 @@ static const char *const default_fan_labels[] = {
 	"SYS", /* 2 */
 };
 
+/* The HPT firmware returns Fan 2 before Fan 1. */
+static const char *const hpt_fan_labels[] = { "Fan 2", "Fan 1" };
+
 static const struct bitland_hwmon_config *
 bitland_hwmon_config(const struct bitland_mifs_wmi_data *data)
 {
@@ -697,6 +724,12 @@ static const struct hwmon_channel_info *laptop_hwmon_info[] = {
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
@@ -708,12 +741,23 @@ static const struct hwmon_chip_info laptop_chip_info = {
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
