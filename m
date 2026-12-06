Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583589;
	b=M+JXAIZdI6ljsqlImgp7QlALlwg1y86fqfuDHn2R5Vunhm7gim44L31qgBZmFTu0SreH
	 VIXW+z4IidCSi4YR0lPGi3/hkNieQF56Z4SXUJMIQNVwYdOF3XVw0pzT/m0DUxCiEEozP
	 tvBQR/HSVy5BdCyuhFn96BbhZyrEccOCWcJjUgjyTOE1qNNUGfn+t+3dfRDrkPOZ5XRLY
	 ufaW1EJhFkyrshTvL98eqwE1JxFF3j5aylP3ar8ScY4x5fzAj0nE3XIKWk5AQ7W844Exw
	 5gy+M9YhYcQVNXKBV8XHSDrU45NxLZYkEr6j/Vz49wEjjhfNe487FuRCNR0ytoyX24w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583589;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Tioi3EpE9CYwKyPTKNNFS8OwvvdxH9cxDu5kyCxGde4=;
	b=dgpcIO9paX8X9bOMO4wo3RoARQS4KcvITvAamMN2k11L94oA7GPrZdsraxsTgPJ/aquu
	 ibaOoq3Y+DmjRXgXas2BJIj01ZiPnuGuiqGiO/5+xJAF0CvkUw67YITOpcFleidW35WRG
	 Iabco08pTVUQs1YSmjbURbUJePF8sIST9e+MhL4/vIKiusXWd4mwSPcxyIA+1S+w7EeW1
	 h+tfwZNtU5aIkDm7r1Ns6yTfnN5l8Asa6jx/mWapXkDQP8U+6DO9woZmjz/syLvageXay
	 MxSE0jvy7MmF585B45ou6B1J3jAeDB0kfk70rcwevwpWdbknmUrZ7yiSjiIqR+4RRbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="v8h4j/nE";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=eVMPeXYo;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D86606A31F;
	Sun,  6 Dec 2026 18:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8D86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=v8h4j/nE;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=eVMPeXYo
Date: Sun, 06 Dec 2026 18:59:44 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583586;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Tioi3EpE9CYwKyPTKNNFS8OwvvdxH9cxDu5kyCxGde4=;
	b=v8h4j/nEYQvBGHjPQpATN35uPp2jGDhI48wMKuZBjPvg4UVWJNubzGNzWJawDd3v9ezIvj
	pSEth/4HpEaW1OtBwGKzOOvyNXBa1NrHo+b9VbYJ5gVWnecguAaPwCkjNIMhU9ho0fBY9N
	xx8hRpZ2iPTkBR9KmUfi6+kABXzwfP4brZ3DjzH41AA1QmrmPR69kJltzJo84eLk8d5+jV
	ittFq/get08S3xuOgkuYrDaSulYMO2erRgT5k8c3nPVHPoUeNh06g/JoYPApqLK9eXVAGu
	x2xZI4BZlM9mvVFb+W9p2LdgsorXJe6A+Tt+iVCmsHB8Yx1mSbIAU+ZYoZUfAw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583586;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Tioi3EpE9CYwKyPTKNNFS8OwvvdxH9cxDu5kyCxGde4=;
	b=eVMPeXYoepB8bKT3HqAOy4Q16KKgczL/rqCeJ+qQypKMmpHWgcg+CTyxXN55WonGX8BdOz
	suIJyJBPfydXhACw==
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
Message-ID: <179658358464.2286038.11454958774362048789.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     cf991ba56293172546a929eac2ce2a40d80975b4
Gitweb:        https://git.kernel.org/tip/cf991ba56293172546a929eac2ce2a40d80=
975b4
Author:        Samuel Wu <wusamuel@google.com>
AuthorDate:    Mon, 30 Nov 2026 22:13:08 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 19:54:59 +01:00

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
index 7b5491b..02cba70 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -327,8 +327,10 @@ static int alarmtimer_resume(struct device *dev)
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
