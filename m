Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583597;
	b=OV/yx9XEBkfdLC+nZX77SMAbdwcnPUCrX4M8tASssTiJ1Fp4Uvy3hygoZ2JC+Fm8OlDF
	 qr4B2EDpEHpL2D7xV6xTVMMFZvW2WJdemaR8FsN0rUpL6YpAKBw1BURlnasv9t9nbAvV5
	 JOvUiSM+c3CYJsxv0I32fHHg39VmgqbYdVPFhvsq6DDoUEOXI039mScn/kAhJO67HGCtu
	 nORAA8Vk/mnUQFLrd2OPE2vcP6kwtdImTpq0fv4zeelbSZa3/wkHt/DWgxnL5ik1Ivi0I
	 UlQPp/nPJjjT9K4MRGxcMA8yd2s+QFMtwiHIQmLfHXEEiea3n8d+n/Rl08QJ1QAr4Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583597;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=PF+9p3emVwofsB1b9+qdby2u88TbleWXRah0l0F7/Hg=;
	b=ZpNFz6fi30NN1qTC7KA/3sOmzNTcBrW6CnB38L3bBBm8wtgqYqOAtoO5/rUd3MvxrIou
	 5TcUKSoGCchmX5rfokCU3tzow+ETjW//RFQ2Vt2UmAWOcNzaBjMEtl6O+SNOwBiKhmInk
	 okjIaHIHvwXapXkq5jPJasXlPVzkeJsMhFcHFR3a5eycm8bHP4ZTfBV6uaZxW1fP5sRV7
	 5V7NGXu0NdAGt5dPyBpkNYK++wnt1O+VHMYMMRZLHQLzoEvKl6rKKry0463Yh4Vzlp9aW
	 veHXgc+kHx+0P7bIzy9UPTiIH7CKLtzT4OyrSdi4dA9+iPhxv7o7FI0Z8N1WwJFVRxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=makRzQSY;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sFWEVkZo;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FF5606A322;
	Sun,  6 Dec 2026 18:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FF5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=makRzQSY;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sFWEVkZo
Date: Sun, 06 Dec 2026 18:59:54 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583595;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PF+9p3emVwofsB1b9+qdby2u88TbleWXRah0l0F7/Hg=;
	b=makRzQSYZWBDXob28ofLiSJDb08HV7Wy2AWWIgzehMcbvNb/t7feR3U1a432kYxfQQjvOE
	aqFK84T87giWchnmATDv+s8JjiXbPPSOc6OhgD/azf0X/af3rpdSO6v/EYP2rQhLfa4jYo
	gOdHLyBADOfxIXe41V80sZ4xn/Y7J1qBs6PQp8fOhC2qrCK+fgq7cyw2ZSkqsa7koZoUwH
	Z7aqg3Or2qpgwN8ngqrvs37tlFx22FwGdjYntoRxSZOX0s381luJQJrE1glTqMArvhKZow
	auLwaww4anpZbBs1tYDW4Lu/uPDupjXVtD9tbI4UqtFRiRPSdGlM74ZoHHSpXw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583595;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PF+9p3emVwofsB1b9+qdby2u88TbleWXRah0l0F7/Hg=;
	b=sFWEVkZoACb7Ipnws+VIsa5ZWMK5zy8VrSBs4Ex5mHnjfNoP6OI//Fdr8A4palDm2ewTNM
	n6KE/LArOjc9GtCQ==
From: "tip-bot2 for Igor Velkov" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] alarmtimer: Replace alarmtimer_get_rtcdev() with
 alarmtimer_has_rtcdev()
Cc: Thomas Gleixner <tglx@kernel.org>, Igor Velkov <iav@iav.lv>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261116-b4-alarmtimer-rtc-priority-v2-1-b2c69721e489@iav.lv>
References: <20261116-b4-alarmtimer-rtc-priority-v2-1-b2c69721e489@iav.lv>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179658359400.2286038.15207298957307683422.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     eb45a7f6a984a4d191d525739136c1be5b36fbfb
Gitweb:        https://git.kernel.org/tip/eb45a7f6a984a4d191d525739136c1be5b3=
6fbfb
Author:        Igor Velkov <iav@iav.lv>
AuthorDate:    Mon, 16 Nov 2026 00:25:00=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 19:54:59 +01:00

alarmtimer: Replace alarmtimer_get_rtcdev() with alarmtimer_has_rtcdev()

alarmtimer_get_rtcdev() returns the wakeup RTC without taking a reference.
Apart from alarmtimer_suspend() and alarmtimer_resume(), its callers only
test the result for NULL: the alarm clock functions to tell whether alarm
clocks are supported, and charger-manager to decide whether to set up its
alarm.

Provide alarmtimer_has_rtcdev() for these tests and read rtcdev directly
in alarmtimer_suspend() and alarmtimer_resume().

Suggested-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Igor Velkov <iav@iav.lv>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261116-b4-alarmtimer-rtc-priority-v2-1-b2c69=
721e489@iav.lv
---
 drivers/power/supply/charger-manager.c |  2 +-
 include/linux/alarmtimer.h             |  7 ++-----
 kernel/time/alarmtimer.c               | 24 ++++++++++++------------
 3 files changed, 15 insertions(+), 18 deletions(-)

diff --git a/drivers/power/supply/charger-manager.c b/drivers/power/supply/ch=
arger-manager.c
index 8e8c510..754ff4b 100644
--- a/drivers/power/supply/charger-manager.c
+++ b/drivers/power/supply/charger-manager.c
@@ -1456,7 +1456,7 @@ static int charger_manager_probe(struct platform_device=
 *pdev)
 	psy_cfg.drv_data =3D cm;
=20
 	/* Initialize alarm timer */
-	if (alarmtimer_get_rtcdev()) {
+	if (alarmtimer_has_rtcdev()) {
 		cm_timer =3D devm_kzalloc(cm->dev, sizeof(*cm_timer), GFP_KERNEL);
 		if (!cm_timer)
 			return -ENOMEM;
diff --git a/include/linux/alarmtimer.h b/include/linux/alarmtimer.h
index 2014288..3dd6d87 100644
--- a/include/linux/alarmtimer.h
+++ b/include/linux/alarmtimer.h
@@ -6,8 +6,6 @@
 #include <linux/hrtimer.h>
 #include <linux/timerqueue.h>
=20
-struct rtc_device;
-
 enum alarmtimer_type {
 	ALARM_REALTIME,
 	ALARM_BOOTTIME,
@@ -58,10 +56,9 @@ u64 alarm_forward_now(struct alarm *alarm, ktime_t interva=
l);
 ktime_t alarm_expires_remaining(const struct alarm *alarm);
=20
 #ifdef CONFIG_RTC_CLASS
-/* Provide way to access the rtc device being used by alarmtimers */
-struct rtc_device *alarmtimer_get_rtcdev(void);
+bool alarmtimer_has_rtcdev(void);
 #else
-static inline struct rtc_device *alarmtimer_get_rtcdev(void) { return NULL; }
+static inline bool alarmtimer_has_rtcdev(void) { return false; }
 #endif
=20
 #endif
diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index 69522a3..2129033 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -63,15 +63,15 @@ static struct rtc_timer		rtctimer;
 static struct rtc_device	*rtcdev;
=20
 /**
- * alarmtimer_get_rtcdev - Return selected rtcdevice
+ * alarmtimer_has_rtcdev - Check whether an RTC can wake the system for alar=
ms
  *
- * This function returns the rtc device to use for wakealarms.
+ * Return: True when alarmtimer has an RTC to program on suspend
  */
-struct rtc_device *alarmtimer_get_rtcdev(void)
+bool alarmtimer_has_rtcdev(void)
 {
-	return READ_ONCE(rtcdev);
+	return !!READ_ONCE(rtcdev);
 }
-EXPORT_SYMBOL_GPL(alarmtimer_get_rtcdev);
+EXPORT_SYMBOL_GPL(alarmtimer_has_rtcdev);
=20
 static int alarmtimer_rtc_add_device(struct device *dev)
 {
@@ -220,7 +220,7 @@ static int alarmtimer_suspend(struct device *dev)
 		freezer_delta =3D 0;
 	}
=20
-	rtc =3D alarmtimer_get_rtcdev();
+	rtc =3D READ_ONCE(rtcdev);
 	/* If we have no rtcdev, just return */
 	if (!rtc)
 		return 0;
@@ -284,7 +284,7 @@ static int alarmtimer_resume(struct device *dev)
 {
 	struct rtc_device *rtc;
=20
-	rtc =3D alarmtimer_get_rtcdev();
+	rtc =3D READ_ONCE(rtcdev);
 	if (rtc)
 		rtc_timer_cancel(rtc, &rtctimer);
 	return 0;
@@ -583,7 +583,7 @@ static bool alarm_timer_arm(struct k_itimer *timr, ktime_=
t expires,
  */
 static int alarm_clock_getres(const clockid_t which_clock, struct timespec64=
 *tp)
 {
-	if (!alarmtimer_get_rtcdev())
+	if (!alarmtimer_has_rtcdev())
 		return -EINVAL;
=20
 	tp->tv_sec =3D 0;
@@ -602,7 +602,7 @@ static int alarm_clock_get_timespec(clockid_t which_clock=
, struct timespec64 *tp
 {
 	struct alarm_base *base =3D &alarm_bases[clock2alarm(which_clock)];
=20
-	if (!alarmtimer_get_rtcdev())
+	if (!alarmtimer_has_rtcdev())
 		return -EINVAL;
=20
 	base->get_timespec(tp);
@@ -620,7 +620,7 @@ static ktime_t alarm_clock_get_ktime(clockid_t which_cloc=
k)
 {
 	struct alarm_base *base =3D &alarm_bases[clock2alarm(which_clock)];
=20
-	if (!alarmtimer_get_rtcdev())
+	if (!alarmtimer_has_rtcdev())
 		return -EINVAL;
=20
 	return base->get_ktime();
@@ -636,7 +636,7 @@ static int alarm_timer_create(struct k_itimer *new_timer)
 {
 	enum  alarmtimer_type type;
=20
-	if (!alarmtimer_get_rtcdev())
+	if (!alarmtimer_has_rtcdev())
 		return -EOPNOTSUPP;
=20
 	if (!capable(CAP_WAKE_ALARM))
@@ -755,7 +755,7 @@ static int alarm_timer_nsleep(const clockid_t which_clock=
, int flags,
 	ktime_t exp;
 	int ret;
=20
-	if (!alarmtimer_get_rtcdev())
+	if (!alarmtimer_has_rtcdev())
 		return -EOPNOTSUPP;
=20
 	if (flags & ~TIMER_ABSTIME)
