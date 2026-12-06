Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583606;
	b=MwuHg1xF6DA1nNwyApEd3ybMBaQ/3pXP6b+B+okcBA7lBFvKeAC83TameZBVZuYSiOfr
	 KsghaBYYf3ulT0+JTXYox6Q3ndO7OSUfBeXg2ksopQTEx/Z6A9QCjxatNcFBdm0P//tK3
	 +v1kxGfFcYXBcMxqlvq/3A+/EgKYdAU0VUX+tq7KdFTLYj0aKCB8R8uk2b4oCUrguBiVW
	 1mh7sQoHI2Pu8y+TAOtzXrMau5U53+rp+9o2f3shSa4NEJ+qNkzWY9N5CekRU1D3T3vff
	 By6E2XTF8K2G1SgTxhCHjsmm4uWnYVTXV4ko1iQ67dNH+novTX9Qw6ko+JfSwreSPcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583606;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=VUFT1FOjTV/Gbi1VKgKJMIsyvFMAjCAoHgc8QGLgL18=;
	b=RhH/h31dtLBQtqPgkqZACOOJUdhYC55yuWOyd5tDZrJMtrI1hDmsqz3XqheCAUM5WRiV
	 c3DEICgnfXRv4ZqVLKYkrgN9fYMrEryp40uSamNuRYE7ML/w9GN3U2Chkgx5i6zFvuogv
	 7DdGEx+S91gMORsiNhAhqA2ua9FjySEqKS7l0WHwS8W+KaG1c9RLFRI58fiOfDJwYLDfw
	 mskjTm9KS5LZWLHGvMjB/Zkld8YZestMBKbB8VFOn2xTZgLaid7/fVwsLU951TIyuluMC
	 lo38dkNaeiM1eAOPnSyLJki+GAv99i9x/oBiNIJMm8a7zwDM87hTVfrSR1+MzdQMHzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1F5yWpNO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+psYSDy0;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62FF60A380B;
	Sun,  6 Dec 2026 19:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C62FF60A380B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1F5yWpNO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+psYSDy0
Date: Sun, 06 Dec 2026 19:00:02 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583604;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VUFT1FOjTV/Gbi1VKgKJMIsyvFMAjCAoHgc8QGLgL18=;
	b=1F5yWpNOwivo5B5T8n+sDl/3RFqmpIUnWy4hiqBiCrkQ2bowz5ADxJ+0GpmMKxF78wcIVD
	3ytOcsMg/kwPs+x4/7Ftb4lQu/b3+fAIZP+TBndEfXtbAERqmCgkwKqifykhs+OaHzNRck
	pX4cD0xGTGktJ5C4NOnDcdYEIKmDRrn/g50m8vVR0TFQIVUNlj65Q/eYmTATXJUsNtreBR
	fnolir4WI8rLb3f8hB2zWYzw1bONgo1MWMiQ0NTmtGWCMuQJSYAtYqp4YnH8Q/ldWwV43C
	mTOPCiB5oA+D35JnnuTfXMIR6FNLIiX5aGFJ+ywgSO4vHdPcxlj3xLoPn2nUOw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583604;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VUFT1FOjTV/Gbi1VKgKJMIsyvFMAjCAoHgc8QGLgL18=;
	b=+psYSDy09mydwSIw2xztAtrQ9DADk4mwwSGSvR5l7q+Ep+r4uV2qCCtntEGHcCmddwkkRN
	+aDSSJYtxkpxkDDA==
From: "tip-bot2 for David Woodhouse" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] timekeeping: Apply extrapolated ntp_error to clock
 snapshots
Cc: David Woodhouse <dwmw@amazon.co.uk>, Thomas Gleixner <tglx@kernel.org>,
 Yuan Wang <yuan1.wang@intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261106030856.2538039-7-dwmw2@infradead.org>
References: <20261106030856.2538039-7-dwmw2@infradead.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179658360242.2286038.15053600888074730832.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     152d4e676ee93bf56444ed1f7659560606eb3cb5
Gitweb:        https://git.kernel.org/tip/152d4e676ee93bf56444ed1f7659560606e=
b3cb5
Author:        David Woodhouse <dwmw@amazon.co.uk>
AuthorDate:    Thu, 05 Nov 2026 19:08:55 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:07:39 +01:00

timekeeping: Apply extrapolated ntp_error to clock snapshots

The time reported in ::systime of a system_time_snapshot is known to be
slightly inaccurate because of the way that the reported realtime clock
sawtooths around the *intended* time series, limited by the integer mult
value used to calculate the inter-tick times, and designed to ensure
smoothness and monotonicity for its consumers.

It is particularly inaccurate in a tickless kernel, where ntp_err_mult
is not adjusted on each tick, allowing the reported clock to diverge
from the intended time for a large number of ticks before re-converging.

It would be better for callers of get_device_system_crosststamp() and
ktime_get_snapshot_id() to receive the *accurate* time, not the
sanitized version provided to gettimeofday().

Compute the deviation in snapshot_ntp_error() and add it to the returned
::systime so the snapshot lands on the ideal line. It sums four terms in
ns << NTP_SCALE_SHIFT before converting to signed ns:

  - tk->ntp_error, the deviation as of the last update;
  - (cycle_delta * ntp_err_frac), the fractional-mult drift accrued
    since then (cycle_delta is at most a tick on a tickful kernel, but
    many ticks' worth under NO_HZ);
  - (cycle_delta * ntp_err_mult), subtracting the applied mult bias (the
    +1 dither, or the err_drain bias while a drain is in progress) over
    the same span;
  - the sub-nanosecond fraction dropped when the read was truncated to
    whole ns (low shift bits, exact despite the multiply overflowing).

None of these terms can overflow: ntp_err_mult is clamped to 50ppm
(see "timekeeping: Reinstate proportional correction of ntp_error"),
and cycle_delta is bounded by the clocksource's max_cycles, so the
dither/drain term is at most 50ppm of the maximum idle period, in
ns << 32 =E2=80=94 around 2^57 for a 500s TSC deferment. Deltas beyond
max_cycles (a marginal clocksource left unread too long) skip the
extrapolation entirely.

The helper uses the timekeeper selected for the requested clock id, so
all NTP-disciplined clocks are corrected, including the AUX clocks (each
has its own NTP instance); only CLOCK_MONOTONIC_RAW is undisciplined and
gets no correction. The residual is then a single clocksource cycle, the
same bound as a tickful kernel =E2=80=94 except on the final tick of a phase
slew, where ntp_drain_skew() clamps to avoid overshooting zero and the
extrapolation can briefly overstate the correction by up to one tick's
worth of skew, repaid at the next update.

Note that this *unconditionally* changes the ::systime returned by all
snapshot and cross timestamp consumers (PTP SYS_OFFSET_PRECISE/EXTENDED,
and the timestamps which PPS_FETCH and /sys/class/pps report to
userspace, since the previous commit made pps_get_ts() use the snapshot
unconditionally): it is now the ideal NTP-disciplined time rather than
the raw accumulated clock.

For the PPS consumers that means ts_real no longer exactly matches what
clock_gettime(CLOCK_REALTIME) would have returned at the same moment,
but reports the time which the kernel is *intending* to steer
CLOCK_REALTIME to. The difference is the transient error which the
kernel is already committed to eliminating =E2=80=94 reporting it to a PPS
consumer only feeds a disturbance into their measurements which will
have disappeared again by the time they react to it.

Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Yuan Wang <yuan1.wang@intel.com>
Link: https://patch.msgid.link/20261106030856.2538039-7-dwmw2@infradead.org
---
 include/linux/timekeeper_internal.h |  6 ++-
 kernel/time/timekeeping.c           | 68 +++++++++++++++++++++++++++-
 2 files changed, 72 insertions(+), 2 deletions(-)

diff --git a/include/linux/timekeeper_internal.h b/include/linux/timekeeper_i=
nternal.h
index 85d123b..164672c 100644
--- a/include/linux/timekeeper_internal.h
+++ b/include/linux/timekeeper_internal.h
@@ -99,6 +99,11 @@ struct tk_read_base {
  * @ntp_err_mult:		Multiplication factor for scaled math conversion
  * @err_drain:			Extra mult bias repaying ntp_error beyond the
  *				dither's reach; sized at second boundaries
+ * @ntp_err_frac:		Fractional part of the per-cycle NTP-ideal mult that the
+ *				integer @mult truncates, as a fraction of 2^32 in
+ *				clock-shifted nanoseconds per cycle. Describes the
+ *				working point of the +0/+1 mult dither (or of the
+ *				@err_drain bias while a drain is in progress).
  * @cs_tick_adj:		Per-second adjustment handed to NTP via ntp_clear()
  *				accounting for the difference between the nominal
  *				NTP interval and the real time taken by the
@@ -190,6 +195,7 @@ struct timekeeper {
 	u32			ntp_error_shift;
 	s32			ntp_err_mult;
 	s32			err_drain;
+	u64			ntp_err_frac;
 	s64			cs_tick_adj;
 	u32			skip_second_overflow;
 	s64			skew_delta;
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 6d9970c..d4fca31 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -441,6 +441,7 @@ static void tk_setup_internals(struct timekeeper *tk, str=
uct clocksource *clock)
 	tk->tkr_mono.mult =3D clock->mult;
 	tk->tkr_raw.mult =3D clock->mult;
 	tk->ntp_err_mult =3D 0;
+	tk->ntp_err_frac =3D 0;
 	tk->err_drain =3D 0;
 	tk->skip_second_overflow =3D 0;
 	tk->skew_delta =3D 0;
@@ -1253,6 +1254,57 @@ static inline u64 tk_clock_read_snapshot(const struct =
tk_read_base *tkr,
 	return clock->read(clock);
 }
=20
+/*
+ * snapshot_ntp_error - record how far a snapshot's ::systime is from the
+ * ideal NTP-disciplined time at @now, in signed nanoseconds, so a caller
+ * can land exactly on the ideal line by adding it to ::systime.
+ *
+ * The value is summed in ns << NTP_SCALE_SHIFT from four parts:
+ *
+ *  - tk->ntp_error, the deviation accumulated as of the last timekeeping
+ *    update (tkr_mono.cycle_last);
+ *  - (cycle_delta * ntp_err_frac), the fractional-mult drift accrued over
+ *    the cycles read since then -- at most a tick on a tickful kernel, but
+ *    potentially many ticks' worth under NO_HZ;
+ *  - (cycle_delta * ntp_err_mult), subtracting the applied mult bias (the
+ *    +1 dither, or the larger signed err_drain bias while a drain is in
+ *    progress) over the same span;
+ *  - the sub-nanosecond fraction that ::systime dropped when the read was
+ *    truncated to whole ns (the low @shift bits, exact even though the
+ *    multiply overflows).
+ *
+ * CLOCK_MONOTONIC_RAW is not NTP-disciplined and carries no error. Every
+ * other clock id uses its own timekeeper @tk -- including the AUX clocks,
+ * which each have their own NTP instance.
+ */
+static s64 snapshot_ntp_error(const struct timekeeper *tk, clockid_t clock_i=
d,
+			      u64 now)
+{
+	u64 cycle_delta;
+	u32 nes;
+	s64 tmp, err;
+
+	if (clock_id =3D=3D CLOCK_MONOTONIC_RAW)
+		return 0;
+
+	cycle_delta =3D (now - tk->tkr_mono.cycle_last) & tk->tkr_mono.mask;
+	nes =3D tk->ntp_error_shift;
+
+	/* Insane deltas from marginal clocksources: skip the extrapolation */
+	if (unlikely(cycle_delta > tk->tkr_mono.clock->max_cycles))
+		return (tk->ntp_error + (1LL << (NTP_SCALE_SHIFT - 1))) >>
+			NTP_SCALE_SHIFT;
+
+	err =3D tk->ntp_error;
+	err +=3D ((s64)mul_u64_u64_shr(cycle_delta, tk->ntp_err_frac, 32) -
+		(s64)cycle_delta * tk->ntp_err_mult) << nes;
+
+	tmp =3D (s64)(cycle_delta * tk->tkr_mono.mult + tk->tkr_mono.xtime_nsec);
+	tmp &=3D (1ULL << tk->tkr_mono.shift) - 1;
+	err +=3D tmp << nes;
+
+	return (err + (1LL << (NTP_SCALE_SHIFT - 1))) >> NTP_SCALE_SHIFT;
+}
=20
 /**
  * ktime_get_snapshot_id -  Simultaneously snapshot a given clock ID with
@@ -1276,6 +1328,7 @@ void ktime_get_snapshot_id(clockid_t clock_id, struct s=
ystem_time_snapshot *syst
 {
 	ktime_t base_raw, base_sys, offs_sys, *offs, offs_zero =3D 0;
 	u64 nsec_raw, nsec_sys, now;
+	s64 ntp_error;
 	struct timekeeper *tk;
 	struct tk_data *tkd;
 	unsigned int seq;
@@ -1338,10 +1391,12 @@ void ktime_get_snapshot_id(clockid_t clock_id, struct=
 system_time_snapshot *syst
=20
 		nsec_sys =3D timekeeping_cycles_to_ns(&tk->tkr_mono, now);
 		nsec_raw =3D timekeeping_cycles_to_ns(&tk->tkr_raw, now);
+
+		ntp_error =3D snapshot_ntp_error(tk, clock_id, now);
 	} while (read_seqcount_retry(&tkd->seq, seq));
=20
 	systime_snapshot->cycles =3D now;
-	systime_snapshot->systime =3D ktime_add_ns(base_sys, offs_sys + nsec_sys);
+	systime_snapshot->systime =3D ktime_add_ns(base_sys, offs_sys + nsec_sys) +=
 ntp_error;
 	systime_snapshot->monoraw =3D ktime_add_ns(base_raw, nsec_raw);
=20
 	/*
@@ -1593,6 +1648,7 @@ int get_device_system_crosststamp(int (*get_time_fn)
 	ktime_t base_sys, base_raw, *offs;
 	u32 clock_was_set_seq =3D 0;
 	u64 nsec_sys, nsec_raw;
+	s64 ntp_error;
 	u8 cs_was_changed_seq;
 	unsigned int seq;
 	bool do_interp;
@@ -1662,9 +1718,10 @@ int get_device_system_crosststamp(int (*get_time_fn)
=20
 		nsec_sys =3D timekeeping_cycles_to_ns(&tk->tkr_mono, cycles);
 		nsec_raw =3D timekeeping_cycles_to_ns(&tk->tkr_raw, cycles);
+		ntp_error =3D snapshot_ntp_error(tk, xtstamp->clock_id, cycles);
 	} while (read_seqcount_retry(&tkd->seq, seq));
=20
-	xtstamp->sys_systime =3D ktime_add_ns(base_sys, nsec_sys);
+	xtstamp->sys_systime =3D ktime_add_ns(base_sys, nsec_sys) + ntp_error;
 	xtstamp->sys_monoraw =3D ktime_add_ns(base_raw, nsec_raw);
=20
 	/*
@@ -2502,6 +2559,13 @@ static void timekeeping_adjust(struct timekeeper *tk, =
s64 offset)
 		skew *=3D NTP_INTERVAL_FREQ;
 		dividend =3D (tk->ntp_tick + skew) >> tk->ntp_error_shift;
 		mult =3D div64_u64(dividend, tk->cycle_interval);
+		/*
+		 * Stash the fractional part of the per-cycle ideal mult that
+		 * the integer @mult discards, scaled by 2^32, in clock-shifted
+		 * ns per cycle.
+		 */
+		dividend -=3D (u64)mult * tk->cycle_interval;
+		tk->ntp_err_frac =3D div64_u64(dividend << 32, tk->cycle_interval);
=20
 		/*
 		 * In timekeeping_apply_adjustment(), the mult_adj value is
