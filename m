Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798417315;
	b=0PL3kPgHNBVX9ACS0C86q4BbfReEKKIEll9ISI+FNyIf4JfkjB00t7JrGRGVvDr6DImU
	 XILI8brNc6Az7WMflXda/T+bYbFegYrLqfqeBX3I0SB93kEiEBjB+LUa77NPaKPkbl2sD
	 g6HW4MicfscIKSgf9IYmog6diuWIABQkfiO5UvWj4TNx6l0ZBzbP/xHTKIl+KKccvvTJ4
	 icpGWZ+sZgj0Ned02tFiUBtMyznjXZIofaWuRFwn2K8yVtZvdF6HYF7zkMfbjj4PiDWcU
	 dUWwjNbyk8+ivtcyQprdxzlxyuPGBf/MVRdGaeSTZ6rmSmIMALcpnSN92cKqQ+VBi/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798417315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FvnLOqT+nADUiLSuGOHAF2ZXcO1PAkonpYZCpo6iaRk=;
	b=k8HS9HOXxVw37wOPnH+a0CoclIL2I8NGXTz9czq6kBcG/iQ5qyBgv0os9rrs4OwQECy6
	 JEWqLlF77aSqQo9N3XmpQHXTFVvFV1w2wyxfOL4W9wI8yIrm8+Reb/vwfydjvuwn57ts9
	 VeL/Vp5/nVKnogZSHvBlmRKh34uRx8YQ7KhMvUmYMSlaLrEAlLxenL6j2w3l4tFxLMDT6
	 j7jqjjO0AaHU6g4GE1yAkMQ0WlygGfx+oH8YKWiCKwwG5u40jpGWFEVOHrnoPx1jEC6m6
	 f6Wk6ucqD9y5SbRyityhDi9AnzOtzc30XFkUXXg1GmJk3oj9idqtUfgEorhIDwTCfWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bGsb3n5p;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5C7606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D5C7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bGsb3n5p
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so1797803f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798417314; x=1799022114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvnLOqT+nADUiLSuGOHAF2ZXcO1PAkonpYZCpo6iaRk=;
        b=bGsb3n5pzlzkZRbeKAqlaXUPHHlFKVevdrg+uN9SoPs/2NpcRXhDPcckn1v+931SqR
         UdFXopjPpB/OsIGOHUu53/GFRnJYW+0laQSy6psW9ZwnTJlM7KwYQzr0AFDquci9lhq9
         3oA7ND20Bz5AyAsJto6K7YK9+NZN9u1+qlTV43Ztd2j5MuVlcI3oeA+4ZMWrDLkqgBOj
         4+f8MJOiIYoUlwibUMBFVHOoLLTiO3Y+oR8wISKDVJPZUcd8W68Xe2kZ/i6JuII7gzoh
         KDlU5gJZJhwsuVPtTQNMDv8oefaAw62vewzbO4GHQy7QmZvjd16LKTyP1uTTHywAXu7N
         p5kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798417314; x=1799022114;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvnLOqT+nADUiLSuGOHAF2ZXcO1PAkonpYZCpo6iaRk=;
        b=jm1PlMpk6kNwKetQjMuPuVM5M4/Fq8fcqgdCZkg/k+H54okhlcuM4lRmWDBmJ5CySJ
         MyzLVVW40B18YEvF6FqcRydjlzXaqoyqc/dxhq6XAxS5YZqEAnch8YHUPuwDFpgW7pB2
         IeVKKxhmy0rladEwYfqL5Fm0Cacu6SXbE11eG4bwpzz1iojF6k0WY5aoHcRKtwME5cph
         jrranw8cVDDrpNNx2t4K9XX1rUCZalbCf7OCPqU2IuI6q79L5XmvZ820Gab5TGqgNyBr
         QxoQ8JWIFIZNDGJJ0ZhAvqHI7Hj2YLOeyU6bO3yenXVGmTk0qMoRc80hwmTHd8Lgl9+E
         OcvA==
X-Forwarded-Encrypted: i=1; AL+hErFBSOXH79+VMx3r51LBvVcDcFPws7UOG1ev4ri3ihOeygNhJUpri6fzFGTVvehWfk/8JvvwWmRfk/0V92c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP7w4DypD4VnX2RdxyGCk83ijIFxQdRf6GsfWS2hPCkZ3NeGiw
	DG22hC/AFVnuC+Cy5SDMTKOQR5UB8R/9Wv4brCZ4sqNjb4/Wclkmgfso
X-Gm-Gg: AZFdTZd5PJAhZs1Od4tstdt2QPFc4F1v5+KNUvwjYWNUAhDdvFQXpFzDpQFhhKkehMs
	wsqlJtCmkbgZ3HDm7scdEW8Mhop12FJj9aanvpWNab5Tv5d+LGBpCxFL6a5+nMs5CwSokwkuBxg
	+UOdYADBkTal+P2gDfwliYMnYtR6C5HQf+p3jCdu0J5z3n0pBnlygWbqlPWN0czc4cx3irZP5JO
	fPxpAoW1JFZxZ/7HkaUOFsgCXvnE4/xJXWwQ+f1z4DdC/q++nP1XWH90FjhYYSEn3D/hdvkibXg
	d/FdOU7UuohCTDERG1OREmgE/ZVuTdr+3nhBCFjXp3VsrIPv+sBE2RTgdLduV+x1NwJoTlgsvYx
	oh32o6BjZgOANDf+0CotceaQTXyDU+kllWq8u4oKQi/jn2BAAOszBXtSt3+L4NXV0Qr6HzjbZOd
	TSWGBfU+aP/Lx1jyxvI2frEQ90zEY7G7et/YKT5a3LLhcSoMj6F2P5v9A3qETv7b0XsaTf6IPsM
	F8CTe/tZlT3bUn4FC7nbitdHP29ZPdP4ezT40Es8+2y4z53rlleEzLPLgEkXwwf/Vg/LvE3R7VZ
	kmFw7OvTd9lM4HCCAlylTqXvjRrA4oWJaanQ8b2IkS7IRFM5X/WDl/YYiJ7CdygUBZyP5VarWZ8
	eAcLODpzIvHUCvTgCh+9YnNwhPsytENI2XMdmzMdTjL0mikc/1IQkFz48ia7OTDfKEu9bjXFRJV
	Yqk3IkLYfqSdjLykkUiykKsrcz7saHCusWkA07Lv2jZqHU2B0mNfK9
X-Received: by 2002:a05:6000:220e:b0:4ef:f933:e492 with SMTP id ffacd0b85a97d-4f00e1d5c7cmr30769465f8f.48.1798417313634;
        Sun, 27 Dec 2026 16:21:53 -0800 (PST)
Received: from localhost (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm49067640f8f.6.2026.12.27.16.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:21:53 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: jlee@suse.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: acer-wmi: fix rfkill use-after-free after probe failure
Date: Mon, 28 Dec 2026 01:21:52 +0100
Message-ID: <20261228002152.150536-1-divittorioluis@gmail.com>
X-Mailer: git-send-email 2.56.1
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

acer_platform_probe() calls acer_rfkill_exit() when initialization fails
after acer_rfkill_init(), for example when hwmon registration fails.
acer_rfkill_exit() destroys the rfkill devices without clearing the global
pointers, while the WMI hotkey notifier installed by acer_wmi_init() stays
active. A later WMI hotkey event passes the stale pointer to
rfkill_set_sw_state(). The same stale pointer is reachable after unbinding
the platform device.

Clear the rfkill pointers after destroying them in the teardown and
partial-initialization error paths, and check them in acer_wmi_notify()
before calling rfkill_set_sw_state(). Protect the pointers with a mutex so
the notifier cannot race with teardown or initialization.

The probe-failure path reproduced here was introduced in v6.8 by
6bb5153dfbaf; the unbind and partial-initialization cleanup paths are older
(verified unchanged in v5.15, v6.1, and v6.6; the earliest affected release
was not bisected).

Fixes: 6bb5153dfbaf ("platform/x86: acer-wmi: Add platform profile and mode key support for Predator PHN16-71")
Assisted-by: LLM
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
 drivers/platform/x86/acer-wmi.c | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/platform/x86/acer-wmi.c b/drivers/platform/x86/acer-wmi.c
index 59badc0..c351058 100644
--- a/drivers/platform/x86/acer-wmi.c
+++ b/drivers/platform/x86/acer-wmi.c
@@ -36,6 +36,7 @@
 #include <linux/unaligned.h>
 #include <linux/bitfield.h>
 #include <linux/bitmap.h>
+#include <linux/mutex.h>
 
 MODULE_AUTHOR("Carlos Corbacho");
 MODULE_DESCRIPTION("Acer Laptop WMI Extras Driver");
@@ -370,6 +371,7 @@ static struct rfkill *wireless_rfkill;
 static struct rfkill *bluetooth_rfkill;
 static struct rfkill *threeg_rfkill;
 static bool rfkill_inited;
+static DEFINE_MUTEX(acer_rfkill_lock);
 
 /* Each low-level interface must define at least some of the following */
 struct wmi_interface {
@@ -2503,11 +2505,13 @@ static int acer_rfkill_init(struct device *dev)
 {
 	int err;
 
+	mutex_lock(&acer_rfkill_lock);
 	if (has_cap(ACER_CAP_WIRELESS)) {
 		wireless_rfkill = acer_rfkill_register(dev, RFKILL_TYPE_WLAN,
 			"acer-wireless", ACER_CAP_WIRELESS);
 		if (IS_ERR(wireless_rfkill)) {
 			err = PTR_ERR(wireless_rfkill);
+			wireless_rfkill = NULL;
 			goto error_wireless;
 		}
 	}
@@ -2518,6 +2522,7 @@ static int acer_rfkill_init(struct device *dev)
 			ACER_CAP_BLUETOOTH);
 		if (IS_ERR(bluetooth_rfkill)) {
 			err = PTR_ERR(bluetooth_rfkill);
+			bluetooth_rfkill = NULL;
 			goto error_bluetooth;
 		}
 	}
@@ -2528,6 +2533,7 @@ static int acer_rfkill_init(struct device *dev)
 			ACER_CAP_THREEG);
 		if (IS_ERR(threeg_rfkill)) {
 			err = PTR_ERR(threeg_rfkill);
+			threeg_rfkill = NULL;
 			goto error_threeg;
 		}
 	}
@@ -2539,19 +2545,23 @@ static int acer_rfkill_init(struct device *dev)
 		schedule_delayed_work(&acer_rfkill_work,
 			round_jiffies_relative(HZ));
 
+	mutex_unlock(&acer_rfkill_lock);
 	return 0;
 
 error_threeg:
 	if (has_cap(ACER_CAP_BLUETOOTH)) {
 		rfkill_unregister(bluetooth_rfkill);
 		rfkill_destroy(bluetooth_rfkill);
+		bluetooth_rfkill = NULL;
 	}
 error_bluetooth:
 	if (has_cap(ACER_CAP_WIRELESS)) {
 		rfkill_unregister(wireless_rfkill);
 		rfkill_destroy(wireless_rfkill);
+		wireless_rfkill = NULL;
 	}
 error_wireless:
+	mutex_unlock(&acer_rfkill_lock);
 	return err;
 }
 
@@ -2561,20 +2571,25 @@ static void acer_rfkill_exit(void)
 	    has_cap(ACER_CAP_WIRELESS | ACER_CAP_BLUETOOTH | ACER_CAP_THREEG))
 		cancel_delayed_work_sync(&acer_rfkill_work);
 
-	if (has_cap(ACER_CAP_WIRELESS)) {
+	mutex_lock(&acer_rfkill_lock);
+	if (has_cap(ACER_CAP_WIRELESS) && wireless_rfkill) {
 		rfkill_unregister(wireless_rfkill);
 		rfkill_destroy(wireless_rfkill);
+		wireless_rfkill = NULL;
 	}
 
-	if (has_cap(ACER_CAP_BLUETOOTH)) {
+	if (has_cap(ACER_CAP_BLUETOOTH) && bluetooth_rfkill) {
 		rfkill_unregister(bluetooth_rfkill);
 		rfkill_destroy(bluetooth_rfkill);
+		bluetooth_rfkill = NULL;
 	}
 
-	if (has_cap(ACER_CAP_THREEG)) {
+	if (has_cap(ACER_CAP_THREEG) && threeg_rfkill) {
 		rfkill_unregister(threeg_rfkill);
 		rfkill_destroy(threeg_rfkill);
+		threeg_rfkill = NULL;
 	}
+	mutex_unlock(&acer_rfkill_lock);
 }
 
 static void acer_wmi_notify(union acpi_object *obj, void *context)
@@ -2612,15 +2627,17 @@ static void acer_wmi_notify(union acpi_object *obj, void *context)
 			switch (key->keycode) {
 			case KEY_WLAN:
 			case KEY_BLUETOOTH:
-				if (has_cap(ACER_CAP_WIRELESS))
+				mutex_lock(&acer_rfkill_lock);
+				if (has_cap(ACER_CAP_WIRELESS) && wireless_rfkill)
 					rfkill_set_sw_state(wireless_rfkill,
 						!(device_state & ACER_WMID3_GDS_WIRELESS));
-				if (has_cap(ACER_CAP_THREEG))
+				if (has_cap(ACER_CAP_THREEG) && threeg_rfkill)
 					rfkill_set_sw_state(threeg_rfkill,
 						!(device_state & ACER_WMID3_GDS_THREEG));
-				if (has_cap(ACER_CAP_BLUETOOTH))
+				if (has_cap(ACER_CAP_BLUETOOTH) && bluetooth_rfkill)
 					rfkill_set_sw_state(bluetooth_rfkill,
 						!(device_state & ACER_WMID3_GDS_BLUETOOTH));
+				mutex_unlock(&acer_rfkill_lock);
 				break;
 			case KEY_TOUCHPAD_TOGGLE:
 				scancode = (device_state & ACER_WMID3_GDS_TOUCHPAD) ?
-- 
2.56.1

