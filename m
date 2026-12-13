Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199924;
	b=AGdlIiseIXcV4zw/zebEGELbeHvWyTSJM8p5YW1UqNL1ANNXHPUFEm/mYdZtLYmqPMfS
	 +Hvkkj83J4v4xZPk6/fi2gygtSTHc/9PNuSS9OtORelBnRpcEBDsrA789TYDr+jB8TYFg
	 tUKC8CeYevnvD2jmBpG1h2EMUpbyY5krW20KuwSM9I8d9RmJSGUt+01mmaARFFOw+Pc6/
	 QSEVCH45aOEUZX/tGcPyWiQLnksiL9xhZaUb/5UPek2BVwPmbqLEjI65No1C1yn+oPwPQ
	 EgbRASGPaq9593R3y2SxMBZqFElezVFwlnACMF6JlXqlCxTxK+4ttyJyA6VKpyte5Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4JkbDWlID9fyxMmrXTay7LGEO+4N1dtLzIRRQT79T4Y=;
	b=qgOjgV1MYErYt4qsyRPmaxqxawXv7k1IcVVsbJRRddOMh3EUuR1B1X6OcgkpjMc9YM/8
	 P78hYPaPxz4jRpp39bXN0mF0wHFVRn9WgiYDuW9q99yYY2LJehj6OL78gIcto/8c8ZyX8
	 7xgm5ir8NNh32PytHrsav7ejFuOtxYHGKN3zzKJWXDTkuLn/rMNjrIaUheRDqKLIfGraT
	 PWLhOESqSZLpDqBkwjg8YDcz9sqFQXr7ivba6pFdWLRaEA823r1j470zMVJ1fOGcxpdGN
	 7mR55j5+BSVoj7lUeOFKL7dOT93IdZ+TKV3uPWnqHI1Yy4nwzJgTOSKa8OnsPYtl4yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o58PaP7L;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49F0606A682
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E49F0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o58PaP7L
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so4448091eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199923; x=1797804723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4JkbDWlID9fyxMmrXTay7LGEO+4N1dtLzIRRQT79T4Y=;
        b=o58PaP7LEByr45oWv+usMKmUll4nbUdWBH/zFPzd5tbyS6xex+6BjDRz2IZ2XD/561
         NwNuT4StT9W5J1f2eamajp8bu8aRYMsHvJ/MnjYLJC3spym6L/FdFi7/X+6SNQbSYUlz
         FEEnttokNOTj8Z6bPckbd3leCZapYoRg7hfaIQ/D3sOvfoDxGNEgP0Z4WZF8yslfp7PH
         q1F2kyLrUfHLorBVcRwSKDLKVZeeKWgFfA7r9QRsn36RH9KsfBz8d3saJc1Em5Ogh6Bo
         CW9D9Xzc2TOHlwLshskkiqHXrJCpzpMhcd/pf85mHz/j52edy/Syvotgflsl0uzTB6WS
         krwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199923; x=1797804723;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4JkbDWlID9fyxMmrXTay7LGEO+4N1dtLzIRRQT79T4Y=;
        b=TdPIwo6cWRUShTu2vziF292CbWAT8bMvgTufrzXYRhthOSYKZiP+Iy/8ssUGnjnGzi
         p9MdbnNRhOBH4MwQgRv9xXaCVOlOJF40p2vsPgMBT8Bi+XTRCh7/cTu4PjrUUsZUJBkS
         6Xkmf1wjaOzfyI84FiSWQUPs4DecyRxtFz+0mk9KdH6LRjizbMMDkzQARZ77KriuX6qz
         GPdOjwokpJph7Ez5tpBI4i6yEEQbTiwH4b/C3cI6hBSqQeTuRytwCqUdJiO5qZV1noSP
         9v6vJgrL3lUXSQAnWfpi4N5DtrJtOvZ45ybgezbA2odcWhaRbGGgu0RMXGVxW5Xhwy/9
         Y85A==
X-Forwarded-Encrypted: i=1; AL+hErHX7pr1p9QS78oPoPr4NzRaaRgkjHT1/3Qz4paBIKF1MZ6VwQ7uzW6NGCIVB2IACLuS6AnEH4OM8m5RCfs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzNh2DzMxmyLyyeV7SMZVyZzGBdUloGRFE7L+ePkjteYDO4tsJ
	f3XA1QtDKF+UndXhC+krwSiRdal3uH1As3Ln5VHiy0HOr1ZI8CvB7Py2
X-Gm-Gg: AZFdTZcVUWkHk3t7toREL8oeX/9YvcsCUeQpU1vUYmazYbKlrrE2I5VkLDbIVyj9YH/
	0Q7coTFivtSHR5+X2brekj1Cu+LTSFP9CS0U3SxLksrqmfN9xP7J/MyWiSyYDtAvzSvNmjYqR8O
	kiPrW/3pb9Z9N/p+ZUsPzy5SY0ID1DEPH0ImFLJLMDcij5aXmu8ImjrnEkIFICyb9minyagB1k+
	aCISHqrZE8AfrLHAbPXVa7x5IE4O0TdbiolCJfo64C2eLvLAesqXHMiENsWtTwcRsqVisC2+if0
	nV//m4Xl85lmaenP8NjWBzAjTJTNaabV254yJK806Iv1RHv2DNCdM4JpFyHxmuk+1Yqj5C4+Bgh
	+4y8I2NYlb3jDQmrRXQ8KskC4oYsP1mP9mh+X/1nJ2n46zZbVIWUGqudUq0qqRmfyRFTa+KnVnr
	IqMg9P2iZfd5XXV3YBYnJVcu8edPSwPuQrFxmJi2EVGPoG+4FHeoLDb5eZEvmhNE2J8WfxUAHd2
	TZgDg/F1vXC0ZwIygetpptoSB/jkCQPl2skczJ+jOfkHeUFb6QTSzc4HkgUljlTlvrUbXfVfHFe
	s+zVyH1CigqAwX8mFxeNhLO3Z8JvnHqBcqqnD9wn7CdWFBbGYkXTMkkzI126FlGMKxZzkMZnagg
	AafHHmy3wy6nJmeCll4zw6t+xHJgo0w==
X-Received: by 2002:a05:7300:fb8a:b0:387:4e5c:397d with SMTP id 5a478bee46e88-389f6315e6bmr6579326eec.11.1797199923026;
        Sun, 13 Dec 2026 14:12:03 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm22955762eec.0.2026.12.13.14.12.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:12:02 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 2/4] platform/x86: bitland-mifs-wmi: Describe optional controls with feature flags
Date: Sun, 13 Dec 2026 14:11:59 -0800
Message-ID: <179719980520.5549.2292672714148569646.wujie-hpt-v7-2@gmail.com>
In-Reply-To: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
References: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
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

The WUJIE15 PRO HPT supports keyboard backlight brightness, but
not RGB mode, GPU mode or fan boost.

Give each optional control its own bit and keep all three enabled
on existing models.

Reviewed-by: Mingyou Chen <qby140326@gmail.com>
Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 41 ++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index e03f98c87344ff3e5f20e8971e56ea5c333f03b8..3b62b8d4d949ec4d30ff3a9d79dcae8d9116a397 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -100,9 +100,18 @@ struct bitland_hwmon_config {
 	bool has_cpu_temp;
 };
 
+#define BITLAND_FEATURE_GPU_MODE BIT(0)
+#define BITLAND_FEATURE_RGB_MODE BIT(1)
+#define BITLAND_FEATURE_FAN_BOOST BIT(2)
+
+#define BITLAND_DEFAULT_FEATURES (BITLAND_FEATURE_GPU_MODE | \
+				  BITLAND_FEATURE_RGB_MODE | \
+				  BITLAND_FEATURE_FAN_BOOST)
+
 struct bitland_mifs_quirks {
 	const struct bitland_profile_entry *profile_entries;
 	size_t num_profile_entries;
+	u32 supported_features;
 	const struct bitland_hwmon_config *hwmon;
 
 	bool return_code_at_end;
@@ -119,6 +128,7 @@ static const struct bitland_profile_entry default_profile_entries[] = {
 static const struct bitland_mifs_quirks default_quirks = {
 	.profile_entries = default_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(default_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 };
 
 static const struct bitland_profile_entry tm2107_profile_entries[] = {
@@ -130,6 +140,7 @@ static const struct bitland_profile_entry tm2107_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2107_quirks = {
 	.profile_entries = tm2107_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2107_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.return_code_at_end = true,
 	.skip_ac_type_check = true,
 };
@@ -143,6 +154,7 @@ static const struct bitland_profile_entry tm2135_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2135_quirks = {
 	.profile_entries = tm2135_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2135_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.skip_ac_type_check = true,
 };
 
@@ -159,6 +171,7 @@ static const struct bitland_profile_entry tm2309_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2309_quirks = {
 	.profile_entries = tm2309_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2309_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.skip_ac_type_check = true,
 };
 
@@ -173,6 +186,7 @@ static const struct bitland_profile_entry tm2424_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2424_quirks = {
 	.profile_entries = tm2424_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2424_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.skip_ac_type_check = true,
 };
 
@@ -889,7 +903,32 @@ static const struct attribute *const laptop_attrs[] = {
 	&dev_attr_fan_boost.attr,
 	NULL,
 };
-ATTRIBUTE_GROUPS(laptop);
+
+static umode_t laptop_attr_is_visible(struct kobject *kobj,
+				      const struct attribute *attr, int n)
+{
+	struct bitland_mifs_wmi_data *data = dev_get_drvdata(kobj_to_dev(kobj));
+	u32 features = data->quirks->supported_features;
+
+	if (attr == &dev_attr_gpu_mode.attr && !(features & BITLAND_FEATURE_GPU_MODE))
+		return 0;
+	if (attr == &dev_attr_kb_mode.attr && !(features & BITLAND_FEATURE_RGB_MODE))
+		return 0;
+	if (attr == &dev_attr_fan_boost.attr && !(features & BITLAND_FEATURE_FAN_BOOST))
+		return 0;
+
+	return attr->mode;
+}
+
+static const struct attribute_group laptop_group = {
+	.attrs_const = laptop_attrs,
+	.is_visible_const = laptop_attr_is_visible,
+};
+
+static const struct attribute_group *laptop_groups[] = {
+	&laptop_group,
+	NULL
+};
 
 static const struct key_entry bitland_mifs_wmi_keymap[] = {
 	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_OPEN_APP, 1, 0), { KEY_PROG1 } },
