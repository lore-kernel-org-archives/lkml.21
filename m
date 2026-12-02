Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184197;
	b=e3XJ15xm0U9PXcik+D941u14Jw3YdbjHF18RYc2qxsE7D2lp848+4W/tMFHHu+XCPZZu
	 b+ZVZwm7AQQhkczYQaKP7hx34uoCZOAbDg2XJlHw09XFuo3XLiTWfBFDcb1cD/f/BdJG5
	 7aFKFVMWOsWCTc591zSBJ37c4HretMaeuFQ5Funyuvxjti4FfVoZ0ipN1UqY+XQ/Krnvy
	 Jth+emn8yNNGhmmp/EUUKQMe0sU/SReYE35eJEFikV8Q8a3MUYPqicT5qf2E5tWsBioPl
	 KppqfeeSPIN3q36rxd5SLgWXmm4H4FQ+u4HJxi8T2+NjesTCYwC+GswSnyjiwIbQfPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=oR+xUQ1E0MNirpaPpw+UmtvMUdfcbdwT8rKCS7hunl8=;
	b=xNc9+jQ1d5AvcMW5YRyJv+xsAS0KKmeScAdSo54XWZYybsvGaXawgDdtScKSb/B7CK+r
	 UUP4UugP+fkXdgzgquZyuTOWYPeoRnVu02wpHUVZEyZYYgqXjVVRZYx0jn/Mb6zfy/0Ca
	 Z2IKlf4HFzXBBcpZHw/TrO4jHqMdfdDpxjAlSNxamGaLwoZ48/bKqZhKhPytIT8pcQHCO
	 h9w0NuPovASv1t+WgQ999qVRWAtl4JEEKKeunEPWVpquywaM20SzEQqLavkwLKqhgWoLU
	 +5gTmUMapRYMygVobvMv2ySyjGHC7Ia6A8XNZrBcSOlHVO+I7ALl5ZFBr+kBLR7Xtqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKhuyaC0;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DCF606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2DCF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKhuyaC0
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3863db981d4so17317546eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184196; x=1796788996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oR+xUQ1E0MNirpaPpw+UmtvMUdfcbdwT8rKCS7hunl8=;
        b=KKhuyaC0dNvcUUm0uFYvRgo2SwwOKR+HW1HQrfSivMg7ydKMnT/wwDWa2tgX15wNbg
         VJg5+GpNlz8Qi7BBBpYPLo/W8lagiEyuH8RazSp8fS0FjKSVcKqDuDpxCu4NGx05Kqbk
         AJuY/wPssPwbax9jfIVegN59rI9oxwoiA9sVny/RRefCfwdEo/Ns+J3Ij3E7WjkRQwbV
         1Ia0khQDI0mVhrXbk1/ensxlXUUp4w5QdUMFgyPb9NTpUYqi2XINXeyPWPJohZYd8wxE
         UV3/NnEcrpGFr0gp7GqKV1jecC2Vb8oNXGA2gGGPCx1glyt1TRajxTHKTj+zKyAD6HeP
         c99w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184196; x=1796788996;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oR+xUQ1E0MNirpaPpw+UmtvMUdfcbdwT8rKCS7hunl8=;
        b=S+WQGHIogxIftqKZMYWDRLKz8Oah5BKnanKuGTV/9uB0Fc+vk3uQuOX3UdZZ88JYi5
         gI+/sklWw/y+8BAfwFfIq98YTBXN19qFa/kBb8MMIqs7qELPE76/pw7z1l1w2vVHpN51
         3WPUfzljl+6PwXRoW8u12M4m1T8STebGTanxpw0UyR1jc27XiL1FzDxNYam5Hl+o+pyK
         DtgeS8AocOdbKdJzfgiP4IznZEHrAVh8AAiPgDduTF6/ifEL/sTkaifFANVDokc8DQLe
         Ch8Fryan1WaTmXjR8kAWgTVpz/Y5EoVa0eg6IV1vFuEzvG6b/jRgo8OT8H7b7QfK3Z9G
         ZtDg==
X-Forwarded-Encrypted: i=1; AL+hErE0o6yhvqguc3LIf/KKn5pYJLmmEDDFxnhKBSMFZ/NYPAcnEVLZgu/qautQcnJRW7FtSB2hZNPM6d+fMls=@vger.kernel.org
X-Gm-Message-State: APuU4Z9APRsOQLnttbEi+RbNIUVMxOVQLPMZS3gxhUFCswu7zB5ecoIM
	lsJAMl/LY0U5Dcc9CWxSjIGWvPp0+bgOarjw6OpujJm7srjIOqcuPc9M
X-Gm-Gg: AZFdTZfLUCjtlNLLyEol12+T7p7Mf8DXWAy/mKsRW5eDAAtYOYLaLGv5nlAziZj875+
	+GQ5I8wZqhxTEdnKDKqkq2haHkkRlPkq9XXVqxX/ywDG+8bFv8LY2ivyqNc6IX03BtbQWGxOgfE
	0LVVBNNRfFwsvhpT//14mI2TpGKJiMgcr2tWd4cMUWJkT6Nnuw8j5KJfr3hAlTWxDjGE220EJGC
	YQeasDYIslqderShL6h3EMi1k7AOYjEn81a+K6mMH1lSegbgaDdaIIq8FpCSPZZT1jRYlij0Pvx
	Mnlcn9OnXBPRPCWMHj5Is9cgv1eYAVC5KSmmBNlaAe3Rbm+PYgy8BG+tWiz56koYvQaJJnmbMSB
	QfKibSOI+uVMT1k1Zb6wqM4jYmyHArACDK2+F67J669yY1HEDSd8LWp+Z7VDMgZEdWG8cVjwDQ0
	EZeUwRvu7OJFFVNt82skQT1PUMQvsH/+3bFRb/DfZn5RL5kou9Oxo3sQ6CMjzGFMVdrLyCABJkY
	FBWjnFfTFycCk68tqluWX4sd3Mg8fnVUJ5DSGVvKohu47Meqh2zh0L/tePgFGb1KYld+A53Q1Ms
	XCYt6Ml3XdIHKkYnKGrInItOCVTuqSVpL8zv5D98K4GdLGB6GFjuoqDSvCmQcO1HilGCbiEHFl9
	EcMwwBJ7c
X-Received: by 2002:a05:7300:6da7:b0:36c:3b8a:8090 with SMTP id 5a478bee46e88-3856c9a302amr28321724eec.2.1796184195540;
        Tue, 01 Dec 2026 20:03:15 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:d166:e547:104c:84c3? ([2607:f598:b3da:290:d166:e547:104c:84c3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm80418512eec.9.2026.12.01.20.03.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:03:15 -0800 (PST)
Message-ID: <e4264510-501c-4d27-a60a-f37b5e23f3d7@gmail.com>
Date: Tue, 1 Dec 2026 20:03:14 -0800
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
Subject: [PATCH v4 3/4] platform/x86: bitland-mifs-wmi: Add a quirk to hide
 extra controls
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
Content-Language: en-US
In-Reply-To: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The WUJIE15 PRO HPT does not support the GPU mode, keyboard RGB mode
or fan-boost controls. Add a quirk to hide their sysfs attributes.
Existing models keep the same attributes and permissions.

No functional change intended.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 43f709714edac3d731378349f9fb5cbf6b1fc09b..9fa77e667a1a8ec7e152555fd47a56711e484095 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -108,6 +108,7 @@ struct bitland_mifs_quirks {
 	int (*check_performance_capability)(void);
 	const struct bitland_hwmon_config *hwmon;
 
+	bool disable_extra_controls;
 	bool return_code_at_end;
 	bool skip_ac_type_check;
 };
@@ -836,7 +837,27 @@ static const struct attribute *const laptop_attrs[] = {
 	&dev_attr_fan_boost.attr,
 	NULL,
 };
-ATTRIBUTE_GROUPS(laptop);
+
+static umode_t laptop_attr_is_visible(struct kobject *kobj,
+				      const struct attribute *attr, int n)
+{
+	struct bitland_mifs_wmi_data *data = dev_get_drvdata(kobj_to_dev(kobj));
+
+	if (data->quirks->disable_extra_controls)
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
