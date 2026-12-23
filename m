Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057245;
	b=ucrgAhMaznxe+fkBehQSkI3vgkqEPwFRMSJhQUQUiJiNtdmVfHHjE5QdxgIaX+rMbF1s
	 CnMnbUyoRMwiER+UinK5IuoVULbMBqfD4Otd9oI7KQjuzkiAyFRI9cTCgHPEnINhi/SbE
	 4Tl2Cy9We4dNiGVHtEWinllIRCDSaGbb661K6f5GdX1OGU2PCC5Nkwtujk15Bjnw5Oq9I
	 t35BTxrr33cJpbc8yshMiaeNdEl0Csu5uJ2wDsQ6swlk/sKYnud3+NVQzvp9xsYkT4lUj
	 dEtkK5Hwt/AMXO0LIeTKNVNABdxJU4stJQu2oKa24J0HE4MZoAlet7aQdEQM+VgufUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WBzC/qEBSOZDrpcN2gdYad7/viRJ1ohFta5o0lhGlOw=;
	b=OQz6lMqtUFPWvR04GZjR6al83pYM9EDSLMl5UYJ1YkAtwVakygABLoVrFzf39PwPeVuC
	 NauXJ7Kldpl+h75bBFnTOGuXq4ODcHWHlOp60/rvPM6jLTTR3ps//uOLPoyxapzJ3YqFL
	 tmZN1CwDJNMOEw+gPLKJcACXtlM9sTQlaF+VIOymi8/vMXwEvGgpV7EJwRlSnz1mOqYVA
	 yIqNa4M7ncpOzv5JNqnsLfYP0sK8R+fYvd1k0HeofLZC5QGJ+PcSFr7HBPeLIpTT0m+dX
	 lFEV/CceUXStpMkcWphpcGh3Udabdr87Cmm7Zc3yToanL7gwnjzKQNkVINTZBUGPvVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qBTVCHw7;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC83606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qBTVCHw7
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b9149a795dso21192147b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057243; x=1798662043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WBzC/qEBSOZDrpcN2gdYad7/viRJ1ohFta5o0lhGlOw=;
        b=qBTVCHw7Pv0QOFQrdO50EYCjRem9QneLsD87dDV7ZOXWu8jBmM4YiwNXWAwOoX72nJ
         o4lVvGClXdvH/62cJw0eUiTUD35oVUmvY7Z+pLDRjhiER+5iMlnVkAJ3/dhJUfKUeAVO
         vRK4+sinoRlIb+fM+tR7ABcchpN9i2i3tWDl0LMwi9xZBiDmRoNeVZpO0XuFnKKvvsm/
         50U6rutbSbXf5i3o2fCXJER/axMjtInwjPAfBDteKSd2eDDznadvXo+7F5f8plgeysQd
         EDNKoaspBIXjiYOTL84bACsYIwbuesgqXPH07VsMTu+XoZjEC8yY+OC0lwICm7HxWnZg
         ofBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057243; x=1798662043;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WBzC/qEBSOZDrpcN2gdYad7/viRJ1ohFta5o0lhGlOw=;
        b=yqZv3qlL0AdTyHVII9gbqnL1W4L9iey7QF955WKafXEVn3MmnODpEVMFV5RnKqbho3
         pDWZr4C45pSQzkZPfp9OhtNfNJ0OuO9MXD5QuICuFu2GxtV9GC4QhNdxD02JjnkEzrOZ
         X4Jx7H+S5Iapjt07boQ5+LBuddFAXd/wL0rE8ly7fnv+3ilLhkDc+5Hn3CdhRgw0IVhz
         MvkJ/ZF2rTjUtaT17IaxrT6xVJiPeM8TgW3iqUi3GO1O6L4g0m5CGyI8rCoND84oj3fm
         2C/8QGeKvNCrIHq9p7NLtb3rPbevYaqCTprMBKiYrFMhcCgVBNwDkrl/JHYkDYLBfHv9
         8ldg==
X-Forwarded-Encrypted: i=1; AL+hErEKgUwG8uwBKlm0fzKU3rdY23zGmBmzwUdP1s3DFyf6vpk6EBUOJ4OU9dS8asWfg660ROJpZMrGvpi07qA=@vger.kernel.org
X-Gm-Message-State: AB4q+uElBD+jaL7OCP3Z6CCMkSMRUzr8ouK4yqUnTH0IJMtY0dwwNzn6
	3QsQ8cDizzoUOa0WVh6ph5SZdAihKF+e/sHBUHAd/WutptJrxDglzWTOv7TKhF4h
X-Gm-Gg: AZFdTZe5/+miz+UVeL3Ibb17s1YmbOPlXW5P5WqxXrZ0SXzxeBKDzUWNL5HD+b2jfd+
	SxTFbmH1kCzVfhyK+cpCQGYQR3GYbr/uGR/M2MIfxyzTHjgWKrz371yU651+TWFqS0LHdmb4cHY
	2Xa+cjvln1c6T0vsOGQpRcs8o8HTJo1I5FfSJ7Z9+dz1b/HvnntyNt2jRNtJsPA3AM9KjJl0z/I
	KTSynrH9wNBv6jaefRwDb2H0Scq1CP2snxoreqsO7zpMc/vKx2kytzJleBfatBHoy8FQkfPS/Uy
	vi+8pq/Bz5/FsWjsE1iAxQfMGshenqckvgGO918vmuMdL+gezhW7NIzabkYtxp0yHyTepQQfIj4
	UaoXhAMcrZRlZfHgjM8k1E9Pmh9tG8olROW26zN8zlelFC4bsnKvSMJteldFrZj/K/l1tQccoGY
	IcVhrcn+pHOODEqlo1/vzeO5X52BsbfOLBB8Ld3NeoQS//pAQv3hlee3bURab/hmG6eLeMgRQVy
	AS7NlmMWf4zLaW21CbA7yICd1nF0WfPRguWnG9bXxn9nluhJEcjZgoDfh5Bn+tbzdw/E+d+xHdp
	R/HMtpwala5ptupyBTP9sIVhARjT5AzRtPfUdUoFJbvC/k72h44QWlALM8MnZHOclP2W2BX7mTE
	Ckxk7vE5Q+1kb1AGHy7Fsat+ewdvvwDOMaXIRYlNyqKgcDY7GdM7Sei1yCM/yuS7/Ai+wwq66YO
	zq7ArtIQ==
X-Received: by 2002:a05:690e:4084:b0:682:2209:db0 with SMTP id 956f58d0204a3-68222091172mr1073054d50.30.1798057243484;
        Wed, 23 Dec 2026 12:20:43 -0800 (PST)
Received: from gaia.home.nedlinin.com ([136.53.37.123])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bd9b0sm6156556d50.9.2026.12.23.12.20.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:20:43 -0800 (PST)
From: Chris Heath <nedlinin@gmail.com>
To: nikolas@koesling.info
Cc: jikos@kernel.org,
	bentiss@kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: pulsar: add ATK Z1 Ultimate 2.0 and Compx 8K dongle-L
Date: Wed, 23 Dec 2026 14:20:33 -0600
Message-ID: <20261223202033.30811-1-nedlinin@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Add the ATK Z1 Ultimate 2.0 in wired mode (373b:1201) and its Compx 8K
wireless dongle-L (373b:11d9). Both speak the protocol the driver
already implements.

hid-ids.h already defines the shared 0x3554 VID once per brand. Do the
same for 0x373b and add USB_VENDOR_ID_COMPX for the dongle. Add
TYPE_COMPX so that the battery is named after the USB product string.

Tested on 7.4 with both connections: battery level, voltage and
charging state are reported.

The patch and changelog were drafted with Claude Code (Claude Opus 5.6).

Signed-off-by: Chris Heath <nedlinin@gmail.com>
---

Notes:
    This overlaps with Natalia Laskowska's pending "HID: pulsar: add ATK A9
    Mini+ and Compx 8K dongle support" (373b:1278). It follows the review
    comments there on USB_VENDOR_ID_COMPX and TYPE_COMPX. I can rebase once
    that lands.
    
    The device info is 01 13 03 00 when wired and 01 13 05 00 through the
    dongle. The driver does not know connection types 0x03 and 0x05, so I
    left the type out of the model name instead of printing "unknown".
    
    Tested by building this driver as an external module for 7.4.
    
    This is my first kernel patch.

 drivers/hid/Kconfig      |  2 +-
 drivers/hid/hid-ids.h    |  4 ++++
 drivers/hid/hid-pulsar.c | 12 ++++++++++++
 3 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 51d313681..40f82613c 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -1407,7 +1407,7 @@ config HID_PULSAR
 	  monitoring via the power supply framework.
 
 	  Additional supported devices: Kysona M600, ATK VXE R1 SE+,
-	  Akko Gaming Mouse.
+	  ATK Z1 Ultimate 2.0, Akko Gaming Mouse, Compx 8K wireless dongle-L.
 
 config HID_WACOM
 	tristate "Wacom Intuos/Graphire tablet support (USB)"
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9134e3ef7..46e8030f8 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -270,6 +270,7 @@
 
 #define USB_VENDOR_ID_ATK_ALT		0x373B
 #define USB_DEVICE_ID_ATK_VXE_R1_SE_DONGLE	0x1085
+#define USB_DEVICE_ID_ATK_Z1_ULTIMATE_2_WIRED	0x1201
 
 #define USB_VENDOR_ID_AUREAL		0x0755
 #define USB_DEVICE_ID_AUREAL_W01RN	0x2626
@@ -378,6 +379,9 @@
 #define USB_DEVICE_ID_CODEMERCS_IOW_FIRST	0x1500
 #define USB_DEVICE_ID_CODEMERCS_IOW_LAST	0x15ff
 
+#define USB_VENDOR_ID_COMPX		0x373b
+#define USB_DEVICE_ID_COMPX_8K_DONGLE_L	0x11d9
+
 #define USB_VENDOR_ID_COOLER_MASTER	0x2516
 #define USB_DEVICE_ID_COOLER_MASTER_MICE_DONGLE	0x01b7
 
diff --git a/drivers/hid/hid-pulsar.c b/drivers/hid/hid-pulsar.c
index aaacc0550..aaaa1f4a7 100644
--- a/drivers/hid/hid-pulsar.c
+++ b/drivers/hid/hid-pulsar.c
@@ -12,10 +12,13 @@
  *		-M600
  *	- ATK
  *		- VXE R1 SE+
+ *		- Z1 Ultimate 2.0
  *	- VXE
  *		- Dragonfly R1 Pro
  *	- Akko
  *		- Gaming Mouse
+ *	- Compx
+ *		- 8K wireless dongle-L
  *
  * Copyright (c) 2026 Nikolas Koesling
  */
@@ -62,6 +65,7 @@ enum dev_type {
 	TYPE_ATK,
 	TYPE_VXE,
 	TYPE_AKKO,
+	TYPE_COMPX,
 };
 
 /* ----- structs ----- */
@@ -565,6 +569,10 @@ static void model_atk(u8 *device_id, struct pulsar_data *drvdata)
 		snprintf(drvdata->battery.model, sizeof(drvdata->battery.model),
 			 "ATK VXE R1 SE+ (%s)", con_type);
 		break;
+	case 0x0113:
+		snprintf(drvdata->battery.model, sizeof(drvdata->battery.model),
+			 "ATK Z1 Ultimate 2.0");
+		break;
 	default:
 		snprintf(drvdata->battery.model, sizeof(drvdata->battery.model),
 			 "Unknown ATK (%s)", con_type);
@@ -758,6 +766,8 @@ static const struct hid_device_id pulsar_table[] = {
 	  .driver_data = TYPE_ATK },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ATK_ALT, USB_DEVICE_ID_ATK_VXE_R1_SE_DONGLE),
 	  .driver_data = TYPE_ATK },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_ATK_ALT, USB_DEVICE_ID_ATK_Z1_ULTIMATE_2_WIRED),
+	  .driver_data = TYPE_ATK },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_VXE, USB_DEVICE_ID_VXE_DRAGONFLY_R1_PRO_DONGLE),
 	  .driver_data = TYPE_VXE },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_VXE, USB_DEVICE_ID_VXE_DRAGONFLY_R1_PRO_WIRED),
@@ -766,6 +776,8 @@ static const struct hid_device_id pulsar_table[] = {
 	  .driver_data = TYPE_AKKO },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AKKO, USB_DEVICE_ID_AKKO_8K_DONGLE),
 	  .driver_data = TYPE_AKKO },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_COMPX, USB_DEVICE_ID_COMPX_8K_DONGLE_L),
+	  .driver_data = TYPE_COMPX },
 	{ }
 };
 

base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
-- 
2.98.0

