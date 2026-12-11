Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957973;
	b=l0Tt6df7+xuK3oxaA0KODaFLtsOeNMm4fC1ZH7f+ejZIigOu/f4/m7nGYyIWVXWbxi3h
	 0d8PNmJCZnBO+dXmsTmv+hJY92SsLQ32Pir9WnKqqT4ozNo3OzAP1d2H45W+9xvU0DUtW
	 d50nJHMbchj4MnW/PKPLmXl6jhi6PP3XB32dz0N5Rjvq90iYZ4ura8zSuxTLXcoBYT/xi
	 xgzBRiIuS8nQCrkarCMWr340u65C0ZeJ1zJrn3NmUAPxnfFWAAawQnrO3l1c4Du9tYJza
	 pRHtNLQfdq3ZI4+HZHIeuf6mztpLWrjHDFnnV4YM0u8eVyJDHgLVzW02p+RALq322Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=E9jdXzHCko3N3kKh5vqph09dLNMioyfC5Nomq3e9u04=;
	b=TsrbxK7w2BOY6jgZu4blwht+CyZHGWGMKtrDnKcffaaeelfozTAxZ/uuexdDjoybCyIC
	 Lc/CIhLVeaD6F471fFNc5t/b8mx3fRFDqPludmvPyp6oFyENveCy2rp+Y3uOEH8oHwMwz
	 15oHAJM3Bldz2JhLL+QgqjjTwW2wCv0VsRJVCtSyTSiewRaVPNpixzAXgUYslA+Iqw2dw
	 H1lwFiI9nO2Wjy+5FtN4789BlKtbblmsjvqiaKRKNJK7f7C/Q/+WedsLvrE7fc9JrDtpz
	 +zF0FDLK8W45GZTKaMZHs09cxgd8m3EM5eugH6ezoetKQeyJvncAtjXOvDuSbD6rWGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozkvA6kY;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE06F606A698
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE06F606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozkvA6kY
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b89399d92cso50285a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957971; x=1797562771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E9jdXzHCko3N3kKh5vqph09dLNMioyfC5Nomq3e9u04=;
        b=ozkvA6kYIGrybImtCfT/r0pA0/6jqCCkxKISdDqLghNMGxfyHR2ejI8Pn6h3ypC6Wj
         +eIMzbhsJRqkSmzNqkS2lHHsvttFrnaHaS3e4R1shRx6lttYxS3sCXETSc+88jL801kD
         8uEXco5k+wZK1ZZGIve2Sg8ZlcelsL2TTqn923sVZAUaE4FEmWuvhAFjoaPSfAO5LGOi
         pD+z//saRoj7hnAp5VJhUNXEhYmZvr3DjU5+TxqrePoU8C5mPfPz3QbyN00k6Rw1FvTA
         IJJq2YlhqUCjnslcxV2yNINApigmrwh+PwWOWF9JJXndLftIsCnuWR1Up3hgPoGy7JYU
         +DkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957971; x=1797562771;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E9jdXzHCko3N3kKh5vqph09dLNMioyfC5Nomq3e9u04=;
        b=d/wTYu0xZHi0EBG8ICSw+ebEY6bwx0PtylHWeHG2MqphAv7N65AFTK4zeOJK3rpXxh
         fefAN3/Umgq1NlTMXuAMPBCpkEQbdSEUESTr2PcPFnbJJHgf/EAfir29shoEct/oizbw
         NEyp89nNYULHAwg0drazLXGyxciiUhoOwpzPNJU1PlErL1/7oiZxKsX/FzXlQRkzS2hl
         dkbPtf1kyzmAZ59SNGYkpzBabJIN2h23V7MWP7Uws0JhFvJIRGIcT9botjkUZhBg32AN
         LO/EFNFTHoACGxtAJY5cLQyKXRfa88Ba4hmeQh5ak54qTMDjrrAfV1KFiZh3wi5V2MwJ
         E3ZA==
X-Forwarded-Encrypted: i=1; AL+hErFCIIbVhXlU6Pz3c9IVz9f9bT3K1T/QxgNSvNNbED61sQzNUN/JqnBMwfYUebjbSpnml3IUFA+tzA5xZnY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWQxxjn2ruEraVgw6gV/tOJvRBS155Y8YxiLcgH6dM08pzshXu
	0hefYzIj9Z4F8hrtr/QwWeXEtSpNLz+i712iRUodfAvtxuQvWGIXVFBx
X-Gm-Gg: AZFdTZdtPwDPh78v4fKn1gbcTeSOnlA+p+QaGJu+LFiNh080kQ83yrWwvTuvwaWzsnp
	YLzxVjpVUkjWT44p4dOMawcbpmzOc2E4WVeq88Kr2BfQzTuUs/z1dDtzp+ovaitQLf67oIy1Lzp
	rHXoPOqHjc7N62/A4XUHkI5Hz84XWzBrmV7pLGjggjUwXFkfYkrWNuq7/vRrUBk7TE7Ql/ImdSP
	5PHS0NRwrj+I68SRNbSpkyDs4zvwka0QphKmKb35VxPGJ8g8z0rWFqGgSQutUerwCWFp5VHEpA5
	kC0S296qMbhH2sH5e8WmX4bdtw4SJ17VNqzBhoC+4UTW0RtEW+oM+LxrFIfRa1FfVks8pbcX83w
	vghQE/Ub2vqF/zn5BRZpaPLXLvlQW65gpgfFjJO3rS46os3MdQ8pxgaXqSBwCchOC6I55uWrQ4Q
	8tqEcrLg9K0VOMsg404aJ1EvmtrR5dB7GzFQ6GfBqJ4c35tWDRwwsVok1TSNjYdxbfHv9a7YjeB
	d6DEeOiekw2Hq6TfZK8ReqYrHsJ14tscXWXeDrU7pDJoTYPOboZ/wiNT9R0C/8iu8FAjntbC1P3
	5EIQpfMcYcD/SZEdlGqt4XPijwwCDXl2OmH3K6/F9hGfbgUwPOwR9LwPP7Fbh1w/RkikFROSrRh
	WNDp6I44=
X-Received: by 2002:a17:906:85a:b0:c55:738e:ef08 with SMTP id a640c23a62f3a-c55d0a9d050mr65969866b.0.1796957971297;
        Thu, 10 Dec 2026 18:59:31 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:30 -0800 (PST)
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
Subject: [PATCH 06/44] HID: pidff: Rename FIX_CONDITIONAL_DIRECTION quirk
Date: Fri, 11 Dec 2026 03:58:39 +0100
Message-ID: <20261211025917.2662277-7-tomasz.pakula.oficjalny@gmail.com>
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

Aligns better in header file and takes up less space in code.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/hid-universal-pidff.c | 20 ++++++++++----------
 drivers/hid/usbhid/hid-pidff.c    |  2 +-
 drivers/hid/usbhid/hid-pidff.h    |  2 +-
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index 6d98b68a7f89..a3a0760e9a24 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -147,25 +147,25 @@ static int universal_pidff_input_configured(struct hid_device *hdev,
 
 static const struct hid_device_id universal_pidff_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R3),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R3_2),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R5),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R5_2),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R9),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R9_2),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R12),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R12_2),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R16_R21),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MOZA, USB_DEVICE_ID_MOZA_R16_R21_2),
-	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CAMMUS, USB_DEVICE_ID_CAMMUS_C5) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CAMMUS, USB_DEVICE_ID_CAMMUS_C12) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_VRS, USB_DEVICE_ID_VRS_DFP) },
diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index eda14d59e8c1..79d20ee0b32a 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -410,7 +410,7 @@ static void pidff_set_effect_direction(struct pidff_device *pidff,
 	int direction_enable = 1;
 
 	/* Use fixed direction if needed */
-	if (pidff->quirks & HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION &&
+	if (pidff->quirks & HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR &&
 	    pidff_is_effect_conditional(effect))
 		direction = PIDFF_FIXED_WHEEL_DIRECTION;
 
diff --git a/drivers/hid/usbhid/hid-pidff.h b/drivers/hid/usbhid/hid-pidff.h
index f5e07ab9587b..6da708c70b25 100644
--- a/drivers/hid/usbhid/hid-pidff.h
+++ b/drivers/hid/usbhid/hid-pidff.h
@@ -13,7 +13,7 @@
 #define HID_PIDFF_QUIRK_MISSING_PBO		BIT(1)
 
 /* Use fixed 0x4000 direction during SET_EFFECT report upload */
-#define HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION	BIT(3)
+#define HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR	BIT(3)
 
 /* Force all periodic effects to be uploaded as SINE */
 #define HID_PIDFF_QUIRK_PERIODIC_SINE_ONLY	BIT(4)
-- 
2.56.1

