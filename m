Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148298;
	b=rBKveLHgHzyHUn7pkuT4wy1sezZ7KzqqbuyyEyKTYqCS3PEmqSfOFnZv5/zQjBhr6775
	 2tskAU+zH6wDoggl014ABnAxWq/seU0vd6Bs76JDO8iodhDzuqt0+75M4MtmGkahK8HXK
	 fDYVk3sdCLzmMcolSgivC1PyUAUtWE59dgxP63GyrN7do4V3fMiCVJ6V2ZNpDDrx7wQCQ
	 h1XuM692JiOQ04uWlxfuccVKmKm/Pvs1wS54C/Jy9/Fl9TsEaRXbJ64LQ7ujM3Yyv2Pua
	 lbQxEgEKdysixHFOzpvE4vsh69TyChSlCRMiNR2bk7jRWEMmljIwSyRy2HODo9RWP2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148298;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=ZG1jRyeLW+Cp0kemufGVFg8nqVjoVYSqbcpAd/ET1BM=;
	b=YEUiof0h6wD+YIpMmvw6r8zp7wdcWHYA8GspgltzcURR2mgoluqyOnXOE29UNCzzwMpq
	 X5pHu+Pi2k5mXpYpQ+K20idpSMTpAEawnueo7zPYrDfwoGws6L9HsP321HH4AcItvp5UP
	 Ox3RUMfgMQXNcXvalQbPc1khG/bqCHEXMhbydAOfPopVbzihhjHNy3Os/Z874WVgaNsPN
	 p8klO3e46ErTzlZi3C+DVy/llhXs9llt2clOy1JSRQ6clCuIWIaiQ3xmGuHQXZIwx0hZP
	 K0pZl+Pk/BxLJQOFdDMKLRtCijKxxHqsv2HlMonX2BpYQOWF5R0JS11YvCCUEDgkeTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=DUFF+OzP;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99EBF606A685
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99EBF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=DUFF+OzP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797148297; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=ZG1jRyeLW+Cp0kemufGVFg8nqVjoVYSqbcpAd/ET1BM=;
 b=DUFF+OzPhYlNdlqAX364MyanKjiCEQ1aHdjad1j3u0RBo5vV9gjiOK+zbfInOU/9yWvjS
 02mlwLx5XtOTdooQ8rb8Y4CgoMf2qDsE+D3flTSyPFQovAD/ZNuoISo6aLxfBjLgKe4zpWf
 yNhNznSVGJEjbsAVwC+Brf+PEBIXa/4ZKYVe5c+DgAcwS9Dbpp5YAphMrAZRDBZIzIeri8g
 TQE4VRUxjc1yXiANhLG8QEOx1ChcNQenQctDdTG0CLDTdeQOnxA4406rnw7uNm/hBytNh4u
 9/V5GQc9fJgeZWI7BojC9EbHizxI8NY58trtbzUs8p3T91GFGQAtL9iNC6Sw==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xceMl-4o5NDgrr47U-nise;
	Sun, 13 Dec 2026 07:51:32 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH 3/3] HID: hp: Pause polling across suspend and resume
Date: Sun, 13 Dec 2026 04:51:15 -0300
Message-ID: <20261213075115.553207-4-sofia@schn.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213075115.553207-1-sofia@schn.dev>
References: <20261213075115.553207-1-sofia@schn.dev>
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
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sRIAYfr75s
X-smtpcorp-track: STm9utqoP_-c.4gHrqbQkjTMq.iUbkTgpwXKC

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
 drivers/hid/hid-hp.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index 01733e5c95ed..72f2a250a670 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -9,6 +9,7 @@
 
 #include <linux/hid.h>
 #include <linux/module.h>
+#include <linux/pm.h>
 #include <linux/power_supply.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
@@ -373,12 +374,12 @@ static void hp_remove(struct hid_device *hdev)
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
@@ -389,6 +390,24 @@ static void hp_remove(struct hid_device *hdev)
 		power_supply_unregister(ps);
 }
 
+static int hp_suspend(struct hid_device *hdev, pm_message_t message)
+{
+	struct hp_headset_device *drvdata = hid_get_drvdata(hdev);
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
+	schedule_delayed_work(&drvdata->poll_work, 0);
+
+	return 0;
+}
+
 static const struct hid_device_id hp_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_HP, USB_DEVICE_ID_HP_HYPERX_CLOUD_III_WIRELESS) },
 	{}
@@ -401,6 +420,9 @@ static struct hid_driver hp_driver = {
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

