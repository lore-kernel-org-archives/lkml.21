Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583614;
	b=I9dxRzBpjhW+UnLYUqH5z6EWC3bjnzZE+Le36S4VwOVR78vM35twuMkB8LMrDUsXDsY4
	 zGotjrZi+1Q+lJT4nrOhsrBR3r0lmEDCWnvDNsASGZRxmN4sajvUFj5MIhoY/kUjgNfEN
	 rduUS2KZWbJaK+nGMYviFBR1q64wwPRMDo++TjxcBQVfKD0dOB7KsPmhMdXKMRSSN+FQf
	 0n+CqmBx8pXvvDYDEcwildgqldB+K55vlHE5YuvVPYXI0LWhmF73v0nWGYZrEG3JsJcce
	 RqJ7fhw2k11P5y0UYnbQNLkGktJCPqtGQZl52D8RgUn9sB6wZlXXZr14vv9sbmlm8Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583614;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=ogQ5+buSN66855hEaVTTVX+qUN9zkmvvDiq15tCnskQ=;
	b=1VrA1Ni1/UTCDyUV2/w4Zw/cNVh9EvIFBELNRvmk0lbXDC7CcgWSKK37a4NdQEL5rHO4
	 RkmoC0Wur9zvOQTqQU9GWHzEh/cRbRE+fraqAd3SSEtTfFX9HpuuyoBIg52IH9WmEULRg
	 ON739OUmQWyQ25cEoiOuitq4JPGn0BJmwd6odm0t7QGXQEuZRNnkq1ChF/76j6xRBtXB1
	 nix5KRc4SenVV4lUQfZOsLG5tsQlOuel3JFG0p4Kszvh5NI2AFsY34wJTt/ukXta41tXE
	 Lan+NqVhXT2iySk3bom+zuUHObDo2WuWqshFfIr9RjW4bQTm/R24htqrGMaKKaeGE+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=mV+H8uiO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=yHk5LuoY;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B876606A6BC;
	Sun,  6 Dec 2026 19:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B876606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=mV+H8uiO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=yHk5LuoY
Date: Sun, 06 Dec 2026 19:00:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583607;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ogQ5+buSN66855hEaVTTVX+qUN9zkmvvDiq15tCnskQ=;
	b=mV+H8uiOBjf0MhwSQ/7iuVLoqFD5kAZOYRymlnBwytxiXoRY7a+AY4FbhbPsqFnITGpbke
	xLAjpKwFZnCtAOP0h8/pE4pUVKeYlIFbNCbLI09/YHHJUrOOWQAfIcHnqi/GYZkJ6CSDdZ
	mYURJsu6RuI6iVZGQtRkU0AAlAmNsjYUfQ2Z/vbXLAGvbuLd/8vHOihBh6h8Y+lYNlDIYO
	iYf6UGwRvA4XeLnnO+WWqTIjyYn5NCMZUCV27ch9B4sipGgnSSNHyr1kY7c4XuRUPfcpea
	AIb8wVUioAXP59v6lgsURHoGWz8u3f6enPMUpA9uwG76g0KmRpesGNs+XdwcFA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583607;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ogQ5+buSN66855hEaVTTVX+qUN9zkmvvDiq15tCnskQ=;
	b=yHk5LuoYyTiOS388EhH0RkKUlXul8T/wk5xgu5ueff13GQGutXy8xKeI9ttKgiSPn3ZfJB
	njaDQXSTLfjR3DBA==
From: "tip-bot2 for David Woodhouse" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] timekeeping: Reinstate proportional correction of
 ntp_error
Cc: David Woodhouse <dwmw@amazon.co.uk>, Thomas Gleixner <tglx@kernel.org>,
 Yuan Wang <yuan1.wang@intel.com>, John Stultz <jstultz@google.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261106030856.2538039-5-dwmw2@infradead.org>
References: <20261106030856.2538039-5-dwmw2@infradead.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179658360576.2286038.238155605703194581.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     740289e8596538a6b24ffca848bc4c997fa8bb71
Gitweb:        https://git.kernel.org/tip/740289e8596538a6b24ffca848bc4c997fa=
8bb71
Author:        David Woodhouse <dwmw@amazon.co.uk>
AuthorDate:    Thu, 05 Nov 2026 19:08:53 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:07:38 +01:00

timekeeping: Reinstate proportional correction of ntp_error

The +0/+1 mult dithering is sufficient to keep ntp_error at zero once
it's already there, but it doesn't do much to reduce it once any
significant ntp_error has accumulated (e.g. from frequency or phase
adjustments) =E2=80=94 it can typically only drain single-digit nanoseconds
per second, only in one direction, and potentially not at all when the
mult division is exact. Commit dc491596f639 ("timekeeping: Rework
frequency adjustments to work better w/ nohz") removed a larger skew
because in a tickless kernel, it would remain in effect for a full
idle period and overshoot. Now that timekeeping_max_deferment()
ensures that the system wakes at the top of the second when skew is
active, the correction can be reinstated. If ntp_error exceeds an
amount that a single +1 change to mult can drain within a minute, add
an additional bias to mult to close the gap over ~10 seconds.

The deliberate frequency excursion this causes is bounded. In correct
operation the only remaining source of significant ntp_error is mult
quantisation drift across tickless idle, which accrues at well under
one mult-LSB-second per second and is bounded by the clocksource's
maximum idle deferment, so the drain engages rarely and at single-digit
ppm for ~10s; the worst error observed in the wild (83=C2=B5s, from an
accounting bug since fixed) would drain at 8.3ppm. A clamp caps the
drain at 50ppm =E2=80=94 an order of magnitude below the 500ppm adjtime()
slew rate =E2=80=94 purely so that any future accounting bug results in a
slow, bounded drain rather than an unbounded frequency excursion
visible to NTP daemons measuring the clock; errors above 500=C2=B5s simply
take proportionally longer than the 10 second horizon to repay.

The drain, like a slew, relies on the per-second wakeup from
timekeeping_max_deferment(). It is sized during accumulation, which may
be running from an idle CPU's interrupt with the do_timer duty vacant
and its last holder asleep on a long timer =E2=80=94 so claim the vacant duty
there too, as __do_adjtimex() does when starting a slew.

Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Yuan Wang <yuan1.wang@intel.com>
Acked-by: John Stultz <jstultz@google.com>
Link: https://patch.msgid.link/20261106030856.2538039-5-dwmw2@infradead.org
---
 include/linux/timekeeper_internal.h |  5 +-
 kernel/time/timekeeping.c           | 73 ++++++++++++++++++++++++++--
 2 files changed, 72 insertions(+), 6 deletions(-)

diff --git a/include/linux/timekeeper_internal.h b/include/linux/timekeeper_i=
nternal.h
index fe077d9..85d123b 100644
--- a/include/linux/timekeeper_internal.h
+++ b/include/linux/timekeeper_internal.h
@@ -97,6 +97,8 @@ struct tk_read_base {
  * @ntp_error_shift:		Shift conversion between clock shifted nano seconds and
  *				ntp shifted nano seconds.
  * @ntp_err_mult:		Multiplication factor for scaled math conversion
+ * @err_drain:			Extra mult bias repaying ntp_error beyond the
+ *				dither's reach; sized at second boundaries
  * @cs_tick_adj:		Per-second adjustment handed to NTP via ntp_clear()
  *				accounting for the difference between the nominal
  *				NTP interval and the real time taken by the
@@ -186,7 +188,8 @@ struct timekeeper {
 	u64			ntp_tick;
 	s64			ntp_error;
 	u32			ntp_error_shift;
-	u32			ntp_err_mult;
+	s32			ntp_err_mult;
+	s32			err_drain;
 	s64			cs_tick_adj;
 	u32			skip_second_overflow;
 	s64			skew_delta;
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 75ca496..6d9970c 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -328,6 +328,22 @@ static inline void clocksource_disable_inline_read(void)=
 { }
 static inline void clocksource_enable_inline_read(void) { }
 #endif
=20
+/*
+ * The proportional ntp_error drain engages when the error exceeds
+ * TK_NTP_ERR_THRESH seconds' worth of the +0/+1 dither's delivery (so
+ * noise the dither handles alone never wakes the CPU), and then
+ * repays over ~TK_NTP_ERR_HORIZON seconds. The drain rate is capped
+ * at TK_NTP_ERR_MAX_PPM: in correct operation it is unreachable (the
+ * worst error ever observed, 83=C2=B5s from a since-fixed accounting bug,
+ * drains at 8.3ppm), so it exists purely to bound the frequency
+ * excursion any future accounting bug could inflict on NTP daemons
+ * measuring the clock. Errors above 500=C2=B5s just take proportionally
+ * longer than the usual horizon to repay.
+ */
+#define TK_NTP_ERR_THRESH	60
+#define TK_NTP_ERR_HORIZON	10
+#define TK_NTP_ERR_MAX_PPM	50
+
 /**
  * tk_setup_internals - Set up internals to use clocksource clock.
  *
@@ -425,6 +441,7 @@ static void tk_setup_internals(struct timekeeper *tk, str=
uct clocksource *clock)
 	tk->tkr_mono.mult =3D clock->mult;
 	tk->tkr_raw.mult =3D clock->mult;
 	tk->ntp_err_mult =3D 0;
+	tk->err_drain =3D 0;
 	tk->skip_second_overflow =3D 0;
 	tk->skew_delta =3D 0;
=20
@@ -833,6 +850,7 @@ static void timekeeping_update_from_shadow(struct tk_data=
 *tkd, unsigned int act
=20
 	if (action & TK_CLEAR_NTP) {
 		tk->ntp_error =3D 0;
+		tk->err_drain =3D 0;
 		ntp_clear(tk->id, tk->cs_tick_adj);
 	}
=20
@@ -1986,11 +2004,12 @@ u64 timekeeping_max_deferment(void)
=20
 		/*
 		 * Skew introduced for phase offset is intended to be
-		 * recalculated each second. Ensure a tickless kernel
-		 * wakes up for that and does not overshoot, while skew
-		 * is being applied.
+		 * recalculated each second, as is the proportional
+		 * ntp_error drain. Ensure a tickless kernel wakes up
+		 * for that and does not overshoot.
 		 */
-		if (abs(tk->skew_delta) > 1) {
+		if (abs(tk->skew_delta) > 1 ||
+		    tk->ntp_err_mult < 0 || tk->ntp_err_mult > 1) {
 			u64 nsec_in_sec =3D tk->tkr_mono.xtime_nsec >>
 					  tk->tkr_mono.shift;
 			u64 remaining =3D NSEC_PER_SEC - min_t(u64, nsec_in_sec,
@@ -2262,6 +2281,7 @@ void timekeeping_resume(void)
 	tks->tkr_raw.cycle_last  =3D cycle_now;
=20
 	tks->ntp_error =3D 0;
+	tks->err_drain =3D 0;
 	timekeeping_suspended =3D 0;
 	timekeeping_update_from_shadow(&tk_core, TK_CLOCK_WAS_SET);
 	raw_spin_unlock_irqrestore(&tk_core.lock, flags);
@@ -2517,7 +2537,16 @@ static void timekeeping_adjust(struct timekeeper *tk, =
s64 offset)
 	 * tick division, the clock will slow down. Otherwise it will stay
 	 * ahead until the tick length changes to a non-divisible value.
 	 */
-	tk->ntp_err_mult =3D tk->ntp_error > 0 ? 1 : 0;
+	/* Drop the ntp_error drain the moment it overshoots */
+	if (tk->err_drain &&
+	    (((s64)tk->err_drain ^ tk->ntp_error) < 0 || !tk->ntp_error))
+		tk->err_drain =3D 0;
+
+	if (tk->err_drain)
+		tk->ntp_err_mult =3D tk->err_drain;
+	else
+		tk->ntp_err_mult =3D tk->ntp_error > 0 ? 1 : 0;
+
 	mult +=3D tk->ntp_err_mult;
=20
 	timekeeping_apply_adjustment(tk, offset, mult - tk->tkr_mono.mult);
@@ -2560,6 +2589,7 @@ static inline unsigned int accumulate_nsecs_to_secs(str=
uct timekeeper *tk)
 {
 	u64 nsecps =3D (u64)NSEC_PER_SEC << tk->tkr_mono.shift;
 	unsigned int clock_set =3D 0;
+	bool crossed =3D false;
=20
 	while (tk->tkr_mono.xtime_nsec >=3D nsecps) {
 		int leap;
@@ -2592,6 +2622,39 @@ static inline unsigned int accumulate_nsecs_to_secs(st=
ruct timekeeper *tk)
=20
 			clock_set =3D TK_CLOCK_WAS_SET;
 		}
+
+		crossed =3D true;
+	}
+
+	/*
+	 * Core timekeeper only; aux timekeepers are not covered by the
+	 * timekeeping_max_deferment() wakeup which re-sizes the drain
+	 * each second before it can overshoot.
+	 */
+	if (crossed && tk->id =3D=3D TIMEKEEPER_CORE) {
+		/* Re-size the proportional ntp_error drain for this second */
+		s64 lsb_sec =3D ((s64)tk->cycle_interval <<
+			       tk->ntp_error_shift) * NTP_INTERVAL_FREQ;
+
+		tk->err_drain =3D 0;
+		if (abs(tk->ntp_error) > lsb_sec * TK_NTP_ERR_THRESH) {
+			s32 max_drain =3D (u64)tk->tkr_mono.clock->mult *
+					TK_NTP_ERR_MAX_PPM / 1000000;
+
+			tk->err_drain =3D clamp_t(s64,
+						div64_s64(tk->ntp_error,
+							  lsb_sec * TK_NTP_ERR_HORIZON),
+						-max_drain, max_drain);
+
+			/*
+			 * This accumulation may be running from an idle
+			 * CPU's interrupt (jiffies catch-up). Make sure
+			 * some CPU will honour the per-second deferment
+			 * bound while the drain is active.
+			 */
+			if (tk->err_drain)
+				tick_nohz_claim_do_timer();
+		}
 	}
 	return clock_set;
 }
