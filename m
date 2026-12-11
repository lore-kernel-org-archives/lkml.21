Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958018;
	b=gbvWRU07SIkXFnaDy+4BBv97FqlGJ4etFouH+nuz8l/n51tsyo86zh4DXawqQLYRUei7
	 wZblgh48MRZ8yDmj5M5EDWgkTvmHckNrq9CDdn0k2QI+5v80Oe1za37rW8EO9f2ejWr80
	 hBMsgOTl0l+4U8uvu2NukfFEXY9sGldPPN/fabMqTw+3m2LZf2xOvTNzCmPdT5WV2OZ/0
	 /Y+U91GhABAEs9/BD1mK1krYE4RYCn8DufTttg6GTW8SCRl9Fvo4dIKY+mKikkKCtMiKU
	 TnSeZuVS9NeeULuEMM27WFEfZ2JhaYwRLH8OiqVxbHwis0BQ968cI2+/QkuqrC/Tozg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zPeOD46LWl3esrOSspsNp8jv7pNKm6i3hxxZWxThvOg=;
	b=ohp1yNMcGiXNuF9jQYaSDtTwh/NYNak8STcO4VCYaZOJamcTsXPDdRp62TItrFLiXwu8
	 cBShl8X9XBiwOAAOe8uUHH0vpTr6nFtF9G404FYxnhetHvZL+pRyjXgsAul/L7hYLhP0G
	 2GafB7JdjVQ+PB8szJBBeQb8mYPLmh8ZiS2//Bqf2HaVX6axCc23rzBN6qYoZGAHosOjb
	 5vS0ctW66XXB3BeGkCoyilx488OCjZTDPV1iGqWuzHMw6kpm1eFOUo0uXC9bR4lya9+64
	 Up99qo5e/cdjMo95LWsbh65kttTWo1A5bLtGJugSmYpGoL1N7fe3SuecfnYIbhqfqxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bhni6t74;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F8B60A6F47
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F8B60A6F47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bhni6t74
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c52759d62feso7071066b.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958016; x=1797562816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zPeOD46LWl3esrOSspsNp8jv7pNKm6i3hxxZWxThvOg=;
        b=Bhni6t74K5VofKp055iLe2ojqkzE8qruuGsNK+Oi3vekgGTU8wqtHv58/bg6jwYPuB
         5FTz39y0aUOv/EmvWggi1LQSREAPmi+l/J5Gf88YoO+x5WI4xraQ89VlWaF7xpzWLD/P
         gaTg4GmOBexn5iCjGRcLE5P9V+1Clg8m9AVz0jH8GXzib2xwdmSl59s6ILAMUGJYbxU/
         09j4Nm6XtkR2N7i/EJ+/YUMTky1mp9gKOD9QFNhMsrJA+n0IyBGpnHKPdE70+sV8EpIp
         yN6Iae/Aygjg0kjnDo5Lw9SOXXlOZIGsXghPH9BprkZsuh+HrHobnJ/BkEQQWze2xXBy
         w4rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958016; x=1797562816;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPeOD46LWl3esrOSspsNp8jv7pNKm6i3hxxZWxThvOg=;
        b=d8krgpCAoJFr1En9sL2yj1upVJ0vhm6LKebB08SzmujuQON07A3af3DxTXQXJWYTT+
         G9k8yD6eldrljMYkQ+3SSRot8Sj8hkY/JpLsMbKjPWqpB+QaLCZwY6ea0vF7je3XIQz5
         Fwu58oAVs2AgYCfX7+yaYsTLvJDG/WUPdyFa1YsATUHGDfBwV3tcX5Mwp3oPlv5Ay6wI
         9zzHGR+HJyMzLZqQ9DK0zvww9vjaerA7xwj+kqVO5kn69OFrWZV82s9/kGqjIwcwibE2
         nFqFGNU07fDJ+fUzjmu31SbqoLIUHhAOc64CYHuI2g5xKRHkzqfJr1unbV9mY8POxvqz
         bllA==
X-Forwarded-Encrypted: i=1; AL+hErFlQ9nCuOkbf+oHguMThrSvZ/piCAteEh7FBh+sj991eX1NuZv9q8kDgk5phHO/2fWDdPiQB/FpzPiwqNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXpeVZn/YG6+9bTXz5+tfSAYV3dcdCaLnNt1Gy65EW/nQYeJBq
	Y5QGOMIBFcc4Xv/iOq7JqIUeVMOV8moCAhcHL7Kmjz0DLySgCWTy5IDh
X-Gm-Gg: AZFdTZdXSi7lAz4ZZn/4J056fb9SEFz270VmwBsgTxoaiAx8HqzZREN4G5N3m5YKJkA
	F9NQBRIbxWTgLlZaoCfH2JStZJkF/WkPdaYR9vkyQlr/ZEl+J3sh3la6X8yO3JWx1A9KQdFCPCK
	40udG/nA5hbuexqjLQIHJYfcgQ6gPymsPoFW7Nimxmdu8e2ksN+k/Ej/C4t7eYwd8wwzg8wHuTh
	b2mkvEoaiaBFfL/jEfztxU9tMXnH8VvtSJ12q5o3Shk2CC/AvWJ6/goqMOgWSbZs3jUNsVV8yYk
	B4afS3OHHOQdtCaw6GZy07aL6ciyXvPTHRYPZ7Dcr6UOH7WQLdbZca4K191uN6yWeBipzzzuJvJ
	GwJt/zqDJwJZcznLNisCbLriTI18udSE2I5v4gghjp0MuyJd0BVbkkRMGSq12NffSSXo+SYKDOH
	032W2DqQM96OvlhdSVQCTu9V11eSC68MkfJIbWksuApUmVQHosl62crv862QcTKiYHPWLvRXpHh
	ekIFQgutr59FbyjJ/m6324Ah+M3w4Af0g4E9n5QPhv3L6wVEV6tmE7IS0jrYmYiTun++iAXxPmR
	T3TwwUJnNFUJ4hK/bH2Fo1Vsw2hXT8/s9iKiLRYTA0PdfLU8tdJB/KnXEWiFnlmKz9qJuXAJOrg
	au934a3s=
X-Received: by 2002:a17:907:601d:b0:c55:8a64:d325 with SMTP id a640c23a62f3a-c55d0995a88mr60677766b.0.1796958015900;
        Thu, 10 Dec 2026 19:00:15 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:15 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 43/44] HID: universal-pidff: Add support for PXN dd wheelbases
Date: Fri, 11 Dec 2026 03:59:16 +0100
Message-ID: <20261211025917.2662277-44-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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
Content-Transfer-Encoding: 8bit

Adds supoport for PXN VD6, VD10, V10 PRO, V10 Ultra

Tested and reported to work without issues, like other Chinese
wheelbases that use PID like Moza, Cammus

These wheelbases are Direct Drive and based on a completely different
controller thus they don't need the SINE_ONLY quirk.

Co-developed-by: Alessandro Turnaturi <alessandroturnaturi@libero.it>
Signed-off-by: Alessandro Turnaturi <alessandroturnaturi@libero.it>
Co-developed-by: Ryno Kotzé <lemon.xah@gmail.com>
Signed-off-by: Ryno Kotzé <lemon.xah@gmail.com>
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/hid-ids.h             | 6 ++++++
 drivers/hid/hid-universal-pidff.c | 4 ++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 62f6003e8152..d6af14cc1160 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1247,6 +1247,12 @@
 #define USB_DEVICE_ID_PULSAR_1KHZ	0xf508
 #define USB_DEVICE_ID_PULSAR_4KHZ	0xf509
 
+#define USB_VENDOR_ID_PXN		0x36e6
+#define USB_DEVICE_ID_PXN_VD10		0x4003
+#define USB_DEVICE_ID_PXN_V10_PRO	0x400b
+#define USB_DEVICE_ID_PXN_VD6		0x400f
+#define USB_DEVICE_ID_PXN_V10_ULTRA	0x410b
+
 #define I2C_VENDOR_ID_QTEC              0x6243
 
 #define USB_VENDOR_ID_QUANTA		0x0408
diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index a829de6cac05..9f2582eaee5f 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -173,6 +173,10 @@ static const struct hid_device_id universal_pidff_devices[] = {
 	  .driver_data = HID_PIDFF_QUIRK_PERIODIC_SINE_ONLY },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_LITE_STAR, USB_DEVICE_ID_LITE_STAR_GT987),
 	  .driver_data = HID_PIDFF_QUIRK_PERIODIC_SINE_ONLY },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_PXN, USB_DEVICE_ID_PXN_VD6) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_PXN, USB_DEVICE_ID_PXN_VD10) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_PXN, USB_DEVICE_ID_PXN_V10_PRO) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_PXN, USB_DEVICE_ID_PXN_V10_ULTRA) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_INVICTA) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_FORTE) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_LA_PRIMA) },
-- 
2.56.1

