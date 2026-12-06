Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583613;
	b=QWfEjXJ7OW47bl8u5hiANtUSZbeprSWCgn+GQT3mpXjhBRtkHMja9fJr61ZSOii/grDF
	 627pGN7TPWkNJir/Lml1npr4gmJQETrZR+O8/vWlFjsL/CzXpmyKcXI0GAI3Rwy7ptfP0
	 gySyhjOMj/XDkdEwmGW0YOU5AzX1zKybHnnQ2G/AIapTFZjbmkFZ+SKDNVc6PYt4TNVqs
	 muPo0cBcWTXIV7r0m/rKvj37pwV9ybaBWE9pL9cw3Iu/PVx8759aV5ygZv1msFB9+Bvd/
	 GT3Bq6Qef9D+yZTU3jhHFVh5gpldnJh//VeDqs51kAFjooUZY3rGdFWtEXhZQLawHQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583613;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=QCRZqwGbOG0Y0YNC/PCruOQ48JDuBwCvdxPuE7JUgOA=;
	b=NcsUhYo1Kwr+G2mRvdSqGgVjjb7jmfmjE/OJwjvpdKYXCWvI5FIwvpOlrgOFfKjXUjQl
	 HP7lbJAnEjUCE3cPMseuZXUV6j/yMkCZiNl3crtBMbfJtBxPLVv1vogGZfRqcpdM7Kzv3
	 S/J6/G8RkP2WM27JgQF5E2d/hU9QWX3AUUHsrduvo3ZlX1lz1CuDwDaWgNid2Ju+s7KJD
	 mBNV6abvYLKtJwJ6uosZogBKEdCuvD8/GTPDgwuDHkZed5LjB6cDj4FIkcYmwTS5GkRYm
	 uj9ckq/gPy1GzDLxKHhCoCdlMygzzshKHDxmoDJZSwruGoHcQ00f0ZF6EHEpH0yeElg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZB2Hg77g;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lnXYQ69O;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F99606A691;
	Sun,  6 Dec 2026 19:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2F99606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZB2Hg77g;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lnXYQ69O
Date: Sun, 06 Dec 2026 19:00:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583609;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QCRZqwGbOG0Y0YNC/PCruOQ48JDuBwCvdxPuE7JUgOA=;
	b=ZB2Hg77g8kLSl0DB4PhCR6X9fzAEiIAi525T+w5Gfdf2O8f9NnaJsnheToBKOyClAZCXoO
	Vo6iT0sFsDJpsLv2BOmk3PJjVWc3VLb4MYgieXJ8bPEaW+vA4GhyEhtNtwaSH78NqkPlPS
	Z4AsNGG8JIySj2QPml9uXBOXBiEyT05Gc+HPxyNqaN+AOHr9i88BE+iuTP4NY8fSof1rXm
	oAs1eYDWuzcjSQd2DUc5V2/7MiXFFRyKooh7QuFS1mp/6jFqnhrGFubqR+Tc0nPnYbhN/W
	v54+r68n+H1qky5xM1M2qYndQ0dvh7+LeIe4DjKgINXBoH6GYCp6wjMSBVDXTA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583609;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QCRZqwGbOG0Y0YNC/PCruOQ48JDuBwCvdxPuE7JUgOA=;
	b=lnXYQ69OMwAQfK4/v7aTbVT/ycT2BppHkQxrNfXqkfwGg76pO9t7Sy/ojYenKHX35BwsHQ
	xvnVKeDFyKIQRqCw==
From: "tip-bot2 for David Woodhouse" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] timekeeping: Bound idle sleep while a phase slew
 is in flight
Cc: David Woodhouse <dwmw@amazon.co.uk>, Thomas Gleixner <tglx@kernel.org>,
 Yuan Wang <yuan1.wang@intel.com>, John Stultz <jstultz@google.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261106030856.2538039-4-dwmw2@infradead.org>
References: <20261106030856.2538039-4-dwmw2@infradead.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179658360744.2286038.13036427631278748499.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     f73bc4b6084d01dec35f51f81f9d3763d774fea8
Gitweb:        https://git.kernel.org/tip/f73bc4b6084d01dec35f51f81f9d3763d77=
4fea8
Author:        David Woodhouse <dwmw@amazon.co.uk>
AuthorDate:    Thu, 05 Nov 2026 19:08:52 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:07:38 +01:00

timekeeping: Bound idle sleep while a phase slew is in flight

Phase offset for adjtime() can be delivered at a rate of 500=C2=B5s/s, and
for STA_PPSTIME potentially even more. The skew is recalculated in
second_overflow() each second, and if that's missed in a tickless
kernel, the skew continues to be applied for the whole of the idle
period. While skew is active, clamp timekeeping_max_deferment() to the
top of the current second to avoid the overshoot.

The bound is only evaluated when a CPU stops its tick, so it helps only
if some CPU does that after the slew starts. If the do_timer duty is
vacant and its last holder is already sleeping on a timer programmed
before the slew began, nothing enforces the wakeup until an unrelated
interrupt arrives. Claim the vacant duty for the CPU performing the
adjtimex() call, exactly as if its tick had fired: when it next stops
its tick it becomes the duty-last CPU and applies the bound.

Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Yuan Wang <yuan1.wang@intel.com>
Acked-by: John Stultz <jstultz@google.com>
Link: https://patch.msgid.link/20261106030856.2538039-4-dwmw2@infradead.org
---
 kernel/time/tick-internal.h | 18 +++++++++++++++-
 kernel/time/timekeeping.c   | 44 ++++++++++++++++++++++++++++++++++--
 2 files changed, 60 insertions(+), 2 deletions(-)

diff --git a/kernel/time/tick-internal.h b/kernel/time/tick-internal.h
index 65680db..9328582 100644
--- a/kernel/time/tick-internal.h
+++ b/kernel/time/tick-internal.h
@@ -23,6 +23,23 @@ DECLARE_PER_CPU(struct tick_device, tick_cpu_device);
 extern ktime_t tick_next_period;
 extern int tick_do_timer_cpu __read_mostly;
=20
+/*
+ * The bound on idle sleep imposed by timekeeping_max_deferment() is only
+ * evaluated by the do_timer duty CPU (or its last holder) when it stops
+ * its tick. If the duty is vacant and its last holder is already asleep
+ * on a timer programmed before the bound became necessary, nothing will
+ * honour it. Claim the vacant duty for the current CPU, exactly as if
+ * its tick had fired: when it next stops its tick, it becomes the
+ * duty-last CPU and applies the bound. Racing with a real tick taking
+ * the duty is benign, as in tick_sched_do_timer().
+ */
+static inline void tick_nohz_claim_do_timer(void)
+{
+	if (IS_ENABLED(CONFIG_NO_HZ_COMMON) && !tick_nohz_full_enabled() &&
+	    READ_ONCE(tick_do_timer_cpu) =3D=3D TICK_DO_TIMER_NONE)
+		WRITE_ONCE(tick_do_timer_cpu, smp_processor_id());
+}
+
 extern void tick_setup_periodic(struct clock_event_device *dev, int broadcas=
t);
 extern void tick_handle_periodic(struct clock_event_device *dev);
 extern void tick_check_new_device(struct clock_event_device *dev);
@@ -101,6 +118,7 @@ static inline void tick_set_periodic_handler(struct clock=
_event_device *dev, int
 #else /* !GENERIC_CLOCKEVENTS: */
 static inline void tick_suspend(void) { }
 static inline void tick_resume(void) { }
+static inline void tick_nohz_claim_do_timer(void) { }
 #endif /* !GENERIC_CLOCKEVENTS */
=20
 /* Oneshot related functions */
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index be44700..75ca496 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -1984,6 +1984,21 @@ u64 timekeeping_max_deferment(void)
=20
 		ret =3D tk->tkr_mono.clock->max_idle_ns;
=20
+		/*
+		 * Skew introduced for phase offset is intended to be
+		 * recalculated each second. Ensure a tickless kernel
+		 * wakes up for that and does not overshoot, while skew
+		 * is being applied.
+		 */
+		if (abs(tk->skew_delta) > 1) {
+			u64 nsec_in_sec =3D tk->tkr_mono.xtime_nsec >>
+					  tk->tkr_mono.shift;
+			u64 remaining =3D NSEC_PER_SEC - min_t(u64, nsec_in_sec,
+							     NSEC_PER_SEC);
+
+			ret =3D min_t(u64, ret, max_t(u64, remaining, TICK_NSEC));
+		}
+
 	} while (read_seqcount_retry(&tk_core.seq, seq));
=20
 	return ret;
@@ -3076,9 +3091,34 @@ static int __do_adjtimex(struct tk_data *tkd, struct _=
_kernel_timex *txc,
 		tk_update_leap_state_all(tkd);
 	}
=20
-	/* Update the multiplier immediately if frequency was set directly */
-	if (txc->modes & (ADJ_FREQUENCY | ADJ_TICK))
+	/*
+	 * Update the multiplier immediately if the frequency was set
+	 * directly, and refresh the cached skew_delta for anything
+	 * which may have changed the skew rate =E2=80=94 mirroring the
+	 * condition in process_adjtimex_modes() =E2=80=94 so that it bounds
+	 * idle sleep while the slew is in flight.
+	 *
+	 * In the old-style ADJ_ADJTIME form the mode bits mean
+	 * different things (ADJ_OFFSET_READONLY aliases ADJ_NANO);
+	 * only the write form of adjtime() starts a slew.
+	 *
+	 * Also claim the do_timer duty if it is vacant, so that the
+	 * deferment bound is honoured even if every other CPU is
+	 * already sleeping on a timer programmed before the slew
+	 * began (not for the aux clocks, which are not bounded).
+	 */
+	if (txc->modes & ADJ_ADJTIME) {
+		if (!(txc->modes & ADJ_OFFSET_READONLY)) {
+			if (!aux_clock)
+				tick_nohz_claim_do_timer();
+			result->clock_set |=3D __timekeeping_advance(tkd, TK_ADV_FREQ);
+		}
+	} else if (txc->modes & (ADJ_FREQUENCY | ADJ_TICK | ADJ_OFFSET |
+				 ADJ_TIMECONST | ADJ_STATUS)) {
+		if (!aux_clock)
+			tick_nohz_claim_do_timer();
 		result->clock_set |=3D __timekeeping_advance(tkd, TK_ADV_FREQ);
+	}
=20
 	return ret;
 }
