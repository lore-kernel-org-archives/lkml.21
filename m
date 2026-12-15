Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363369;
	b=S5hKg65yl6iUYOkMob+24h6uXRRPCczZY+W9HbKYCTBmQVMxb3yVORCLd8iIiafo618n
	 W8zyxcnNdFH9UyvzZTKn8pj7Lb7CLRpUL+sIzsWZ16Q/jsYRSPouJjbNOdHukeDIT1KOO
	 aUbNLkNyZnFc+E5JFlHtsdHzg5limTc6iwy0WEly00tlTyt+3unDN5P90S0gzURroyJR3
	 MThS4V4p1zB1jdnyGuQ5tMu/G45ad9fFS3TNkWWep7ibgFhHkGzfZ9l7FVdH1OvPHanDq
	 gm4nuFinUWbUSCOzrwtb97zNjnqLifQ2l0oMAC4OkwFL58HKyEB9B44hOe61EmKrRpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363369;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=H7JAdxYO/y3djf2GDJ4eK0vlJTkldmSQlPHtYiZ9ccI=;
	b=k+2WRVL0QhzFLs2Je4uzTpgWt+7PhB9DaBkL4VXo8sA/xoP/oOmIdLBJC5dLcFXm47W3
	 DjNViCIzdCs7x2qTqo+E+p6r6+2HbfTtOMd9QMBqr15veLv+HJ0Ssg7at4D0IVM5HuCZf
	 oKHYfOa5oehSSyGLkggs/cmbp7+zad8/DCyc1seftgpWLytU3J5tmJgV2ddXzuG8kUFby
	 ifwAPIPTZ0CraNsicc16wgn/ZSf+zvhrlehjGI5I5CVzulV7Sdc7wLPM+wG4Lx04vRBVV
	 ylZPD9/Cvm765JNcQ7Boqd2Gs74WcyjCCjiCI1d+hGyBQk56CWZwuMkZxkzDzQjf8jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=HCQpGT4K;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02701606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02701606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=HCQpGT4K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797363366; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=H7JAdxYO/y3djf2GDJ4eK0vlJTkldmSQlPHtYiZ9ccI=;
 b=HCQpGT4KsNpt/gSjrtKkBS+CDf0c4kxvHRrrYs3SbdBggwkoRki2voOxWTnISd1zgbgvQ
 n6Aj80UoaJrFMV/ZDFY6PzS7oH8masZmEnDDZ9cXmWHzrOT2EEJSvWzLiIHK1icxf1Ub0WG
 lvJO1wKNTEKC1Q/gPQfY9RQKUzpZqK4xETtF4hiPwB4U5bf6KfWdajuggX3CLJlheo9k31K
 Oc3jd9LutQ2NOKbpahq5hogdFtd6F9NHgdXaMb2GwdtuPaZbQGAAvaRiKmy56RtOz9fGC1Q
 rgsBItfG8Sxsy5agmieXTk5YkWOXLglPyCAhhx39VlQ3xqx46D6gtpOFWfIA==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xdYJc-4o5NDgrvgcK-bnz0;
	Tue, 15 Dec 2026 19:36:00 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH v2 3/3] HID: hp: Pause polling across suspend and resume
Date: Tue, 15 Dec 2026 16:35:46 -0300
Message-ID: <20261215193546.134076-4-sofia@schn.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193546.134076-1-sofia@schn.dev>
References: <20261215193546.134076-1-sofia@schn.dev>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sVQXQP5AVP
X-smtpcorp-track: NYYNSF5bMZ3O.Q_3ORccsVm2z.wBrp_wL2vm9

Cancel poll_work on suspend and reschedule a poll on resume/reset_resume
so polling does not run while the device is suspended and headset state
is refreshed upon wake.

Also switch hp_remove() to disable_delayed_work_sync() and
disable_work_sync() so a concurrent resume/reset_resume during unbind
cannot re-queue work after teardown.

Fixes: cdda4107e527 ("HID: hp: Add support for HyperX headset devices")
Assisted-by: LLM
Signed-off-by: Sofia Schneider <sofia@schn.dev>
---
v1 -> v2:
- Move hid_set_drvdata() after hid_hw_open() in hp_probe() and add
  NULL drvdata checks in hp_suspend() and hp_resume() to address the
  probe/PM race findings reported by Sashiko AI review.
- Note on Sashiko's remaining finding (hp_suspend()/hp_resume() racing
  with devres_release_group() in hid_device_remove()): I am still new
  to kernel development and could be wrong here, but from checking
  hid-core.c and other devm-based HID drivers it looks like serializing
  HID PM callbacks against driver unbind would be better fixed in
  hid-core. Happy to rework this in hid-hp if there is a better way.

v1: https://lore.kernel.org/linux-input/20261213075115.553207-1-sofia@schn.dev/

 drivers/hid/hid-hp.c | 35 ++++++++++++++++++++++++++++++++---
 1 file changed, 32 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index 01733e5c95ed..2cba397f899b 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -9,6 +9,7 @@
 
 #include <linux/hid.h>
 #include <linux/module.h>
+#include <linux/pm.h>
 #include <linux/power_supply.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
@@ -282,7 +283,6 @@ static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	drvdata->is_charging = false;
 	drvdata->battery_level = 100;
 	spin_lock_init(&drvdata->lock);
-	hid_set_drvdata(hdev, drvdata);
 
 	drvdata->battery_desc.type = POWER_SUPPLY_TYPE_BATTERY;
 	drvdata->battery_desc.properties = hp_headset_battery_props;
@@ -317,6 +317,8 @@ static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		goto err_stop_hw;
 	}
 
+	hid_set_drvdata(hdev, drvdata);
+
 	schedule_delayed_work(&drvdata->poll_work, 0);
 
 	return 0;
@@ -373,12 +375,12 @@ static void hp_remove(struct hid_device *hdev)
 	struct power_supply *ps;
 	unsigned long flags;
 
-	cancel_delayed_work_sync(&drvdata->poll_work);
+	disable_delayed_work_sync(&drvdata->poll_work);
 
 	hid_hw_close(hdev);
 	hid_hw_stop(hdev);
 
-	cancel_work_sync(&drvdata->battery_work);
+	disable_work_sync(&drvdata->battery_work);
 
 	spin_lock_irqsave(&drvdata->lock, flags);
 	ps = drvdata->battery;
@@ -389,6 +391,30 @@ static void hp_remove(struct hid_device *hdev)
 		power_supply_unregister(ps);
 }
 
+static int hp_suspend(struct hid_device *hdev, pm_message_t message)
+{
+	struct hp_headset_device *drvdata = hid_get_drvdata(hdev);
+
+	if (!drvdata)
+		return 0;
+
+	cancel_delayed_work_sync(&drvdata->poll_work);
+
+	return 0;
+}
+
+static int hp_resume(struct hid_device *hdev)
+{
+	struct hp_headset_device *drvdata = hid_get_drvdata(hdev);
+
+	if (!drvdata)
+		return 0;
+
+	schedule_delayed_work(&drvdata->poll_work, 0);
+
+	return 0;
+}
+
 static const struct hid_device_id hp_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_HP, USB_DEVICE_ID_HP_HYPERX_CLOUD_III_WIRELESS) },
 	{}
@@ -401,6 +427,9 @@ static struct hid_driver hp_driver = {
 	.probe = hp_probe,
 	.raw_event = hp_raw_event,
 	.remove = hp_remove,
+	.suspend = pm_ptr(hp_suspend),
+	.resume = pm_ptr(hp_resume),
+	.reset_resume = pm_ptr(hp_resume),
 };
 module_hid_driver(hp_driver);
 
-- 
2.56.1

