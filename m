Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311006;
	b=HEGlmpevDATOzLtxshpC5r48WXoim9IjUIZM7KXmD9jQRpjz36i7YNAFmmJJmQDiEcNM
	 jhBk/DkzgI7xMh4AthYKvy4HHr22MSWI+YIu0tMfF9YawcxRJUSHJzbk2X0N6cHm3OhwB
	 VMsAwJaUpatYU02ngmDdEPrWSEuGbVjcY+wKc24NuGZlzot2vBN5r904hDd+GQPv8YPvp
	 mFVwOa9B0FDjozynF6pEXszWgrqQri90A1V3AwwYiTF9ByxlLdRI98MPJOZiFp0KuvPt4
	 yk7KTaLa1YTo4bo3ph+aH52Tnbb95LkEMHQ1gGnpN8Cam9e/kCIIEEgfc0ns0hW1/PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311006;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=C+qimEga0Cb7rJz5y4ttda4YDaGbOwGxHDiOBD5Z+yc=;
	b=rCxY04DJEX4lySYg82szrtY7d9HdJquyS/6VftwuH7qLHk5iY2prqra0BKOyNrMDFVST
	 +gQiLTaxKDwCr4L6i7vsNquL0QBLjtxxxdii8rL7m8kOZhuuSmyEQiaBWoFuHesjVFjS7
	 NsIuFmaWQhm50svTcXEwzdQ2TqCBnxyFoSqI8ucQtaNwlo4lSOR5tSeGnZ2D+iGZFX2qC
	 EI/60286f+bBbaSwAdpstEcb/wzYXHfQFqKtA79HDge7SstWrmaJ3van/7JsKvW0o33Vq
	 S5MmkNcyZXCRn61QtDBLzZrRbsIr5meKxff+JipdWjn8kbYAgrwSUs3y2yCVRIEtV8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zgMTCVf0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="de/RV/en";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A070F606A335
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A070F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zgMTCVf0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=de/RV/en
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796311004;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C+qimEga0Cb7rJz5y4ttda4YDaGbOwGxHDiOBD5Z+yc=;
	b=zgMTCVf0F9ZvV/W62huf3/ZqUbhd3g9oxyjrDxzT/ytfVa8OAXT3EjJzJbFt/TnUXosmuO
	eCscCYAVCpWy82OxpM33eiVXhCNoTAkr44WrobDbqrP0En2POPHac8ejqaJ2W7Vd2Mj0MX
	5gOvcHUYKSL4YQfeIadUY8MSzDHSNdpUW4r8vk0H4NVIqD6TZUJnrgSiGAP5lb4RdFb8ns
	+8JYKPK0gHDK6hpHnK81AFXSL1pJslEIlaRAp8ojepRfIPexYDEG7qseVOdmImCA90+twz
	9Hw1c5xCP63RmbEcu+wFAdjXA3pdkmwrgj4up7TeuGYLnfrQx6kvM3DwBGBBwg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796311004;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C+qimEga0Cb7rJz5y4ttda4YDaGbOwGxHDiOBD5Z+yc=;
	b=de/RV/enZF2/TXx9/kzDBk+/9rwVf6JELGrwfUUhVPGbbiHpcWIL+RLkbiq+n/GBH9tKqv
	15LbX8XetuF6l2AA==
Date: Thu, 03 Dec 2026 16:12:52 +0100
Subject: [PATCH 2/2] timekeeping: Drop the aux_tkd checks in
 aux_clock_set() and aux_clock_adj()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-timekeeping-aux-conditionals-v1-2-e691a3889a80@linutronix.de>
References: <20261203-timekeeping-aux-conditionals-v1-0-e691a3889a80@linutronix.de>
In-Reply-To: <20261203-timekeeping-aux-conditionals-v1-0-e691a3889a80@linutronix.de>
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796310997; l=1105;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=bPjzqoukIIGeHUK4YCv/jfQllfDFWVDWBuTgUN7JO3g=;
 b=OXXTRYUDgWN1WIz0ccWL8G51YrrNt3L0o2vjtkWhaS8V3fO35So2DFqBbX8I3eov+xf+xKUPH
 Uoono195gmMBIk3JFT0ATQIVxt52BokU4G1O0lnbkuReNvbQZl7emPF
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

These functions can only be called for auxiliary clocks.
aux_tkd can therefore never be NULL.

Remove the pointless checks.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/timekeeping.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index c3a87e434718..65753a890c33 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -3234,8 +3234,6 @@ static int aux_clock_set(const clockid_t id, const struct timespec64 *tnew)
 
 	if (!timespec64_valid_settod(tnew))
 		return -EINVAL;
-	if (!aux_tkd)
-		return -ENODEV;
 	ret = security_settime64(tnew, NULL);
 	if (ret)
 		return ret;
@@ -3277,9 +3275,6 @@ static int aux_clock_adj(const clockid_t id, struct __kernel_timex *txc)
 	struct tk_data *aux_tkd = aux_get_tk_data(id);
 	struct adjtimex_result result = { };
 
-	if (!aux_tkd)
-		return -ENODEV;
-
 	/*
 	 * @result is ignored for now as there are neither hrtimers nor a
 	 * RTC related to auxiliary clocks for now.

-- 
2.56.1

