Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583596;
	b=tXs+/DEMnrwhxUy4Z4+ad/ryhxWgrQnH4c6Ur16uYmcXK6CGgBNlkD99wrTz0riRFRnz
	 n8ZbF1qJoQOT0S4tBvK8bLBN8ocIfdNkUpnbf9k6mKW8f5zA/uQLtoCNPmPEjL5ff8HjG
	 9K3lc4fD942AZ39K8bMAqpf5LcuPEBAl12E/ZlHcqm9572RmgeIKy6KRaRzoNXgjTdC8g
	 D6b5PHynSVD8QT2DF9hCDrq9XQyyi8aZH17l2QSp0xSiGmwa/FA1FDbaeBZSQamQElm7/
	 ANaHVTfXkgGd7/RdcpkTlnnwc5LHq103zqXR4mBKbVOLhsmzZQ4YuVd8povhbvdLqkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583596;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=LED8toRbBL5cw6UNSXIwSKqzOFO9no1jO8AaZ6gDr2c=;
	b=dRZ6beqGgOW9t2rf2WSoe5a1tDdGQ538ulBK9L5PFlPcnOTtheaBGbMEauiFux0q/9Km
	 OWst5v/cjbV1WDycV/ptOMIP4Y7pAWnw9DHZqigNtYZmhXUNxEbtGw1B2phnQ/gzS8DV9
	 TaLeNaZxJdwViz5A1rGWL9mz+KqVU60kqk+R8kZe+l0HWwLkvichZUL0DKdBiZlkt0WBx
	 5d5gyszezQS0fdJmbJ0wI+nw6OvuS+pXXvj0lcbDxYanaqv5tW0BIq2/r1l4DyRKNrlDB
	 zgmoLeCWggIQCfrdTlLopuCUP4qyjL3ut4CtYU2uZ9VLvk6BQ1loi81z0hFteFs5iKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="rElPD/jo";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mse4CHJN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E61606A684;
	Sun,  6 Dec 2026 18:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E61606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rElPD/jo;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mse4CHJN
Date: Sun, 06 Dec 2026 18:59:52 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583594;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LED8toRbBL5cw6UNSXIwSKqzOFO9no1jO8AaZ6gDr2c=;
	b=rElPD/jok3JZBBalFMKkzxcVJdK3sBA2Jk8uQFNwEWOo8k5gmBvxFxwbZxXIrG+D3CCOIA
	4I4G7wDCYJjMTG642IftXr/542CcErCY+4lJeepYyJYxwUUNZp9lmxMpOiSQRIdONe3DBJ
	bQyi4YDTExJ7skEloU//wwulGlWBwqmOjUQKVgzi87lL4PKBq5xXAJApbbECDoXsLQGKUY
	oU+KQftmY3mgxW/nWKLPHTKCC89ydmi30tDVPCLs2zK7rZvEQj4gmOKkVnRhqalAazBoc5
	4w0/EsJoAeWbE85g3Ym5fj7PTz/qtcnubR06s7Q5uV69KaUDgm78X0Ou4SQORw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583594;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LED8toRbBL5cw6UNSXIwSKqzOFO9no1jO8AaZ6gDr2c=;
	b=mse4CHJNyuVP3IWloxmM8JMrI9CatpO5NYF4cz5S+6iuBsitxqYwC9ZYEOB4OVC/CjdrXJ
	mhfBdHpJzlVOJqBQ==
From: "tip-bot2 for Igor Velkov" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/core] alarmtimer: Move the wakeup state into struct rtc_wakeup
Cc: Thomas Gleixner <tglx@kernel.org>, Igor Velkov <iav@iav.lv>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261116-b4-alarmtimer-rtc-priority-v2-2-b2c69721e489@iav.lv>
References: <20261116-b4-alarmtimer-rtc-priority-v2-2-b2c69721e489@iav.lv>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179658359241.2286038.1632415578347252788.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     2c988df1fc8c35cf406f25cd22fc673f0b4f53a7
Gitweb:        https://git.kernel.org/tip/2c988df1fc8c35cf406f25cd22fc673f0b4=
f53a7
Author:        Igor Velkov <iav@iav.lv>
AuthorDate:    Mon, 16 Nov 2026 00:25:01=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 19:54:59 +01:00

alarmtimer: Move the wakeup state into struct rtc_wakeup

The RTC and the RTC timer which alarmtimer programs on suspend and the
record of the clock_nanosleep() call the freezer interrupted are separate
static variables.

Collect them in one struct to prepare for an RTC per suspend state. No
functional change.

Suggested-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Igor Velkov <iav@iav.lv>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261116-b4-alarmtimer-rtc-priority-v2-2-b2c69=
721e489@iav.lv
---
 kernel/time/alarmtimer.c | 60 +++++++++++++++++++++++----------------
 1 file changed, 36 insertions(+), 24 deletions(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index 2129033..dece726 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -50,17 +50,29 @@ static struct alarm_base {
 } alarm_bases[ALARM_NUMTYPE];
=20
 #if defined(CONFIG_POSIX_TIMERS) || defined(CONFIG_RTC_CLASS)
-/* freezer information to handle clock_nanosleep triggered wakeups */
-static enum alarmtimer_type freezer_alarmtype;
-static ktime_t freezer_expires;
-static ktime_t freezer_delta;
+/**
+ * struct rtc_wakeup - State for waking the system from suspend on alarms
+ * @rtc:		RTC programmed on suspend, NULL if none
+ * @timer:		RTC timer started on suspend
+ * @freezer_delta:	Least remaining time of the clock_nanosleep() calls
+ *			which the freezer interrupted, 0 if none
+ * @freezer_expires:	Expiry of that call
+ * @freezer_type:	Alarm type of that call
+ */
+struct rtc_wakeup {
+	struct rtc_device	*rtc;
+	struct rtc_timer	timer;
+	ktime_t			freezer_delta;
+	ktime_t			freezer_expires;
+	enum alarmtimer_type	freezer_type;
+};
+
+static struct rtc_wakeup wakeup_ctl;
+
 static DEFINE_SPINLOCK(freezer_delta_lock);
 #endif
=20
 #ifdef CONFIG_RTC_CLASS
-/* rtc timer and device for setting alarm wakeups at suspend */
-static struct rtc_timer		rtctimer;
-static struct rtc_device	*rtcdev;
=20
 /**
  * alarmtimer_has_rtcdev - Check whether an RTC can wake the system for alar=
ms
@@ -69,7 +81,7 @@ static struct rtc_device	*rtcdev;
  */
 bool alarmtimer_has_rtcdev(void)
 {
-	return !!READ_ONCE(rtcdev);
+	return !!READ_ONCE(wakeup_ctl.rtc);
 }
 EXPORT_SYMBOL_GPL(alarmtimer_has_rtcdev);
=20
@@ -78,7 +90,7 @@ static int alarmtimer_rtc_add_device(struct device *dev)
 	struct rtc_device *rtc =3D to_rtc_device(dev);
 	struct platform_device *pdev;
=20
-	if (rtcdev)
+	if (wakeup_ctl.rtc)
 		return -EBUSY;
=20
 	if (!test_bit(RTC_FEATURE_ALARM, rtc->features))
@@ -97,7 +109,7 @@ static int alarmtimer_rtc_add_device(struct device *dev)
 	}
=20
 	device_init_wakeup(&pdev->dev, true);
-	WRITE_ONCE(rtcdev, rtc);
+	WRITE_ONCE(wakeup_ctl.rtc, rtc);
 	/* Hold a reference so it doesn't go away */
 	get_device(dev);
=20
@@ -106,7 +118,7 @@ static int alarmtimer_rtc_add_device(struct device *dev)
=20
 static inline void alarmtimer_rtc_timer_init(void)
 {
-	rtc_timer_init(&rtctimer, NULL, NULL);
+	rtc_timer_init(&wakeup_ctl.timer, NULL, NULL);
 }
=20
 static struct class_interface alarmtimer_rtc_interface =3D {
@@ -214,13 +226,13 @@ static int alarmtimer_suspend(struct device *dev)
 	int i, ret, type;
=20
 	scoped_guard(spinlock_irqsave, &freezer_delta_lock) {
-		min =3D freezer_delta;
-		expires =3D freezer_expires;
-		type =3D freezer_alarmtype;
-		freezer_delta =3D 0;
+		min =3D wakeup_ctl.freezer_delta;
+		expires =3D wakeup_ctl.freezer_expires;
+		type =3D wakeup_ctl.freezer_type;
+		wakeup_ctl.freezer_delta =3D 0;
 	}
=20
-	rtc =3D READ_ONCE(rtcdev);
+	rtc =3D READ_ONCE(wakeup_ctl.rtc);
 	/* If we have no rtcdev, just return */
 	if (!rtc)
 		return 0;
@@ -257,7 +269,7 @@ static int alarmtimer_suspend(struct device *dev)
 	trace_alarmtimer_suspend(expires, type);
=20
 	/* Setup an rtc timer to fire that far in the future */
-	rtc_timer_cancel(rtc, &rtctimer);
+	rtc_timer_cancel(rtc, &wakeup_ctl.timer);
 	rtc_read_time(rtc, &tm);
 	now =3D rtc_tm_to_ktime(tm);
=20
@@ -274,7 +286,7 @@ static int alarmtimer_suspend(struct device *dev)
 	now =3D ktime_add(now, min);
=20
 	/* Set alarm, if in the past reject suspend briefly to handle */
-	ret =3D rtc_timer_start(rtc, &rtctimer, now, 0);
+	ret =3D rtc_timer_start(rtc, &wakeup_ctl.timer, now, 0);
 	if (ret < 0)
 		pm_wakeup_event(dev, MSEC_PER_SEC);
 	return ret;
@@ -284,9 +296,9 @@ static int alarmtimer_resume(struct device *dev)
 {
 	struct rtc_device *rtc;
=20
-	rtc =3D READ_ONCE(rtcdev);
+	rtc =3D READ_ONCE(wakeup_ctl.rtc);
 	if (rtc)
-		rtc_timer_cancel(rtc, &rtctimer);
+		rtc_timer_cancel(rtc, &wakeup_ctl.timer);
 	return 0;
 }
=20
@@ -454,10 +466,10 @@ static void alarmtimer_freezerset(ktime_t absexp, enum =
alarmtimer_type type)
 	delta =3D ktime_sub(absexp, base->get_ktime());
=20
 	guard(spinlock_irqsave)(&freezer_delta_lock);
-	if (!freezer_delta || (delta < freezer_delta)) {
-		freezer_delta =3D delta;
-		freezer_expires =3D absexp;
-		freezer_alarmtype =3D type;
+	if (!wakeup_ctl.freezer_delta || (delta < wakeup_ctl.freezer_delta)) {
+		wakeup_ctl.freezer_delta =3D delta;
+		wakeup_ctl.freezer_expires =3D absexp;
+		wakeup_ctl.freezer_type =3D type;
 	}
 }
=20
