Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957972;
	b=QMFXnlGuVr2eAdOtGuewFrgFHzwM9T62QMfCBVf3zRjsjVVOwflQH3GCsVBr8gQg2dZK
	 FYhkIhISUCO+cSJkOuKY8Jetph8Rfom24ogx2W7KP1k2SDXz4yLgCA7uDn2FaGw9bEI0g
	 77rwzbZwxu6U02cHRcLO5eevG2SZgOtmmgzN7HzA2G+dA5AdhObGVrdYV8Y9vRfyNWIlF
	 5id0rbCtSeo8Cw9/lJefDsRJme/k7Zof8pChTqTy6eoHHuaFw50MdwXx4DJeGoypE/G6M
	 0duhwIWn5anX7JRz0UYzoX4yWD5mkykoOZaygGtT4qAfSVnRny+eN/YvuZ5SYyfF5RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=K2JmrE+QhzKImo5g7EBrRs0Yy9i2F7vQ4R4HzYt95WE=;
	b=dMfy/boGEMaOvnlEgiBd5KHfCsI/zvzLyjhebeTkfJVUgIObY+iJVKY04eCyMUkCUnJK
	 /gpYqr9vwUg/8+V8pLNOMGpUqIkDf/eI7mn5Wk4lbCUWC4hp1me9MdYIxDYhbA8wxpwc0
	 hxoJBadXXx1qPPvS0qVqvAkTD72EgB6blDLaB56FPDFSA9L0oKhAgzw7HylHqiSW0g8KM
	 f9SNROaBZP571rlEoa9CmoF4MwxSnfUKVrqjLyzGNNIFCgKYMm39Fjd249uFyNYYc+miO
	 iwv76MFJMW05wWs/BkdQay8UEbEGdcWOC53e+GCvwHYmDy797bA2n42djfKl16sSXHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZtK0Sq/K";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A8D606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A8D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZtK0Sq/K
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c52759d62feso7054766b.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957970; x=1797562770; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K2JmrE+QhzKImo5g7EBrRs0Yy9i2F7vQ4R4HzYt95WE=;
        b=ZtK0Sq/KZwtMHKC00ml/s8+x/XSmiJ4gJfruuElTG5UprCH9+XzSCYsvqDaF8RvcKS
         +LCdblwNNbLQTbYF1ces7PRdcUpIwpagA+hjLlMJRiYnBWVv9nmfQfGpF8X/5Q+SiyB6
         lrsL9J//hPHQL724WJEtLvAvnuJKQq9060SK8NXcFHNUVfb/kD5N066RVYhDzhihDQ75
         Z6vunjRXWKEoYiGHjZymSnwUGRWEzt8HsPuIOHdlAvJv6aHaDiXbf+zUbEWPsbfw0Qx5
         2ojQRzHDMy18CoTNPZciUVbt3qTyJXGTIMZDF1c6QMKxcnJi0ks73/HL5PhDAQL27a1x
         whzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957970; x=1797562770;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K2JmrE+QhzKImo5g7EBrRs0Yy9i2F7vQ4R4HzYt95WE=;
        b=Pb/mvlvJaW5woSPPeGOng0OM4Ic/1wkYELFj8FL3DBl89dG3W4DDZT7m4r+D16KJuH
         2XzgmFNszjjXz4C1VoRYI2qxad3UO82zDbUEudHk4cwsD4AalFLVg/4phtxZtZ+sjDM9
         riHevWqGJAXxIE6SRxcqHLLyFAAuMndRxATeq6e5q2Fx5K5sIGDy4tdXxcduO8nxDkOQ
         aupiPbIJ1x9DjnN+v4uok2/Laln4VVSbOes2afJKqV+6kA2TIMcLVEaVE6o8KxnLjBJc
         /kCyeMaUjvTztYo6zL1yrVnad0r5D/hbY+r0rhYYRzVJd0/MOf+HOtmV6Fu1gbE3Zjh6
         SiOg==
X-Forwarded-Encrypted: i=1; AL+hErG2nj7SI+pMyI4TD+2O8VBjprC643ckLFNMLTFLKKhmalJrBfCQDt9l0btRf6/JayqKlKr9xmVd65RY/4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqqwLfVEQLZfJri7KZth4nF7dGXy2Q7oSCdv443xq9CNvPZI8R
	+0l8QVlRhF62h2mPt6fYX7VmShAMrE9egrencgo5X+TBGd6YyQSgRHWl
X-Gm-Gg: AZFdTZddlyi8/47OYP/r2PuhGOV+u6wU/AET0kj3wr0xkKKXCs8+BURCjkm0LNO4AhG
	aYjrBv4SyRfvHc9e4R8x+xSJVJ+17S3IkvNtE+fYveaWqfZrVyJ1Jb8xXRROSw5eqw6kO1i73tv
	NRElTl5Z5A7JpaKTf4FewuYpEGKnKhc2AtyENgaHI2VhQF1Ovx/vCgbJ3f4oKAQkCrMKbcjgPHa
	iNQhETGGy4/vdG2w/PrW1h29DY2kuZYJH1o01d3X7D5mvPvGnMaS+vwe318azHZA6N0V+8EOjJF
	L9r5enULJWVF6u7mXwR3ouYDfrninQn/eIyufIenRQj5QD6LNG3Y9JX+v7hpU2J8beMnUkTtehh
	+rwDtuSJwXiysGoKF7/Z03W5F8wbuhFW5JBFSvasm2g068GvVskh4MRsTd0BE4LZQaV6TW6/bPa
	qHOvsQLjHm49gLEFyLscOsVxSqgucAf9OCQj9RFVtPzv1dT35zg+E4VH91DTrDCYiV8EHbWOIK+
	oiQNZ4ashcWyh7DxB9E14YEWNAJZttpaSy97MxIkZI+APeKIlkKqVicLjuwGwli2R953sPZnQOJ
	JnUlKsEwjqgLGX/6nd3G3GzjTqRLtmCguo6/C1YHHMR88UM8KgYsyjOeO5zv6vZuBbSMKiqxyk2
	snCePHLI=
X-Received: by 2002:a17:907:a601:b0:c55:85f4:859c with SMTP id a640c23a62f3a-c55d101eea4mr79379966b.2.1796957970202;
        Thu, 10 Dec 2026 18:59:30 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:29 -0800 (PST)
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
Subject: [PATCH 05/44] HID: pidff: Remove PERMISSIVE_CONTROL quirk
Date: Fri, 11 Dec 2026 03:58:38 +0100
Message-ID: <20261211025917.2662277-6-tomasz.pakula.oficjalny@gmail.com>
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

In case of device_control being a bit mask, a logical_minimum of 0
is a completely valid value and we already handle bitmask-type
device_control.

PERMISSIVE_CONTROL was always automatically detected, and set.
pidff_find_special_field was always re-run in such cases. The quirk was
never actually checked, so it didn't DO anything useful, besides being
shown in the quirks mask during debugging.

We already have all the necessary info coming from device_control
operations.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/hid-universal-pidff.c |  3 +--
 drivers/hid/usbhid/hid-pidff.c    | 12 +-----------
 drivers/hid/usbhid/hid-pidff.h    |  3 ---
 3 files changed, 2 insertions(+), 16 deletions(-)

diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index f1854cfe42d0..6d98b68a7f89 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -168,8 +168,7 @@ static const struct hid_device_id universal_pidff_devices[] = {
 	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CAMMUS, USB_DEVICE_ID_CAMMUS_C5) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CAMMUS, USB_DEVICE_ID_CAMMUS_C12) },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_VRS, USB_DEVICE_ID_VRS_DFP),
-	  .driver_data = HID_PIDFF_QUIRK_PERMISSIVE_CONTROL },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_VRS, USB_DEVICE_ID_VRS_DFP) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_FFBEAST, USB_DEVICE_ID_FFBEAST_JOYSTICK), },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_FFBEAST, USB_DEVICE_ID_FFBEAST_RUDDER), },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_FFBEAST, USB_DEVICE_ID_FFBEAST_WHEEL) },
diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 54ad6c8b8508..eda14d59e8c1 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1268,17 +1268,7 @@ static int pidff_find_special_fields(struct pidff_device *pidff)
 					 PID_DIRECTION, 0);
 	pidff->device_control =
 		pidff_find_special_field(pidff->reports[PID_DEVICE_CONTROL],
-			PID_DEVICE_CONTROL_ARRAY, 1);
-
-	/* Detect and set permissive control quirk */
-	if (!pidff->device_control) {
-		pr_debug("Setting PERMISSIVE_CONTROL quirk\n");
-		pidff->quirks |= HID_PIDFF_QUIRK_PERMISSIVE_CONTROL;
-		pidff->device_control = pidff_find_special_field(
-			pidff->reports[PID_DEVICE_CONTROL],
-			PID_DEVICE_CONTROL_ARRAY, 0);
-	}
-
+					 PID_DEVICE_CONTROL_ARRAY, 0);
 	pidff->block_load_status =
 		pidff_find_special_field(pidff->reports[PID_BLOCK_LOAD],
 					 PID_BLOCK_LOAD_STATUS, 1);
diff --git a/drivers/hid/usbhid/hid-pidff.h b/drivers/hid/usbhid/hid-pidff.h
index c413aa732842..f5e07ab9587b 100644
--- a/drivers/hid/usbhid/hid-pidff.h
+++ b/drivers/hid/usbhid/hid-pidff.h
@@ -12,9 +12,6 @@
 /* Missing Paramter block offset (0x23). Skip it during SET_CONDITION upload */
 #define HID_PIDFF_QUIRK_MISSING_PBO		BIT(1)
 
-/* Initialise device control field even if logical_minimum != 1 */
-#define HID_PIDFF_QUIRK_PERMISSIVE_CONTROL	BIT(2)
-
 /* Use fixed 0x4000 direction during SET_EFFECT report upload */
 #define HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION	BIT(3)
 
-- 
2.56.1

