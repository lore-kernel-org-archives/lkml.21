Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051543;
	b=nAKpJQE+/1cm0yD6tIXzAEtYqxndO8iG66/8FoxgMSmoYb4x54rDKuH4ARGW1WNR3RhN
	 SSFDcGyED+llb7lZhyCELfmW+LV/k0Fq2Yw1vZzeRZmK4F1eJniGKA07gPVAYOtItoBXc
	 Te6M79UXLBmC2k6zoZkiv9aT9sNzt4ndRFg1DtjNuPJfptydiGQ7fQ0dURU9xkeCLghbw
	 ze39k08gZ8TGn9nbST3Sl7IbFND/wO91n58R4dVHMU+ip6y15ehg+m/xOPo4pGPMz6bcq
	 RFzGzlZ0tKUNl+k86DUz+MA0RJ++iV1Rd4PbxHwsM5/blQEsYmqDq2oWqjlxc+jSQ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051543;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=bIz8uqPEK5m6lh3ZUqfd2q831ybpD7hd2xQTNn1T2iA=;
	b=uplBxXygIDD4eH4PIcZj8lmfeYpYwIQvurCFGGc4zqHPdHiab/wClAvc1VZz0Z4NVrBz
	 qk5NPgxki0mBHupqp0kSdXvga5TaF4yud8Q7A/pgBl8NSpih1APjaApqTvuJ6PsINLeSK
	 xZXRx87TyBFEOxeK/YMAdDKYrKXxSpd+O8mYngRdvDwX0mT9WoSL0rQE/GQBREmp94Rfd
	 +BOWZ4637IkyFwpJZsmJEwOGcboMuTMHBnmKOhMY3Lfoi2SvQJevvM4mdW0ewWR80sk4K
	 dfchFQL0qFTE+kutEsHRVm79fZaM7Pj3nrBYbPyRHDfnbChx6LW8wtHyZYSgu+C/K/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RCRsnBMv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=n6SXWPPv;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EB7606A334;
	Mon, 30 Nov 2026 15:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79EB7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RCRsnBMv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=n6SXWPPv
Date: Mon, 30 Nov 2026 15:12:17 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796051539;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bIz8uqPEK5m6lh3ZUqfd2q831ybpD7hd2xQTNn1T2iA=;
	b=RCRsnBMvzslgdypHHs36ZaBOHKook244EZApKK88qcZsgT1cuxOV4yvePZwIIt9Bvozx+b
	P3wQR1F744P8p8mNPIuavUcn8MEvYlm8MsW6vhRMMwZJ2RvHWV/TFNNLdr/MeYvRUZ71sA
	g7pCiWVReJz6vAUwkTJIC23xsk/A2fS8VSlcmfDVQno/f58wnG6JrGQW0CLs5g7XuJ//Hf
	6a9gz1OmDDcpDZbrjBy1GpK0a7KsXI90oVc6bbQCwmJRjgoFxe0/GYxnhrm6rKWyeOWYRW
	arIn3VYxVXjG2dXOTsOLA2ku2jhUg3tNaKdpqw/7bIkpG7s/okydsbqcChyHNg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796051539;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bIz8uqPEK5m6lh3ZUqfd2q831ybpD7hd2xQTNn1T2iA=;
	b=n6SXWPPv9GBaqDQTT+sCyMjBGqQ/FmYhTDEzTTtNtX/vdyLltLtbFRVW4RzqczrMS8rzmr
	SimfqlATjYLfXOBQ==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] alarmtimer: Initialize the device wakeup after the
 RTC device was chosen
Cc: Thomas Gleixner <tglx@kernel.org>, linux@weissschuh.net, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261110-alarmtimer-wakeup-v1-1-af4269645dec@weissschuh.net>
References: <20261110-alarmtimer-wakeup-v1-1-af4269645dec@weissschuh.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179605153763.1190409.2726880666463695824.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     cef1829ad349333a2fe847f6fba9d9b3aa8f33da
Gitweb:        https://git.kernel.org/tip/cef1829ad349333a2fe847f6fba9d9b3aa8=
f33da
Author:        Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
AuthorDate:    Tue, 10 Nov 2026 12:25:20=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 16:08:41 +01:00

alarmtimer: Initialize the device wakeup after the RTC device was chosen

Currently device_init_wakeup() is called before try_module_get().
If try_module_get() fails the wakeup enablement has been pointless.

Only call device_init_wakeup() after the device has been chosen as RTC
device definitively.

Suggested-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://lore.kernel.org/lkml/878q31vl8g.ffs@fw13/
Link: https://patch.msgid.link/20261110-alarmtimer-wakeup-v1-1-af4269645dec@w=
eissschuh.net
---
 kernel/time/alarmtimer.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index ecf8c89..da6b302 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -91,13 +91,12 @@ static int alarmtimer_rtc_add_device(struct device *dev)
 	if (IS_ERR(pdev))
 		return PTR_ERR(pdev);
=20
-	device_init_wakeup(&pdev->dev, true);
-
 	if (!try_module_get(rtc->owner)) {
 		platform_device_unregister(pdev);
 		return -1;
 	}
=20
+	device_init_wakeup(&pdev->dev, true);
 	WRITE_ONCE(rtcdev, rtc);
 	/* Hold a reference so it doesn't go away */
 	get_device(dev);
