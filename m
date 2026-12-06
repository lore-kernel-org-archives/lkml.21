Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583594;
	b=NveIGhzhtYe5d0yBJcwvyDaJlUsOcLvyFbT9obWecO370SMzlYU42O6YyqAhKFAvNiPZ
	 XehKCW6yffN0hj+h4Tcz2IHtRQcW3oxLm25dJzHke54u60jFJEaCqdAj/2I8LV/ZiA9/y
	 fso0DGtgMMg3j07orYW6iZC3C0Y9a6rWvGHZ583ADR00kECy9dY4w+icaHWIqr6ZoEUMb
	 uYz/svsnRZTdY14rUR3BV2KveV1sFfkEsUOgGMA+b+1Kw/wBnLao6CdMxNZVLqadMah7q
	 ljl7AWk3/oegcln7YMLVcxcbyyu17xe1SU8Hu2I0l0T6050ky/KUv3pzHoLFdBa6EDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583594;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=VsY4itUSv5AD0paJJ1lxnp9FRLjyiHWD8qKnPglTLUk=;
	b=1e4rZQtBryjttKTKfaDZXHGqglWO1JcY763pDYPlJPClt2RBsgb2yUH8Zcn8m/i0JHq7
	 BAIXdPCNsO4bz0ToPNQ9f7BBbu5DD7BKLrvwl2hdGV71HskoHxI6EFlu5zQJGjiVXGnnZ
	 ZH/PzICkY2amcoq3XJa4OmWjnJV8V5G7j/+88F1Be5XY8dS5wWREofST6DlGnbuvlrwkI
	 iF4Q6mm91qNYZHYsm7XOXPD8XJLPdWmViCcBOPdSjeoIltdMqzaMROjZ2SpSNqMPvUfF+
	 JYbeVUTohNtOAAB9rbTHT0Zbb/4sv7mXo1687wUgeKUZEbfKnk2XCqRR/UKPud3+ncQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0ADrgxvK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pCd7eu5u;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F3A606A6A7;
	Sun,  6 Dec 2026 18:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F3A606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0ADrgxvK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pCd7eu5u
Date: Sun, 06 Dec 2026 18:59:50 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583592;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VsY4itUSv5AD0paJJ1lxnp9FRLjyiHWD8qKnPglTLUk=;
	b=0ADrgxvKmzd+C+54zP1wUbflhOXCI872uR0kwAhQntIN7JtwAWQZKxyvhKzWNLKoxYYExl
	bH9sK4UbfgePKR+jmeB7SVDmhPXR+e9KB4wvu5a1S7KajR0Qni67FN8O4X0NG9xD57Hfqk
	1D1l7Jrtt6RbIFACzXDu+IkvOBkBfUPZTSClMd+Y9LAFZhAIOBdPfP86DE1NFy9iM6NZRz
	OWf/+QAzb62udz9aTqRADXO2Q+pqfsr/GfZ5h4uqEH/7DhIGfeYvnEai3YkKcBExT/Pga2
	2Cwi9ZCTVPX1n+buThimn9Bfz9+x6RY7mB8gQNFmdo8mzaQs/5gUXtNuQaTJNg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583592;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VsY4itUSv5AD0paJJ1lxnp9FRLjyiHWD8qKnPglTLUk=;
	b=pCd7eu5us2yH/wNQ+rDRBeeJoxitLWT47HqrEomhHttlxJ0+siuYZICFRt+lztf94CZFx4
	ElTHGv8tNyx24+Dg==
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
Message-ID: <179658359078.2286038.664537099275597616.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     c82831781ec2dca16e0474cce9ef2858ec0d5d8a
Gitweb:        https://git.kernel.org/tip/c82831781ec2dca16e0474cce9ef2858ec0=
d5d8a
Author:        Igor Velkov <iav@iav.lv>
AuthorDate:    Mon, 16 Nov 2026 00:25:02=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 19:54:59 +01:00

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
 kernel/time/alarmtimer.c | 80 +++++++++++++++------------------------
 1 file changed, 31 insertions(+), 49 deletions(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index dece726..c24b705 100644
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
@@ -47,29 +49,21 @@ static struct alarm_base {
 	ktime_t			(*get_ktime)(void);
 	void			(*get_timespec)(struct timespec64 *tp);
 	clockid_t		base_clockid;
+	ktime_t			freezer_expires;
 } alarm_bases[ALARM_NUMTYPE];
=20
 #if defined(CONFIG_POSIX_TIMERS) || defined(CONFIG_RTC_CLASS)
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
-
-static DEFINE_SPINLOCK(freezer_delta_lock);
 #endif
=20
 #ifdef CONFIG_RTC_CLASS
@@ -220,45 +214,48 @@ EXPORT_SYMBOL_GPL(alarm_expires_remaining);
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
@@ -446,31 +443,14 @@ EXPORT_SYMBOL_GPL(alarm_forward_now);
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
@@ -708,6 +688,7 @@ static int alarmtimer_do_nsleep(struct alarm *alarm, ktim=
e_t absexp,
=20
 	if (freezing(current))
 		alarmtimer_freezerset(absexp, type);
+
 	restart =3D &current->restart_block;
 	if (restart->nanosleep.type !=3D TT_NONE) {
 		struct timespec64 rmt;
@@ -860,6 +841,7 @@ static int __init alarmtimer_init(void)
 	for (int i =3D 0; i < ALARM_NUMTYPE; i++) {
 		timerqueue_init_head(&alarm_bases[i].timerqueue);
 		spin_lock_init(&alarm_bases[i].lock);
+		alarm_bases[i].freezer_expires =3D KTIME_MAX;
 	}
=20
 	int error =3D alarmtimer_rtc_interface_setup();
