Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599460;
	b=gCWGBpWKnleW6s77ESx68WTKw+MZsWnVQ8NOen/HMM3QG/sJehcVHZrP6FQK1trGBDBL
	 pE1OuTlm7QO6FA+pgq50KLnZUuO01uTlnzvdI3t97I5fpfRrehWq6y7NuyCs4qlzrdI3J
	 Grq7j1HnDXbxT/MSKO/N0D8bzsCARlUzGIHuq5y2hfOkhapBfXfHAdyH1M6aYyXFYSVzU
	 hcb5zGCcaz5BLFXtYu5TlKP27PugXhTpRw02iMetwv0PTL1yMqAbpiOzuvnwACB+0Kzhh
	 frD1IN6PWlPBn+wyoX2sZIz6i9o/Zyh8dVkIKq+eb0EHw1sHCh1CkdZJJrtvweBHFJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599460;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=GtCKcDf1t95A+YI7ZpY3JKnj0/TUp5QJ1YmfZz8Un+8=;
	b=FM0tw3CH+y0ATChyrVxSKwSGMNu9AOrf54gTFU4IEK3IKTTUS4+B8LNeS78mi4tXi5Kx
	 aXBofTrfG5NGfuVbe0v6C1T2FG5UXBR9D90I1caV2Jrriju8YGzWEYmZkT52EiI61pR5V
	 TRCgMeJ4AThMVlawynywoRk6ACL5H4Fa6XqN1OT88QNfW8HHgSap4rgTQNP1buFhfvfKA
	 EYAdt2LAIUfFCcVyIty8Ac6PEql/93wSc6m9rk5l5XgskA6LPYq4yqAeyqoHNeattmbli
	 IT4NhQ4DjeR2rOWOkqhczVtj4z/VebWnVCTbO4S0gkuGwxDAT16WXn0jsYdR7jID30g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="tb/aMDx+";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=iJjcQXva;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92BC606A697;
	Sun,  6 Dec 2026 23:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C92BC606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=tb/aMDx+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=iJjcQXva
Date: Sun, 06 Dec 2026 23:24:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796599458;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GtCKcDf1t95A+YI7ZpY3JKnj0/TUp5QJ1YmfZz8Un+8=;
	b=tb/aMDx+C5Pj/2YuwxWHokcY4shxK+0xRK1/EDPXxnzgLnqR2vJpMhsjz6UmqxTO+eovdi
	7CAo2w24xGm7VixC0kaiyELq8Dt4D36WhQdWXCnLpvV2cxp+WkH8hVb7MzW28QI3kG2y6E
	uPQDC0RSu6xkXwwCxxzlkI/XQ/t/1edqXA7Ru3L2uM0iBryN5KMUHuceguenkozpMxfkW5
	E+c9WZ8h1dqLldAnTfHsnnCkkzSs3BwFbhd5DNqMsf0VHEKXXCV/baZlwsvLTfS/850uRt
	w78FBz5ST0qiX9611341yToPNOqJDvrhm/TqPbhzEU6CvbSZLT7VvfkitJ4+Ug==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796599458;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GtCKcDf1t95A+YI7ZpY3JKnj0/TUp5QJ1YmfZz8Un+8=;
	b=iJjcQXvajNlt3ekSAYKxLGKmnD/dItF6hwW96AJ+ZcSseP/8mvDGYUM0wiq/3qdEKEYRhS
	l4NwO+7aQH8douDQ==
From: "tip-bot2 for Igor Velkov" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] alarmtimer: Replace the freezer delta with per
 type expiry times
Cc: Igor Velkov <iav@iav.lv>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261116-b4-alarmtimer-rtc-priority-v2-3-b2c69721e489@iav.lv>
References: <20261116-b4-alarmtimer-rtc-priority-v2-3-b2c69721e489@iav.lv>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179659945636.2286038.18420759629731606936.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     0f762c807f840b193db2fa2d854feb79601a1d29
Gitweb:        https://git.kernel.org/tip/0f762c807f840b193db2fa2d854feb79601=
a1d29
Author:        Igor Velkov <iav@iav.lv>
AuthorDate:    Mon, 16 Nov 2026 00:25:02=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 00:19:53 +01:00

alarmtimer: Replace the freezer delta with per type expiry times

When the freezer interrupts an alarm clock_nanosleep(),
alarmtimer_freezerset() records the remaining time, the expiry and the
alarm type and keeps the call with the least remaining
time. alarmtimer_suspend() starts its scan for the earliest expiry time
with that.

The remaining time is computed when the task is frozen, so it is stale when
the system suspends, and a clock_settime() in between is not taken into
account for REALTIME. A remaining time of exactly zero counts as no timer,
which is inconsistent.

Record the earliest absolute expiry time per alarm type instead, KTIME_MAX
for none, and compare it with the queue head of its base in
alarmtimer_suspend(), so the remaining time is computed when it is
used. This also solves the  zero time inconsistency.

[ tglx: Moved it into alarm_base as that removes the extra lock and
  	simplifies alartimer_suspend() ]

Signed-off-by: Igor Velkov <iav@iav.lv>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261116-b4-alarmtimer-rtc-priority-v2-3-b2c69=
721e489@iav.lv
---
 kernel/time/alarmtimer.c | 85 ++++++++++++++-------------------------
 1 file changed, 32 insertions(+), 53 deletions(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index dece726..ea463f6 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -40,6 +40,8 @@
  * @get_ktime:		Function to read the time correlating to the base
  * @get_timespec:	Function to read the namespace time correlating to the base
  * @base_clockid:	clockid for the base
+ * @freezer_expires:	Earliest expiry per alarm type of the clock_nanosleep()
+ *			calls which the freezer interrupted, KTIME_MAX if none
  */
 static struct alarm_base {
 	spinlock_t		lock;
@@ -47,33 +49,22 @@ static struct alarm_base {
 	ktime_t			(*get_ktime)(void);
 	void			(*get_timespec)(struct timespec64 *tp);
 	clockid_t		base_clockid;
+	ktime_t			freezer_expires;
 } alarm_bases[ALARM_NUMTYPE];
=20
-#if defined(CONFIG_POSIX_TIMERS) || defined(CONFIG_RTC_CLASS)
+#ifdef CONFIG_RTC_CLASS
 /**
  * struct rtc_wakeup - State for waking the system from suspend on alarms
- * @rtc:		RTC programmed on suspend, NULL if none
- * @timer:		RTC timer started on suspend
- * @freezer_delta:	Least remaining time of the clock_nanosleep() calls
- *			which the freezer interrupted, 0 if none
- * @freezer_expires:	Expiry of that call
- * @freezer_type:	Alarm type of that call
+ * @rtc:	RTC programmed on suspend, NULL if none
+ * @timer:	RTC timer started on suspend
  */
 struct rtc_wakeup {
 	struct rtc_device	*rtc;
 	struct rtc_timer	timer;
-	ktime_t			freezer_delta;
-	ktime_t			freezer_expires;
-	enum alarmtimer_type	freezer_type;
 };
=20
 static struct rtc_wakeup wakeup_ctl;
=20
-static DEFINE_SPINLOCK(freezer_delta_lock);
-#endif
-
-#ifdef CONFIG_RTC_CLASS
-
 /**
  * alarmtimer_has_rtcdev - Check whether an RTC can wake the system for alar=
ms
  *
@@ -220,45 +211,48 @@ EXPORT_SYMBOL_GPL(alarm_expires_remaining);
  */
 static int alarmtimer_suspend(struct device *dev)
 {
-	ktime_t min, now, expires;
+	ktime_t min =3D KTIME_MAX, expires =3D 0, now;
 	struct rtc_device *rtc;
 	struct rtc_time tm;
-	int i, ret, type;
-
-	scoped_guard(spinlock_irqsave, &freezer_delta_lock) {
-		min =3D wakeup_ctl.freezer_delta;
-		expires =3D wakeup_ctl.freezer_expires;
-		type =3D wakeup_ctl.freezer_type;
-		wakeup_ctl.freezer_delta =3D 0;
-	}
+	int ret, type =3D 0;
=20
 	rtc =3D READ_ONCE(wakeup_ctl.rtc);
 	/* If we have no rtcdev, just return */
 	if (!rtc)
 		return 0;
=20
-	/* Find the soonest timer to expire */
-	for (i =3D 0; i < ALARM_NUMTYPE; i++) {
+	/* Find the soonest timer to expire, frozen clock_nanosleep() included */
+	for (int i =3D 0; i < ALARM_NUMTYPE; i++) {
 		struct alarm_base *base =3D &alarm_bases[i];
+		ktime_t next_expires =3D KTIME_MAX;
 		struct timerqueue_node *next;
-		ktime_t next_expires;
+		int next_type =3D i;
 		ktime_t delta;
=20
 		scoped_guard(spinlock_irqsave, &base->lock) {
 			next =3D timerqueue_getnext(&base->timerqueue);
 			if (next)
 				next_expires =3D next->expires;
+
+			if (base->freezer_expires < next_expires) {
+				next_expires =3D base->freezer_expires;
+				next_type +=3D ALARM_REALTIME_FREEZER;
+			}
+			base->freezer_expires =3D KTIME_MAX;
 		}
-		if (!next)
+
+		if (next_expires =3D=3D KTIME_MAX)
 			continue;
+
 		delta =3D ktime_sub(next_expires, base->get_ktime());
-		if (!min || (delta < min)) {
+		if (delta < min) {
 			expires =3D next_expires;
 			min =3D delta;
-			type =3D i;
+			type =3D next_type;
 		}
 	}
-	if (min =3D=3D 0)
+
+	if (min =3D=3D KTIME_MAX)
 		return 0;
=20
 	if (ktime_to_ns(min) < 2 * NSEC_PER_SEC) {
@@ -446,31 +440,14 @@ EXPORT_SYMBOL_GPL(alarm_forward_now);
=20
 static void alarmtimer_freezerset(ktime_t absexp, enum alarmtimer_type type)
 {
-	struct alarm_base *base;
-	ktime_t delta;
-
-	switch(type) {
-	case ALARM_REALTIME:
-		base =3D &alarm_bases[ALARM_REALTIME];
-		type =3D ALARM_REALTIME_FREEZER;
-		break;
-	case ALARM_BOOTTIME:
-		base =3D &alarm_bases[ALARM_BOOTTIME];
-		type =3D ALARM_BOOTTIME_FREEZER;
-		break;
-	default:
-		WARN_ONCE(1, "Invalid alarm type: %d\n", type);
+	if (WARN_ON_ONCE(type >=3D ALARM_NUMTYPE))
 		return;
-	}
=20
-	delta =3D ktime_sub(absexp, base->get_ktime());
+	struct alarm_base *base =3D &alarm_bases[type];
=20
-	guard(spinlock_irqsave)(&freezer_delta_lock);
-	if (!wakeup_ctl.freezer_delta || (delta < wakeup_ctl.freezer_delta)) {
-		wakeup_ctl.freezer_delta =3D delta;
-		wakeup_ctl.freezer_expires =3D absexp;
-		wakeup_ctl.freezer_type =3D type;
-	}
+	guard(spinlock_irq)(&base->lock);
+	if (absexp < base->freezer_expires)
+		base->freezer_expires =3D absexp;
 }
=20
 /**
@@ -708,6 +685,7 @@ static int alarmtimer_do_nsleep(struct alarm *alarm, ktim=
e_t absexp,
=20
 	if (freezing(current))
 		alarmtimer_freezerset(absexp, type);
+
 	restart =3D &current->restart_block;
 	if (restart->nanosleep.type !=3D TT_NONE) {
 		struct timespec64 rmt;
@@ -860,6 +838,7 @@ static int __init alarmtimer_init(void)
 	for (int i =3D 0; i < ALARM_NUMTYPE; i++) {
 		timerqueue_init_head(&alarm_bases[i].timerqueue);
 		spin_lock_init(&alarm_bases[i].lock);
+		alarm_bases[i].freezer_expires =3D KTIME_MAX;
 	}
=20
 	int error =3D alarmtimer_rtc_interface_setup();
