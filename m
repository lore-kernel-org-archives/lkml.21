Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364763;
	b=Lj1KrK3NHLH0j1EKjR4P97ASXZMo9nVvOkkd1Gg1phhLPCdRtFHbnkY4NlE61l1lvDXF
	 EzAAqgTdiaJvJslcHHe9pStbvvuxuihMKK4XAR9N4IfKxvZwJpRvWIph3XUhZDSdbUjSH
	 HK73aH0E5LU3mWN32HpAFyvgYi+neDi4qp8rcwa8lVPue4CJIwkILoT7UE/q6+GPV1Sem
	 RTHWgeAVHR8jxIH60ayGuewRsixj9bFp4dtlz9gElS3eUMZ0U0Tw9DpBxZOsAvRWwDv1g
	 d5FaTMdJ2s6/7YBX/6HHTcYmPj8EdGMjZ0AbFHjIv36MdMY1A+YztcpYsBbxZYjI57g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c7Dqt+t4/ptxbiquQNWHPDEMa7wJaLJ7c3MDJnItJTQ=;
	b=Spo7xDLGFyoRAUd9bhBdK0bxZW3QRBycMZqNzZarNe5vacRTHrxQn+UvpnUjTKe/gPDF
	 +gG32xkfCjMbGGkQqp6N0RQ9sydwgweM66fgkiE21KtnphcEkLQ7tCRvaEHb/Jvlw9Poz
	 x+WmkNp9ErvZ8h2m2fMFeoj0dqwqjPrktpbU0xywcepAzgOegptmFAa8sDIkIm92N0xKA
	 WEfCUxbvZSJLlJ2ZK5XU/TYvpU+PRPXKIdmjVU9qxFdofC8hvzsqiEv6pEjGRqJaTJD7c
	 O8ucKOeh6yww51LCUaxN1j0bgixiDSfWJghmdy31RJkdHRpOK9BThfs590GhuT4y7Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8XeDQtf;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9B6606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB9B6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8XeDQtf
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5bccecba199so504530e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364761; x=1796969561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c7Dqt+t4/ptxbiquQNWHPDEMa7wJaLJ7c3MDJnItJTQ=;
        b=W8XeDQtfsQsuefIZkGy6aj7OlYGSRXHj/Om52K8T6nXadnAHaZrhMwFzjIHVyYhIuq
         IYCjb8fnax2WhyoSFuUuFSfaNsd3ycz2Z4+c0k/tI2yRDkFrURkWRanOGTGB175MQlJ5
         9NeFuqnHsKndQbROgAfv4kKEJM+zyeWpAZkwBy0WZKsji5rFXhEVPQaTqLXDZav2EirO
         LPogJvirRzamWPO/Z5UjLDZwL0tmBOTE33jbiH5+Mj57KOdwFpOyxUum5nI95/uAgHne
         ocSbDsrsqG0GNkES0gIpNHa+R1j5lhOkyiCGO7lZWm5wgTAKPrw3YCnGTmt9pJE0UuP/
         zTJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364761; x=1796969561;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c7Dqt+t4/ptxbiquQNWHPDEMa7wJaLJ7c3MDJnItJTQ=;
        b=Zpmr4J0//T5mdtdb9h8RvuDszIeppzXzZhOnNCQsm98fEM+rAemIsj7m52F6N1Tcki
         Kng3YwpIT1pYtEQejO+U1lyjuTtmCtp9nsqJcchvzZJrsoajyH4Uozhn43HHJEVoYuZW
         m2Y4oa986kR4cikK0MhrEmByWgm+r5QASqCH7MABfOOqA69V3ajCQs0p4fckkLsviVR0
         /RUR26NAV45BjuklDjiI86V5eBsGoGd9cZE8KgovyF02uIWa+yc+PS750IWETzR5KSRu
         VEfTA6V07sedF74iAtBFJ1voASrUOJmIWiCEFPk0legX39bkjfzna1sqV/a89wb2FGde
         uZiA==
X-Forwarded-Encrypted: i=1; AL+hErFA880eho6hZYkR5VZ8k4KO02t3OWebbNgNWJII33zFlSX7KkzO9BZ1SDHWi7lRPsx1uaWy2rEAmaeSbFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uyPfOge0kj8zplilp7M/9JHviNrDgWj/RqbFIb+aqS1/8oPHA
	39uIBOt3sgk+33Yr2cwD/nle9xFhjJbJaikWAa7dv0LZeIDrMVsCoba6neejHw==
X-Gm-Gg: AZFdTZe3PeRYHkd8wa34r0ohnmQViyby2gjyJd/1pze5ytSkZUYO0RzeU2vc0Rzo3iC
	a2+a4hljETJNkGmrnDwCqBH8Ij7392/AOu5v/fhDSH6RZ920hE91YCNXN8j3O/LwCr85RXXDIV4
	Ap+4AETREGUlrRUbhE4MqSa73LMDZgg/f+JFgGJG7pK5PlrFPK1GMSnh4r+yiQk+EBJmRHHbM/j
	7BmEjfyUF7zJxzakd3PODz55LoIk3lQ0rwH/J2ivPFbZCbLEuIdCM3K11y6mmF9tRfs/XeIZr0t
	o6oAWRGuixGIYxnl4NEzUxmyjjy6j+h8CYXG3wlIhl3rVLAYB8cmsIEDEBi7Qi2naJ3HRMie50V
	YfjzhFCuKWRUTKgQo+L/DTNTTr8L5RPw9IKpVWJUZj0WtNAbvFxFoGgufmRpOHINcs+RpbGwTGb
	eoi+aKgz/5gqPePoOALpdrCOtjT/cjSWCNz5prwJQZ41ptS8EtOyY2eS2Yh1JBFyUj3v3BctYI8
	O2Xx1nyBkg/WFEvJtSiYwkuwkOcnNPCdYPcpG9cTLvWCP0jAx393eqN91BPmiDaafgTAItgb6li
	uQY5vN9M2J61KmEMnx1d1bm+Zxbp/2vutOzpj254yuSt08URw2HhDwb88fpqZO4Z+glP5OjFJBe
	QV1qiRmGn2A==
X-Received: by 2002:a05:6512:3d27:b0:5bf:dc47:e4c5 with SMTP id 2adb3069b0e04-5c3861ce618mr215346e87.28.1796364760654;
        Thu, 03 Dec 2026 22:12:40 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a4e46dsm343876e87.27.2026.12.03.22.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:12:40 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Helge Deller <deller@gmx.de>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] video: backlight: lm3533: Support getting LED sources from DT
Date: Fri,  4 Dec 2026 08:12:28 +0200
Message-ID: <20261204061228.29205-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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
configure the mapping between control banks and physical high-voltage LED
(HVLED) outputs.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
This was part of the original LM3533 controller DT/OF conversion patchset,
but it appears to have been accidentally separated during the final iteration.
Therefore, I am sending it as a follow-up.

Changes in v2:
- leds: switch to macros in regmap_update_bits() calls to apply 0xff mask
  since regmap writes may cause unwanted writing.

Changes in v3:
- leds part moved into a separate patchset
- switched to dev_err_probe()
- for loop moved out of if condition

Changes in v4:
- all code consolidated in lm3533_bl_setup()
- adjusted error messages
---
 drivers/video/backlight/lm3533_bl.c | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/drivers/video/backlight/lm3533_bl.c b/drivers/video/backlight/lm3533_bl.c
index fd6e7f4f1f61c..2d9558a4642b9 100644
--- a/drivers/video/backlight/lm3533_bl.c
+++ b/drivers/video/backlight/lm3533_bl.c
@@ -7,6 +7,7 @@
  * Author: Johan Hovold <jhovold@gmail.com>
  */
 
+#include <linux/bits.h>
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/platform_device.h>
@@ -21,6 +22,7 @@
 #define LM3533_HVCTRLBANK_COUNT		2
 #define LM3533_BL_MAX_BRIGHTNESS	255
 
+#define LM3533_REG_OUTPUT_CONF1		0x10
 #define LM3533_REG_CTRLBANK_AB_BCONF	0x1a
 #define   CTRLBANK_AB_BCONF_ALS(n)	BIT(2 * (n))
 #define   CTRLBANK_AB_BCONF_MODE(n)	BIT(2 * (n) + 1)
@@ -235,7 +237,12 @@ static const struct attribute_group *lm3533_bl_attribute_groups[] = {
 
 static int lm3533_bl_setup(struct lm3533_bl *bl)
 {
+	struct device *dev = bl->cb.dev;
 	int ctrlbank = lm3533_bl_get_ctrlbank_id(bl);
+	u32 led_strings[LM3533_HVCTRLBANK_COUNT] = { };
+	u32 output_cfg_val = 0;
+	u32 output_cfg_mask = 0;
+	int num_leds;
 	int ret;
 
 	ret = regmap_assign_bits(bl->regmap, LM3533_REG_CTRLBANK_AB_BCONF,
@@ -243,6 +250,42 @@ static int lm3533_bl_setup(struct lm3533_bl *bl)
 	if (ret)
 		return ret;
 
+	/*
+	 * If led-sources property is not set then either this Control Bank uses
+	 * its default HVLED or is not linked to any HVLED at all.
+	 */
+	num_leds = device_property_count_u32(dev, "led-sources");
+	if (num_leds > LM3533_HVCTRLBANK_COUNT)
+		return dev_err_probe(dev, -EINVAL,
+				     "number of LED sources %d exceeds maximum %d\n",
+				     num_leds, LM3533_HVCTRLBANK_COUNT);
+
+	if (num_leds < 0)
+		num_leds = 0;
+
+	if (num_leds > 0) {
+		ret = device_property_read_u32_array(dev, "led-sources", led_strings, num_leds);
+		if (ret)
+			return dev_err_probe(dev, ret, "failed to get led-sources\n");
+	}
+
+	for (int i = 0; i < num_leds; i++) {
+		if (led_strings[i] >= LM3533_HVCTRLBANK_COUNT)
+			return dev_err_probe(dev, -EINVAL,
+					     "HVLED index exceeds maximum 1: %d\n",
+					     led_strings[i]);
+
+		output_cfg_val |= ctrlbank << led_strings[i];
+		output_cfg_mask |= BIT(led_strings[i]);
+	}
+
+	if (num_leds) {
+		ret = regmap_update_bits(bl->regmap, LM3533_REG_OUTPUT_CONF1,
+					 output_cfg_mask, output_cfg_val);
+		if (ret)
+			return ret;
+	}
+
 	ret = lm3533_ctrlbank_set_max_current(&bl->cb, bl->max_current);
 	if (ret)
 		return ret;
-- 
2.53.0

