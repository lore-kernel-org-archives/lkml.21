Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599456;
	b=HjlLoLm8e1+CFci/OcKD9bS44JrMHIXBEWUI6elv7f+vdtM1O9teJnJ/vu7HpIGHIFiR
	 aCwxSRFeNApj6BCmUOV8RYhgOqw6VbOD5i/ykT2MuRBxVEcZAMQsr/aSL3O+WL2W7SLUA
	 SggifHpjA8FYWNyLBz/GXPIqCLEtrCHgGjQqlT0XVCDjZIZQx1HpUyX3/Mt+Vy1lWtHPj
	 re0tHARFamnN5J1p8a9PGg+mlWmLN08ByOgjlwyrpYZLvOnLMmzkmSRYwDVqXqcP8E2+P
	 +jKXSfFeNCsS22adJyMeC/3d/PoDjIM5T1X7ia3bYDREZvauk9G04nm0ctynJ7UWCkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599456;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Hx6BpN0DRC6qjvxlrF7SWAFFcS1HG6EavDG8p+Ozjes=;
	b=0c0pKe/0WBiBUuW+6h9CK0CVm36thsCOYLkrE4b1nv3EZ39IgxLPDZjtygRfqjv4rSsT
	 xXwRh0/U/9QNqoKzze3X4jcryMSsiF0UmI1JQXXGm3KXbGuEPJWKmGOFGpN4R0PpYBygE
	 HoGn11TIbMxtd7Km1padY3Ej5Dpxw5dc9vgq7GCJEH2YNhmslE7PhMcSahY0mLktodHSq
	 hKvP1cs0ptywkshfH5xn2ES8PgB6VikaxcC+iOGgNlzxIJn2zh07Wg6yciqvZVCWLtgYT
	 nUEX7kJSuQcg5V32hxeoFjvBqpuQgRpJ2xaUTGO7oau4hGrYzMB7PgKf7u4RAiBrtzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OXBicp5h;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sXHbn2v8;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CA2606A31F;
	Sun,  6 Dec 2026 23:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91CA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OXBicp5h;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sXHbn2v8
Date: Sun, 06 Dec 2026 23:24:10 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796599453;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hx6BpN0DRC6qjvxlrF7SWAFFcS1HG6EavDG8p+Ozjes=;
	b=OXBicp5hAiQgtpS8NDZZKIR/XTb+uLYlDbojqRDZ/V6AYwN6eR26JzP881yA9JQlRPkCFw
	Vd1qrDm9jzFGwWQhkASLfohIanKr3wEHpSSpe6gPKcGrpCfb5B/yTgaesEQr/cDpfQY8gp
	FSqQZkpm3swswoIhpnMcHYOLOsD5Kfb5BwL9akgcO/kiLg2e17CAqVUIPeHQmLDUB+0Ef1
	3zNFQoJ5iEnoj+UQiS8T170WDzq+J1FF9GAiDgd+2QaWq8JxA0pYB78MyaM+NASWY3refu
	X8uu9FiEgD/cXohd0/nwBZaLtuJ4ljD3nVevjsmAQC5mcywt/jUZIPRHIVxylA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796599453;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hx6BpN0DRC6qjvxlrF7SWAFFcS1HG6EavDG8p+Ozjes=;
	b=sXHbn2v8rGFn+wPTmRHTjgvX1xCTgsSYSqmxYVUqWi1Pqi4Cm93UPC4qh44JQE8yrAjcyA
	5gYKdGv/piXvafAQ==
From: "tip-bot2 for Samuel Wu" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] alarmtimer: Hold wakeup source on resume for
 imminent alarms
Cc: Samuel Wu <wusamuel@google.com>, Thomas Gleixner <tglx@kernel.org>,
 John Stultz <jstultz@google.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201061304.2825419-10-wusamuel@google.com>
References: <20261201061304.2825419-10-wusamuel@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179659945021.2286038.13910039593355939058.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     fc9bb1facaa463c378537ce07feb6932ba08f6c2
Gitweb:        https://git.kernel.org/tip/fc9bb1facaa463c378537ce07feb6932ba0=
8f6c2
Author:        Samuel Wu <wusamuel@google.com>
AuthorDate:    Mon, 30 Nov 2026 22:13:08 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 00:19:54 +01:00

alarmtimer: Hold wakeup source on resume for imminent alarms

The RTC can wake a device from suspend up to 1s before the alarm is due to
fire, because of the RTC's 1s granularity. This means during the resume
path of suspend, an alarm can be due within the next second.

So to prevent even starting a doomed suspend attempt, check for imminent
alarms and hold a wakeup source to appropriately gate future suspend
attempts. This also saves an unnecessary filesystem sync.

Failed suspend attempts due to alarmtimer are significantly reduced on a
Pixel 9 (v7.3) running Android, and QEMU x86_64 (v7.4) with kernel
autosleep.

Signed-off-by: Samuel Wu <wusamuel@google.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Acked-by: John Stultz <jstultz@google.com>
Link: https://patch.msgid.link/20261201061304.2825419-10-wusamuel@google.com
---
 kernel/time/alarmtimer.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index be8c3d8..82f5dd6 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -323,8 +323,10 @@ static int alarmtimer_resume(struct device *dev)
 	struct rtc_device *rtc;
=20
 	rtc =3D READ_ONCE(wakeup_ctl.rtc);
-	if (rtc)
+	if (rtc) {
 		rtc_timer_cancel(rtc, &wakeup_ctl.timer);
+		alarmtimer_keep_awake(dev, alarmtimer_get_next_delta(NULL, NULL));
+	}
 	return 0;
 }
=20
