Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599457;
	b=aAgBLVzRnwrnSg87nY595KpRia7BToEpROm8VBdIGZVCw+3Epuc7gu4QigEPDRHLSD5B
	 a7LCqKEDqoiHZ5XUjV16sxgNRd5nZXwhJQJm4YGFgx4io6Kqa2rwjUs0tSCRNZcs44e+n
	 XIRG2wwEXNCdyVoMc2WWBtzko3XuSU6i681J33b7neucPpYFKFeFVNn+ZxlC8iTDltH0R
	 IG+uglbJI7jCBAJEIM6HzUXpY1iP57CLvanA5mz1t03cCSLclRY1ipRi1L1gBgjpKShLN
	 51LYNyb+EN0qTsvpDOOREOhpIvOmIIpjPOV2rFJTbka8qhXHsJHAM4IdHrdHZWLihyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599457;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=lUl+V2Hx9yl7m5s3mKG43j2Q2NJL0wdheGagZu+AV4k=;
	b=5pNWaeOoZ5dLkVir96Q0alcVZpIBKleqKoTJJkE98v9zQQX5YPbOEOvDce0cYl/dQNxf
	 kSwE5Jp2qxPClvWZ7ErB5qU6C7JSCIf8aYKmYYMmDpW5L8DEp6KiAxq5WncSKrs44u/o5
	 k0oNo8W02TGi7DJCSA5odzdWQfBgTSycq1ans+Lz0ZEJm3XaazXrWSnKk7LfD1i8sAHdu
	 d9Lx4bn4zdwrvY1wfHS6VPZqKCCzvzFSFmZpK/MpzEtEM1+S/3rRYIv4EijVpmFKTGaz3
	 Q8df9LKaqokdRjmDMazgpDLycKB9DU2jPoVfaHpl8FZBITAYP8rl06zUTPpdf0UOX1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gqnC1sP0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qwzJEXJT;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4C4606A334;
	Sun,  6 Dec 2026 23:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F4C4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gqnC1sP0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qwzJEXJT
Date: Sun, 06 Dec 2026 23:24:13 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796599454;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lUl+V2Hx9yl7m5s3mKG43j2Q2NJL0wdheGagZu+AV4k=;
	b=gqnC1sP0jnJLW9ki7sgQqaXzelVnrHjSnwWid/obc+44c3x5pLi6efyfWDD3Z5TxhICDIe
	i3ybgjOQzLDqdBJEdE0/b/fE26fFvWtmaGrGSSXywnCG+2LBDVUgzHRvx73mA/sRH1azDu
	UE9YPJnqDzE1rHS+b7ho4zI2SeTGNadVJK/HLzD/MBvjdT5zSVcgD9CNgMPTZiyu37FzWW
	1hSvsxX6iOt6uf4DmcWaoIBEd5gAduyrjQmhb9VN2uegEHLh6fAKcBBILxInNKP/atELqI
	qMFIA4lbxxELRFj4mdkjx2Z7fzC66e7K+22493N2xAkNTaHIKou4Sxz6LBpLRg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796599454;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lUl+V2Hx9yl7m5s3mKG43j2Q2NJL0wdheGagZu+AV4k=;
	b=qwzJEXJTiV2omNee+Or5Tn1oS0cIb2pB5LG12I7PAx4aydufcvMct4kHibXCJ3ceShzmja
	hza0b+zAi0otOVDQ==
From: "tip-bot2 for Samuel Wu" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/core] alarmtimer: Extract alarmtimer_get_next_delta() helper
Cc: Samuel Wu <wusamuel@google.com>, Thomas Gleixner <tglx@kernel.org>,
 John Stultz <jstultz@google.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201061304.2825419-8-wusamuel@google.com>
References: <20261201061304.2825419-8-wusamuel@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179659945328.2286038.17941172467611651309.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     503e62ec4691e5d86e0c74af9ec45339b617435d
Gitweb:        https://git.kernel.org/tip/503e62ec4691e5d86e0c74af9ec45339b61=
7435d
Author:        Samuel Wu <wusamuel@google.com>
AuthorDate:    Mon, 30 Nov 2026 22:13:06 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 00:19:53 +01:00

alarmtimer: Extract alarmtimer_get_next_delta() helper

Split the code which evaluates the next alarmtimer event out into a helper
function, so it can be used in other places later.

No functional change.

[ tglx: Adopted to the freezer changes ]

Signed-off-by: Samuel Wu <wusamuel@google.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Acked-by: John Stultz <jstultz@google.com>
Link: https://patch.msgid.link/20261201061304.2825419-8-wusamuel@google.com
---
 kernel/time/alarmtimer.c | 66 ++++++++++++++++++++++-----------------
 1 file changed, 38 insertions(+), 28 deletions(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index a57e5bb..273046f 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -218,28 +218,14 @@ static bool alarmtimer_keep_awake(struct device *dev, k=
time_t delta)
 	return true;
 }
=20
-/**
- * alarmtimer_suspend - Suspend time callback
- * @dev:	The underlying device of the alarmtimer platform device
- *
- * When we are going into suspend, we look through the bases
- * to see which is the soonest timer to expire. We then
- * set an rtc timer to fire that far into the future, which
- * will wake us from suspend.
+/*
+ * Return the delta to the soonest queued alarm, or KTIME_MAX if none is que=
ued.
+ * expires and type are written only when returning a value < KTIME_MAX.
  */
-static int alarmtimer_suspend(struct device *dev)
+static ktime_t alarmtimer_get_next_delta(ktime_t *expires, int *type)
 {
-	ktime_t min =3D KTIME_MAX, expires =3D 0, now;
-	struct rtc_device *rtc;
-	struct rtc_time tm;
-	int ret, type =3D 0;
+	ktime_t min_delta =3D KTIME_MAX;
=20
-	rtc =3D READ_ONCE(wakeup_ctl.rtc);
-	/* If we have no rtcdev, just return */
-	if (!rtc)
-		return 0;
-
-	/* Find the soonest timer to expire, frozen clock_nanosleep() included */
 	for (int i =3D 0; i < ALARM_NUMTYPE; i++) {
 		struct alarm_base *base =3D &alarm_bases[i];
 		ktime_t next_expires =3D KTIME_MAX;
@@ -263,17 +249,41 @@ static int alarmtimer_suspend(struct device *dev)
 			continue;
=20
 		delta =3D ktime_sub(next_expires, base->get_ktime());
-		if (delta < min) {
-			expires =3D next_expires;
-			min =3D delta;
-			type =3D next_type;
+		if (delta < min_delta) {
+			min_delta =3D delta;
+			*expires =3D next_expires;
+			*type =3D next_type;
 		}
 	}
+	return min_delta;
+}
+
+/**
+ * alarmtimer_suspend - Suspend time callback
+ * @dev: unused
+ *
+ * When we are going into suspend, we look through the bases
+ * to see which is the soonest timer to expire. We then
+ * set an rtc timer to fire that far into the future, which
+ * will wake us from suspend.
+ */
+static int alarmtimer_suspend(struct device *dev)
+{
+	ktime_t delta, expires, now;
+	struct rtc_device *rtc;
+	struct rtc_time tm;
+	int ret, type;
+
+	rtc =3D READ_ONCE(wakeup_ctl.rtc);
+	/* If we have no rtcdev, just return */
+	if (!rtc)
+		return 0;
=20
-	if (min =3D=3D KTIME_MAX)
+	delta =3D alarmtimer_get_next_delta(&expires, &type);
+	if (delta =3D=3D KTIME_MAX)
 		return 0;
=20
-	if (alarmtimer_keep_awake(dev, min))
+	if (alarmtimer_keep_awake(dev, delta))
 		return -EBUSY;
=20
 	trace_alarmtimer_suspend(expires, type);
@@ -291,12 +301,12 @@ static int alarmtimer_suspend(struct device *dev)
 	 * the alarmtimer exceeds the time that the rtc device can be programmed
 	 * for.
 	 */
-	min =3D rtc_bound_alarmtime(rtc, min);
+	delta =3D rtc_bound_alarmtime(rtc, delta);
=20
-	now =3D ktime_add(now, min);
+	expires =3D ktime_add(now, delta);
=20
 	/* Set alarm, if in the past reject suspend briefly to handle */
-	ret =3D rtc_timer_start(rtc, &wakeup_ctl.timer, now, 0);
+	ret =3D rtc_timer_start(rtc, &wakeup_ctl.timer, expires, 0);
 	if (ret < 0)
 		pm_wakeup_event(dev, MSEC_PER_SEC);
 	return ret;
