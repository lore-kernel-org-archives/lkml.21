Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599459;
	b=Q7mH8xp1H0wVrW+C8DaXms7CgpcWJSIuHzv3Qsic0JENrBam2a1UpoDtLqp3Mo6y04pt
	 H6Tih5+yeYH/VFCzNLq0lpSwnWSx7Cr2LoS1NZnXht7oEMId89YK3p5LvAJoTxGiycCnx
	 gXZKrG2YjNTDRAfcKOD5RN45gq5ggYuTqTTl8pPFYTVcNHudCeKmFUOKg94Pj15aDO5eY
	 Ct4/Qv/r4hPKhGRxN6c94iSBeQyu8S6dCg7PynqYyRsTQ87bcDKXc9uaS2Jhog54MWHF8
	 x7mHy6fPTlbG0/vl1lD4xC8sSTZfpLGGBBsJCAcj6tMqArcBWJMv6ogz4kYXuPfraGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599459;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=nR7biNGCqrEfHfNWpx666Rc9JhV5aPjBmHFQdrEJMtU=;
	b=WCn65uhq81djP8ow+7slHX0NiAOReLxsLwmhCsdSmh1P6MTsyq/ioPeV1DuLjdtZss3/
	 x10y0rd8TCgoMMz+2z2ccHPzT+kWNnSkgPfClN2m6XPvepRIIks9fuMayfBIzhb4toO1P
	 v4lQpKEGsdxoejIWn2xoRrPvEEeJcIKi7mF3K5YEn5gjp249rFxySHjotGdb8mC5NmrU7
	 5iX7m9TD6/2GDSaZjIaeomE+WHcVUwgXVuglfcve8dhUQ2jUk5bLv0u49PMHnS3lmpAmT
	 PcIxAO9PmoUmuWZ3mLhalNwCFlAspjVyT0Pl9/G0Z4PS/muQIpoATeHvndiU6c8T5Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=eujNw2PE;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=K1KLACeH;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D35606A324;
	Sun,  6 Dec 2026 23:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D35606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=eujNw2PE;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=K1KLACeH
Date: Sun, 06 Dec 2026 23:24:14 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796599456;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nR7biNGCqrEfHfNWpx666Rc9JhV5aPjBmHFQdrEJMtU=;
	b=eujNw2PE5BmU+xDcvcHpTU8A2EDzLWC/9IEo4I2HG5lx+zbkIAJ5cMussfjGXncLSSx3R2
	UjWVvDpp4A8ZYongkTDbAjDKmFqGFXbccWtu/VEgRQ7mIhaAGpGhApAd3I8vLN0UqjoUU3
	Uioa4Q753dX0S3BJ5aY1kNiVlRlwlTD3R0xJU4cXBtW1Av0YpVqHbblwDBmBOtAuzakGLb
	6QKI2Ba+QV4aTtYDRSmTT9xVRZHebfQv77mOg9Xz39nZ8Ra889miF47kY5CHk7nQiMaoNR
	x+fFw/0sVYmFFqn68FUntzEZumQTxm9GRxbRGpwwd7YScXt2xlbitlX9pYXbKw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796599456;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nR7biNGCqrEfHfNWpx666Rc9JhV5aPjBmHFQdrEJMtU=;
	b=K1KLACeH6FXuY1qZobM1blHlr7WPmDqN1a2wc9L3eIRQOrGCNO980rBEx4u/yfw/JC1ZX+
	tn5nmS+II9jMZeCQ==
From: "tip-bot2 for Samuel Wu" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/core] alarmtimer: Bound wakeup source timeout on suspend abort
Cc: Samuel Wu <wusamuel@google.com>, Thomas Gleixner <tglx@kernel.org>,
 John Stultz <jstultz@google.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201061304.2825419-7-wusamuel@google.com>
References: <20261201061304.2825419-7-wusamuel@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179659945482.2286038.11636325293175603945.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     01a3b93cdd38cf0a87a292dfba8eaf238be9e348
Gitweb:        https://git.kernel.org/tip/01a3b93cdd38cf0a87a292dfba8eaf238be=
9e348
Author:        Samuel Wu <wusamuel@google.com>
AuthorDate:    Mon, 30 Nov 2026 22:13:05 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 00:19:53 +01:00

alarmtimer: Bound wakeup source timeout on suspend abort

When an alarm is due within 2 seconds during suspend, alarmtimer_suspend()
returns -EBUSY and holds a wakeup source for a fixed 2 seconds. This fixed
2 seconds is suboptimal, as the system is kept awake long after a
soon-to-fire alarm fires, and a far off alarm (e.g. close to 2s) has no
wakeup margin to process the alarm.

Hold the wakeup source for 100ms after the next alarm is due. This gives
callers some margin to process the alarm, while minimizing unnecessary time
holding a wakeup source.

100ms is chosen as the margin because it covers ktime_to_ms() truncation,
jiffy timer rounding, while leaving ample headroom for userspace delivery
(this was ~1-2ms on a low-powered wearable device) and for userspace to
acquire a wakeup source.

[ tglx: Renamed the helper function ]

Signed-off-by: Samuel Wu <wusamuel@google.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Acked-by: John Stultz <jstultz@google.com>
Link: https://patch.msgid.link/20261201061304.2825419-7-wusamuel@google.com
---
 kernel/time/alarmtimer.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index ea463f6..a57e5bb 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -200,6 +200,24 @@ ktime_t alarm_expires_remaining(const struct alarm *alar=
m)
 EXPORT_SYMBOL_GPL(alarm_expires_remaining);
=20
 #ifdef CONFIG_RTC_CLASS
+
+#define ALARMTIMER_MIN_SUSPEND_DELTA_NS		(2 * NSEC_PER_SEC)
+#define ALARMTIMER_WAKEUP_MARGIN_MS		100U
+
+static bool alarmtimer_keep_awake(struct device *dev, ktime_t delta)
+{
+	unsigned int timeout_ms =3D ALARMTIMER_WAKEUP_MARGIN_MS;
+
+	if (ktime_to_ns(delta) >=3D ALARMTIMER_MIN_SUSPEND_DELTA_NS)
+		return false;
+
+	if (delta > 0)
+		timeout_ms +=3D ktime_to_ms(delta);
+
+	pm_wakeup_event(dev, timeout_ms);
+	return true;
+}
+
 /**
  * alarmtimer_suspend - Suspend time callback
  * @dev:	The underlying device of the alarmtimer platform device
@@ -255,10 +273,8 @@ static int alarmtimer_suspend(struct device *dev)
 	if (min =3D=3D KTIME_MAX)
 		return 0;
=20
-	if (ktime_to_ns(min) < 2 * NSEC_PER_SEC) {
-		pm_wakeup_event(dev, 2 * MSEC_PER_SEC);
+	if (alarmtimer_keep_awake(dev, min))
 		return -EBUSY;
-	}
=20
 	trace_alarmtimer_suspend(expires, type);
=20
