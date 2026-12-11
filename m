Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950756;
	b=5NiubfLU4j1tAGvP+MbBp/zwfuusZLeltovRZVA/BiQzY4hzJeAUunysxp+3jLj6Qdi4
	 4+PIgfDnCCYMTcej7pKs/BmijdUWYiz4I4mVn3ekpOiKDwFgOj8SrdcLhq3WgjIh8GX/i
	 KhMwucjsLNFtedR7ZA/YCC8aefh71hFiYWPpx6A/5Hu4ExADB1Oe6lz3jvvPfGn7gMC19
	 no0P19iGCZncM4NHA7UwAJrTBy/AvZ0eqjuMnkyFxBH33or8hBviMIqs6YAiai9LzcI0x
	 oNXlCFuqhqAESZJvaZ4n2IMCt/34MDkmwr/sJwGfp4V2rAE94jRxZmuASzZKkFCj4iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g+SPmj8Amq3LswuZh118jnvfc1PD4FP+hlD5Tbw71hM=;
	b=Fk17ymPdGTyn5IpTg16JrPSOfrQmf0yWPaB+92RESgjWw+GtH68TuHJrxLa9meSwA7nf
	 f6hmCDPQrCGDv40DAarNsJo9kM5OFgFNGaLGrw2Zi8qFyXaSDgwplg1kW7YA602uz67gR
	 mTR4/mNcwhRnuMc1PFN0T1Geaj140dRXPlntHOJf5ku4b+t0h4JI2iKD1GDdXpF8kWKu8
	 YfQOtFPp8XICDGk9KI8s26qkHTSnUEpRKjQYMZe/BnEXtE8GdcP6hMy+dijq1kXvQ11SH
	 VDZjXPu8b2E7V7KQNRGI6xzrDV7Wh4YUwkm2QR+NNXOTmg7SVVNfG0aiDa5mOU7gfHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CO7pMaen;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA42606A685
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA42606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CO7pMaen
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-18818daa3e7so57102c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950755; x=1797555555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g+SPmj8Amq3LswuZh118jnvfc1PD4FP+hlD5Tbw71hM=;
        b=CO7pMaenrlHztfL4+Y/OQ5na3P/5tOlPdH0p1OGcOTniR/Nuhbh2PjmdnyeUpWdqlG
         HlH22d9oPpU2VZ7/u0gU9nyYsNbSqqA9qIW6fSQUMiBtvgJgU/zlqHEfAJr5wNhNrJHE
         Xed8mCXnL5ZxmuRiBNXTeokiKxzeEMSO/yxND0QqAf3SG3A/9TqBo0PSW7bsXqrS/fEC
         Q/jn+dDEibyc9x7Qqzw7+bSNozqLBPY5DzWUcOJ+QDCe/jpO90LYhJlHF4cujnDyRbnA
         atm+PEUT7AiwTA9vJN/zUCnufhw/sgxONNJqAChXzA7gj50/2sqCjbNVas9k/ja23UYK
         oRwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950755; x=1797555555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g+SPmj8Amq3LswuZh118jnvfc1PD4FP+hlD5Tbw71hM=;
        b=zcsvt1WGYztCD1FkyrzppamzJexWx+KWSC/dCGi7Ul10f3x1eQ4qUY+rkD5Pv9FHLj
         0mm5y/eglUM7jYfEuKSMlmXhhU4OCYTVztVgc1Up0e5CaCX8yJCdCvFca00OTC7aKHzS
         HWT8xkW9Qz9XGWGcexoc+FsHmAvRgo1OX763FyC4bGyCA5vMs9DoiZuhCA+Q7OFa5Cd/
         6wFClIFyeoMVq80P+ql09Ap68oD3VbE9j1ipoC7hj60hG40fJVcFTwXijuDr12eVmrdj
         eSGAZqKsWOVXF2ALw90Nabus2dWImeGrVfxo60rmt7wn9A/rGddaWvOf+NDBVqAaQx9+
         jb6w==
X-Forwarded-Encrypted: i=1; AL+hErGex6JFTM2eKnrpkY0A1NpqQqRuKomVxkeyZgVruCgGe3XXvO47gBLRa7CL4wdG0IMBNAw9e2AYTwxYxmE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BKUJ8wRNORMTyFCK262W9FWYYsBcTs6+SsgewQXgT5wjmeJbU
	/vBX37AiWaStBDgT5eFmkFjPjADXnoj4qJPfmsGTeIGKovqTq/es5I6R
X-Gm-Gg: AZFdTZeU49dNQASBgbAUdfQcfcji9BjI92dd/3/ZXN2znI+K9ktlAuMiPMjrGfn8S5Q
	tHoRy3Ybf5nMJz6xVTlAdZ7CPt4M5X6Oer/J4cm1AufaaWyjFKzZvon7xTS5tKpbHNERGeK2Yob
	Ao1+vr+XVgcB+SNozuwKzfhfYXU7ILEHnaVoftOoqldyXcmlkgTU7cS+UaO60/1JsH8m9FjlZRI
	nIquxC9Rmv7qGgipCRTZmvkgp5PShh2pWjiaX+sugI/pEOO0FFl+TzS19aIQI42hlEnIW2+18NO
	pVMOTay3fRaF50aGR+fgUCMHlSJ8kD1+GcTBP14oOEFYJ0lEAp/vI7PWWs8MzOr8VdONGBawzR8
	GmdDgkRTpoHUTETJFLSjiI6tsaRVAqK+zRNx4/UWjjQhIfJefUgMqmMZHMYYJaCmt86LjaeZaLK
	Mn2tNREEikhnR9jxf3B+kGvu59WnQ334jQKcvfirnRKKPhZcgMZWnTB15wdgnSxZ0pAX8R+gM7B
	agQ0fsa2OmWvzWjvSRE1SXdP+xNlIlRToIAkujXw8wJnhufvTTQPQNIialx4SDnIWyBGPs4HO3o
	994/eAibabEiOVCBWVQq30oHTp2BpAnN5lzoR5SZQOmBc/6nF+L7JsWWbj8MqTPA3wer2vi5Ovz
	8oshetx0lVxLCSU4xYEDtaqWdS6RywusPfmnPAenH2UAK8Lw8dgs=
X-Received: by 2002:a05:701a:cc41:10b0:1ab:cbd0:1c96 with SMTP id a92af1059eb24-1b618c94132mr35647c88.4.1796950754922;
        Thu, 10 Dec 2026 16:59:14 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:14 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	stable@vger.kernel.org
Subject: [PATCH 5/6] HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
Date: Thu, 10 Dec 2026 16:59:07 -0800
Message-ID: <20261211005908.1162868-6-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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

The RGB LED is registered with brightness_set and the callback sleeps.
It takes cfg_mutex, allocates with GFP_KERNEL and waits up to 5 ms for
the MCU reply. include/linux/leds.h documents
brightness_set as "Must not sleep", and led_set_brightness_nopm() calls
that op directly in the caller's context.

The core reaches the op from a context that must not sleep once the LED
blinks. The driver has no blink_set, so led_blink_set() falls back to
software blinking, and led_timer_function() then calls the op from
timer softirq on every tick. That path sleeps in atomic context today.

Register the callback as brightness_set_blocking so the core defers the
call to led_cdev->set_brightness_work on led_cdev->wq, which runs in
process context. A brightness write is no longer inline, so the sysfs
store returns before the MCU reply arrives. The core updates
led_cdev->brightness itself and logs a failed write, so the callback
returns the error instead of logging it. The -ENODEV reply during a
switch to IAP and the -ENOSYS reply during module removal are expected
and are reported as success so the core stays quiet for them.

Clear rgb_registered before the transport is closed. The LED is devm
managed and unregisters after remove returns, so a queued write would hit
a closed transport.

Fixes: be6d7dbb368ba840d7f7624d90e93d0acb2a1e94 ("HID: hid-lenovo-go-s: Add RGB LED control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 80b5db72fce6..6069007a6c6a 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1256,8 +1256,8 @@ static ssize_t rgb_profile_range_show(struct device *dev,
 	return sysfs_emit(buf, "1-3\n");
 }
 
-static void hid_gos_brightness_set(struct led_classdev *led_cdev,
-				   enum led_brightness brightness)
+static int hid_gos_brightness_set_blocking(struct led_classdev *led_cdev,
+					   enum led_brightness brightness)
 {
 	struct led_classdev_mc *led_mc = lcdev_to_mccdev(led_cdev);
 	struct gos_cfg_drvdata *drvdata = container_of(led_mc, struct gos_cfg_drvdata, led_mc);
@@ -1268,11 +1268,11 @@ static void hid_gos_brightness_set(struct led_classdev *led_cdev,
 /* Pairs with smp_store_release from gos_cfg_setup */
 	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 	if (!rgb_registered)
-		return;
+		return 0;
 
 	if (brightness > led_cdev->max_brightness) {
 		dev_err(led_cdev->dev, "Invalid argument\n");
-		return;
+		return -EINVAL;
 	}
 
 	index = drvdata->rgb_profile + 2;
@@ -1285,17 +1285,13 @@ static void hid_gos_brightness_set(struct led_classdev *led_cdev,
 
 	ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
 	switch (ret) {
-	case 0:
-		led_cdev->brightness = brightness;
-		break;
 	case -ENODEV: /* during switch to IAP -ENODEV is expected */
 	case -ENOSYS: /* during rmmod -ENOSYS is expected */
 		dev_dbg(led_cdev->dev, "Failed to write RGB profile: %i\n",
 			ret);
-		break;
+		return 0;
 	default:
-		dev_err(led_cdev->dev, "Failed to write RGB profile: %i\n",
-			ret);
+		return ret;
 	}
 }
 
@@ -1641,7 +1637,7 @@ static int hid_gos_cfg_probe(struct hid_device *hdev,
 	drvdata->led_mc.led_cdev.brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
-	drvdata->led_mc.led_cdev.brightness_set = hid_gos_brightness_set;
+	drvdata->led_mc.led_cdev.brightness_set_blocking = hid_gos_brightness_set_blocking;
 	drvdata->led_mc.num_colors = 3;
 	drvdata->led_mc.subled_info = devm_kmemdup(&hdev->dev, gos_rgb_subled_info,
 						   sizeof(gos_rgb_subled_info), GFP_KERNEL);
@@ -1670,6 +1666,8 @@ static void hid_gos_cfg_remove(struct hid_device *hdev)
 
 	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
 	sysfs_remove_groups(&hdev->dev.kobj, top_level_attr_groups);
+	/* Pairs with smp_load_acquire in hid_gos_brightness_set_blocking */
+	smp_store_release(&drvdata->rgb_registered, false);
 	hid_hw_close(hdev);
 	hid_hw_stop(hdev);
 	hid_set_drvdata(hdev, NULL);
-- 
2.56.1

