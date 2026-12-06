Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601111;
	b=K4SkM8PqDI24H45f/brx0dxmROMH2788grTBgXBFeuD9+E4UbBUeFqGyePlXfCADNiar
	 vmXhu8+hYtB/x/ju8XqML4W5OzX5908VoOFo2UOfO/pyuGuiJ+6livP1CBqAC3tDar7Gq
	 Q6dT61h0sAzPIM6acFgkqS3KKP5WFqPpJnqnZ/mj2RH6rjZ7iTTg0/CCLwvd1pFM4otxm
	 6LW69HAxz0jU8U8f/rXwC+Rj5ANWsQjYLucaoqHNbfIlFlx3qDagfPDGGoWF4o7GvuxHY
	 Bd9kLAKKnCjKIO+6sRH5g8e5f2wCShMGtldtWaWBah7oL6f0Ypy5Pxjkfc4PTM9VP6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601111;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=uEwLz0snnU4JnzelPimKpdUTyFNnFwmJW3KqkBPu8fM=;
	b=oS5z88vLAFhdskEQdMup3I30IuevPLJLlOQDIvVnX6jJAi07rljMcoBIavEBBP9CHT/Z
	 cOFnNTbFKYJ+UU6SHBEjPQ7UwN1BH+bnfmkDqyB4LXs4CXSE4a0WXgPRZZ9oAtptL/hlL
	 ZkC+xdTfaKJEIwKSQfjrOJJyJQgC2D9IaDDyJQj4qKR4UjF5aoqyW+pfIEjigFVtkjT6k
	 Lssuf9pnFIOYAwXh/g6lbEMTan1xyG8BpEaoKze2E56ROoxRziMkR/J2Z1J9SbewRijlu
	 x7JxoC3J+JQA7V5V3URnbfohOU696VQeVHmLuITaGcdw3KrYA3HZQKYJPmfsoDBKrpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=V8lAbmLx;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BItpl67v;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABBF606A684;
	Sun,  6 Dec 2026 23:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BABBF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=V8lAbmLx;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BItpl67v
Date: Sun, 06 Dec 2026 23:51:46 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796601108;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uEwLz0snnU4JnzelPimKpdUTyFNnFwmJW3KqkBPu8fM=;
	b=V8lAbmLxUS639LuZutzUvBZIzcFYskqXZjrPw120PettNdJlYi8fVmIHvtP0NA6ABW1zcy
	TIJIXGf55mY+0phvkj4DHnBwC73hWprYpZMYd6p3D/1RfbTra2/YOUshMk2rQ0YejfzxuQ
	sGkRbX8hh55dlZKP9cW+Ryc+s6j4+8zyXXZnYMRIrWtw17FEmz16Dwo9gQfAQFTWR8FTIv
	/OBOxr8GnqP7HFCwv6hon/qOgewfGwv8gEE+BQPRs8QI6AkVAZFkLBG9bXFQgL7aomq2J0
	mwSYex4ZsREe2tPSbcFIAgFGIXcixn5bYIDNhbpCjPx0epfBN5zwNj6/fwe/Qw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796601108;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uEwLz0snnU4JnzelPimKpdUTyFNnFwmJW3KqkBPu8fM=;
	b=BItpl67vdbtKTHChrCtiyrlP/F0GLrqMU2i2/AP3oWifoJ4VbZnbHKmXhft4ue2m9IOfy4
	WG0AY/QwYa44fuAg==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh_=28Schneider_Electric=29?=
 <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/core] timekeeping: Introduce and use timekeeper_is_clock_valid()
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 John Stultz <jstultz@google.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To:
 <20261130-timekeeping-conditionals-v3-4-3f95edbfec4d@linutronix.de>
References:
 <20261130-timekeeping-conditionals-v3-4-3f95edbfec4d@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179660110682.2286038.9060860978081074533.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     777ebc89fd29f4469769ad17ccee3e8c9da5250d
Gitweb:        https://git.kernel.org/tip/777ebc89fd29f4469769ad17ccee3e8c9da=
5250d
Author:        Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
AuthorDate:    Mon, 30 Nov 2026 17:50:03 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 00:48:42 +01:00

timekeeping: Introduce and use timekeeper_is_clock_valid()

If CONFIG_POSIX_AUX_CLOCKS is disabled only the core timekeeper exists
which is always valid.

Introduce and use a helper function to avoid the runtime conditional
in this case.

Signed-off-by: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Acked-by: John Stultz <jstultz@google.com>
Link: https://patch.msgid.link/20261130-timekeeping-conditionals-v3-4-3f95edb=
fec4d@linutronix.de
---
 kernel/time/timekeeping.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 952683f..905b9dd 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -90,6 +90,11 @@ static inline bool timekeeper_is_core_tk(struct timekeeper=
 *tk)
 	return !IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS) || tk->id =3D=3D TIMEKEEPER_COR=
E;
 }
=20
+static inline bool timekeeper_is_clock_valid(const struct timekeeper *tk)
+{
+	return !IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS) || tk->clock_valid;
+}
+
 /* flag for if timekeeping is suspended */
 int __read_mostly timekeeping_suspended;
=20
@@ -1377,7 +1382,7 @@ void ktime_get_snapshot_id(clockid_t clock_id, struct s=
ystem_time_snapshot *syst
 		seq =3D read_seqcount_begin(&tkd->seq);
=20
 		/* Aux clocks can be invalid */
-		if (!tk->clock_valid)
+		if (!timekeeper_is_clock_valid(tk))
 			return;
=20
 		now =3D tk_clock_read_snapshot(&tk->tkr_mono, &chs);
@@ -3192,7 +3197,7 @@ static int __do_adjtimex(struct tk_data *tkd, struct __=
kernel_timex *txc,
=20
 	guard(raw_spinlock_irqsave)(&tkd->lock);
=20
-	if (!tks->clock_valid)
+	if (!timekeeper_is_clock_valid(tks))
 		return -ENODEV;
=20
 	if (txc->modes & ADJ_SETOFFSET) {
@@ -3332,7 +3337,7 @@ static void tk_aux_update_clocksource(void)
 		struct timekeeper *tks =3D &tkd->shadow_timekeeper;
=20
 		guard(raw_spinlock_irqsave)(&tkd->lock);
-		if (!tks->clock_valid)
+		if (!timekeeper_is_clock_valid(tks))
 			continue;
=20
 		timekeeping_forward_now(tks);
@@ -3351,7 +3356,7 @@ static void tk_aux_advance(void)
 		struct tk_data *aux_tkd =3D &timekeeper_data[id + TIMEKEEPER_AUX_FIRST];
=20
 		guard(raw_spinlock)(&aux_tkd->lock);
-		if (aux_tkd->shadow_timekeeper.clock_valid)
+		if (timekeeper_is_clock_valid(&aux_tkd->shadow_timekeeper))
 			__timekeeping_advance(aux_tkd, TK_ADV_TICK);
 	}
 }
@@ -3379,7 +3384,7 @@ bool ktime_get_aux(clockid_t id, ktime_t *kt)
 	aux_tk =3D &aux_tkd->timekeeper;
 	do {
 		seq =3D read_seqcount_begin(&aux_tkd->seq);
-		if (!aux_tk->clock_valid)
+		if (!timekeeper_is_clock_valid(aux_tk))
 			return false;
=20
 		base =3D ktime_add(aux_tk->tkr_mono.base, aux_tk->offs_aux);
@@ -3442,7 +3447,7 @@ static int aux_clock_set(const clockid_t id, const stru=
ct timespec64 *tnew)
 	aux_tks =3D &aux_tkd->shadow_timekeeper;
=20
 	guard(raw_spinlock_irq)(&aux_tkd->lock);
-	if (!aux_tks->clock_valid)
+	if (!timekeeper_is_clock_valid(aux_tks))
 		return -ENODEV;
=20
 	/* Forward the timekeeper base time */
