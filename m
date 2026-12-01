Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105601;
	b=RPPPbQClHb7Y73WjsXQLCnUyY9v1vT8TpItrIiAdVjrKbWnKtVMizdh5JQYA8AXOnls8
	 gXgaNGdNXXFQFQPRGfiQuFMpUOdSfft9uOB745teo/MAEBBWJCFqG8w3fZU6kvlCkLO7b
	 /rCyo3TlPp6LRuzaVkLb1IGS7+OTj+yLa6pRnPQESnK/YEA8CX8l+AlX1Sx5kfqpQuQtQ
	 DCbgVBv7K0smAwbPWRCJ5RplxcmFxkvCdEskcHYRkUG6hdfrWzSdUCLR2wPEURaasDd/8
	 fBZs3ZYzzeRXxWYNjLu0D7PYz7X042YuVtlFk9bGFYGWkMq7i+Kia1n0WsLkzUp/Wig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uZbwlY4XhOr6J76H6EyP6id0swA83vv4qaY6c9UyOjs=;
	b=SdVZ5VUGmZr9IBtn2kbnsgxWtq6QkFsH3s908J8wc44UCl2Ftm7YrCFLS2VWnpBmuQs3
	 RGPTrHZG1QY8PrvdEblPz/cdhfn34JRaKOUWJjiaiOuXsYu5PIb4YSwPvPg8SFO4DqDHb
	 iNlMA61107fUYNARavHssWjWCz6j8BvH3iN4DKfuTUZML3UaelUI971Fzw+pkX+sOdknJ
	 9gf7ZiK28VA/byuln9qQz8FWb8EPvo10Gi5HPDSEny5ZDWLUxeUlqK1ehhdpyVdDJBr2v
	 nTmkvPS7EaeQLbz2ozB16aiucBp3nmZ8qpWCbC6sXUIRF47gg7PBhGLyluY/thiF7gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JCSTuG6x;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EBD606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2EBD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JCSTuG6x
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso13253177eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796105600; x=1796710400; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uZbwlY4XhOr6J76H6EyP6id0swA83vv4qaY6c9UyOjs=;
        b=JCSTuG6xnz9n5Io3+zXPCO1XWQfnvzKX3F1s4nnn7dwBpvz++yYOFrdrfjxhF9OHZh
         RzWWnfJNkIS3ZdXYz2KkaLzDftD8nnGVfOKat55whFXLShnAMoC4VS+Q/o3qippTmoN3
         Muuc5GI2MHMS7Gu/XzOLkvgkxtmHeEBQviMuCPpAejT9FkwR72PGsy0xfihabSCwsVrG
         1R19/WygCFkX8AItW89E8Gz57pQENBqF4ygmC7KjPv02IO648sBnR7c2/FdkR9bDy5he
         WfzVIbGk/ZZISC7wBNWCkLRyA/k9Z+VoWdJ3HHjwmbG4yMXC7tZ5Gq5zWpvrwAilMRpq
         1XeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105600; x=1796710400;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZbwlY4XhOr6J76H6EyP6id0swA83vv4qaY6c9UyOjs=;
        b=HvrrWJBje8Zd1SF61C8nJ/v5izItHmXyDqJ9RqsV3oL6GD0Eo/fv9m24TpE8yVt0Cj
         T8qbFcN1za9r05/yfj9GJ7SbbC6jiBPl/NN0b1byePe2SeC5fsef1bPnSDxTT3x0fLzJ
         yf+HNPO9hztBCTYy6YeMweq7djNtOrjwGCgBwSC2bHEj5tVWQJ2huBIntqIXU4ICtHlz
         pPYZQr39UZJ6YvIGEZLEYDQN4IwZ6WhzJm+gpviQqqnnlhKU3hhWROec48Z/Evd3DX7C
         eE5Ol898m8e0iVC5rZSyLozHK7T0SkFY8UI4hRQDYwKa4GHErgAliUkGhmPJi+TGeuDy
         oyUA==
X-Forwarded-Encrypted: i=1; AL+hErH2BpdZZo66N6oOj3wkWWpOtjbB5pE+iIRpVambl3DGM4wl+3NFEO8zwZl1u3GVFuayEz5GsTBAhCNwcUk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+n1PO7dcLoDlGj/kavdYWRAVGrY1GRXmygGG6ddKE/9HCGAgUw
	2uhE6KM0Prx+dxRRgJLZetb7fxNvdMJvGSOx/BPJfMk3P4rnzfiX0HrjaWxiuRy5GksJg5GCWVy
	1thxKSxZKVyQLrA==
X-Received: from dybtv15.prod.google.com ([2002:a05:7300:f48f:b0:386:ad03:ac2c])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:787:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-386c6f9b68cmr20234531eec.16.1796105599380;
 Mon, 30 Nov 2026 22:13:19 -0800 (PST)
Date: Mon, 30 Nov 2026 22:13:05 -0800
In-Reply-To: <20261201061304.2825419-6-wusamuel@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201061304.2825419-6-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261201061304.2825419-7-wusamuel@google.com>
Subject: [PATCH 1/4] alarmtimer: Bound wakeup source timeout on suspend abort
From: Samuel Wu <wusamuel@google.com>
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-pm@vger.kernel.org, rafael@kernel.org, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When an alarm is due within 2 seconds during suspend, alarmtimer_suspend()
returns -EBUSY and holds a wakeup source for a fixed 2 seconds. This fixed
2 seconds is suboptimal, as the system is kept awake long after a
soon-to-fire alarm fires, and a far off alarm (e.g. close to 2s) has no
wakeup margin to process the alarm.

Add a helper function, alarmtimer_wakeup_if_soon(), to hold the wakeup
source for 100ms after the next alarm is due. This gives callers some
margin to process the alarm, while minimizing unnecessary time holding a
wakeup source.

100ms is chosen as the margin because it covers ktime_to_ms() truncation,
jiffy timer rounding, while leaving ample headroom for userspace delivery
(this was ~1-2ms on a low-powered wearable device) and for userspace to
acquire a wakeup source.

Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 kernel/time/alarmtimer.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index da6b3024406c..686fa12c0cfe 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -197,6 +197,23 @@ ktime_t alarm_expires_remaining(const struct alarm *alarm)
 EXPORT_SYMBOL_GPL(alarm_expires_remaining);
 
 #ifdef CONFIG_RTC_CLASS
+#define ALARMTIMER_MIN_SUSPEND_DELTA_NS	(2 * NSEC_PER_SEC)
+#define ALARMTIMER_WAKEUP_MARGIN_MS	100U
+
+static bool alarmtimer_wakeup_if_soon(struct device *dev, ktime_t delta)
+{
+	unsigned int timeout_ms = ALARMTIMER_WAKEUP_MARGIN_MS;
+
+	if (ktime_to_ns(delta) >= ALARMTIMER_MIN_SUSPEND_DELTA_NS)
+		return false;
+
+	if (delta > 0)
+		timeout_ms += ktime_to_ms(delta);
+
+	pm_wakeup_event(dev, timeout_ms);
+	return true;
+}
+
 /**
  * alarmtimer_suspend - Suspend time callback
  * @dev: unused
@@ -249,10 +266,8 @@ static int alarmtimer_suspend(struct device *dev)
 	if (min == 0)
 		return 0;
 
-	if (ktime_to_ns(min) < 2 * NSEC_PER_SEC) {
-		pm_wakeup_event(dev, 2 * MSEC_PER_SEC);
+	if (alarmtimer_wakeup_if_soon(dev, min))
 		return -EBUSY;
-	}
 
 	trace_alarmtimer_suspend(expires, type);
 
-- 
2.56.1.911.g883d8bcb20-goog

