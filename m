Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050023;
	b=ORnYEla9vsUFXAFWQFvAU5SX5KVsEegfYFAF+ZBiMonc0LhWpI+ZN4xJ7dYI6/YA3h2j
	 7CikMYNxs87HRgnuU/iG1ds2Y4Gj625UJ+uqg3+IBnZNKvQT/RnsUvI17XkmWcCG4Lg2S
	 cFYytImy56xzmRUNAK6urjdXVajF2+OPO4pUrlgqa34RcTJMXq4xGVxiQiLyu3hnYR7Li
	 tnVRSCkJ0NOYjr5fh+s029LIZUdHuQdNMDaak2xH2AWsRfHDs5jrgcF15baPin2yXznXt
	 cvKNt5UXNUIGebWUEr6JRD7d4wc5HNM0maVbhRWFT07V7kW9TbPSIoYZVkYCVIvpjow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nAXhxuF3iuYOj21znzZpaLIZWu1+8LH+o+BUIhvL8lg=;
	b=IQoGJ1YMX4APxXY7+i1Tc4Ka6oDCu50FMpS1r9IVt4cQC+XzDRzkB48Wm+TApYI92qnP
	 XrjIdZrTrCEfyyn9+fZgN4XYAm2a/RJJ6RIAHAPZVuvuyef6LcwWmDq8bwJqSaiD3Qhn9
	 0fzgFXi/kEpij9jo+0JRn4vGHDqjrb/EbrLRdF/K6PpiXxag2pYY1t6M/WUf6a+OAdbmN
	 XPYtvgYEDou5pLqnaU4pS5r11D2Q9lryxZX4uqyv5TPYStFnSYUnPRaxoYfYgXYcojj5P
	 q5sSUHTlpfXrn+paForidLnRgbL06fuU+/Cmg3daxGdRfrhe3O7WN980/5xoiK2k4eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Hy86arRN;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A1A606A688
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3A1A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Hy86arRN
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ab3b29a1d4so84499751fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796050021; x=1796654821; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nAXhxuF3iuYOj21znzZpaLIZWu1+8LH+o+BUIhvL8lg=;
        b=Hy86arRN5kvzyM7xVm/7sUaEHaSnfD2EQVT51PsJSQSzXnGVxqBCHzGGTHNz8th0kv
         +26CpFGnrVrRXQySLMvtUam3q/Jdp0wbykmMcqO10+wnmWZhUF8iomy7eX6hbTthijPk
         hGbZWTcc+9J+sUk2EKBy75EWC7Jk597viN/dw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050021; x=1796654821;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nAXhxuF3iuYOj21znzZpaLIZWu1+8LH+o+BUIhvL8lg=;
        b=eo1BnSvZk0uWFaCxK/2ZnRawYh4HfSli/Dx2lIsP9EjNbs4snNgbvP4VyOjE/nuwBm
         qBcfVMeKvT3EVbg+OoGPq+lCwLId2g2UeO2E6aFUcLTxJQ6Lo4ZFEiFd8eLx19+oXVho
         3hz+gzZShaif69WoVNJgOU6/mYKwyb5wZw4NVcHlSBBe4/SYu0YG1KlJyJ3QHbFepJEk
         eL4V/qVsjdABuw48eWwrEAPq6aHfZI+acndoM/qpqWRjP/AxaieO28qvskKNLv+5H19K
         O24tMsJpgAQ8uq11OrEsU7XErnW5Ew1CAcNM0GoE57FUMaeXdQEVMj2Jm/URRShp8eSO
         DuEw==
X-Forwarded-Encrypted: i=1; AL+hErFTXylGiaLMnyzv4t6LBVhcnhL0DiefpoRRnoDrcrU1fJHozyoeGfEQ0iu7CQU1/uwH/YB7fQbrVa6GHhE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CVtdRCub3nGuq4FnB6oyXJC3roDsSiKS6QwKp0t3xpb8IeHO2
	MIX63p5tHRN5mv6OpqFmTetS1Zq3HaqLdsYEVPC0L3Q6dv8MpwaYxm8xISpQCtuafw==
X-Gm-Gg: AZFdTZdGG3NUML3Q765FIjNkTy4q3C72GEhYqsoRHnSzxwyzwYN9eVwtx9D1RXBbduR
	jdG6oIFUnI+oE+IOfWb0TK6oq6gJYEQo6DVr/IQ7WqMLxpUgJJjmc7BdtZeeHNQhehpYv8r7TNI
	ZvnrqAaAH6N4oh176cmekIfTV5eK/wN73RB8DYEqQO/+wWNaUGMGj7UazNzo1PxCATTGiKvUy1I
	cxI40F3VeLBathX9Tv6s2VJvuytJAU2VGCvVXdE7Ghv42+fVhxTSHuk+zXCG5zVtDYg6Y5KQEGi
	1HDwXgj7s/koVcYufpwxJzCPytqntZJpI4ndoSXXmvqqkc7cdolghuPqYvHzL/nENG58GXwvcrV
	JMPt/9dY2vVxP3++FtNGy4f/AV2nQ3xR/OTdTGFMU96hq0za52KI1r2TcL0aGQi7wrpsuPYfKln
	7gLHhUp4x7Z2QIkBJdICL+zT/f7l46Ch65dzHjiO0Ba2ISWlfkAy85C5yHeqUFEeudE/lXNXWkU
	8uaSUHEZJlQ2WxjXQh2PI8wRBhVIPCcY9LovRUUuB4YRI30XxRr1NL0nzZTPvshE66s8cBFln5b
	Uv7PHtaV+gsUpSNhqf8QqDs9L0g8HW9BCYJvLuzhYrKV6Ph0VSI7qiE6PYRgcCnT/LnAylj0T/H
	cElIkyPYm9w==
X-Received: by 2002:a2e:a815:0:b0:3ac:e25f:3082 with SMTP id 38308e7fff4ca-3ae7fa41d39mr90333431fa.23.1796050021091;
        Mon, 30 Nov 2026 06:47:01 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8056b207sm87121081fa.37.2026.11.30.06.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:47:00 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Mon, 30 Nov 2026 14:46:57 +0000
Subject: [PATCH v2 3/3] media: uvcvideo: Sort all the uvc_ids quirks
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
Message-Id: <20261130-uvc-sorted-v2-3-795f47fbb703@chromium.org>
References: <20261130-uvc-sorted-v2-0-795f47fbb703@chromium.org>
In-Reply-To: <20261130-uvc-sorted-v2-0-795f47fbb703@chromium.org>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ricardo Ribalda <ribalda@chromium.org>
X-Mailer: b4 0.14.3

Create two sections of quirks, one that can use
USB_DEVICE_AND_INTERFACE_INFO() and the other that cannot.

We seemed to have some devices out of order. Fix them.

Also, add keep-sorted comments to help the CI identify what parts
need to be sorted.

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
 drivers/media/usb/uvc/uvc_driver.c | 59 ++++++++++++++++++++++----------------
 1 file changed, 35 insertions(+), 24 deletions(-)

diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
index 530fe51522dc..5ae56da7388e 100644
--- a/drivers/media/usb/uvc/uvc_driver.c
+++ b/drivers/media/usb/uvc/uvc_driver.c
@@ -2547,9 +2547,14 @@ static const struct uvc_device_info uvc_quirk_force_y8 = {
  * VENDOR_SPEC because they don't announce themselves as UVC devices, even
  * though they are compliant.
  *
- * Sort these by vendor/product ID.
+ * Use USB_DEVICE_AND_INTERFACE_INFO() instead of open-coded matching whenever
+ * possible. Sort the entries by vendor/product ID, grouped into:
+ * - Devices matched with USB_DEVICE_AND_INTERFACE_INFO()
+ * - Devices that require open-coded matching
+ * - Generic USB Video Class entries
  */
 static const struct usb_device_id uvc_ids[] = {
+	/* keep-sorted start block=yes */
 	/* HP Webcam HD 2300 */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x03f0, 0xe207, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_stream_no_fid },
@@ -2580,18 +2585,6 @@ static const struct usb_device_id uvc_ids[] = {
 	/* Logitech, Webcam B910 */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x0823, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_WAKE_AUTOSUSPEND) },
-	/* Logitech Quickcam Fusion */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c1, USB_CLASS_VENDOR_SPEC, 1, 0) },
-	/* Logitech Quickcam Orbit MP */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c2, USB_CLASS_VENDOR_SPEC, 1, 0) },
-	/* Logitech Quickcam Pro for Notebook */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c3, USB_CLASS_VENDOR_SPEC, 1, 0) },
-	/* Logitech Quickcam Pro 5000 */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c5, USB_CLASS_VENDOR_SPEC, 1, 0) },
-	/* Logitech Quickcam OEM Dell Notebook */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c6, USB_CLASS_VENDOR_SPEC, 1, 0) },
-	/* Logitech Quickcam OEM Cisco VT Camera II */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c7, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech HD Pro Webcam C920 */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x082d, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_RESTORE_CTRLS_ON_INIT
@@ -2608,6 +2601,18 @@ static const struct usb_device_id uvc_ids[] = {
 	/* Logitech Rally Bar */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x089b, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_NO_RESET_RESUME) },
+	/* Logitech Quickcam Fusion */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c1, USB_CLASS_VENDOR_SPEC, 1, 0) },
+	/* Logitech Quickcam Orbit MP */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c2, USB_CLASS_VENDOR_SPEC, 1, 0) },
+	/* Logitech Quickcam Pro for Notebook */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c3, USB_CLASS_VENDOR_SPEC, 1, 0) },
+	/* Logitech Quickcam Pro 5000 */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c5, USB_CLASS_VENDOR_SPEC, 1, 0) },
+	/* Logitech Quickcam OEM Dell Notebook */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c6, USB_CLASS_VENDOR_SPEC, 1, 0) },
+	/* Logitech Quickcam OEM Cisco VT Camera II */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c7, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech Rally Bar Mini */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08d3, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_NO_RESET_RESUME) },
@@ -2729,17 +2734,6 @@ static const struct usb_device_id uvc_ids[] = {
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_probe_def },
 	/* The Imaging Source USB CCD cameras */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x199e, 0x8102, USB_CLASS_VENDOR_SPEC, 1, 0) },
-	/* Bodelin ProScopeHR */
-	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
-				| USB_DEVICE_ID_MATCH_DEV_HI
-				| USB_DEVICE_ID_MATCH_INT_INFO,
-	  .idVendor		= 0x19ab,
-	  .idProduct		= 0x1000,
-	  .bcdDevice_hi		= 0x0126,
-	  .bInterfaceClass	= USB_CLASS_VIDEO,
-	  .bInterfaceSubClass	= 1,
-	  .bInterfaceProtocol	= 0,
-	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_STATUS_INTERVAL) },
 	/* MSI StarCam 370i */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x1b3b, 0x2951, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_probe_minmax },
@@ -2807,6 +2801,23 @@ static const struct usb_device_id uvc_ids[] = {
 	/* Intel Realsense D436 Camera */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x1156, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
+	/* keep-sorted end */
+
+	/* Devices that cannot use USB_DEVICE_AND_INTERFACE_INFO() */
+	/* keep-sorted start block=yes by_regex=\.idVendor\s*=\s*(\w+),\.idProduct\s*=\s*(\w+) */
+	/* Bodelin ProScopeHR */
+	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
+				| USB_DEVICE_ID_MATCH_DEV_HI
+				| USB_DEVICE_ID_MATCH_INT_INFO,
+	  .idVendor		= 0x19ab,
+	  .idProduct		= 0x1000,
+	  .bcdDevice_hi		= 0x0126,
+	  .bInterfaceClass	= USB_CLASS_VIDEO,
+	  .bInterfaceSubClass	= 1,
+	  .bInterfaceProtocol	= 0,
+	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_STATUS_INTERVAL) },
+	/* keep-sorted end */
+
 	/* Generic USB Video Class */
 	{ USB_INTERFACE_INFO(USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_UNDEFINED) },
 	{ USB_INTERFACE_INFO(USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15) },

-- 
2.56.1.839.g22a8290db9-goog

