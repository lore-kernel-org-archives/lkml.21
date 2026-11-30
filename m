Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024180;
	b=aZVNYkp/6g+jwoabLWfrvS8rhvmEkbhLt85ddu8i/2T8TDZ+xmSLdj6fkaVculwS/3pv
	 229CjoaXiyn8BLMQIBXuC7rIVJEDvxTwY2JW5YpE7pH8nVGl7FLvgRZpDG1UGNNeB6kHo
	 +S8curorjPeDdPoPJwL7MZcftPF9zHWFXVNmLwFqi4RmmOeQsBM+K0cLQC7eybLeSapRX
	 5zU7Nui36UPfR+rvhCiMtY0mogsXRCaM7oiMDLhkSpxw+wFZLKpEZdKPNkjVv/XZeaw32
	 NI/QuSd2zKCt0WPLImEncg0l7pMuFfLKsd6PiT87zBuk1wF/KTiNMohQOf9jW5olqOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2V2O1N4wzMCA78P81xyuPjuB8D1heMXbgHsRit/EXdw=;
	b=TH4Rcva19JyUhEmiVCtS6T7Ci/sCiLm4F/zSpa8NAVGr/V2yeryCVqou9wj6K+SvQxWd
	 wgVxL0OAS2TMAM4HVwc2ixx8MlDCJTOmZJ4kU0WHJVMcpYlY6QsYhfEF5x92v4p58VwqT
	 MJr9xzu/t+fx0WnMvtVzaSljezfE8OwIn53Y7w8JOpwRfMUqL7Ltp6jxycYa+Bk+7rsc+
	 YJqIphaXsCQv11I132u76EVNrWOoedTxH9EFjFqPUvBWZAjmMsCKU94It/JVE1vnGMtDi
	 8OsQJ4tKmdyYim0/eiw1Hlark+vVRNT/YR6WrZC/V5deNOo6rpCbWJZll2115B/o8IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmlTcrB6;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AA2606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60AA2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmlTcrB6
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso7035174e87.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024178; x=1796628978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2V2O1N4wzMCA78P81xyuPjuB8D1heMXbgHsRit/EXdw=;
        b=YmlTcrB6Eq3Hm8eW8V1j83FyYZNOqEou0S3hfZnXPUUB213lfbNGZ6NZbVmZMlAwrl
         dIOvTBUY99bZDHCfYkbc99k4x3G/3o9xu7q1ZvWRqgsNRO9PiZ46kQ+OMEFKqOqbVPUL
         AcN4hvl4XSkhs2afrTPb2AeOH3PDFWITR1A60W8cvC8bMJS2/FhjQ+LsGYk9sc+6LN1r
         2zWnMJusB8mdx0T/dIrDom3Zw8cOlU7GpMeTTThNaAV7twDYChHEjKWOanIfZIiinDqC
         Bv+7WsR7+jOgzZcTjVe/ymAadMILCZWEaMTb9r8EGwDkibb8Tg/NYm/ni62RAtLVYvAV
         A1VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024178; x=1796628978;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2V2O1N4wzMCA78P81xyuPjuB8D1heMXbgHsRit/EXdw=;
        b=srDSnSharpCcMdnqtSIdxzMzgXCUibTQVeOz05ye8HTRgj5zEu5gxlwSLitOK+Ia4i
         PVdSSwO1Z7i/NwIrFyBGJ+e93hKHWOd915NhAR/Djom5Ib+gVBhXNsls0nQW6KzFlEla
         sAeQr79zip07ew7U14kVgKln9q1hTw0rOijbUPCNBkoLl0ySaiTuxA85B4cRXq7MH2JB
         WpGxz4jl0mv1jA8wXNcBQi9Hok2Pn/2xJi5rynTMESsExKjqif6dhdZLlJQ9Go9O03YY
         wa2e05eJ7KPIRuH/AXFj51UPzGFmw1/JF1IhXac3blDIhz8G0QTAFGvh91BDNuOSVwFp
         jZYA==
X-Forwarded-Encrypted: i=1; AL+hErFafB3GINPIKzVaNYdbr/grh0opSFeYKLO1hxtR88jkFZsSGMZ4NuVx7jxr6o90gyu+2lODhmF7ZWiTLZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qz9C7TmahAGO81U/ScMDAdthXJJ6hz4l1lssNsUR9L5GKZrQ4
	2Pk3+8acz6TgT8b8DFAd5Wk1TPj2OpCArVPDWpYJ5eGrykJ3w9QeDy01
X-Gm-Gg: AZFdTZc6CpJ23hZhZQHgyWHS5YWKJqilm70t4ZqVHvrda44A80UCgNkWAad5HMBMVri
	snSS068NDA4gzInehcyAAbWu4oFVfxVfwpaQlal2k1tiq2Ql7L9v+p1GyDx0F8kLwwKkwNZnqeb
	6eFpOqz3o3L2o+BbgKFjqGtNrHi3PxO7MsRc88wnnDn1ZZ9H7fLcLdoZcUqZR+wA71ww6AVfWIJ
	4mBBu3tlBGkav+KFogf2k+AkNmhM0grbhuA+QHIiEch/eSTEqoeCWA/1imjI9cuk6hhBRo+H7UG
	5qpXpaAsv9Z20eSFr6RQWAhLJGzQcEcXFTqyQhkB3n3Uwbg+yKegac0odNvfSjgPOApeq0Uvj8g
	/Zq+WVfCO9SVkN0LvZaEKiS5z4N0JOSg0JdlRXZfn9SETcqEAir/IPFm/PRbReYvaBICxBUYdD1
	mZPlMxMlXb3keh+GDKtc9xAou0hUpNk6doIqhpDVvTw8E7NcCbBKmMzBIQfU2OK1rRd7fAWXsIy
	ehcdor7EvZBpPIAxDn6fGZTesBkeMZXGEYMHi6w3bO4uvE18iDeDUmzsRBk7VKhvDOS/qrFx/9n
	0PD5t4wljP2s11XfCFb/MZMZO8/7Sdn3A+qDCb7x0C9khIHTtdmHu2Rn7ZljVyhR3CLor8R/9yv
	N3c4PMg==
X-Received: by 2002:a05:6512:31c3:b0:5c0:a57:2cc5 with SMTP id 2adb3069b0e04-5c1bc67e930mr8231547e87.3.1796024178378;
        Sun, 29 Nov 2026 23:36:18 -0800 (PST)
Received: from DESKTOP-H31NV6.corp.uxvtechnologies.com ([83.94.96.179])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd06432asm8447405e87.69.2026.11.29.23.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:36:17 -0800 (PST)
From: Sander Ventrup <sander.ventrup@gmail.com>
X-Google-Original-From: Sander Ventrup <svp@uxvtechnologies.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sander Ventrup <svp@uxvtechnologies.com>
Subject: [PATCH] HID: quirks: Add HID_QUIRK_MULTI_INPUT for UXV Technologies SROC X1
Date: Mon, 30 Nov 2026 08:36:13 +0100
Message-ID: <20261130073613.2706-1-svp@uxvtechnologies.com>
X-Mailer: git-send-email 2.56.0.windows.4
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

The UXV Technologies SROC X1 exposes both a touchscreen and an ambient
light sensor on the same USB HID endpoint. Without HID_QUIRK_MULTI_INPUT,
their report collections are merged into a single input device, preventing
proper separation and handling of the touch and sensor interfaces.

Add HID_QUIRK_MULTI_INPUT so each collection is registered independently.

Signed-off-by: Sander Ventrup <svp@uxvtechnologies.com>
---
 drivers/hid/hid-ids.h    | 3 +++
 drivers/hid/hid-quirks.c | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index c40d818417a2..b97a4a54dbfe 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1586,6 +1586,9 @@
 #define USB_DEVICE_ID_UNITEC_USB_TOUCH_0709	0x0709
 #define USB_DEVICE_ID_UNITEC_USB_TOUCH_0A19	0x0a19
 
+#define USB_VENDOR_ID_UXVTECHNOLOGIES	0x372c
+#define USB_DEVICE_ID_UXVTECHNOLOGIES_SROC_X1	0x0113
+
 #define USB_VENDOR_ID_VELLEMAN		0x10cf
 #define USB_DEVICE_ID_VELLEMAN_K8055_FIRST	0x5500
 #define USB_DEVICE_ID_VELLEMAN_K8055_LAST	0x5503
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index 39e93b1383b1..301ad4895a9b 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -220,6 +220,7 @@ static const struct hid_device_id hid_quirks[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_UCLOGIC, USB_DEVICE_ID_UCLOGIC_TABLET_KNA5), HID_QUIRK_MULTI_INPUT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_UCLOGIC, USB_DEVICE_ID_UCLOGIC_TABLET_TWA60), HID_QUIRK_MULTI_INPUT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_UGTIZER, USB_DEVICE_ID_UGTIZER_TABLET_WP5540), HID_QUIRK_MULTI_INPUT },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_UXVTECHNOLOGIES, USB_DEVICE_ID_UXVTECHNOLOGIES_SROC_X1), HID_QUIRK_MULTI_INPUT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_VRS, USB_DEVICE_ID_VRS_R295), HID_QUIRK_ALWAYS_POLL },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_WALTOP, USB_DEVICE_ID_WALTOP_MEDIA_TABLET_10_6_INCH), HID_QUIRK_MULTI_INPUT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_WALTOP, USB_DEVICE_ID_WALTOP_MEDIA_TABLET_14_1_INCH), HID_QUIRK_MULTI_INPUT },
-- 
2.56.0.windows.4

