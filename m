Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598456;
	b=niNU0X7hh620wsYfxDJZCn3TR7AMVjNu/V2IeOWYSSOgCmSys6Y1yftnub2keaGDOrc0
	 GirNVvtcQ1MZlKh3TEzJi8+3Fs+BdvKB0nBePMUmM6flHQ78LJQdZrlwOyv5Am9lh6HCf
	 EuvqL+KaDe5RXFJJ0Mwkm2o987UYOKZbQmpoXid6JMrM1w5FiO46GdJHEaO2A/1Vp6On+
	 3BHbWzAJxC4lzNt/UPZVLrHGycKO/uNLu81ytF3n4WeDClcV74GiJad1IOXXlYb0R85PI
	 1oN5AU15BpokUhfEZGuEssG0ofd0MfuOytKdfHABUj0Od7APJfwhc5Xb6xKcEdhZ/RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598456;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=+GF6rlrZHPS9GYq/t4A91GRSvguL9nxVOqAXgks/q5Q=;
	b=csnUxfUc/hSp+ZDPUXT667z6i94oGlcberHcuQo3LR6S9JO2AcWC1HSdPCT/SjySsCn1
	 1spLVxqNw/SX339GmlMlcMhfLwk06812Ds7TbcsGfVCSClR/W2bTXfsLoGnFHEIJ0OhFC
	 hQb25wh6SqDyUt/k5wBFpAKUQbvoUSy4tIeCL7mqo+zIBuITbF63+5qEwt6w7U32k6WGm
	 PcD4QiVR9WuAd+4V6HBJnfb3MSdaMzpbpfufFscmqAAyxH0ciqN0JCNiDRBW05T4c2vjR
	 RGwys6zvBEMh3jnzxVHY5z5840n0KJ4Q94UFS/aCGHKNtyEFp7kCOLC3M+wIO8VvADw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=t3dNMlGV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=WLCIsest;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4EC606A31F;
	Sun,  6 Dec 2026 23:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F4EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=t3dNMlGV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=WLCIsest
Date: Sun, 06 Dec 2026 23:07:31 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796598453;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+GF6rlrZHPS9GYq/t4A91GRSvguL9nxVOqAXgks/q5Q=;
	b=t3dNMlGVrMb0i+eDOHuRGcmgXh0Lo2A78+77j+Ydpt5FXLTu4GH0B+yrSniXKSo1w6StXE
	TulV5RVYOkQM+rWaQXxSe65SbB1LPexKDxRH5iJo0iZC7FVTOlR993JAWG4c7AEbdS0ryv
	MoWfW37cbE2OmCfSpoHhH+w591yD/2DhVux6GtavJ9kp1poyr66zy6X9Uhhwwuc0L3gq+m
	h7312ws3gSCoefOLjuaF2BBF8FYbzdarID4fzkHLN3IuOKT0pgowJfSREbsAHWc6hzsTFb
	CeS3pEL5nFQXr+2UUUS+2TVuKPgwgA9ei2VbyTbbm1a9eZAI+DqeyvoKlVXSYw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796598453;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+GF6rlrZHPS9GYq/t4A91GRSvguL9nxVOqAXgks/q5Q=;
	b=WLCIsestRzp8QxMDbK6DOZJC3agcZEWBFeOEZRwLfsSBVHDSyKH54AWCvdRFSYtiCJSK7f
	Q/RqM8Bn8ODXNwCA==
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
Message-ID: <179659845106.2286038.16020334348093606195.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     715a6fa575f5de9dc678d934f8f4678d40be0e05
Gitweb:        https://git.kernel.org/tip/715a6fa575f5de9dc678d934f8f4678d40b=
e0e05
Author:        Samuel Wu <wusamuel@google.com>
AuthorDate:    Mon, 30 Nov 2026 22:13:08 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 00:02:38 +01:00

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
index 91264fb..0326931 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -326,8 +326,10 @@ static int alarmtimer_resume(struct device *dev)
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
