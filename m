Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693369;
	b=uXHiAdk7qgPk6BBdDMlCukw0T8h5XzoQ0oBiqFiZuf2+1RbG+DFfQ24JDLXorlcnu2P9
	 Jq5zdnwq8cu7dhKL46kiLj8sjKHmwv7xbhJj5sOsLVRCtbCMQtPxRDADinz6quDCB7boK
	 9kL1sBzZfswTyMW7j+WvDzfES/VysPjG6IOPA1raG8QaRZdIA8phO95LVyhe59DdXRBV7
	 +o2o0Wz5pPkY2KVmZ7CRgS4sASmsuikx2M/toRyA7WZQ1KERmTxe/LWhSnKnQvgCABBWv
	 r075RXo6cgZw+vKnsmwWXxOA12jA5mf1a/vamfbiY4RxfbDINoLLj9x5y8OANjdQMJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=V+QlIvzzNkc3mScp/dCbcX9Z2mOD7K1PtKIPu9qhpR8=;
	b=rSGLhMzeF6g/sUxJJJ5IudqMfs65oKUvVk4Vs8GgEGke43GxXH1iA32AW1ws+BF55ej6
	 QK5oYydtQpphsm9y+e/utoehT2r3gL17ZKV4iWhFQZE4o5pS9UBLQhzW1ApsmYEEmwv3J
	 13QssFA1cpEoFf4t0HxxQ4VHLva5cFm9T13JZNyEcuGo+CLnJ3V6mCfmcfy8UOQr7dFb7
	 kD/DFUvWL484c23lqv6JIxMWRuQoQS/Uirfew1XAgsoma2tx0P/ZYcF77Hu5SwV8nhOrw
	 AUlth8d4kC0fkQEiSMwM1+0h19sWwBqWqnKgK2JCNBxVfYmvu8iQ+648xL/nCXyRpmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJ5gZ1If;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFFA606A68A
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CFFA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJ5gZ1If
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a9be758734so1686477f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:16:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797693368; x=1798298168; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V+QlIvzzNkc3mScp/dCbcX9Z2mOD7K1PtKIPu9qhpR8=;
        b=TJ5gZ1IflKnXn1EvRiigitN7BOAE3uWox24VeSLRZXRsYFT/jXzDcDJ2jw7pi9a0oP
         rlyopNnXNVpsEDp7W69LbwoNgNfhb6deQ14ywDqqFuuErQOZzLcQltFtEyZyJlTzFUQQ
         LMVyxpGn2GT77En/3Gj1l3rzPA0bVp+Fo57z1UPCIXpKYWvjSVYTGE+WAgTDTRWUnUOu
         V16BmbM6ZNW6lH3MxOHxKAwRKxoJq6Oph7Ea8tIBPGLGq6ppCF9VffL2F+tsqoK0bQw7
         k+UHcl12GM06u/iih/7mO6PMOcVYdujDDpPohYn+JNgOBmvR7VfSFTqSyD/El0lSrgnB
         XimQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693368; x=1798298168;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V+QlIvzzNkc3mScp/dCbcX9Z2mOD7K1PtKIPu9qhpR8=;
        b=x5LXGGa1duBIL4z9yxaX5SRQ/C3bsgAA4X5VhVdDZsUSlRZU27AeY5+k2Dp5v4t6GA
         H92QDgNvLqrqYoR5sBanDWWtonxKcM/KbHStifhMvOLfmAwhHxxXf3s1w6ve6xZgiU6n
         1Pr1dJd4A7rrte2cVI9GD7V5eu8v3xsyEg4lGIgk86XEPyTaf4HMXYuFqqxtBABnBU+m
         K66RYOVg2Kxvrw1yuTmYLSyEzc1zZBwXbCBHJsxM3lXf18+gfoIV/4LIYYuY2a+n7NYh
         GAhgqOnLoQNHzkoKRwaVdvS8uQrmU7QkaGHpR719jL7m8Q59DyNHK7uLi+2oDA4OOJAm
         NZTw==
X-Forwarded-Encrypted: i=1; AL+hErGKXAP7e1eHtP8z6S/i6kbWg7Nras/xDHNVIkfJPoT0ReIQlxG2FjQ4jOzwpOI7rFzMEmWJFJufdUZWFfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsXLMzcv5jwl35KafOvEYWS2kLKyLGTPvfLtbGGsqMmqqEfOR0
	h/vg/WGQwrExQp3rOrmMDwcWKD0cm6JNhtCHXHUxYe3gHA99wemvP5Lw
X-Gm-Gg: AZFdTZdlhM3945LceCajQEbLyXdNoOIXzgZ6uuTYC61YWvJ7NSMhpyQtIfpKB5pgSMf
	DbU+rY7TFH/fJ6ka6itTAgFB6HOREBXSWIDcSliqDE4pOKYl2zejHaHqm1JHj+4eD504B1bp2Ot
	97mgmOGYyiIXrt44C50FMPILHUH7lk8wLTxbY0EM/hq78e/4p2EJnB2EJqpkhKJrRNs+dM9qJNv
	zZCa9SEqPDrrDg3Y8mD0gMYw8lEqf9Va/m2jjSIfULvKIp3ex0UkoYRXZkvqyI3Yf+imn26/Srb
	lUdwsYw7/suyMpVp0DGApFsVyL9isj4ADHXLsQjAfmk6r6rVK/URFaiPr89/XTevG+Wd9gZS3x/
	ESjuZEtbacohUuCo0kyIAirHrNWHKsKwuRlsFdZVxtChT/hXi4UjZAQ5LOPI6Pl7MS/P7mx1lwW
	kO3Pb8qh1INS7f/SpKfM8/XRxAlE7w5236/O2DMav5rhKyd1VGyg/mFJqZe7Kn0DoR48j96deKW
	1l8jD97jF60FhjcjtuN83oBj1IuDlmIaSj1EYh8kJL7nVf+n/yU1sJtQKsJKoiCFzUKn7cl2msM
	4PJinOaJVoQncEG6yWaFH/fGpsiMBVdngrs79w7nyEG4vomTRtwaWGhZU76Snn7AqDhN1My3/9q
	GerJmUwVehT5fO2bFh+bVYot1tg1ghy/2laD+G56ylNKpH3wMTqliVRpD6hoF8U3df/xbVn8=
X-Received: by 2002:a05:6000:260a:b0:4ef:129f:c10b with SMTP id ffacd0b85a97d-4ef129fc3d1mr3860491f8f.39.1797693367887;
        Sat, 19 Dec 2026 07:16:07 -0800 (PST)
Received: from PC-Marco.local ([151.59.115.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c68sm5131759f8f.25.2026.12.19.07.16.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:16:07 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Date: Sat, 19 Dec 2026 16:15:56 +0100
Subject: [PATCH v4 2/5] media: i2c: ov5693: Keep driver-managed registers
 out of the global list
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-ov5693-fixes-v4-2-3cca570bb90b@gmail.com>
References: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
In-Reply-To: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
To: Daniel Scally <dan.scally@ideasonboard.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Chris Simpson <chris@nilk.net>, 
 Tony Garcia <tony@loafecho.com>, Simon Kruse <simon0x+git@proton.me>, 
 "D. Manresa" <dmanresa@gmail.com>, linux-kernel@vger.kernel.org, 
 Marco Ziliani <rylos78@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797693363; l=4255;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=49uWZcqntkjO93z4ndg8Rh+p2Z6pcK/CJAvmJDkSn1I=;
 b=D80XC+7iJKFURCxwzcj4M/qFHt5s7Qf3ttEh3jgqrOj2mSxxstLZHt9VoATMrn3QLohQARS5D
 JVhmt3HTO30BPcTcMNSRsG9X9fYKq5ztWKlAs8HowuflBEpKIPW2X6B
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

ov5693_global_regs writes three registers that the driver also programs:
0x350b, the low byte of the analogue gain set by the gain control, and
FORMAT1/FORMAT2 (0x3820/0x3821), whose binning and flip bits follow the
format and the flip controls. The values from the list are overwritten
anyway, so the overlap only hides which code owns those registers.

Drop the three entries. Program the FORMAT registers in full from
ov5693_mode_configure() instead, except for the flip bits, which stay
with the flip controls. That keeps the values the list used to write:
0x00 for FORMAT1, and bits 4:3 of FORMAT2, which the vendor sequence
sets and whose purpose isn't documented.

Suggested-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Tested-by: Tony Garcia <tony@loafecho.com>
Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
 drivers/media/i2c/ov5693.c | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
index 27416a0d5..fe9018f30 100644
--- a/drivers/media/i2c/ov5693.c
+++ b/drivers/media/i2c/ov5693.c
@@ -94,11 +94,17 @@
 #define OV5693_FORMAT1_FLIP_VERT_ISP_EN		BIT(6)
 #define OV5693_FORMAT1_FLIP_VERT_SENSOR_EN	BIT(1)
 #define OV5693_FORMAT1_VBIN_EN			BIT(0)
+#define OV5693_FORMAT1_FLIP_VERT_MASK		(OV5693_FORMAT1_FLIP_VERT_ISP_EN | \
+						 OV5693_FORMAT1_FLIP_VERT_SENSOR_EN)
 #define OV5693_FORMAT2_REG			CCI_REG8(0x3821)
 #define OV5693_FORMAT2_HDR_EN			BIT(7)
 #define OV5693_FORMAT2_FLIP_HORZ_ISP_EN		BIT(2)
 #define OV5693_FORMAT2_FLIP_HORZ_SENSOR_EN	BIT(1)
 #define OV5693_FORMAT2_HBIN_EN			BIT(0)
+#define OV5693_FORMAT2_FLIP_HORZ_MASK		(OV5693_FORMAT2_FLIP_HORZ_ISP_EN | \
+						 OV5693_FORMAT2_FLIP_HORZ_SENSOR_EN)
+/* Set by the vendor initialisation sequence, purpose undocumented */
+#define OV5693_FORMAT2_VENDOR_BITS		GENMASK(4, 3)
 
 #define OV5693_ISP_CTRL2_REG			CCI_REG8(0x5002)
 #define OV5693_ISP_SCALE_ENABLE			BIT(7)
@@ -203,7 +209,6 @@ static const struct cci_reg_sequence ov5693_global_regs[] = {
 	{CCI_REG8(0x3106), 0x00},
 	{CCI_REG8(0x3406), 0x01},
 	{CCI_REG8(0x3503), 0x07},
-	{CCI_REG8(0x350b), 0x40},
 	{CCI_REG8(0x3601), 0x0a},
 	{CCI_REG8(0x3602), 0x38},
 	{CCI_REG8(0x3612), 0x80},
@@ -322,8 +327,6 @@ static const struct cci_reg_sequence ov5693_global_regs[] = {
 	{CCI_REG8(0x5848), 0x01},
 	{CCI_REG8(0x5849), 0x0c},
 	{CCI_REG8(0x5e10), 0x0c},
-	{CCI_REG8(0x3820), 0x00},
-	{CCI_REG8(0x3821), 0x1e},
 	{CCI_REG8(0x5041), 0x14}
 };
 
@@ -364,8 +367,7 @@ static const u8 ov5693_test_pattern_bits[] = {
 static int ov5693_flip_vert_configure(struct ov5693_device *ov5693,
 				      bool enable)
 {
-	u8 bits = OV5693_FORMAT1_FLIP_VERT_ISP_EN |
-		  OV5693_FORMAT1_FLIP_VERT_SENSOR_EN;
+	u8 bits = OV5693_FORMAT1_FLIP_VERT_MASK;
 	int ret;
 
 	ret = cci_update_bits(ov5693->regmap, OV5693_FORMAT1_REG, bits,
@@ -379,8 +381,7 @@ static int ov5693_flip_vert_configure(struct ov5693_device *ov5693,
 static int ov5693_flip_horz_configure(struct ov5693_device *ov5693,
 				      bool enable)
 {
-	u8 bits = OV5693_FORMAT2_FLIP_HORZ_ISP_EN |
-		  OV5693_FORMAT2_FLIP_HORZ_SENSOR_EN;
+	u8 bits = OV5693_FORMAT2_FLIP_HORZ_MASK;
 	int ret;
 
 	ret = cci_update_bits(ov5693->regmap, OV5693_FORMAT2_REG, bits,
@@ -603,14 +604,18 @@ static int ov5693_mode_configure(struct ov5693_device *ov5693)
 	cci_write(ov5693->regmap, OV5693_SUB_INC_Y_REG,
 		  ((mode->inc_y_odd << 4) & 0xf0) | 0x01, &ret);
 
-	/* Binning */
+	/*
+	 * Binning. Program all the bits of the FORMAT registers except the
+	 * flips, which follow the flip controls.
+	 */
 	cci_update_bits(ov5693->regmap, OV5693_FORMAT1_REG,
-			OV5693_FORMAT1_VBIN_EN,
+			GENMASK(7, 0) & ~OV5693_FORMAT1_FLIP_VERT_MASK,
 			mode->binning_y ? OV5693_FORMAT1_VBIN_EN : 0, &ret);
 
 	cci_update_bits(ov5693->regmap, OV5693_FORMAT2_REG,
-			OV5693_FORMAT2_HBIN_EN,
-			mode->binning_x ? OV5693_FORMAT2_HBIN_EN : 0, &ret);
+			GENMASK(7, 0) & ~OV5693_FORMAT2_FLIP_HORZ_MASK,
+			OV5693_FORMAT2_VENDOR_BITS |
+			(mode->binning_x ? OV5693_FORMAT2_HBIN_EN : 0), &ret);
 
 	return ret;
 }

-- 
2.56.1

