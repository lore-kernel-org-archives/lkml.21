Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601114;
	b=L4VdPK1gjB5oYfggNzfBwTeN9VClXG4c3fpiZWb/uGanKKDQaXv1EyYO79iJE6UvXpq5
	 2QXAZEd6ijsDmEPfvbM8KM0T9DMOndJe5uwJs9xOU243gIVHmZX31/dclQ4eVX2b8sVBz
	 bJtSG3j3P8+sH/RlBVpvdtB379faYC92OKQ9tYQpRLtzne4LLtAg+JE4Y9YBonMcmGvCL
	 Y7tuyFG+UIA6sB51zbciZDvZJEHwtANfywuoVCdqHAXoW+pk7POry9g9BNdwohtxZ7xkD
	 OPFdDT26i5dT5zm1tKxYX7NhJQ15QXnFn+k4ct9Cjqd+soxOy86EnhVpTCAxgvWPC3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601114;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=4dA+TNSOx+P2om222nMME5B7/mqvq6WnyfiOIAu/S0E=;
	b=o0Xojq4RdsQ2y2hXmc3cd3dpaKbUVnzPOkHEj/yukOV/yOlD6drkB4ur46Dpn0q/39Eg
	 9iSGglK+KY3HtK4sdvT4GEeTd7sfiWbMs+Z7YbfJrcfb1mKPejGevLSGsjyGoQUoQCFkG
	 +5mZkh3MhllObs38s07zBSGml/kXzyokZaV0SMf2pNqviqRGDFpe7g/qzCEoT90tCC4Vg
	 G09aZGFS5wSjUyZ3xSEjjFElVNS31Z6H4cpfdoPV5sxrBKzcVuDRC2VML8xe6ab0PfzMU
	 wrEDrBVwNMqdzQ6HjWdZEE3bZNetixxagu86IzHcv1IloBsed8a+Rvtfq6KGuTxhKYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KhCaSDoL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ID+Il9ES;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AB5606A6A0;
	Sun,  6 Dec 2026 23:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AB5606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KhCaSDoL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ID+Il9ES
Date: Sun, 06 Dec 2026 23:51:50 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796601112;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4dA+TNSOx+P2om222nMME5B7/mqvq6WnyfiOIAu/S0E=;
	b=KhCaSDoL1EHdPMXimVE0cQEZj8DQT/N6ksw07/X/xjOYpljutYfg3AiyHeDuDyuJeNceOs
	e2k8G/rI8Lvq2Umi6iOKOE+ZdCPs3shrZsAKxCnptg2KoThuWfQ603lnZU9gNHTOEGi6gu
	gZE2BpxxV8lqx5gJpUWvmCgU/B/7+Msd7z/svGWBQKQt4j77m4oUV7ttJYqL8UaSzwW6yO
	ec+msRZeXJRr1sbcgGjIoF1GWXPHosEu4qfzm+qPN/uACpqBCgJikLuaZNC9HeghOpHRb0
	Bot4psaYqJ/Syk2/CsY7F/NPzuIjqDAauId79NKSAJBTF7brkmG5ZyO5JtOCPw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796601112;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4dA+TNSOx+P2om222nMME5B7/mqvq6WnyfiOIAu/S0E=;
	b=ID+Il9ESzWeRW3r71RdwHsoWbSNHrrm+mPzz/J9bRrDdjMlJsPoO8HLscgOXhNmmIr0k7q
	ii1bezUON4S27CBQ==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh_=28Schneider_Electric=29?=
 <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] timekeeping: Use timekeeper_is_core_tk() in
 timekeeping_update_on_shadow()
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 John Stultz <jstultz@google.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To:
 <20261130-timekeeping-conditionals-v3-2-3f95edbfec4d@linutronix.de>
References:
 <20261130-timekeeping-conditionals-v3-2-3f95edbfec4d@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179660111040.2286038.6567909592495115901.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     4ea2cdc047462c3c44d279173877220edcbcda33
Gitweb:        https://git.kernel.org/tip/4ea2cdc047462c3c44d279173877220edcb=
cda33
Author:        Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
AuthorDate:    Mon, 30 Nov 2026 17:50:01 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 00:48:42 +01:00

timekeeping: Use timekeeper_is_core_tk() in timekeeping_update_on_shadow()

If CONFIG_POSIX_AUX_CLOCKS is disabled, the timekeeper is known to be
the core timekeeper.

Use the helper to avoid the conditional at runtime in this case.

Signed-off-by: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Acked-by: John Stultz <jstultz@google.com>
Link: https://patch.msgid.link/20261130-timekeeping-conditionals-v3-2-3f95edb=
fec4d@linutronix.de
---
 kernel/time/timekeeping.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 5c6ee29..bad9d9c 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -871,7 +871,7 @@ static void timekeeping_update_from_shadow(struct tk_data=
 *tkd, unsigned int act
 	tk_update_ktime_data(tk);
 	tk->tkr_mono.base_real =3D tk->tkr_mono.base + tk->offs_real;
=20
-	if (tk->id =3D=3D TIMEKEEPER_CORE) {
+	if (timekeeper_is_core_tk(tk)) {
 		tk_update_ns_to_cyc(tk, &tkd->timekeeper);
 		update_vsyscall(tk);
 		update_pvclock_gtod(tk, action & TK_CLOCK_WAS_SET);
