Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583614;
	b=vY/2wKOsBOAg5eSoJkBqMwtAvjxwG4Fq2e2KbF9oQ4m+nAkK3YSAL3IhC8KOKf0H7yj6
	 7cVd/uDB5Q8SSxZN67jhlC/Dh7CLJEqE+x5CLHJmRecCzybhIQGLze3mP9Z9HkGelDomX
	 +Z5XPFGoilUcn3onLApEpTLr/35P0BPltB3mKsSN7A0yFMn5nKZ96RE7Rfpo5pgxh0ulG
	 Yi7ySeNXept9gksZAErl0yTmRBCI6zUngS1x1Mbjg8Zhh7Cy7pDBHkzOlIUsYMM2U+zzB
	 c7Au8S64p97K4C/TcYQf5Qk9cbJeBTtvL8yupT+/2YghxG+ko8dpUJ5eT0yc2qJbNmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583614;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=qlQzNB0tHO56HSHG5xbRd85oK6CtD9FQmDNKaDeSmoc=;
	b=pjTnzUwo68ywcKWXGr6OjaEwfEo0u2lOmnmizBaK8tjsXK1PK1cP1PH5Sl3IdY+8bGg+
	 n8YekgA8r2KK6L5QAyJqtQlBsfNsf/d0tKkC27o1WA/Idr/vGPV4hHnjZi8KL0o5067ji
	 6G5Ha2cdD09jCQRJbfUyeXPMXGbeFrkPhKJgUYROShyPH6o5kfJtg6LaZjocB8MAyk4Zc
	 HbieGS7wEycIY6dBFlTn3AcMsnsqy1ym0O6yWerMYyjoT6TcY47qRVNYMNLIPDWdQv/AI
	 b1WYiF6Xdv9oaOtEQRkJ2a/UmzZ7aQU5RSdz8Ur/zpLfN0TB1CLPznwMvZuYislnAkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KlIveBgp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7la7iq4f;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9B2606A68F;
	Sun,  6 Dec 2026 19:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A9B2606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KlIveBgp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7la7iq4f
Date: Sun, 06 Dec 2026 19:00:09 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583611;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qlQzNB0tHO56HSHG5xbRd85oK6CtD9FQmDNKaDeSmoc=;
	b=KlIveBgp03oEqdQTYk6Mv9sxrHglVYmZBGYzDAbrr/0xp2Edt1/ZbeklA75E3znZej4QWM
	/duMFD+rjZPyaw+49xvGKGBMtysMvujaP6PtPbhwuMkpRUglYYoJTQ0M3PVkB4Ge5L2IHM
	hXhhwiyGtEInke/oyfHh7NwamqMTs9kL0f35U/j7d7povxZeiShQbFCjcvOwf1ZGWHvNed
	/0C5wpfAUxk+R4hiDcHfw8afYsrIgY8mywHHil05E4CdSBX1iIAGlzH1jttywSyUaR1dyE
	A3U8xzcW7i3YXoM1/BElWKD7KgCFNltewJzkKRVKAMLN3vSdIDuFgrxISe1mCQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583611;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qlQzNB0tHO56HSHG5xbRd85oK6CtD9FQmDNKaDeSmoc=;
	b=7la7iq4flinCNdVgGYc+l4JBXnAad77IHJCvr7pyfWGt06QipP3fXIoukcKsfdfZO2G3hN
	DdoBZlbAykk78XBg==
From: "tip-bot2 for David Woodhouse" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/core] ntp: Recalculate skew_delta when the phase offset changes
Cc: David Woodhouse <dwmw@amazon.co.uk>, Thomas Gleixner <tglx@kernel.org>,
 Yuan Wang <yuan1.wang@intel.com>, John Stultz <jstultz@google.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261106030856.2538039-3-dwmw2@infradead.org>
References: <20261106030856.2538039-3-dwmw2@infradead.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179658360916.2286038.5516256800536588285.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     bc8d9ba0b0d2daab186c9b1c33cc895934d7ec44
Gitweb:        https://git.kernel.org/tip/bc8d9ba0b0d2daab186c9b1c33cc895934d=
7ec44
Author:        David Woodhouse <dwmw@amazon.co.uk>
AuthorDate:    Thu, 05 Nov 2026 19:08:51 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:07:38 +01:00

ntp: Recalculate skew_delta when the phase offset changes

The skew rate is recomputed only by second_overflow(), so when
time_offset or time_adjust changes mid-second (hardpps on each pulse,
adjtimex, adjtime()) the stale rate keeps delivering until the end of
the second, and the misdelivery lands in ntp_error. Pull the
computation out into ntp_update_skew_delta() and call it from the
writers. Settling of an opposing time_offset/time_adjust overlap stays
paced at one chunk per second, via the settle argument.

Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Yuan Wang <yuan1.wang@intel.com>
Acked-by: John Stultz <jstultz@google.com>
Link: https://patch.msgid.link/20261106030856.2538039-3-dwmw2@infradead.org
---
 kernel/time/ntp.c | 144 ++++++++++++++++++++++++++-------------------
 1 file changed, 85 insertions(+), 59 deletions(-)

diff --git a/kernel/time/ntp.c b/kernel/time/ntp.c
index d22b532..b8b0bf1 100644
--- a/kernel/time/ntp.c
+++ b/kernel/time/ntp.c
@@ -594,6 +594,82 @@ ktime_t ntp_get_next_leap(unsigned int tkid)
 }
=20
 /*
+ * ntp_update_skew_delta - Recompute the per-tick skew rate for the
+ * current second from the pending time_offset / time_adjust phase.
+ *
+ * The rate is in the same units as time_offset: (ns << NTP_SCALE_SHIFT)
+ * / HZ. If the result is so low that the skew imparted would round to
+ * zero, pass the bare minimum +-1 to ensure that it *does* actually
+ * drain completely to zero. It won't overshoot because
+ * logarithmic_accumulation() only drains what it can from time_offset
+ * or time_adjust, and the rest ends up in ntp_error which drives the
+ * selection of 'mult' immediately each tick.
+ *
+ * Called from second_overflow() at each second boundary (@settle =3D
+ * true), and directly by the writers of time_offset / time_adjust so a
+ * change takes effect at the next timekeeping advance rather than
+ * persisting a stale rate until the end of the second. @settle gates
+ * ntp_transfer_offset_adjust(): settling the opposing overlap is paced
+ * at one chunk per second by design and is the only mutation here, so
+ * with @settle false the call is a pure recompute, safe at any rate.
+ *
+ * The timekeeper lock is held on all paths, serializing ntp_data.
+ */
+static void ntp_update_skew_delta(struct ntp_data *ntpdata, bool settle)
+{
+	if (ntpdata->time_offset || ntpdata->time_adjust ||
+	    ntpdata->time_adjust_frac) {
+		s64 off_chunk =3D ntp_offset_chunk(ntpdata, ntpdata->time_offset);
+		s64 adj_chunk =3D 0, net;
+
+		/*
+		 * Once the exponential chunk rounds to zero, deliver the last
+		 * remaining offset this second so it converges to zero instead
+		 * of stalling just above it.
+		 */
+		if (!off_chunk)
+			off_chunk =3D ntpdata->time_offset;
+
+		if (ntpdata->time_adjust || ntpdata->time_adjust_frac) {
+			s64 adj;
+
+			if (ntpdata->time_adjust >=3D MAX_TICKADJ)
+				adj =3D MAX_TICKADJ * ONE_US_NS;
+			else if (ntpdata->time_adjust <=3D -MAX_TICKADJ)
+				adj =3D -MAX_TICKADJ * ONE_US_NS;
+			else
+				adj =3D ntpdata->time_adjust * ONE_US_NS +
+					ntpdata->time_adjust_frac;
+
+			adj_chunk =3D div_s64(adj, NTP_INTERVAL_FREQ);
+			if (!adj_chunk)
+				adj_chunk =3D signof(ntpdata->time_adjust_frac);
+		}
+
+		/*
+		 * If the two slews oppose, only their net would drive the
+		 * per-tick drain, so the cancelling part would never drain from
+		 * either tracker and an exact cancellation would stall both.
+		 * Settle that overlap directly between them (no clock motion).
+		 */
+		if (settle && off_chunk && adj_chunk &&
+		    signof(off_chunk) !=3D signof(adj_chunk)) {
+			s64 conflict =3D min(abs(off_chunk), abs(adj_chunk));
+
+			ntp_transfer_offset_adjust(ntpdata, signof(off_chunk) * conflict);
+		}
+
+		/* Net is what the clock delivers; reduce to per-tick, then floor. */
+		net =3D off_chunk + adj_chunk;
+		ntpdata->skew_delta =3D div_s64(net, NTP_INTERVAL_FREQ);
+		if (!ntpdata->skew_delta && net)
+			ntpdata->skew_delta =3D signof(net);
+	} else {
+		ntpdata->skew_delta =3D 0;
+	}
+}
+
+/*
  * This routine handles the overflow of the microsecond field
  *
  * The tricky bits of code to handle the accurate clock support
@@ -669,65 +745,8 @@ int second_overflow(unsigned int tkid, time64_t secs)
 	/* Check PPS signal */
 	pps_dec_valid(ntpdata);
=20
-	/*
-	 * Set the per-tick skew rate for the next second. This is in
-	 * the same units as time_offset: (ns << NTP_SCALE_SHIFT) / HZ.
-	 * If the result is so low that the skew imparted would round
-	 * to zero, pass the bare minimum =C2=B11 to ensure that it *does*
-	 * actually drain completely to zero. It won't overshoot because
-	 * logarithmic_accumulation() only drains what it can from
-	 * time_offset or time_adjust, and the rest ends up in ntp_error
-	 * which drives the selection of 'mult' immediately each tick.
-	 */
-	if (ntpdata->time_offset || ntpdata->time_adjust ||
-	    ntpdata->time_adjust_frac) {
-		s64 off_chunk =3D ntp_offset_chunk(ntpdata, ntpdata->time_offset);
-		s64 adj_chunk =3D 0, net;
-
-		/*
-		 * Once the exponential chunk rounds to zero, deliver the last
-		 * remaining offset this second so it converges to zero instead
-		 * of stalling just above it.
-		 */
-		if (!off_chunk)
-			off_chunk =3D ntpdata->time_offset;
-
-		if (ntpdata->time_adjust || ntpdata->time_adjust_frac) {
-			s64 adj;
-
-			if (ntpdata->time_adjust >=3D MAX_TICKADJ)
-				adj =3D MAX_TICKADJ * ONE_US_NS;
-			else if (ntpdata->time_adjust <=3D -MAX_TICKADJ)
-				adj =3D -MAX_TICKADJ * ONE_US_NS;
-			else
-				adj =3D ntpdata->time_adjust * ONE_US_NS +
-					ntpdata->time_adjust_frac;
-
-			adj_chunk =3D div_s64(adj, NTP_INTERVAL_FREQ);
-			if (!adj_chunk)
-				adj_chunk =3D signof(ntpdata->time_adjust_frac);
-		}
-
-		/*
-		 * If the two slews oppose, only their net would drive the
-		 * per-tick drain, so the cancelling part would never drain from
-		 * either tracker and an exact cancellation would stall both.
-		 * Settle that overlap directly between them (no clock motion).
-		 */
-		if (off_chunk && adj_chunk && signof(off_chunk) !=3D signof(adj_chunk)) {
-			s64 conflict =3D min(abs(off_chunk), abs(adj_chunk));
-
-			ntp_transfer_offset_adjust(ntpdata, signof(off_chunk) * conflict);
-		}
-
-		/* Net is what the clock delivers; reduce to per-tick, then floor. */
-		net =3D off_chunk + adj_chunk;
-		ntpdata->skew_delta =3D div_s64(net, NTP_INTERVAL_FREQ);
-		if (!ntpdata->skew_delta && net)
-			ntpdata->skew_delta =3D signof(net);
-	} else {
-		ntpdata->skew_delta =3D 0;
-	}
+	/* Set the per-tick skew rate for the next second */
+	ntp_update_skew_delta(ntpdata, true);
=20
 	return leap;
 }
@@ -1003,6 +1022,10 @@ static inline void process_adjtimex_modes(struct ntp_d=
ata *ntpdata, const struct
=20
 	if (txc->modes & (ADJ_TICK|ADJ_FREQUENCY|ADJ_OFFSET))
 		ntp_update_frequency(ntpdata);
+
+	/* A changed phase target invalidates the current skew rate */
+	if (txc->modes & (ADJ_OFFSET | ADJ_TIMECONST | ADJ_STATUS))
+		ntp_update_skew_delta(ntpdata, false);
 }
=20
 /*
@@ -1023,6 +1046,7 @@ int ntp_adjtimex(unsigned int tkid, struct __kernel_tim=
ex *txc, const struct tim
 			ntpdata->time_adjust =3D txc->offset;
 			ntpdata->time_adjust_frac =3D 0;
 			ntp_update_frequency(ntpdata);
+			ntp_update_skew_delta(ntpdata, false);
=20
 			audit_ntp_set_old(ad, AUDIT_NTP_ADJUST,	save_adjust);
 			audit_ntp_set_new(ad, AUDIT_NTP_ADJUST,	ntpdata->time_adjust);
@@ -1264,6 +1288,8 @@ static void hardpps_update_phase(struct ntp_data *ntpda=
ta, long error)
 		/* Cancel running adjtime() */
 		ntpdata->time_adjust =3D 0;
 		ntpdata->time_adjust_frac =3D 0;
+		/* The previous correction's skew rate is stale; recompute */
+		ntp_update_skew_delta(ntpdata, false);
 	}
 	/* Update jitter */
 	ntpdata->pps_jitter +=3D (jitter - ntpdata->pps_jitter) >> PPS_INTMIN;
