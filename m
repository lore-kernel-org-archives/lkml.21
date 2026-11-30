Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070491;
	b=XKDY0Hz3gbWYepNTcIIpYGzDg/AKtAesL7fq95xt8I7W2sMQFNEiOINvBx9xOSuFp7v5
	 R0Ycm3N9f3pnP0bJyxfoEJy04oARRpm9nqZcNbVM7Y27klYhLczK39VMfvDB6aSQt76ep
	 9mGT+lD26R1EstbFHrpM/4C6lp4NayACoAirYHjbDk2ySJ7649OS99R1mB2ZmyL8CF8C8
	 lwzps/elMdbEHVKYt4jyfnTxVrRAuUCG+05T7Orwm210rg1/WeQwO6mAbBVwYvCaOQayp
	 d4oCdcsDYzKpmFETGQnLvIUEvrcQcOiTbS0mN6jkE8zVJrpstMzVRj58imtBGwt3erw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070491;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=cG+SOO7G567gsRj+q7PFd7jGdvQ0QjVsIJhJ02Kjh/g=;
	b=Blw1tz8xODfHL9j7VfjzqshwAohqvCrK9b/Re/jx3A6xdAV1wbDTdzD0+ad7IwLgEQc4
	 IWpYftFDjvJdSipJYv1AGG7q/K2LOaD32cRqslgf6MNSUNiRoSHWKpM4oW797yQejvkRm
	 nSllEkCGNScADLUp13RSneiYzbESnNeDmCvMV0QkaD4iX14fN9xDsLEpYvHyjYaPV1hVH
	 bINcBlHzYRbVHmxq222s4Fcd67tl8XStcARe0Agj2K+LAh8UOnzhNPu7Ko/8eUoTaqY8N
	 rxQOvtiyxxN8smQORooJUpCQAYQRzY8B8Vj5LlymMreu8/A0DDZb50HGNUYmnoxZn3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rlqcogmT;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Th1MAjI5;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87611606A31A;
	Mon, 30 Nov 2026 20:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87611606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rlqcogmT;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Th1MAjI5
Date: Mon, 30 Nov 2026 20:28:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796070488;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cG+SOO7G567gsRj+q7PFd7jGdvQ0QjVsIJhJ02Kjh/g=;
	b=rlqcogmTdiGA4rpdx4TsYIlfw6nZz/hHhhhHG6mH+IeqZuEnqEt5hSdsJAYeNeKXYRlt2T
	pAIKUCPV36MHxXa3drrbADUhw82uy+LfsQCZUSz5UXrFmCAo5L1w8AULQvNHq6dEx9fEA1
	X/CFLI8BA8zGfXo9ygB/F13g8lDWaHCIV6H82lI9UTb0RgtRo7+dlm6kK5MuZC+CFOYNvf
	PfLLp3zuWGTRgRtcUtPBAy043oXRFZ22uvi2O+mD1cC5cM0Yg5iIdGSrP3RW/btXmDs50v
	1LZn2o++qn3LJpR8GRO/4jspAbEz+a9KxNxs26gkzz2t+E8u6ttE06V+7Cevfg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796070488;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cG+SOO7G567gsRj+q7PFd7jGdvQ0QjVsIJhJ02Kjh/g=;
	b=Th1MAjI5IbYxg6tiu9Uawjt2u/yV9uJE6Kpfo50gps4K/xgkTJE9FpppbsbKI6XXXqrskH
	ZZpzFvsCMS/Pg1Bw==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/vdso] vdso/gettimeofday: Add support for CLOCK_REALTIME_ALARM
Cc: linux@weissschuh.net, Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261110-vdso-alarm-clocks-v3-4-8f3c0c5b5a11@weissschuh.net>
References: <20261110-vdso-alarm-clocks-v3-4-8f3c0c5b5a11@weissschuh.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179607048649.1190409.3314786962050321827.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     c18138e0f879f98b30de2e6e1ffa916d28630c0a
Gitweb:        https://git.kernel.org/tip/c18138e0f879f98b30de2e6e1ffa916d286=
30c0a
Author:        Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
AuthorDate:    Tue, 10 Nov 2026 13:19:35=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 18:05:19 +01:00

vdso/gettimeofday: Add support for CLOCK_REALTIME_ALARM

CLOCK_REALTIME_ALARM behaves exactly as CLOCK_REALTIME as far as the
vDSO is concerned. The vDSO library can handle it automatically
correctly. Only the basetime needs to be maintained during the tick.

Reuse the CLOCK_REALTIME basetime for CLOCK_REALTIME_ALARM and update
the userspace hres clock mask to include CLOCK_REALTIME_ALARM.

Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261110-vdso-alarm-clocks-v3-4-8f3c0c5b5a11@w=
eissschuh.net
---
 include/vdso/datapage.h | 3 ++-
 kernel/time/vsyscall.c  | 4 ++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/vdso/datapage.h b/include/vdso/datapage.h
index 98084b4..07aa420 100644
--- a/include/vdso/datapage.h
+++ b/include/vdso/datapage.h
@@ -40,7 +40,8 @@ struct vdso_arch_data {
 			 BIT(CLOCK_MONOTONIC_COARSE))
 #define VDSO_RAW	(BIT(CLOCK_MONOTONIC_RAW))
 #define VDSO_AUX	__GENMASK(CLOCK_AUX_LAST, CLOCK_AUX)
-#define VDSO_ALARM	BIT(CLOCK_BOOTTIME_ALARM)
+#define VDSO_ALARM	(BIT(CLOCK_BOOTTIME_ALARM)	| \
+			 BIT(CLOCK_REALTIME_ALARM))
=20
 /**
  * struct vdso_timestamp - basetime per clock_id
diff --git a/kernel/time/vsyscall.c b/kernel/time/vsyscall.c
index 4231b04..2125c46 100644
--- a/kernel/time/vsyscall.c
+++ b/kernel/time/vsyscall.c
@@ -81,6 +81,10 @@ static inline void update_vdso_time_data(struct vdso_time_=
data *vdata, struct ti
 	vdso_ts		=3D &vdata->hres_coarse.basetime[CLOCK_TAI];
 	vdso_ts->sec	=3D tk->xtime_sec + (s64)tk->tai_offset;
 	vdso_ts->nsec	=3D tk->tkr_mono.xtime_nsec;
+
+	/* CLOCK_REALTIME_ALARM, copy of CLOCK_REALTIME */
+	vdso_ts		=3D &vdata->hres_coarse.basetime[CLOCK_REALTIME_ALARM];
+	*vdso_ts	=3D vdata->hres_coarse.basetime[CLOCK_REALTIME];
 }
=20
 void update_vsyscall(struct timekeeper *tk)
