Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601108;
	b=ptC7RO4xgZMDYccDWPzTz6KZItjHrFSJndl8nMlaEh7lq56+Cm4DDXRTCRln3ta3fuYB
	 QgJt4UojUkZhDfGW9HY5Y0Li83Lo8C6JdJZnOWxl8JDFpnTrur2jhou2SNumgvKMKq17K
	 tVY0X6pp4yoSFo9bm6UVNuwOiCZri5fUoAq1jl0RfoCcZdzfjq7nQbe6RXbJ+hj6Zi23l
	 C95RsJVzpUBAOqhU9g/t26vjCR2oxrAyVXRfuvJyF79OrKeKjFZ+ANTyL393UoscU8vv8
	 KEvHPcf+HToexDLKCbrmHaHaRZiNtWVMeT2LJMDrRn815iI7vmkqX+OKExscsoRQHEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601108;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=DWbb+kmqsOf9VtWGdkGgQi3nGOAy//Wbaoncw5EcXrs=;
	b=YldOxrDwzUtepyiAZ6Qnb62KuzmA8BPBAibgmP7PC7bSV551LBU+P9vwvkA1EkSCF3yJ
	 azXQetZvLhYtnvaH5WkOiFKLXMwaN+IbZLsrvg6GS3MtWcxuLM5fOXCrApOqQl6+E5nTU
	 +3+0M95Gw5HyyI268KPb4r87AopjOoaqPsjWq2tIKrXdbcFGSk3i7HwxTx3pA0fHD1pas
	 AoR7W/u/l8I2BzKBzWdW0AkZ3/jgVobW0sxchQknFyga/B8xQokKoNXMZi7BGLMAlcFW9
	 lqBO5Lmxl1NuW9rJdp6CuECAfV8jgGdsTzxABXHi9HonC71tyiGAFLXiwlWFQyLYL5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=03W3rqqI;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=EuCd3Vgo;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4D6606A31F;
	Sun,  6 Dec 2026 23:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=03W3rqqI;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=EuCd3Vgo
Date: Sun, 06 Dec 2026 23:51:43 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796601105;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DWbb+kmqsOf9VtWGdkGgQi3nGOAy//Wbaoncw5EcXrs=;
	b=03W3rqqIc1CFbTRkXBlyuIL39Zz2jNbw1tFz75P1gd947evN+3lxf2759bGfkmZX0siAP2
	154xioyKT6r4DInhbGfYbXeoZSo36ao4LDPr8c2VQH0teVPSIrnztWPVHr2P0zAeZle6vw
	AzJtIQvTIDAWhU/vpdR9dmLz3CIEgHyyLX+j863C+JKYRljKCX8URNlO0v5ZoGGY3ye38Y
	4raeUUsDIVIjif1dKTMLpuZZhFb2iXaNz0Z3YOQJH2hRLlRHb+Z13b5detD5EL4gjZUqov
	MMF1Md+r3aBpAFxQSNnhmLclTBkwSfUQ45nkTnDTvHE3As/LPCE2C4HsKijxjQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796601105;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DWbb+kmqsOf9VtWGdkGgQi3nGOAy//Wbaoncw5EcXrs=;
	b=EuCd3VgoEMbc6iwk/0AmEB2pU+dM3arMoPo6mOBB4tH9QF6+vw+hKJLW1yqAVWSeE74mpv
	PNWZeIaZ6Hfn/3CA==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh_=28Schneider_Electric=29?=
 <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] timekeeping: Drop the aux_tkd checks in
 aux_clock_set() and aux_clock_adj()
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To:
 <20261203-timekeeping-aux-conditionals-v1-2-e691a3889a80@linutronix.de>
References:
 <20261203-timekeeping-aux-conditionals-v1-2-e691a3889a80@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179660110360.2286038.5701376871085906344.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     180049f0866c8ccafbbfef17176c955bb2de7142
Gitweb:        https://git.kernel.org/tip/180049f0866c8ccafbbfef17176c955bb2d=
e7142
Author:        Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
AuthorDate:    Thu, 03 Dec 2026 16:12:52 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 00:48:42 +01:00

timekeeping: Drop the aux_tkd checks in aux_clock_set() and aux_clock_adj()

These functions can only be called for auxiliary clocks.
aux_tkd can therefore never be NULL.

Remove the pointless checks.

Signed-off-by: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261203-timekeeping-aux-conditionals-v1-2-e69=
1a3889a80@linutronix.de
---
 kernel/time/timekeeping.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 668ebb2..91d340c 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -3435,8 +3435,6 @@ static int aux_clock_set(const clockid_t id, const stru=
ct timespec64 *tnew)
=20
 	if (!timespec64_valid_settod(tnew))
 		return -EINVAL;
-	if (!aux_tkd)
-		return -ENODEV;
 	ret =3D security_settime64(tnew, NULL);
 	if (ret)
 		return ret;
@@ -3478,9 +3476,6 @@ static int aux_clock_adj(const clockid_t id, struct __k=
ernel_timex *txc)
 	struct tk_data *aux_tkd =3D aux_get_tk_data(id);
 	struct adjtimex_result result =3D { };
=20
-	if (!aux_tkd)
-		return -ENODEV;
-
 	/*
 	 * @result is ignored for now as there are neither hrtimers nor a
 	 * RTC related to auxiliary clocks for now.
