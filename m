Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415989;
	b=EWWkeF5/pX7bQOlQpwB5Sd/Ci3ag8/KatGNca5GJ6J4hJX/h8+JuLKOIsmxzLrTHyo7s
	 zY2W+2N94j1MA4yYqTCxPafZFPdtzIGLTYmI6+zPvnCALAyRROAv5faq0EaHyNWGMXmYf
	 ZeFhiSThwJIdAskjQGJx+v15jTyJxI0P7TvdU3bo+V0c+3yTKYdH14jOceu4Fq4MYMvAs
	 LcjkxlXB1InUWdAxv+9+6h84KP8svb63YAaIjPPaCMm3CP+6D35yUVTfCQqbW1w51h8Tj
	 tu7GG7+xJL1rN3m2ILW6PqBHD6peTHjFHzUzIo3Sk5fMSpiwVRllWdZhuyI2crTNw/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415989;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=QNzlFdILF1ojFMVZq3tLflR6UdNIryWBOw9Rm78fMHI=;
	b=kkmYZr9oTeKIhBuBkiNDQP6Zir/twWBWtrivEDDq4q6mSXTbhDL6ZQ5eyomBD4m0Yz3x
	 El27g9VDjKyn1xLYW0oHq+5zOLDoUQebRfwgGoBobpLt6YMXJlh7Ocy/D6sB2jG5Z2zxB
	 zLtWTouwGlRhCvi08DoTE9YGyUwDYDhN3H/Sx64ED91fTtti5ycdlBn9Jq7FozNrwiB5n
	 eZTmeZcIVa1Jmex00HpBH9l0wDD83Wt5dUbxSTw9AtnYK5fRUrnZsPrbXG32zyiBU0rlE
	 Hk2k7Q8TGVKqf310ACTGf5ba3BOGG8DnNtp3J3NrTAI6Udoq7BxNd4Gh5lQdVaFxptw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="Vv/ZfTfp";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ox9Of+Jo;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC37E606A6BA;
	Wed, 16 Dec 2026 10:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC37E606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Vv/ZfTfp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ox9Of+Jo
Date: Wed, 16 Dec 2026 10:13:03 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415983;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QNzlFdILF1ojFMVZq3tLflR6UdNIryWBOw9Rm78fMHI=;
	b=Vv/ZfTfppJjNYgZhcfG0peCxN7S0bOJhMNLupnrjjpG7tnzm21zacvwK8k0hUOG87500u4
	m37ytatN1jo8dqXiT5dhlD/+AYcc1/sHpY8S4FAYxqkPN0ZjbRfYLHI+yMWf5ItS+QRxc4
	YFYqS+ysOoOi2WxcFqeq6M4YlNBrLC+3ED6E19mwwk9oV8rxVVkwXgU839aqJzcbYzzjsg
	mxp4Ez9Y8qhUOoAuiW5AthwUfFGcJvBmnoeR2ccMM9vU7W6tZuU/iAflGsn9gtNRd7NmoR
	SKF42ilqIRmZEa3fzauPVK87iilqM5bnh/96RPEKYicNRvsJDN7vt0PI702tuA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415983;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QNzlFdILF1ojFMVZq3tLflR6UdNIryWBOw9Rm78fMHI=;
	b=ox9Of+JoZYT2iQgzs/TbHwAT24tC0SI/WTgU3znQFeiNA5LxwXVhe7+IUPO0B2nwL7m5Q2
	VL434OW23dcATTBQ==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel: Avoid re-enabling PMU and LBR for
 BPF when disabled
Cc: Sashiko <sashiko-bot@kernel.org>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-9-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-9-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598333.3929465.11349613247011499528.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     023dbef85f72d12b4530cd9a955979a42178b521
Gitweb:        https://git.kernel.org/tip/023dbef85f72d12b4530cd9a955979a4217=
8b521
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:37 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:41 +01:00

perf/x86/intel: Avoid re-enabling PMU and LBR for BPF when disabled

__intel_pmu_snapshot_branch_stack() currently re-enables the PMU and LBR
unconditionally even when they were already disabled in PMI context.
This can cause events such as cycles and instructions to be counted
while the PMI handler is running, which is not intended.

Only restore the PMU and LBR on the BPF path if they were originally
enabled.

Fixes: c22ac2a3d4bd ("perf: Enable branch record for software events")
Closes: https://lore.kernel.org/all/sashiko-outbox-179823@kernel.org/
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-9-dapeng1.mi@linux.inte=
l.com
---
 arch/x86/events/intel/core.c | 39 +++++++++++++++++++++++++++++++----
 1 file changed, 35 insertions(+), 4 deletions(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 9cdd1ef..b901ce1 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -2821,7 +2821,8 @@ static void intel_pmu_enable_all(int added)
=20
 static noinline int
 __intel_pmu_snapshot_branch_stack(struct perf_branch_entry *entries,
-				  unsigned int cnt, unsigned long flags)
+				  unsigned int cnt, unsigned long flags,
+				  int pmu_enabled, int lbr_enabled)
 {
 	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
=20
@@ -2829,7 +2830,21 @@ __intel_pmu_snapshot_branch_stack(struct perf_branch_e=
ntry *entries,
 	cnt =3D min_t(unsigned int, cnt, cpuc->lbr_stack.nr);
=20
 	memcpy(entries, cpuc->lbr_entries, sizeof(struct perf_branch_entry) * cnt);
-	intel_pmu_enable_all(0);
+
+	/*
+	 * This path may be entered from the PMI handler through
+	 * bpf_overflow_handler(), so only re-enable what was enabled
+	 * on entry. On PMU version < 4 the LBR freeze disables LBR,
+	 * so it must stay disabled. On version 4 and later, LBR is
+	 * only frozen and can be re-enabled.
+	 */
+	if (pmu_enabled) {
+		cpuc->enabled =3D 1;
+		___intel_pmu_enable_all();
+	}
+	if (lbr_enabled)
+		intel_pmu_lbr_enable_all(false);
+
 	local_irq_restore(flags);
 	return cnt;
 }
@@ -2837,27 +2852,43 @@ __intel_pmu_snapshot_branch_stack(struct perf_branch_=
entry *entries,
 static int
 intel_pmu_snapshot_branch_stack(struct perf_branch_entry *entries, unsigned =
int cnt)
 {
+	struct cpu_hw_events *cpuc;
 	unsigned long flags;
+	int pmu_enabled;
+	int lbr_enabled;
=20
 	/* must not have branches... */
 	local_irq_save(flags);
+	cpuc =3D this_cpu_ptr(&cpu_hw_events);
+	pmu_enabled =3D cpuc->enabled;
+	lbr_enabled =3D cpuc->lbr_enabled;
+	cpuc->enabled =3D 0;
 	__intel_pmu_disable_all(false); /* we don't care about BTS */
 	__intel_pmu_lbr_disable();
 	/*            ... until here */
-	return __intel_pmu_snapshot_branch_stack(entries, cnt, flags);
+	return __intel_pmu_snapshot_branch_stack(entries, cnt, flags,
+						 pmu_enabled, lbr_enabled);
 }
=20
 static int
 intel_pmu_snapshot_arch_branch_stack(struct perf_branch_entry *entries, unsi=
gned int cnt)
 {
+	struct cpu_hw_events *cpuc;
 	unsigned long flags;
+	int pmu_enabled;
+	int lbr_enabled;
=20
 	/* must not have branches... */
 	local_irq_save(flags);
+	cpuc =3D this_cpu_ptr(&cpu_hw_events);
+	pmu_enabled =3D cpuc->enabled;
+	lbr_enabled =3D cpuc->lbr_enabled;
+	cpuc->enabled =3D 0;
 	__intel_pmu_disable_all(false); /* we don't care about BTS */
 	__intel_pmu_arch_lbr_disable();
 	/*            ... until here */
-	return __intel_pmu_snapshot_branch_stack(entries, cnt, flags);
+	return __intel_pmu_snapshot_branch_stack(entries, cnt, flags,
+						 pmu_enabled, lbr_enabled);
 }
=20
 /*
