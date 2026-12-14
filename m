Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261290;
	b=dRS2hSHxdlJGlPD/qbzc/n6CjuX9pjMqlpUQrbOrZNWBiZtJL8fTIuQOoPo+6GhegOFd
	 Jf+N/mPdMD8Zu1N4a6I7CRxAIKUWkQLNnd8fru77ssgh+3remupzd6LZtLCoyMsPEUzHE
	 8XJ/OPVKMqAJoXfAexMCCN+hGCUBz8vme7vLrKdL69zgHtJ8mGRq7WgkaHSq5twJdVSOm
	 /L6DO3AfbOse2DN3hZKT0NyJY/nlC/0bxyi/6L3BWZjU5t2Pcavj8pkC6Ry25MMdmmXBl
	 f4rNfMZ1cQKXLcrNKbmQ97kWy1l372ZfAQWK/oiV54IjAbCqmKdh8N3BvWzlKv6yoKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LVu0tAigNTB/fUCCtumjBwTs9jrXJeboGijXKHB4iSs=;
	b=swRzmm5xp3kap5LWIMm7OpokCivEBtDCfYWvDgaix/ewYbl6El7C7cO2VJQWtrsaXwpZ
	 Q9T9Og2yD0wOknV5xJT50MTCNeriNmb31EjCpzOdyR3zQ1vM73pDK4AxiNMSchoFxVlqv
	 6W3eDybqFEpSEDgiGM1UDSJi5o05mlg/5gLxnUYUvp5shYuoZ0mJgZlwbDt/avj/YXc/w
	 ITgnEBVin/PYwBlsWFLBC615YOxbaGjno1xvMa6Z7RWsaYCgmgBzr39cxDLMHNO68b5C9
	 broS3FWQSViHDQJW5+MMOWpSjO4ZeR5kJ9zGM8h//flYF3lR4kYLSiJdk27Kbn6Rk/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=teNXeGFm;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640C8606A688
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640C8606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=teNXeGFm
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55abbe80d3so613806866b.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261288; x=1797866088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVu0tAigNTB/fUCCtumjBwTs9jrXJeboGijXKHB4iSs=;
        b=teNXeGFmhMUBIgzcg5Klp+8uXRGoxeQ7oVcrBhdTfIVO0L9XOHNh1KtWaQhhaIBW0w
         uAxxTuIMYp2sRJ0feGFMH2oBfJIHcvIQR/n435fQUK4DCH1MEgPW2f+Pl33Dbss6BUpx
         Q68/WopG1xPspqJjV5PRwNg8FzUAUk023peepn8VSeuI3kGUUSFSktcI6i1cYoSuDjic
         pufyktaW9BZ+tO/v2aBHAgwQbG2wjkgDgEWh75tUHx7PVwY3HCUzNbAd6XDKMJRNaaQx
         dHxvRFy9VWhOTje592bgC2UBBkQoSJ4lupjjrojhpCKU6EkrmtAWu0S5dzD0FC+T2cK7
         P/2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261288; x=1797866088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LVu0tAigNTB/fUCCtumjBwTs9jrXJeboGijXKHB4iSs=;
        b=Tx5HF2x56TpxeD9ztPpoDXoVlnUScfo5a929p+T51fzaiC7gYHzmTkHvC8GekuL3tO
         +G4cO1ElSZ3yversE8Jxv3n0Upy2FfRaSIh3qRkyd2VpF83MLzdpPpifycbVo3FXLYHl
         jjBhMYlC0IOmVDvlGwwKST85VHW1adknW9y5SH/VdiVz592JfkNfU8ollgZrDD85Er0s
         K7kM64sFAalg9nq5PqERHtkaExMZ+fHpQSwjVsgE6vQZckgjQK5Qq2+T6/JbAeQHkppK
         9SwD4lWUnoY5cvzutvuRd5vi0Vwho1iNRdQ+jGyRx2JpMJYpVDkLXCWPlDPHGntDvj9S
         Nyvg==
X-Forwarded-Encrypted: i=1; AL+hErGfRnJD2M/bjSrw1DGA+s6grEkqzg0QjWSbJI0nYXAL96OssRa5Vn2nPxoFnItnCBMlQkOqrqDEog4+Big=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lKTQt9txX+4XHn6CzYGUB3+OnXOv1HohGFDI0QHhty2mqxPsS
	dFj/TsV9ZzhgWaxmwBAq/pA1fkb3VxPL4JYX7oTax3gnzEv3JmcKF5iy
X-Gm-Gg: AZFdTZcZnWGOVCe1FclBKzr8ZNcwhh/DLzgoqqGXgAGpEp1HK1RVE4PqLawdWeZ4zIY
	3TzFbWNxCv2vWinNmcneL+YPnxE8yUhrmL2M8Dv0Gul6qYRQ0BJVKudGrG+UtyaGgtRcwYN/JML
	k3jioYsBGjjclDcb0SdjJwGgSIonStCevmMTGD6dmsU/Rv6bt6AjSZiu6DBLlmECcLfCzQNo74L
	8R2ZJzOjyhqVudI3ls9OGFoLgRJjdgt2+xvhgIlTvW6/lzosSy0rRyPgyZwC6SAwaElR2EZJhfL
	rm2ytDUpS/wKI+/tlzoyuTf3FYyUw96+C9OF3oRa0UZ4E15Jdc9m1K55mTP+QuSjCBrs6dmRM60
	P20a+Y5xD3AHCpzIviYqQljasNnRabfCcrOK4/WzAC3A8ZmskyqR8tvBLEjqAuHJAPbLTFIrZzn
	Bi9NhZNtMPglREvrzSii8n2icoPQ08jdr2Ksy8J+uRdzaPp8mIlemXoDQX5toLuRpWbbywESNG/
	EtbSYUo2R0WHuA4NpCOD2NdN7nbtOKPAplKolmqsPRYO5PYThv1mtQkK/zzJzS8vQqrIwvO1ua3
	H74Ai7VHscXaDwKF9iBdcSunMdDlgNLmNAse0aRmwoPzRKaF5xG0aWdn2tRiE22qcSUX7OcCV6j
	NsxOam+cpiw==
X-Received: by 2002:a17:906:c14a:b0:c55:8953:a755 with SMTP id a640c23a62f3a-c55ede083c7mr460162266b.44.1797261287388;
        Mon, 14 Dec 2026 07:14:47 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b7413sm192069766b.59.2026.12.14.07.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:14:46 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] leds: lm3533: Support getting LED sources from DT
Date: Mon, 14 Dec 2026 17:14:32 +0200
Message-ID: <20261214151432.57753-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214151432.57753-1-clamor95@gmail.com>
References: <20261214151432.57753-1-clamor95@gmail.com>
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

Add support for the standard `led-sources` device tree property to
configure the mapping between control banks and physical low-voltage LED
(LVLED) outputs.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/leds/leds-lm3533.c | 65 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 63 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/leds-lm3533.c b/drivers/leds/leds-lm3533.c
index bafa2e6115bbb..4dc4af1f756f5 100644
--- a/drivers/leds/leds-lm3533.c
+++ b/drivers/leds/leds-lm3533.c
@@ -22,10 +22,20 @@
 #define LM3533_LVCTRLBANK_MIN		2
 #define LM3533_LVCTRLBANK_MAX		5
 #define LM3533_LVCTRLBANK_COUNT		4
+#define LM3533_LVLED_COUNT		5
+#define LM3533_LVLED_INDEX_MAX		4
 #define LM3533_RISEFALLTIME_MAX		7
 #define LM3533_ALS_CHANNEL_LV_MIN	1
 #define LM3533_ALS_CHANNEL_LV_MAX	2
 
+#define LM3533_REG_OUTPUT_CONF1			0x10
+#define   OUTPUT_CONF1_SHIFT			2
+#define   OUTPUT_LVLED_MASK			0x3
+#define   OUTPUT_CONF1_PREP(x)			(((x) << OUTPUT_CONF1_SHIFT) & 0xff)
+#define LM3533_REG_OUTPUT_CONF2			0x11
+#define   OUTPUT_CONF2_SHIFT			6
+#define   OUTPUT_CONF2_PREP(x)			(((x) >> OUTPUT_CONF2_SHIFT) & 0xff)
+
 #define LM3533_REG_CTRLBANK_BCONF_BASE		0x1b
 #define LM3533_REG_PATTERN_ENABLE		0x28
 #define LM3533_REG_PATTERN_LOW_TIME_BASE	0x71
@@ -620,10 +630,61 @@ static const struct attribute_group *lm3533_led_attribute_groups[] = {
 	NULL
 };
 
-static int lm3533_led_setup(struct lm3533_led *led)
+static int lm3533_led_setup(struct device *dev, struct lm3533_led *led)
 {
+	u32 leds[LM3533_LVLED_COUNT] = { };
+	u32 output_cfg_shift = 0;
+	u32 output_cfg_val = 0;
+	u32 output_cfg_mask = 0;
+	int num_leds;
 	int ret;
 
+	/*
+	 * If led-sources property is not set then either this Control Bank uses
+	 * its default LVLED or is not linked to any LVLED at all.
+	 */
+	num_leds = device_property_count_u32(dev, "led-sources");
+	if (num_leds > LM3533_LVLED_COUNT)
+		return dev_err_probe(dev, -EINVAL,
+				     "Number of LED sources exceeds maximum %d: %d\n",
+				     LM3533_LVLED_COUNT, num_leds);
+
+	if (num_leds < 0)
+		num_leds = 0;
+
+	if (num_leds > 0) {
+		ret = device_property_read_u32_array(dev, "led-sources", leds, num_leds);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to get led-sources\n");
+	}
+
+	for (int i = 0; i < num_leds; i++) {
+		if (leds[i] > LM3533_LVLED_INDEX_MAX)
+			return dev_err_probe(dev, -EINVAL,
+					     "LVLED index exceeds maximum %d: %u\n",
+					     LM3533_LVLED_INDEX_MAX, leds[i]);
+
+		output_cfg_shift = leds[i] * 2;
+		output_cfg_val |= led->id << output_cfg_shift;
+		output_cfg_mask |= OUTPUT_LVLED_MASK << output_cfg_shift;
+	}
+
+	if (num_leds) {
+		/* LVLED1, LVLED2 and LVLED3 */
+		ret = regmap_update_bits(led->regmap, LM3533_REG_OUTPUT_CONF1,
+					 OUTPUT_CONF1_PREP(output_cfg_mask),
+					 OUTPUT_CONF1_PREP(output_cfg_val));
+		if (ret)
+			return ret;
+
+		/* LVLED4 and LVLED5 */
+		ret = regmap_update_bits(led->regmap, LM3533_REG_OUTPUT_CONF2,
+					 OUTPUT_CONF2_PREP(output_cfg_mask),
+					 OUTPUT_CONF2_PREP(output_cfg_val));
+		if (ret)
+			return ret;
+	}
+
 	ret = lm3533_ctrlbank_set_max_current(&led->cb, led->max_current);
 	if (ret)
 		return ret;
@@ -689,7 +750,7 @@ static int lm3533_led_probe(struct platform_device *pdev)
 
 	device_property_read_u32(dev, "ti,pwm-config-mask", &led->pwm);
 
-	ret = lm3533_led_setup(led);
+	ret = lm3533_led_setup(dev, led);
 	if (ret)
 		return ret;
 
-- 
2.53.0

