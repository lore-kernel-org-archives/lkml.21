Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596531;
	b=Aqv4QggDbgXNIg/YGoyaS/Mu4hnqhNu6+WSDhwShppmo/2yNiNGpQzch59kwSAYciQDu
	 FJp/+mb0/kRYN/UJwHX/lEUZ2O/+3vXK6Npe8+NDQVLyh1nQ/Vedbd1l99G7MMKnxVzD2
	 HUTjVEHEAPei4YanxYPyxGJG4olR6oVe24x1XVSCQyRliuyZV2Xx+9vv4aZDN/XHUOjKV
	 Bo43zsQbE/5fh9VEb+Cy+Pc/6S9pX2vAwF6VU2d4wERqomRmvarvBU2LKtlm8whkQ2sUh
	 ULPw53BQ2m01jm8lDJKxp8k+ArmgoeW+WO4mzECdAngTR8Ixhs9pOZ9yftw0s7D8dvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OHQyK68gDsXYyKuIl+0dadQVU5KhLAJznnvWYBYRW+Y=;
	b=uhFCi6erQth0Hx942DVMRCmU9jO8YO+WcAaC4cChyPmyeMgID6N2U0csT6lRwb/adv7O
	 OWoX1oTWPUmj8oNxaMKhHtcS6NSdkA3wUkxWLTV+OVoMK2fbE0N8q/qgr4zBzBVi/v+EM
	 3n+QHXOc9gw3gbElFaamb1TJS5U+ABKcDX44wHxLu8RGDj/KeObZb1EArqPvea9AIF+1l
	 +u7P6AMoXffQJnMoMYuyHK/U2uXKIHdoawwfhjkOjAu780nP117sBnyTHnhmbeY2UeKmG
	 fdqxOF72oubJaqAFeTrz1Fzzk5VCDJY5Cs52680Fzg62RVgye0HSgDUa6g1+vyzjq3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ByGK4SZK;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8066B606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:35:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8066B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ByGK4SZK
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso6074388eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:35:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596531; x=1797201331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OHQyK68gDsXYyKuIl+0dadQVU5KhLAJznnvWYBYRW+Y=;
        b=ByGK4SZKT3Wp+KyEt23t+S4a8azZiSuv6enWAp6Xi2Ky7Sj3LYiJ6S+Py2qNKYyYFn
         BIi5sCbgPMJPFDWgyQPm73EWwJ4f/hbnfn3rTO9DNdVP6xV94FCieHlf9YMj2trVYgQx
         sELGsjQWz/rcMLLgREZc7LESUxdSsf76V+pBCBWuz5MUELHWvNzgp/9vgX8w663YMGAi
         7RVLfR4dmzstIcc7SUpZj7NZyPxuK38PpKuNhzhV9dMtNx2U8ElftIZrApffUHZ7OYFJ
         nW7wcYgQRQtjUv3pJbJFk6Oy/ukC9XIpjLqxTlPuSVCF5//uulpcqDM3sz58sRB/V730
         IsHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596531; x=1797201331;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHQyK68gDsXYyKuIl+0dadQVU5KhLAJznnvWYBYRW+Y=;
        b=qWob4pJ+7zvLIxO87hytJyvgAjHKmr8o+uzmYJP7lcQRq+lXmTTZg1ygKoAuwfzld4
         SZYH3TZJEIfcb6kQCwu1QrVvxqJBE4jm6w99oRxlKI65MN8HPBfCeRONvFwBn0DRSsJ5
         CQvtAsLTAPZimk14vKfwhx+9aH4q+bHMABroSzZO1Gm8EuefRTbQ5FXSEayD8tAJHfZl
         RQWMeZI6g6A9473rqXve2fY1kq/zA60OO2YvNnuzabOaXyfMPES3dygj+/Xhb9Ax/zCy
         oP2zd3JFAnFvoR2TO9ho5Ck/H1D6MUOTkb41xGxXKdsoAvqaPiqgQYQKZEgs3goeF1JV
         7now==
X-Forwarded-Encrypted: i=1; AL+hErE77AhtWfHgHspLGklG1sHIYJjWMcmTMIqVQVbim1yOJO5cv6XnAQawY9vikzqQJ/y6w/aSZTSdyXL3u8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCZWQ49l9u2puWRvRKpgR6tEDHotrsd2mZeVQUx7P+iqcPJZpi
	oDFVlvCjQAxmOTeDPMSoQPiZz7TnDX9Qx5WT5mvIeNSgtOe73v02o1kR
X-Gm-Gg: AZFdTZdFKvpTBvsop54gDfBz9AcRYWV0knwvdAMcUHzdQRYz4QmR/3IQCw1oII43RXB
	Eih2VM4fyjH9F44sM/sXe4DaDZjfFcTNTorH5jYTOe6uLNXkxk0TxV0HAHrE6rmlPFKrOWG36+e
	nBrMQ5R/9Mg4eALTOozotPdP7Z7cY5KWZ7rddc5d5h7DogzEzOiIp4iMsWdc9HrsWQdf+vqc44G
	mV9hyohWqMvpmoaBz1z8KlQKibVZWeTCFV1dt9fcF7fHZ3ef3mlERQ53EsvUOoCEVTZCdRqXQUx
	0YaVAjI1fiP68FgUjg8gVPLnwhGW4Fdi1AkPSwW3NQxwCPBqxZrL4t/xCiYPO1PQMu6g8W1PJSo
	YkH/p3PgjUsNLC7imahYeIHiJW0XZJWzq6z7rcv9aEwl7iP5Y6ZDPzVuOAswz8Ig9Rx5/yHBMdZ
	taNeNzEVm0RLHNkp30GAvHh7NIdCOma5nCq1BL0ElpTt6jxKDV6lCIgFiATDpJugh/K5FpW01iD
	V8HwgT7X+nVxLRKS4VDTB/2WxJEiiAj+ugyUMcaYint20Ieu3S8iVDA7E31Lc4d8UA5YAAIr+ge
	UdFONVZnWrUVTLkv4wkpAYqchQKAIjv12r9StfpNunANsMBorMiIANVqDKdKQJK4peg85kjCc9b
	ZIS2UFeuP
X-Received: by 2002:a05:693c:63cf:b0:387:4332:d3d1 with SMTP id 5a478bee46e88-387521a1addmr9107690eec.41.1796596530611;
        Sun, 06 Dec 2026 14:35:30 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:e468:4155:5271:1f1f? ([2607:f598:b3da:290:e468:4155:5271:1f1f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm38684402eec.19.2026.12.06.14.35.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 14:35:30 -0800 (PST)
Message-ID: <69f6f76b-47b7-4414-968e-e076571ceb2e@gmail.com>
Date: Sun, 6 Dec 2026 14:35:29 -0800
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
Subject: [PATCH v5 1/4] platform/x86: bitland-mifs-wmi: Allow per-model hwmon
 configuration
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
Content-Language: en-US
In-Reply-To: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

My WUJIE15 PRO HPT has two fans and no CPU temperature reading.
I moved the hwmon layout and fan labels into a per-model configuration
so I can describe its sensors separately. Existing models keep their
current sensor layout.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 43 +++++++++++++++++++------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index e0f7911faadd10c52e21cc4e19d362c2c2c0aa41..417574b39bb66119678c2eb322bc19bd0dff0878 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -94,9 +94,18 @@ struct bitland_profile_entry {
 	bool battery;	/* Set in place of the AC entry while on battery */
 };
 
+struct bitland_hwmon_config {
+	const struct hwmon_chip_info *chip_info;
+	const char * const *fan_labels;
+	size_t num_fans;
+};
+
+static const struct bitland_hwmon_config default_hwmon_config;
+
 struct bitland_mifs_quirks {
 	const struct bitland_profile_entry *profile_entries;
 	size_t num_profile_entries;
+	const struct bitland_hwmon_config *hwmon;
 
 	bool return_code_at_end;
 	bool skip_ac_type_check;
@@ -596,12 +605,18 @@ static const struct platform_profile_ops laptop_profile_ops = {
 	.profile_set = laptop_profile_set,
 };
 
-static const char *const fan_labels[] = {
+static const char * const default_fan_labels[] = {
 	"CPU", /* 0 */
 	"GPU", /* 1 */
 	"SYS", /* 2 */
 };
 
+static const struct bitland_hwmon_config *
+bitland_hwmon_config(const struct bitland_mifs_wmi_data *data)
+{
+	return data->quirks->hwmon ?: &default_hwmon_config;
+}
+
 static int laptop_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 			     u32 attr, int channel, long *val)
 {
@@ -647,13 +662,15 @@ static int laptop_hwmon_read_string(struct device *dev,
 				    enum hwmon_sensor_types type, u32 attr,
 				    int channel, const char **str)
 {
-	if (type == hwmon_fan && attr == hwmon_fan_label) {
-		if (channel >= 0 && channel < ARRAY_SIZE(fan_labels)) {
-			*str = fan_labels[channel];
-			return 0;
-		}
-	}
-	return -EINVAL;
+	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
+	const struct bitland_hwmon_config *config = bitland_hwmon_config(data);
+
+	if (type != hwmon_fan || attr != hwmon_fan_label ||
+	    channel < 0 || channel >= config->num_fans)
+		return -EINVAL;
+
+	*str = config->fan_labels[channel];
+	return 0;
 }
 
 static const struct hwmon_channel_info *laptop_hwmon_info[] = {
@@ -675,6 +692,12 @@ static const struct hwmon_chip_info laptop_chip_info = {
 	.info = laptop_hwmon_info,
 };
 
+static const struct bitland_hwmon_config default_hwmon_config = {
+	.chip_info = &laptop_chip_info,
+	.fan_labels = default_fan_labels,
+	.num_fans = ARRAY_SIZE(default_fan_labels),
+};
+
 static int laptop_kbd_led_set(struct led_classdev *led_cdev,
 			      enum led_brightness value)
 {
@@ -944,6 +967,7 @@ static int bitland_notifier_callback(struct notifier_block *nb,
 
 static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 {
+	const struct bitland_hwmon_config *hwmon;
 	struct bitland_mifs_wmi_data *drv_data;
 	enum bitland_wmi_device_type dev_type =
 		(enum bitland_wmi_device_type)(unsigned long)context;
@@ -1015,10 +1039,11 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 	}
 
 	/* Register hwmon */
+	hwmon = bitland_hwmon_config(drv_data);
 	drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
 								   "bitland_mifs",
 								   drv_data,
-								   &laptop_chip_info,
+								   hwmon->chip_info,
 								   NULL);
 	if (IS_ERR(drv_data->hwmon_dev))
 		return PTR_ERR(drv_data->hwmon_dev);
