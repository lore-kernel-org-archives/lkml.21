Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583591;
	b=mxbu8tX+SjgYJKOPliUJ+JlS0nvCJn5CsQNf68hdhVNxaX63RzJAsdgIQvAvbnXVJEy1
	 /7mZLTe9xXLh3LYwWmphGIzpkFGRnOaY4sHeNydGwqcqmMSHLZLCmumMCxzUnBfwXYDem
	 9SZWEEHF9UXvDjUtKGhWHoOX9RwF7OErAJtqHgtsTRuAM9ruUTyuTCKot89jqtPuqPM+N
	 mDmB1y4trIqfwIHsY63feRz+A7lGpwP1v1hFvGGB73OhlXgkne9Z1abkA1VYdwjMlw3PA
	 hMhXw6DqGmjWVIZhYkwjIyZoDNlq9TY+7gyAVDp1osNMSzBEEBIC2R+sNReXMJVZeVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583591;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=UJTCJAuJRamzLeoQq5j3YkP4FqM0G+V6/5lybux/DZU=;
	b=EvZv++NgXxGaLSyL6Jti9qrT1MznovKvZkUTDnCo15ynLuk+GjgdaueqNsZp35f8ZBK3
	 aSGCTEU98vSUXsqpsiwPpdnsxufoY5d8pifN9CmAM0Ih6YT8cfMsxvhIt+4fSQk5g6prZ
	 O0C4cI1YjR8eE3FaJ60BiPf74JuLxPJy3IR5RR2CTR9pQQ4owNmDuzCKgDOK2hYnMFfRR
	 q9VMfOt5cW28BfY/A/1MeUozSKp0m30az20WJ8eyYEBF9CvFHanVMXRTXG05n4WA71pb8
	 ujUs+ac0F4RMazYBCK6lPnhvjdPosVkusLd3QMps9UvCy9ccgl8LtmzFzTw2cVeuq4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ssATzMLh;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Wvmx56ZQ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCAC606A33E;
	Sun,  6 Dec 2026 18:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDCAC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ssATzMLh;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Wvmx56ZQ
Date: Sun, 06 Dec 2026 18:59:47 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583589;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UJTCJAuJRamzLeoQq5j3YkP4FqM0G+V6/5lybux/DZU=;
	b=ssATzMLh3QRO+jdX13ZW7dtxv298M+eZrF8WULPvX0S+vj76vHVdU4zpqD9o00EsJI9kqf
	ERsh4wDzY1PxLINqVXDDdxeRntdF5wJYDEZuUJ64ix6yQhx5sb/sICReYT4XTXr4VYpPao
	le2TwpJEwUN0XqgigqndOoFrS731flOjnDVSNK89rBg8ESj3kKAxM/g6J+iSfXdc1FY+bV
	ERP31K0PkFXWLoZrgIQsyjpY3WhQETVjwYMTSzjZtI79D88re4Jc9lE5qPMimq5ldpOOzL
	GxZzJO/qO87TizNao2RdlxOkMKwkK5OZW9fiIFSpakHrTZbXCSirIWc9Ztb+Yg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583589;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UJTCJAuJRamzLeoQq5j3YkP4FqM0G+V6/5lybux/DZU=;
	b=Wvmx56ZQ2H7S4tQhZgUiEcHkSb8X1drrPKTyv3Xdx2obyWbh4skYZKWGXgxrDB/LN20N8d
	rVB0kRRQxIp9wGAw==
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
Message-ID: <179658358777.2286038.11029243670558527858.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     2e33ff9b9688d4d7e387f104ae02d0772a539e5f
Gitweb:        https://git.kernel.org/tip/2e33ff9b9688d4d7e387f104ae02d0772a5=
39e5f
Author:        Samuel Wu <wusamuel@google.com>
AuthorDate:    Mon, 30 Nov 2026 22:13:06 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 19:54:59 +01:00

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
index fdef85e..fcbc280 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -221,28 +221,14 @@ static bool alarmtimer_keep_awake(struct device *dev, k=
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
@@ -266,17 +252,41 @@ static int alarmtimer_suspend(struct device *dev)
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
@@ -294,12 +304,12 @@ static int alarmtimer_suspend(struct device *dev)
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
