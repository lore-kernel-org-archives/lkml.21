Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583592;
	b=NSnKtKIr8sNaPAXjKydRQxlIkila/kaza1S2mJXjvmGS0HaQmhO5GWzWfIAlqANmuCwo
	 LcqkPJ4iUfrPt2XlQhze/+FqbMVemTI6hAd7yJquPWLGKCeJky3I9d8POCjUqX/WiAocl
	 Rt8DQVEMDMkAfSx5aAcG2cK3zHc+ghdq1jOe+vPeVY8G94/lb76nurxEwwy37eqgmc2Ly
	 9V9RM2cKHAQ7UBKQwAwDoWwUYUcWgfR0J/BlNMavFK+lVmAr0dH0GmhK6KGcXnA7VZ5BH
	 O/aP6l+HbOEYYohPZCJwP6472tgriXVReiJ3MAKsaLFSIWBX0hsq6WlnPrf6UgsXBGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583592;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=iV4spoxxWukqAdcKZ3Ly0m7qJ6mgjrVh62j7KdqD9Yk=;
	b=21zRbQlz0Y5BGLw7yPafBwQTLU9JB2Eci+3dZl0HJyeLvhXd54ix69bvcqKavJxIr7n4
	 nXymrqUqO9Y16TJ9uvjsig4woaasOUda6TkwAuqhv1t+eC02EVBQ040RqDjVwwwzwj5Jx
	 bF2ZhiKXVMMKKGsJlyVWU+rAz8cM4h8LI+9P1Zi4qD0tMR0+9wENm9YsAUkve99jAroPp
	 Pr1Hrm0gSwwxAuHRGWYe5ez8gOxn3LPpxIOaEAe/qMIJJDjW16Qw3FDJvdoNts0agyibo
	 lMDkIP/4BlZuyG6eF3ZHXZmY+j+eSGTl9rnVeskAF80fdt0w/03p3zr8vQySk0SwMBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Uj3ZIcvB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=5kz+Vvny;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7C4606A69B;
	Sun,  6 Dec 2026 18:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7C4606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Uj3ZIcvB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=5kz+Vvny
Date: Sun, 06 Dec 2026 18:59:49 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583590;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iV4spoxxWukqAdcKZ3Ly0m7qJ6mgjrVh62j7KdqD9Yk=;
	b=Uj3ZIcvBGiub56Io9D7U5MYNGNTAc1R4tgA0kP1ioC8cp2ZANOj5KyE08DEOUo2lkYP9IH
	SWaFE8xp/szqUYF11Iy8ZEFMIwqB9xMeXXRplMPTGhrjlxKGCRgB0edq9cvfQdjQHv154E
	pghlac+zboTUsrCQdEKobfa6bSqka+noFxJDeUKQXKfcL+fuqVfkF7rYL2tCAalOCmFytL
	i0T9tJE5lyR2/3SPjyJOHQnJGIb7omUC1wDBnAmcl/gYU9i/BhpE5YqCN2Vf2H9/v81oOO
	YPiBJGtt8ocqdYwgxdJFCR96w7jZwD0fXtyeGznsaru/DMqk7JYPSeUonYIPjA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583590;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iV4spoxxWukqAdcKZ3Ly0m7qJ6mgjrVh62j7KdqD9Yk=;
	b=5kz+Vvny7NVP9S9NNl9gw+UJ/nnL8ohpOE7kVIzJ7ddIRUn7WVbvHm49+DpKexus/XRuYY
	EHvU3ZhftSw2peBA==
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
Message-ID: <179658358930.2286038.1123939196329855517.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     6fb183b86237bf2204d65ee8f0601f2f367a0f16
Gitweb:        https://git.kernel.org/tip/6fb183b86237bf2204d65ee8f0601f2f367=
a0f16
Author:        Samuel Wu <wusamuel@google.com>
AuthorDate:    Mon, 30 Nov 2026 22:13:05 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 19:54:59 +01:00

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
index c24b705..fdef85e 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -203,6 +203,24 @@ ktime_t alarm_expires_remaining(const struct alarm *alar=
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
@@ -258,10 +276,8 @@ static int alarmtimer_suspend(struct device *dev)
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
