Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050023;
	b=BGrsBrhGVcBBdZXOIWY+K5xrcQuXLuHKL9/MbJ/Mwdl/pCZBDygphsdJ24VRDKS4fzVR
	 wh5s+M/DFzMXJO0YvH78UE7YmQWEqqeSb+OcjwnewniEiIVBcSc/ZA/RUYerey+QbbEFt
	 /HMr29EoW5lBpg+zNPJzae1Low10ymrsrryNEZaUmGEvIxjW50o1WiGmaGOsbmHhEp5f4
	 DcynfxUBcjnqFAC/+1u1Q1gWLTJYyzQQ6WaBzBC40HofLPRcXvVBAYjHZt5dQ9Odqc04g
	 vRlFhnlpQ7FuSwSc25TjcDema/Epgrf8ScklMg8urcZMVVBLoZPvQZ7oJWDuQv8qVXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=S3HMur2SWOKMUUx8eJ+nL36quG6ONca1hqadQWlMOWU=;
	b=FHHruZ5mVi3VzgFfx6wgF1V/HJfq5fc3V9UBcFHL8ZIp5KbP7eOHSuW9Azv218j4+mKY
	 0agdJEnbUGzna6owzBqcKWuj5g5PhoHPZknemR9EEFIXdXj28gFChhBILqx4myEpjEF3Y
	 ZDOOrsvhtvWkc1iijwTBY00jovozN3S+/tYGPQdXN6nBEs/RSn1vlIe8BwTBn3TW501Ik
	 cGAsjIV85+4yzQGhSqHiHlwfH+QqK/sFLhvsczbeP42C1fA0lVUZTDLw+oLVN7N6wJlve
	 y4zwuLX0Y7t3OzkrtQ0rIrSQym/zfRjEWiPGK0S/5lGAe98sQxCa3se8kOlEuHkCg6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AMpsEcEG;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AFA606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5AFA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AMpsEcEG
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3adfc004920so102408911fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796050020; x=1796654820; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S3HMur2SWOKMUUx8eJ+nL36quG6ONca1hqadQWlMOWU=;
        b=AMpsEcEG6CzfZyeAigzcJt5Dqxw1+9zo8NDQQ72qkj0UJD1GAr6u2vpHy/7bsovJuN
         YT34P3/Nn4HtMh0H4+LKo5LudZe6Zjd1aRJVCbPzwZJ9rLg1sBg+7gsf6ozpzySJxN4I
         NJsEm2Vm93OFNB/w8b+DC4+7G9qcMUEKzHx+4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050020; x=1796654820;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S3HMur2SWOKMUUx8eJ+nL36quG6ONca1hqadQWlMOWU=;
        b=zwax9hpkidDnufdEinfhhxrtjkmBuAcZhtA8Je2bMLEUW8ICWVfbhg2FDhyK/8OfjB
         xEZbkiL7G8LsgfHdGYYbiyJWAlf/dcYAyw/i0tX57qXGA5V3pJcUX/iukWDSnc/iNHWC
         8onuyviCVp6fbPJDcwxWkcG8Z3vVwSJu/nLqGM8+HbfqFAtxwXGoKXi0KVTH8MlXxjSP
         q9QgaFd6hVcZPXanxJrc9WqUrU7cd5UYSGdUKfJ75EDO6d/yqdE8Oy8nTXgq3wllyKZd
         BOGVKYEEUeZUQEFH40K6VRcVtyHpL9QMTN20ZKGJ5fRru6AEoDS24iT598kz7abrRD6y
         4F2A==
X-Forwarded-Encrypted: i=1; AL+hErG0kzR0F+IBXYEC+gDF0S20kkP13+7gRov4OpFP1M1Qfa+CkOAoyS8sgSDwxEyNPRMTicvPBSICl8F+8pk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pbgrP3NEqlQZTHImQAQO5mKibzF4+3exWY3C/E4OZgrTGIgKL
	9QEjsQ/R6YtJneTSa1MWkXyBd1hqabgvKBXkaP+WdQys/wzeHKC9wvTyhQ1mDstJ1A==
X-Gm-Gg: AZFdTZebZiTt0oQlk5q/bA4Z/uFBB/PV/XgXa4y8IogAKbpGy+i8GCBZIKlcqxBBi/L
	oldoxjHL57WwJ8Ed1WIlCifALHLz/GhLKjfmpQ9GC4TPR+ef3Geh+X6m8qUEHNIlaUsIhT7RhlI
	XIWeY0QSJ+NC4z8CGkm7QrIMKTsU/64fGwD11fENIzyE0aaFihFzCug6F8MZo895Vd4L2ohKtwt
	a2V10GjFROl6bfcg+tr7hrrqnkBhpn6KWh3ohtZM6LJq+QoSjL8chLn36Ofw3ZQM03QeU5W6WlX
	N+Z8KtjD33WD8Vr/IyauCyMKaOUntav2XypT1WynqW66B1SFmeeACXXcFVe7xPODudvccCxqb9n
	ZvBjtKO8n1YM0zOQzVHRjY26sFfY9C4Z7xhXiI/skYz+PzO+zBMbkt8MGLfQvyWssx7giN173W1
	6ZuyCyThC4TiWl6PhhgVg3TYBvuzbZIOlz3wswgk/KixH2SmdGzqbd4C/1MJf6fr7hRKKuMtKLk
	2qkvBRpV/6zuyVhEVkX8UPVTRfV96KRSDnCg28FVei0R4LeOmo6ne3Lby277G8TM2AMeibbAbtb
	lIs5d9tci3HaePg6R11+FVWEYELaxbRrf+rW2xw7PZEQ7MX8lzip5JcX+JmAIzW8+0bxhNSyKGP
	ZlUBw0thL8Q==
X-Received: by 2002:a05:651c:41c6:b0:3ae:262f:2fa2 with SMTP id 38308e7fff4ca-3ae7fa699efmr94400781fa.27.1796050020196;
        Mon, 30 Nov 2026 06:47:00 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8056b207sm87121081fa.37.2026.11.30.06.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:46:59 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Mon, 30 Nov 2026 14:46:56 +0000
Subject: [PATCH v2 2/3] media: uvcvideo: Relax the 80 columns rules for the
 quirk db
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
Message-Id: <20261130-uvc-sorted-v2-2-795f47fbb703@chromium.org>
References: <20261130-uvc-sorted-v2-0-795f47fbb703@chromium.org>
In-Reply-To: <20261130-uvc-sorted-v2-0-795f47fbb703@chromium.org>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ricardo Ribalda <ribalda@chromium.org>
X-Mailer: b4 0.14.3

The listing could be a bit nicer if we relaxed a bit the rule here. This
patch shows how it would look like.

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
 drivers/media/usb/uvc/uvc_driver.c | 48 ++++++++++++++------------------------
 1 file changed, 17 insertions(+), 31 deletions(-)

diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
index b789bc55e02b..530fe51522dc 100644
--- a/drivers/media/usb/uvc/uvc_driver.c
+++ b/drivers/media/usb/uvc/uvc_driver.c
@@ -2554,12 +2554,10 @@ static const struct usb_device_id uvc_ids[] = {
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x03f0, 0xe207, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_stream_no_fid },
 	/* Quanta ACER HD User Facing */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x0408, 0x4033, USB_CLASS_VIDEO, 1,
-					UVC_PC_PROTOCOL_15),
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x0408, 0x4033, USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15),
 	  .driver_info		= UVC_INFO_VERSION(0x010a) },
 	/* Quanta ACER HD User Facing */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x0408, 0x4035, USB_CLASS_VIDEO, 1,
-					UVC_PC_PROTOCOL_15),
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x0408, 0x4035, USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15),
 	  .driver_info		= UVC_INFO_VERSION(0x010a) },
 	/* LogiLink Wireless Webcam */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x0416, 0xa91a, USB_CLASS_VIDEO, 1, 0),
@@ -2583,27 +2581,21 @@ static const struct usb_device_id uvc_ids[] = {
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x0823, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_WAKE_AUTOSUSPEND) },
 	/* Logitech Quickcam Fusion */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c1, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c1, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech Quickcam Orbit MP */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c2, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c2, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech Quickcam Pro for Notebook */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c3, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c3, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech Quickcam Pro 5000 */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c5, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c5, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech Quickcam OEM Dell Notebook */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c6, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c6, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech Quickcam OEM Cisco VT Camera II */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c7, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c7, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech HD Pro Webcam C920 */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x082d, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_RESTORE_CTRLS_ON_INIT
-					       | UVC_QUIRK_INVALID_DEVICE_SOF) },
+						| UVC_QUIRK_INVALID_DEVICE_SOF) },
 	/* Logitech HD Pro Webcam C925e */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x085b, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_INVALID_DEVICE_SOF) },
@@ -2660,8 +2652,7 @@ static const struct usb_device_id uvc_ids[] = {
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x06f8, 0x300c, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_fix_bandwidth },
 	/* Avermedia GC515 */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x07ca, 0x1515, USB_CLASS_VIDEO, 1,
-					UVC_PC_PROTOCOL_15),
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x07ca, 0x1515, USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15),
 	  .driver_info		= UVC_INFO_VERSION(0x0110) },
 	/* AVerMedia Live Gamer HD 2 capture card */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x07ca, 0x1570, USB_CLASS_VIDEO, 1, 0),
@@ -2721,10 +2712,9 @@ static const struct usb_device_id uvc_ids[] = {
 	/* Aveo Technology USB 2.0 Camera */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x1871, 0x0306, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_PROBE_MINMAX
-					| UVC_QUIRK_PROBE_EXTRAFIELDS) },
+						| UVC_QUIRK_PROBE_EXTRAFIELDS) },
 	/* Aveo Technology USB 2.0 Camera (Tasco USB Microscope) */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x1871, 0x0516, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x1871, 0x0516, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Ecamm Pico iMage */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x18cd, 0xcafe, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_PROBE_EXTRAFIELDS) },
@@ -2738,8 +2728,7 @@ static const struct usb_device_id uvc_ids[] = {
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x18ec, 0x3290, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_probe_def },
 	/* The Imaging Source USB CCD cameras */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x199e, 0x8102, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x199e, 0x8102, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Bodelin ProScopeHR */
 	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
 				| USB_DEVICE_ID_MATCH_DEV_HI
@@ -2763,7 +2752,7 @@ static const struct usb_device_id uvc_ids[] = {
 	/* SiGma Micro USB Web Camera */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x1c4f, 0x3000, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_PROBE_MINMAX
-					| UVC_QUIRK_IGNORE_SELECTOR_UNIT) },
+						| UVC_QUIRK_IGNORE_SELECTOR_UNIT) },
 	/* Actions Microelectronics Co. Display capture-UVC05 */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x1de1, 0xf105, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_DISABLE_AUTOSUSPEND) },
@@ -2774,8 +2763,7 @@ static const struct usb_device_id uvc_ids[] = {
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x2833, 0x0201, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_force_y8 },
 	/* Oculus VR Rift Sensor */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x2833, 0x0211, USB_CLASS_VENDOR_SPEC,
-					1, 0),
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x2833, 0x0211, USB_CLASS_VENDOR_SPEC, 1, 0),
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_force_y8 },
 	/* GEO Semiconductor GC6500 */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x29fe, 0x4d53, USB_CLASS_VIDEO, 1, 0),
@@ -2805,8 +2793,7 @@ static const struct usb_device_id uvc_ids[] = {
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x0b3a, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
 	/* Intel Realsense D555 Depth Camera */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x0b56, USB_CLASS_VIDEO, 1,
-					UVC_PC_PROTOCOL_15),
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x0b56, USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15),
 	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
 	/* Intel Realsense D405 Depth Camera */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x0b5b, USB_CLASS_VIDEO, 1, 0),
@@ -2818,8 +2805,7 @@ static const struct usb_device_id uvc_ids[] = {
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x1155, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
 	/* Intel Realsense D436 Camera */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x1156, USB_CLASS_VIDEO, 1,
-					UVC_PC_PROTOCOL_UNDEFINED),
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x1156, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
 	/* Generic USB Video Class */
 	{ USB_INTERFACE_INFO(USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_UNDEFINED) },

-- 
2.56.1.839.g22a8290db9-goog

