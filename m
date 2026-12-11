Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950755;
	b=w7P/K5w44WwufhueS5dK+awSkAwv2qjZJenvuEUfdylDXzTrwdxOSVRCXIl3gAKjYOPc
	 9fCoM3sbDjRiOOGoHE6jSbToIO4cvKVzzgg7UbZlKbEOk17xPd+KT+lwjZbin5hnEr89c
	 Yp8vPyKmo7q8KJBguVGd7MF8XKkHk69ng7VGxm6fDFZhxRC7XsDTnUJvhXnXqu8OtL7TV
	 KXeoOmE8zEE8Rg9JzE3vIqpcEkxpJsd5PHuB6NHiwnwpQeuGPnW0beOYTbnJdYsY2lYrt
	 x/lFR4u+JlXxojPvPrtv/njBUqpwZ/HCZ3qV/mZJ5LdDK50zwISwviDW0Uuve54CHfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VhUah5ppSWybIXd9Wkq7WlKwjAcI5VtqvjZ0/kj/Lww=;
	b=eKwPpmxWD1NFlXKQ+AIHf7ytQwo8jycy5mDXOw3WOChLqTO0qNJxqE919Vof3GDjT1MV
	 mHqhDd1OwYdeTejb5whOJLsZAzb6iYwrCIzkbGYhYXXj42Bq0gm1hklgBDpzMYw1r777s
	 AtmBK3S0PyO9ef0QWf6DJF0FY6pmIBh7b1k5zmcyGE4Wcy8XUKQMZfUFdsh4Uxk8b8TTO
	 wImFW+hIB1/5qrJStYfPASmY3NWAfNa9UYsf2meH6bLUGDOyjoCpTiSOIq4XSf9P7Mpbd
	 s9Xrz2mUkDkfzv95b0YGEQwbBr3EX9bQ0iOs6uW/nae12yPqeNoPpz24YRsVf567jGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xtT2Q/mr";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DAC606A689
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70DAC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtT2Q/mr
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3866a784546so451687eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950755; x=1797555555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VhUah5ppSWybIXd9Wkq7WlKwjAcI5VtqvjZ0/kj/Lww=;
        b=xtT2Q/mrZaOQXjAEE7uoNQqqGEIn8/2uJb8IvX+DVpIec6blFwXQpit2GIEbyzIxVF
         PR/1NofoJsOHaurp4CyY2mnzdID8UMQnbFjf3DlSInmOvPH42KpAa9NbPBkPN/rU+tog
         J2CFbKoWTlTAtNtx/81mpo3Vhc0euhKpOcf3xlRfl4vMBWQTa4VEt1ONR0X3BFcrDxGS
         JCVKHH+ISS1cwF8POnoqWBba6YSIIFx8N+ATXlUsjFatsi3xlqd5LN9OF/tD12+csFWJ
         Ax/JIy6K+t/WvIX0hAFAKHE4wv9CV/154mq+91I181CGUN8jwVLE2imeT+IvOPOnKEl1
         GoiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950755; x=1797555555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VhUah5ppSWybIXd9Wkq7WlKwjAcI5VtqvjZ0/kj/Lww=;
        b=loTyV7h52qARvuUpjMuzRl7HRSf3vfbS6oyNe8vPR9z4WgoQAdpdj46uQXet0MeUA0
         Ts0xTNHnCQsQS6uBY3hXbr/FifmrHDQy6I41wGoE7aLHxS4gqzJ06NmdGPopIUrIQheb
         cvn3uxjp5uQnCP38NSh546aXbW+qejMRPzDLfwVWiq1aMZv7pgZnSbbS1Yk7aX7SO/Rk
         SbWorWFyRWWL0WWjUlyoJd1o/iApEr0dOXWhysetQVfc1YFgK4B1T3+f2QcU9mOdALBi
         zXIAd23wwgHYoVVobv+a0g1aIFVZ1EB45gvxLagLUYjpIUSn7rQqSnlIN6ZfHooU6aAh
         WKRQ==
X-Forwarded-Encrypted: i=1; AL+hErFbA9tkNEkp8YLGqxkWWkuD5PayzYlW81qrY5uu32R5q+i4HsRlRfgxvjMBDxS/EC6k8KIixA4eaBEnyx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+jzQwTHkP7NrT9y8Gdplo4DKs9v59j95xox3apFVugHReg0P6
	NHHGLM3p90RNLqhPGCe/cqzyK1MxTpCunXjgACG0K3nUDeror8iZMDcB
X-Gm-Gg: AZFdTZctJVl4CXS2oo77NI3/heI1/k4BJMuDDf4Jx21yun1doxwGP6oFCC9aHFAR8e3
	AGzLmC0GZsvQBvNl+2BPuuMdeMcBHQ6/fmQocfpWvoYThGDHUtC8LB41B68CiIs2BXxW4qRXgSU
	XKl2xo8UOV4zO3UTrmgFyDmXx5F4ZdgQFIMz/d7Og9MD6tkKbPJ+2DYD6b+AE1cZ0FGa7s5VdPm
	WiogqAVmx/Wv8zl+n71SXChwEQn0/qb6oxC2PkgdUX1xn9EoQPP4ZghaU3kbGiQ0mBA53KhmcfK
	BJyQY+BwEeK9UWbtN9ZHKP6LKn72reiPmDDwr/ohdZTiiYe3cBUJVyIAaphUFoFC7qAI8Nmf6i+
	9msiZxdqvRh1SsNs07MicX3Zefw/SelX63b9sct3z4EVIKfTtlo27vuEgcz2YrhicFIXcWWDOUu
	z99/JS0p/owreqkh6b6rYtPvm22iOygcmEoITV9g21brw+1L6pwzN1rtnqC/Ydk+IyuRcq/YjWX
	VxqjcL0oRPQC5aQEKxRKmOLpr9ybrWJgPnhynqadju05IilIg3y1wHnAxSrMdOuAPXawlXqCabT
	5/o0QVpgAlpMy7nYm3u/OeleJY9KE2MBxW3Fcek7Lisk3awqfIA19jKnWX/tymI/M76QnvOnJHO
	QVLAT2lFzV1SwjzbWvRAU+sTNEhqj4Q==
X-Received: by 2002:a05:7301:578b:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-389e35d8ef2mr833889eec.15.1796950754399;
        Thu, 10 Dec 2026 16:59:14 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.13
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
Subject: [PATCH 4/6] HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
Date: Thu, 10 Dec 2026 16:59:06 -0800
Message-ID: <20261211005908.1162868-5-derekjohn.clark@gmail.com>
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

The driver cancels gos_cfg_setup in .suspend but has no .resume
callback. gos_cfg_setup is only re-queued from
hid_gos_cfg_reset_resume(), and USB calls .reset_resume only when the
interface was reset while resuming. On a suspend that keeps the bus
powered, which includes s2idle and runtime autosuspend, the work item
stays cancelled.

A device that suspends before cfg_setup() finished then never completes
registration. The gamepad configuration attributes and the RGB LED stay
absent until the next reset or reconnect.

Add a resume callback that re-queues gos_cfg_setup when either
registration flag is still clear. When registration completed, the
callback sends nothing to the MCU. A resume without a reset leaves the
MCU configured, so restoring the OS mode remains a job for
.reset_resume.

hid_gos_cfg_reset_resume() opens with the same decision as
hid_gos_cfg_resume(), so it calls it and then restores the OS mode. The
registration check moves to cfg_registered() because both paths need
it.

Fixes: e69b64d3d75eb10177f75d3d4947e032cb46eeb9 ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 65 ++++++++++++++++++++++++++---------
 1 file changed, 49 insertions(+), 16 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 890b37b783b2..80b5db72fce6 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1675,31 +1675,49 @@ static void hid_gos_cfg_remove(struct hid_device *hdev)
 	hid_set_drvdata(hdev, NULL);
 }
 
-static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
+static bool cfg_registered(struct gos_cfg_drvdata *drvdata)
+{
+	/* Pairs with smp_store_release from gos_cfg_setup */
+	if (!smp_load_acquire(&drvdata->gp_registered))
+		return false;
+	/* Pairs with smp_store_release from gos_cfg_setup */
+	return smp_load_acquire(&drvdata->rgb_registered);
+}
+
+static int hid_gos_cfg_resume(struct hid_device *hdev)
 {
 	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
-	bool gp_registered, rgb_registered;
-	u8 os_mode;
-	int ret;
 
 	if (!drvdata)
 		return -ENODEV;
 
-	os_mode = drvdata->os_mode;
-/* Pairs with smp_store_release from gos_cfg_setup */
-	gp_registered = smp_load_acquire(&drvdata->gp_registered);
-/* Pairs with smp_store_release from gos_cfg_setup */
-	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
-	if (!gp_registered || !rgb_registered) {
-		ret = schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
-		if (!ret) {
-			dev_err(&hdev->dev, "Failed to schedule startup delayed work\n");
-			return -ENODEV;
-		}
-
+	if (cfg_registered(drvdata))
 		return 0;
+
+	if (!schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2))) {
+		dev_err(&hdev->dev, "Failed to schedule startup delayed work\n");
+		return -ENODEV;
 	}
 
+	return 0;
+}
+
+static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
+{
+	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
+	u8 os_mode;
+	int ret;
+
+	ret = hid_gos_cfg_resume(hdev);
+	if (ret)
+		return ret;
+
+	/* The setup work was re-queued, so the MCU is not configured yet. */
+	if (!cfg_registered(drvdata))
+		return 0;
+
+	os_mode = drvdata->os_mode;
+
 	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
 			       FEATURE_OS_MODE, &os_mode, 1);
 	if (ret < 0)
@@ -1791,6 +1809,20 @@ static int hid_gos_reset_resume(struct hid_device *hdev)
 	return 0;
 }
 
+static int hid_gos_resume(struct hid_device *hdev)
+{
+	int ep = get_endpoint_address(hdev);
+
+	switch (ep) {
+	case GO_S_CFG_INTF_IN:
+		return hid_gos_cfg_resume(hdev);
+	default:
+		break;
+	}
+
+	return 0;
+}
+
 static int hid_gos_cfg_suspend(struct hid_device *hdev)
 {
 	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -1835,6 +1867,7 @@ static struct hid_driver hid_lenovo_go_s = {
 	.probe = hid_gos_probe,
 	.remove = hid_gos_remove,
 	.raw_event = hid_gos_raw_event,
+	.resume = pm_ptr(hid_gos_resume),
 	.reset_resume = pm_ptr(hid_gos_reset_resume),
 	.suspend = pm_ptr(hid_gos_suspend),
 };
-- 
2.56.1

