Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702436;
	b=YEOIM1Y7E4CZktzoJyOM3cCYKwZp5zbpzPFklcDOFZbCd1lyuB8z2mcBO7+dhfpiIV/8
	 EqdZdwfX2Eb5yv+o1XnExpCUl+YeVLmFNOtxbDWvbGy58cp8SsKBgaLm4+XUtW/unlgDQ
	 KcRvzc0Z4QvxNd95QSI2u1f45R+vfUCm3PoURYk6msJFpBtuZdbWY/mkjDW8BVC++yZ92
	 nXvMoxXBFuHFjNgSiRK+7XLYW1tUb9CDei/2FXLMsRsdbURWVLICdhHPR2M1n8aPLnk+6
	 ABH4plncSK7VMFa7mbnKBaxiaLgQYIAB0twa4ndSvLlO+80Yu0i38VH2t7e8WxPq00g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jUPWpAfwW6p/HiBP2ffs8abPIoifFsru5EUfVCHqfIg=;
	b=cHBNQp9r3920x0ytLStIxk3d1ds4bhsZmpg04iX+jbyxGtPVGmQizu00miGb7yNo1JWB
	 XfaCmpJS6yRqixiLdSP/molpkpmyuBa2ZY2sXKZ43KVPEfIryChAN4Jafi2kDwdNpcDkP
	 pPR/ZM1ndWLkyhxEN3SWuocZ/qAlfSggt+AemMA1D7aifOr4uLsCxWT3qU0ZF5DqRghTy
	 PWLVDy6RCPLd/XMvIzDE2runYem+OSVGdjXpLI4bXsWhRGQojUmGJDVy0avrN51d2HqCD
	 XHCPFbLLfrLjL8QpKOK4eENWi3yecQ8faPbTg2KkSkFPVG9isbU7MbJJ8ma+IN89Hkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z/QM+S52";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65179606A33E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65179606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/QM+S52
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38190551625so5444619eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796702435; x=1797307235; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jUPWpAfwW6p/HiBP2ffs8abPIoifFsru5EUfVCHqfIg=;
        b=Z/QM+S52P0ptuxC0lMuctqd8Uq239U4UXHvhwyuSnfOcbYXH4GcM5RIF+K/OwRD8lb
         LoQNWQOo36HL5rLWMvKbO5JAr0ljeBliCZ+5EX1j9ocrfYo9VOaLM3sLcL6zvY7wMoVf
         RP2LS18jnHhiRQFfFStEJwQDpBWl5/C7OJsgGT/7ZTgEcv+tXI73A4Z1I+5EG916KRpJ
         JQwcD0Rne7qUQdEwvu0e6sMORrwUNDWn7jF5ZvdSgBChAwNof+gzhWv1CT4Iw+yO6qud
         wlwxMduKNQPHJTeC9Fe0i3dctcSD184zrwmCSPtWGhjdJzLPKFjEPED1ZfVvtjSTW9jW
         P54g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702435; x=1797307235;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jUPWpAfwW6p/HiBP2ffs8abPIoifFsru5EUfVCHqfIg=;
        b=y/0kT3UJjttr7bdOvLB0N5MlOwF1G2uwKEEKUBEGBShK7/NV0GqdK5IGXLjXdHlGW/
         rgnlXipteZXlQ/b6ag289wo5OussETdteC6JJIyBD41T4yBjlzvjOl6fNQPIWSbn6Hv4
         sh+JpWY5jufylfftyU6uy9j4dgP49/UK6BBcfFRWb5K4SpFkGJFeQJODfGZtUhnJOKdQ
         8LmVloFfS8XLR92RYKfV0u9C+KihYOc3OV9KSWkMAQdKslPYCdasWsmBQOcUKUfOiLJ4
         gvB/r2yxabZhv1C0nF49ul1eWd9lLImG4EGEfjEI9dDBxBIhZPKCq4BNSiSXpCDzsmpG
         0s4Q==
X-Forwarded-Encrypted: i=1; AL+hErFpH0XuQeZetCUyIADaA3lp+JZrlZxrpaguZ7jtt6gjLDJea414Oh7K/tUj/iDLTl1xOjkYZlPWIxGPLbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdLepMv4J8hqcMswigR2fkKLps3TwpmqcV/BMvl1VPQSamDaMV
	cBWFcNPiGM3WbWd8aBVXo/fbHlh0eIVZThF5m14x/ManpwkdGo/kfWcs
X-Gm-Gg: AZFdTZc0OuaYkpmrN/9J6KNqvDKGNPkrBw8NipERaYCuVb6CghIVG7ThBTfsQjrG1L6
	zMSlZN8TSARsQpJkNO67klmwbgEjbSPYOZLoLlT5f8wLmMjXu04R6ShER+wLOEunkRSA1gSlPuf
	3a/nhYYmu4LLMRDoVALAak7yWxbikqUottOS9N5P0D/gijOsE5R+wVAt9kxT/odETM1ZYrVo+P0
	LvHA55XCS3lulVhySsdjCrdz4FH9l3GGsWChUK2N7hz21eYmesffnzYAv3CIaXTuiviRW14nPch
	IfdRrEj7V3u3UcOX/zffewmine8E37P3JZCrMQd0u+KwAru2TsE883hmNQJZg+leE1+mIXmsHso
	kVtkrnfYbVU9h8tHhwHea04/42xgnenolAUllBOzhfAqknTh7IbwenqMoJNLiYfllJTUMf6SP4o
	ZaTzhYj7UULhYoAFaEPlelqOvh2vnLBu2PGeyt4KiEaCCioq6f2whgjFCy5xYjjuP21rBDSMzOj
	mnk4aLIOs1303XAZBOmDWxZMsRxe6yuxkfhukL966wy7sBAtHkLB/yyck+l64ONv4zeQlnPJbHQ
	H66icEzdbA6QoNLXanjC53BDJMwMW9dHfEgbTPGrgLtaHpJy9GXOuPwsOgbo8/qVZfgkc2/Tkxm
	jz1eyA3Gmg+FDloL5KKhNBeT6zGe+Dw==
X-Received: by 2002:a05:7300:56a7:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38752162d3cmr13681838eec.14.1796702435319;
        Mon, 07 Dec 2026 20:00:35 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm45739461eec.15.2026.12.07.20.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:00:35 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/4] platform/x86: bitland-mifs-wmi: Describe optional controls with feature flags
Date: Mon,  7 Dec 2026 20:00:31 -0800
Message-ID: <179667650886.19611.4088135354660396764.wujie-hpt-v6-2@gmail.com>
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

I need to hide the GPU mode, RGB keyboard mode and fan-boost controls
on HPT. Use a separate feature bit for each control so models can
expose the controls they support. I enabled all three bits for the
existing models to keep their attributes and permissions unchanged.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 41 ++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 2194eaa1268219e56c47d9fb1ffb7cc475b3ce39..50369251a8c3039b2f41fece34647b8b20d646a5 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -102,9 +102,18 @@ struct bitland_hwmon_config {
 
 static const struct bitland_hwmon_config default_hwmon_config;
 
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
@@ -121,6 +130,7 @@ static const struct bitland_profile_entry default_profile_entries[] = {
 static const struct bitland_mifs_quirks default_quirks = {
 	.profile_entries = default_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(default_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 };
 
 static const struct bitland_profile_entry tm2107_profile_entries[] = {
@@ -132,6 +142,7 @@ static const struct bitland_profile_entry tm2107_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2107_quirks = {
 	.profile_entries = tm2107_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2107_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.return_code_at_end = true,
 	.skip_ac_type_check = true,
 };
@@ -145,6 +156,7 @@ static const struct bitland_profile_entry tm2135_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2135_quirks = {
 	.profile_entries = tm2135_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2135_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.skip_ac_type_check = true,
 };
 
@@ -161,6 +173,7 @@ static const struct bitland_profile_entry tm2309_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2309_quirks = {
 	.profile_entries = tm2309_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2309_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.skip_ac_type_check = true,
 };
 
@@ -175,6 +188,7 @@ static const struct bitland_profile_entry tm2424_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2424_quirks = {
 	.profile_entries = tm2424_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2424_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.skip_ac_type_check = true,
 };
 
@@ -876,7 +890,32 @@ static const struct attribute *const laptop_attrs[] = {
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
