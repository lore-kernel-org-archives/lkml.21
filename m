Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598456;
	b=nBo3GCNymqvAuVdrhSnY3iLvDaEW+FpuUODFh8VjP0bEPXlvFCvoTeH42JwVlm2+zH4l
	 OwaVR9QvvZ5HeecShpOPtvPnNitrCsB9DUadnDTTevx2swndfMiLGPUnt8pFghI44m095
	 8xItbspGUMNiPzg0Rl8DzBvJKHVln5y8hTFwBrz/762f8oyjN7sZMqYcjare12YUryMBw
	 AVVnC2eBTiDXJFElEqnNOB2qydriiInFiw9p9U+IdcuW+kKWPuUSwq4/EMvCmuNc6hWD9
	 hJyeO3jYUwn0wYhngVE4MmyJO1p7F/IR0qIhqc4vgqQZcE99RJ4yQdVxiabeUD12mcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598456;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=TfbxZMs4/+/zx7OEkCu2uqMBCV7UhTBSQmk61mCrEec=;
	b=kZzHW+kQwq+q9pgMASe0cnC3BccCVtf07X5E/PQCoqvLYDOIcQDi1vHxdy661ds48KII
	 kn+SRWPFTEm76kXWKGZiAc5yGNmKUNv4ByKKEBKol841vmb/BYEbwe6mmTDpMX68utkqQ
	 T1h10meWM2XcZtf1fgPuRm5rsx6o4O4l3uOaEV+P2TOGR2+e6yLVI+FQvA5X2bMz4IJT/
	 nP4flda9HOnNstsG6RzI4arJVtZ+Na2B3E9l12ndtaI0ZW/9cUmpz9kRvziUhWYtH0IwH
	 Mb1ZHgnRUu90Pac9X5Ql8zpBv41ykcUDjwPC6pGvrGxRlKKMw5Ia2uVsg/7PxhEShkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uaciBc7A;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=EYOmYgMT;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B20AC606A321;
	Sun,  6 Dec 2026 23:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B20AC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uaciBc7A;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=EYOmYgMT
Date: Sun, 06 Dec 2026 23:07:32 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796598454;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TfbxZMs4/+/zx7OEkCu2uqMBCV7UhTBSQmk61mCrEec=;
	b=uaciBc7AWx/m9bopF7g3liIlm3vFHHETDAgAfd/iw+cZS4yzHbB7rEpnJfoWGrTrK28gvp
	qX0o+4D+5kG/0PoQZ0BHIxXjYcZZXcX1wXYIJ3MU5deuDr0GDCqM20Ifu7E4PGMlF3ChHC
	OaFPHC/ItTklW2Yk8vmGieCdcm8urlGBvTXB94JpDO+u+edqsqv5UZ1LejcoiqtZ7ZPmVJ
	9R6ov6ea98L0Ad/iMmb8l3Xlt/LDrYJ1yAUa/b2X4Ill5FFLSmieB2XprZIKy2+8RHLkNp
	BCwGoksr4BNpotOWu9znL92M+xG05KgL3ejAutbpnskAX+p9OobICSrGAS6kOQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796598454;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TfbxZMs4/+/zx7OEkCu2uqMBCV7UhTBSQmk61mCrEec=;
	b=EYOmYgMTQC59vzOsfy8vuLg8Lcb7Nz6408lS2mcNcUlYBePO+RbOalLpd/vJBz4mve7kvJ
	Va/yF0SDjOTuZHBw==
From: "tip-bot2 for Samuel Wu" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] alarmtimer: Reject imminent-alarm suspend in
 PM_SUSPEND_PREPARE
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Samuel Wu <wusamuel@google.com>,
 Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261201061304.2825419-9-wusamuel@google.com>
References: <20261201061304.2825419-9-wusamuel@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179659845260.2286038.5372617223647074795.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     d3289736003b41f76498a5b8a5bdb472948b04d9
Gitweb:        https://git.kernel.org/tip/d3289736003b41f76498a5b8a5bdb472948=
b04d9
Author:        Samuel Wu <wusamuel@google.com>
AuthorDate:    Mon, 30 Nov 2026 22:13:07 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 00:02:37 +01:00

alarmtimer: Reject imminent-alarm suspend in PM_SUSPEND_PREPARE

The imminent alarm check is in the device suspend stage, which occurs after
freezing tasks, preparing devices, and suspend devices. For a suspend
attempt aborted by an imminent alarm, the kernel goes through a relatively
expensive operation of processing several suspend stages and then unwinding
those same operations.

Register a PM notifier to check for imminent alarm earlier in the suspend
sequence, at the PM_SUSPEND_PREPARE stage of suspend. This earlier imminent
alarm check reduces redundant work such as freeze, prepare, and thaw.

This significantly drops imminent-alarm suspend abort time:
  - ~220 ms to ~20 ms on Pixel 9 (v7.3)
  - ~90 ms to ~0.1 ms on Pixel Watch (v6.12)

[ tglx: Move the device pointer into struct rtc_wakeup ]

Suggested-by: Rafael J. Wysocki <rafael@kernel.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Acked-by: John Stultz <jstultz@google.com>
Link: https://patch.msgid.link/20261201061304.2825419-9-wusamuel@google.com
---
 kernel/time/alarmtimer.c | 48 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 43 insertions(+), 5 deletions(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index fcbc280..91264fb 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -24,6 +24,7 @@
 #include <linux/posix-timers.h>
 #include <linux/workqueue.h>
 #include <linux/freezer.h>
+#include <linux/suspend.h>
 #include <linux/compat.h>
 #include <linux/module.h>
 #include <linux/time_namespace.h>
@@ -57,10 +58,12 @@ static struct alarm_base {
  * struct rtc_wakeup - State for waking the system from suspend on alarms
  * @rtc:	RTC programmed on suspend, NULL if none
  * @timer:	RTC timer started on suspend
+ * @alarm_dev:	Pointer to the alarmtimer (platform) device
  */
 struct rtc_wakeup {
 	struct rtc_device	*rtc;
 	struct rtc_timer	timer;
+	struct device		*alarm_dev;
 };
=20
 static struct rtc_wakeup wakeup_ctl;
@@ -106,6 +109,8 @@ static int alarmtimer_rtc_add_device(struct device *dev)
 	WRITE_ONCE(wakeup_ctl.rtc, rtc);
 	/* Hold a reference so it doesn't go away */
 	get_device(dev);
+	/* Store it for the PM notifier check */
+	WRITE_ONCE(wakeup_ctl.alarm_dev, &pdev->dev);
=20
 	return 0;
 }
@@ -245,7 +250,6 @@ static ktime_t alarmtimer_get_next_delta(ktime_t *expires=
, int *type)
 				next_expires =3D base->freezer_expires;
 				next_type +=3D ALARM_REALTIME_FREEZER;
 			}
-			base->freezer_expires =3D KTIME_MAX;
 		}
=20
 		if (next_expires =3D=3D KTIME_MAX)
@@ -254,8 +258,10 @@ static ktime_t alarmtimer_get_next_delta(ktime_t *expire=
s, int *type)
 		delta =3D ktime_sub(next_expires, base->get_ktime());
 		if (delta < min_delta) {
 			min_delta =3D delta;
-			*expires =3D next_expires;
-			*type =3D next_type;
+			if (expires)
+				*expires =3D next_expires;
+			if (type)
+				*type =3D next_type;
 		}
 	}
 	return min_delta;
@@ -325,9 +331,37 @@ static int alarmtimer_resume(struct device *dev)
 	return 0;
 }
=20
+static int alarmtimer_pm_notify(struct notifier_block *nb,
+				unsigned long mode, void *unused)
+{
+	struct device *dev;
+
+	if (mode !=3D PM_SUSPEND_PREPARE)
+		return NOTIFY_DONE;
+
+	/* Clear stale freezer expiries. The freezer has not yet run. */
+	for (int i =3D 0; i < ALARM_NUMTYPE; i++)
+		alarm_bases[i].freezer_expires =3D KTIME_MAX;
+
+	dev =3D READ_ONCE(wakeup_ctl.alarm_dev);
+	if (!dev)
+		return NOTIFY_DONE;
+
+	if (alarmtimer_keep_awake(dev, alarmtimer_get_next_delta(NULL, NULL)))
+		return notifier_from_errno(-EBUSY);
+
+	return NOTIFY_DONE;
+}
+
+static void __init alarmtimer_pm_notifier_setup(void)
+{
+	pm_notifier(alarmtimer_pm_notify, 0);
+}
+
 #else
 static int alarmtimer_suspend(struct device *dev) { return 0; }
 static int alarmtimer_resume(struct device *dev) { return 0; }
+static inline void alarmtimer_pm_notifier_setup(void) { }
 #endif
=20
 static void __alarm_init(struct alarm *alarm, enum alarmtimer_type type,
@@ -875,8 +909,12 @@ static int __init alarmtimer_init(void)
 		return error;
=20
 	error =3D platform_driver_register(&alarmtimer_driver);
-	if (error)
+	if (error) {
 		alarmtimer_rtc_interface_remove();
-	return error;
+		return error;
+	}
+
+	alarmtimer_pm_notifier_setup();
+	return 0;
 }
 device_initcall(alarmtimer_init);
