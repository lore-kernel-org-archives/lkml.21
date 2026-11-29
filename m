Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946667;
	b=VGV5LFSMGOsUMjkRzg2mcrQf7kKWQe7iqEq38LKnu/LCS+7JewCG1dNZnDWWy3zSN5iz
	 OtbUDT5CyHT3HnZGWkZQTTMEd0eSuwMbHEwgTuW3rOtu4r/jEH4xj5KfgJpF7ogseVEHV
	 qpsErh7m4wq6il+DapDMfjJvxrPiGWpsUPuGOiSlYh0HoRv4IWAWt4zVNt7iCdfWvB+WM
	 L1YG1T/EmEisuMzeaEpx0SBtsK8EO1iFirSYX86jQBiuZzY64fUgkHY9vspAZGfmzcUwB
	 Vih/GljYl+FCnJbResnMoOhgyMvK1wyCUta4nbJhFMAmrod+6HUQnCGMO6Cw59/dFBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yUEQsLaDCSO9NGEzFn4iLpOZ9sR7YDdVDmL/qt+AJkY=;
	b=irMBgs3hCVaQjHShBRPdYVV+9aPS/p1gjAWeTflIZSuUg9h7CwxwI1MoBo+BQSEGWsUO
	 pUlVo2jj6KUl+41xodKiNUmm0rCIndLAnqpmKn0l7bgnzvZD4kjo6QeXrW2vuHuVT3mFv
	 SxEplLwXP4ZMdYsFs3oG9QpzfJUBO8/Q3yN8T7qA8ZYqIJuzMZgTsCRLop+hGvx5DPOh7
	 v/eHzIPLK2LdZyrSIVeMNID2j4ZX+SCARioVBj+wl7DR8Z56bE6Zxc3uayCr2bBXEoiPm
	 aj2A8xGxmKOJ7Mvy/OtFfvH+5DHuFHkCV/xykeiXXGlStkxJXVgKKyhA7210bQe5Jjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGyzbc1x;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48023606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48023606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGyzbc1x
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ae0a5c1715so91384581fa.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795946665; x=1796551465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yUEQsLaDCSO9NGEzFn4iLpOZ9sR7YDdVDmL/qt+AJkY=;
        b=EGyzbc1xEkYPEukzttpi8/rmDYTjwXO3ZnmpmHs6fuNeCe1vAdZ4OP/XIfLixEyZI6
         /87H1ocsjsMrByN132sta2GuvNYjuShFd4JbvBM8/YitmoJoH3xAN0rhc+ptJ6YCm+CU
         XunwDYHvYaSqXOs51wtd8Sfiqe5D2yvWXe784Mqr9xjZSNqLLzbOCSC6DtDXUkEJNQBw
         dmFxZfFv1OvVyit4ECS7OxzxtARHdnCJvCjAceyYd1RlEZmMetXbrmoA5bFfeKl6eE/N
         2uaVfp8s05uYwpYzZSXsMWbH59ZMHfSGtIErZey29tGJSpM01TmCHkuXvI3OSbo4d1C5
         xsMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946665; x=1796551465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yUEQsLaDCSO9NGEzFn4iLpOZ9sR7YDdVDmL/qt+AJkY=;
        b=hTD8wj50cPfbxNgGwI0fwk/JtqpWn90T7V+lRAuTB5mbkifyb2ccvFjZWu4bCmCXrf
         e3tHuiM+b64NSTRZehMIaFwxYce5Co2SBu32EDCG6FGhNdwD2e78NEAPsYKvTFP7sdA/
         GT5Sme4QIqpk5/hquAy/PW5iV5O4m0XQkEW73rMAE5WOSD/rplq031w3AgGi3b4k4OZG
         x56gtO+iXRtWRHaXr8jRnAmbp+CtZtlz3DoyuUPbIdHRQeCxpfF7HlpCMlM5senvYz1r
         IEO4vpI5H5CJaAfAvPqLc009zS7X1YPVLyhKjMb6YRl6Ego0clmp0RkhNpbd2k3yvcvd
         YhzQ==
X-Forwarded-Encrypted: i=1; AL+hErFViVDHRAEO1cBQWzGWb+zupsOBz4BExnpXNjMNlZTWQfhZv7pp5cWv1dobGtGUBn8dhPJryUcRqTHVt1Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/V2vOCMEUXfRxHhgTyzoN+R/LfO8fN8Fp3Pi91ugbBM89Jb9jM
	an00CEBf0SKY889Az7PyK/oa3TON5xiYSH6WC213W4cUIM7Ye/6uwRY8
X-Gm-Gg: AZFdTZd1mjqVDGXVueY749Oqhpq93fKqZgNOMYjOtv83noqvATuIyiJTysMv5zbhhja
	8zbCM+XuHkazVFGTvyu3HwmByC1ux+WYOm0wrW3NhcC8Un1jnBPrbhGbABHGsC35J1tzlz0k2tW
	5VMVd9IHIaKM/1ZR4m0hxxS2z/ADR4EXHefTjflPzsR44nAbj4oHwqwEMSjorZvjiMxVJXjV+3+
	51PsUmltuDq1AXLn7SU7DGo8Q91NTsEi0b+ICJ/19x5JuZWRKOylOiQ37j6xV8Ynlre2iagB/sd
	Ut46luQbo77vgzGP4rTf31+32uRTTePsrkvVfkmnXmAZFHr4tAJHoHfmNBoMxoNHzmsFmpBsajF
	HC0wk74tZIpgFneho4UHmgyOHD9pPW1bWp7kSWBTuuyT+kVhR6dCyq43cp9kB8mIY+FnMayar2d
	UaiOQVm32fqdTZpqG442M0rE/hey4T99JEOvEY3vVPvxBsDEFlCHOUlgFNh6SXn1jtSy2BveaKx
	mJw5FxO95ssg2S+shyK10mXHpMC9KJjAoFoHy6AIGbYuOgfMaVRYUP/TBSDzkfsg0HDMAnHS0+j
	7Y/LIni3nGQIU8FEz5T1kn/p7y0ndc8UG1RScvCsfxJseI2uDOf42keQ8jfN9KpDyDB/C3FIwOq
	APmtBJmuV+H2NlNKHLhRmPhbLelBnfrQeJSPbN0uZJ6082Z8=
X-Received: by 2002:a05:6512:3f03:b0:5c1:4b7a:958a with SMTP id 2adb3069b0e04-5c1bc838c7emr7434371e87.7.1795946665469;
        Sun, 29 Nov 2026 02:04:25 -0800 (PST)
Received: from ubuntu-mnaranjo-hetzner.taild673f0.ts.net (static.121.93.109.65.clients.your-server.de. [65.109.93.121])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419c2sm7186887e87.52.2026.11.29.02.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:04:23 -0800 (PST)
From: Manuel Naranjo <naranjo.manuel@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Manuel Naranjo <naranjo.manuel@gmail.com>
Subject: [PATCH 2/2] HID: quirks: remove AIRcable ignore entry
Date: Sun, 29 Nov 2026 11:03:53 +0100
Message-ID: <20261129100353.3055950-3-naranjo.manuel@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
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

With the aircable USB serial driver removed, the corresponding AIRcable
USB Bluetooth dongle entry in hid_ignore_list and its USB IDs in hid-ids.h
are no longer needed. Remove them.

Signed-off-by: Manuel Naranjo <naranjo.manuel@gmail.com>
---
 drivers/hid/hid-ids.h    | 3 ---
 drivers/hid/hid-quirks.c | 1 -
 2 files changed, 4 deletions(-)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 91319aa65..3892dbd3b 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -63,9 +63,6 @@
 #define USB_DEVICE_ID_AIPTEK_23		0x0023
 #define USB_DEVICE_ID_AIPTEK_24		0x0024
 
-#define USB_VENDOR_ID_AIRCABLE		0x16CA
-#define USB_DEVICE_ID_AIRCABLE1		0x1502
-
 #define USB_VENDOR_ID_AIREN		0x1a2c
 #define USB_DEVICE_ID_AIREN_SLIMPLUS	0x0002
 
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index 793db001a..723bbdb37 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -832,7 +832,6 @@ static const struct hid_device_id hid_ignore_list[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AIPTEK, USB_DEVICE_ID_AIPTEK_22) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AIPTEK, USB_DEVICE_ID_AIPTEK_23) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AIPTEK, USB_DEVICE_ID_AIPTEK_24) },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_AIRCABLE, USB_DEVICE_ID_AIRCABLE1) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ALCOR, USB_DEVICE_ID_ALCOR_USBRS232) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_LCM)},
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_LCM2)},
-- 
2.53.0

