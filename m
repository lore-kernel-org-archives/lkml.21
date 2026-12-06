Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601117;
	b=BDz+DJMhQP2Q7fNeY2zQfQ3JiiW0KV2olBETtQkOzgJIlwHiEsP+3GWQvAhWxXXUvq+j
	 4OcXA8HSfkY0vRAPVO6gDm8/qqxeQ9bxTm24I7m3Q90OZ347qmKqeLmCgsnT6RiBeTSWP
	 pNFdn1atlqorFjo5gsf0el5e37iFX+WcdwResE3dJX9x0wwg2teC5TJAql0dfL7ZpkZX0
	 4rpGQNf/NxKboIMVcQ2gy7hGBFmHa4UPfw13/Rl5GRQvQeNvG8VsxTuTK/8BnLAY39RYk
	 Jp3KkM9n7t6hrW2DpWj05mpQewoKfWFi5XkYSwwQz/cYnE42qDaVpF945HWMO+adHrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601117;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=bAFOcMDG9Tkec+7RxrepDcuuE05S7FTtIc2NrKV3xSs=;
	b=niXRw3ZQrQ8jVcdKEexDxyRes2aDFA59sT5e708aky4N9wpSE2HZSAawwELSSqpAmAsM
	 uRBYb+afh5gpuFcip0Tdi64yDUi+LOx75iQehQREExauR75k8S9yuf2YjjmHc2qKbWqhf
	 a6pLp41aNewi8DKM/HQ6sqGE5BmFYy7by1a3BO+uUojmwJS2RJYOq2fIdUAHM56BhHULB
	 N/oldYQl4a8HoccQgEqgUfKvFspXAmdd5G7ywT/IN1toNBiRjHD1Lzew6s+DNFkfinFgr
	 j02bK8s8PJ4rVfO6kGtuwYQSR6HcEvlfqgmCeV7lClLUUeDELHPccldTtGRyJGdrTCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gOApL2B4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=t1EWZTNR;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD396606A693;
	Sun,  6 Dec 2026 23:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD396606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gOApL2B4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=t1EWZTNR
Date: Sun, 06 Dec 2026 23:51:52 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796601114;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bAFOcMDG9Tkec+7RxrepDcuuE05S7FTtIc2NrKV3xSs=;
	b=gOApL2B4zkyzqz0ueciIyW4jfJ2F4WDrgLmPWQ3OAhUwKvNOaqHPpyZfyj2v6PbiL1xKr0
	5BqUOTaf56KKgJDDm+attZFxClW6GcevoBFPMmqFLfK92KTcnGcw4GuYYgj9/OpFD4KkLO
	9NxGWL4/zX2SQOYcUNGlEJmgwCO6IAimniAK8OqFrtxu8cT74Dm9LEeSKCPZjKSZ6nDVBc
	mqz4UVHwA7ITrW7sOjd17KSBWx0j/q97JofQr8X9c/p7FPQG4/u9KrDlYkHTywS4LH67qu
	bgZJlaYb3DQkNKKKBYdB+2PNwl6AnhZIJUXtIovg6kAq7mv4KjRHf11mHpiHxQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796601114;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bAFOcMDG9Tkec+7RxrepDcuuE05S7FTtIc2NrKV3xSs=;
	b=t1EWZTNRpmxbXZB9HMpeNK9FeVDpfMS1PJ2xBcOAP4HWitYNHBrn29Xnfz4g2rIVw7uR2/
	FfSV1WSI74riK0Bg==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh_=28Schneider_Electric=29?=
 <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/core] timekeeping: Move timekeeper_is_core_tk() up in the file
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 John Stultz <jstultz@google.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To:
 <20261130-timekeeping-conditionals-v3-1-3f95edbfec4d@linutronix.de>
References:
 <20261130-timekeeping-conditionals-v3-1-3f95edbfec4d@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179660111262.2286038.17316650514800709458.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     85dd9eddb1bece44815e11c648400821a2c2e3b4
Gitweb:        https://git.kernel.org/tip/85dd9eddb1bece44815e11c648400821a2c=
2e3b4
Author:        Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
AuthorDate:    Mon, 30 Nov 2026 17:50:00 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 00:48:42 +01:00

timekeeping: Move timekeeper_is_core_tk() up in the file

New users are about to be introduced which require the definition
earlier in the file.

Move it.

Signed-off-by: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Acked-by: John Stultz <jstultz@google.com>
Link: https://patch.msgid.link/20261130-timekeeping-conditionals-v3-1-3f95edb=
fec4d@linutronix.de
---
 kernel/time/timekeeping.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 8a15119..5c6ee29 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -93,6 +93,11 @@ static inline void tk_update_aux_offs(struct timekeeper *t=
k, ktime_t offs)
 	tk->monotonic_to_aux =3D ktime_to_timespec64(offs);
 }
=20
+static inline bool timekeeper_is_core_tk(struct timekeeper *tk)
+{
+	return !IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS) || tk->id =3D=3D TIMEKEEPER_COR=
E;
+}
+
 /* flag for if timekeeping is suspended */
 int __read_mostly timekeeping_suspended;
=20
@@ -1825,11 +1830,6 @@ int do_settimeofday64(const struct timespec64 *ts)
 }
 EXPORT_SYMBOL(do_settimeofday64);
=20
-static inline bool timekeeper_is_core_tk(struct timekeeper *tk)
-{
-	return !IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS) || tk->id =3D=3D TIMEKEEPER_COR=
E;
-}
-
 /**
  * __timekeeping_inject_offset - Adds or subtracts from the current time.
  * @tkd:	Pointer to the timekeeper to modify
