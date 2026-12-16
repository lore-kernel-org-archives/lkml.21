Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415989;
	b=xA+MfWt6EFJitfT42rOUma5qh1kvB4NYaC7PVBA3RKjWJ4+8hx2tT8tX3PWDuHqzFu6w
	 GplUWZF8zBtVBsJoArEq/bPSFIwOFxmMvf3WF6O6lOAP5uqoticTZEKm6HeUTJ46nD8L9
	 fvKObZdNO0/2VGrq+3GRcPNswGwE22ripw9Deu7bmmmtnZPZoyU0kEKZVthSVzuGuDKJH
	 /Vi2jbQ7d1TVhOGnxivVyU2pYExIki9uAFQbE7V1IEhO/ND+F8xIjduHHTmmqSt0EN9BP
	 AlnVeIRTXhXJlqHt3DhY3ad7wBSRZTDz6fO6a9NF1iuQuNKbtrMQdaelNxXkDYAhXgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415989;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=g6//CJ1kMHZ/Qzhjgu/YULGQLE8fgWCTngo91Lvf1T0=;
	b=FsIBP0BZblQBaZ7M3Q5pHQnYzBvwJbJ8O3fB0V/MAuUyJWhbRATC5ut79q/s7IeMBd+I
	 mvl9DiF1OpIS/elyXpfmKRyBlHVsKZIlvZhOChYhSi2YUGqDo9OZpijfZRuXYYF90GXJ8
	 sK4/vyoFySCKtDR6AH2DK67iBaHUebMmIYNJlJKrHQcwbNnjY+XU+XptPKofzP9gHhWN/
	 h1+A0hBZ4iZbyu7UEFBIe1Bczc0v888BAH2j80Zs3TwSW5YyH7z5VNpZpzftXEIiKs7k+
	 Rc4TZGmVwfmnBCtaoGBkpqIH2gEHz5Ll06YQePYdytLz5yB/mIrrGFrW2ye3s7A3xAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3ZDZuZPw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Nf09n7j1;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FAB606A68A;
	Wed, 16 Dec 2026 10:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FAB606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3ZDZuZPw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Nf09n7j1
Date: Wed, 16 Dec 2026 10:13:03 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415984;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g6//CJ1kMHZ/Qzhjgu/YULGQLE8fgWCTngo91Lvf1T0=;
	b=3ZDZuZPwBa1XvU1FK8E1JjibYpRJc7t33oLGjUZwrSkH8g+PPnlcnBy1LTK4QWkAktPAxA
	fTc8jgWhcxRJKPq2PytLmtT02HY7o3atv1GZFOFVrRX1LL08aMvH9r0FpU4dlw5ezmbok+
	luVsaXcowhRzn3kCKbA4ZAP9E8u3/QrOy5xJaKhrhOsWrXT14G1Uc+RyfN4vREQVn1C2WU
	//ONqMU6CcOqnRTOmqrygx5ziFtaW+8yXk+RlBpqjbENFfP07DvFz+Joihh2rl6/xX2W4x
	LY0fX3dLm8u3YnM+14ZoSPvZ3n3UeZpTTeCMdLbDOeBk920e/KsaKDZtT6QIXQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415984;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g6//CJ1kMHZ/Qzhjgu/YULGQLE8fgWCTngo91Lvf1T0=;
	b=Nf09n7j1ole5Pw96BCkiLWGxBX+fkI8/LUdbSSIsj4EZ24L7g1Yshr/XIjaYnvkhL3NGCJ
	thPHKWWt7T3zhVCw==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86: Add lbr_enabled to track LBR state
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-6-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-6-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598396.3929465.6354735522612759941.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     767159418d76655d965d15f1f2ac237c1c35d267
Gitweb:        https://git.kernel.org/tip/767159418d76655d965d15f1f2ac237c1c3=
5d267
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:34 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:40 +01:00

perf/x86: Add lbr_enabled to track LBR state

Add a lbr_enabled flag to track whether LBR is enabled. This allows the
branch snapshot callbacks to avoid blindly re-enabling LBR in
perf_snapshot_branch_stack() without checking whether LBR has already
been disabled.

Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-6-dapeng1.mi@linux.inte=
l.com
---
 arch/x86/events/amd/lbr.c    |  2 ++
 arch/x86/events/intel/core.c |  5 +++++
 arch/x86/events/intel/lbr.c  |  2 ++
 arch/x86/events/perf_event.h |  9 +++++++++
 4 files changed, 18 insertions(+)

diff --git a/arch/x86/events/amd/lbr.c b/arch/x86/events/amd/lbr.c
index 6c93b80..400c94e 100644
--- a/arch/x86/events/amd/lbr.c
+++ b/arch/x86/events/amd/lbr.c
@@ -399,6 +399,8 @@ void amd_pmu_lbr_enable_all(void)
 	if (!cpuc->lbr_users || !x86_pmu.lbr_nr)
 		return;
=20
+	cpuc->lbr_enabled =3D 1;
+
 	/* Set hardware branch filter */
 	if (cpuc->lbr_select) {
 		lbr_select =3D cpuc->lbr_sel->config & LBR_SELECT_MASK;
diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index d8d2412..8f308ea 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -4001,6 +4001,11 @@ static int intel_pmu_handle_irq(struct pt_regs *regs)
 	 * It needs to be restored when leaving the handler.
 	 */
 	pmu_enabled =3D cpuc->enabled;
+
+	/* If PMU version < 4, LBR freeze disables LBR. */
+	if (x86_pmu.version < 4)
+		cpuc->lbr_enabled =3D 0;
+
 	/*
 	 * In general, the early ACK is only applied for old platforms.
 	 * For the big core starts from Haswell, the late ACK should be
diff --git a/arch/x86/events/intel/lbr.c b/arch/x86/events/intel/lbr.c
index 79303fb..fe8b303 100644
--- a/arch/x86/events/intel/lbr.c
+++ b/arch/x86/events/intel/lbr.c
@@ -132,6 +132,8 @@ static void __intel_pmu_lbr_enable(bool pmi)
 	if (pmi && x86_pmu.version >=3D 4)
 		return;
=20
+	cpuc->lbr_enabled =3D 1;
+
 	/*
 	 * No need to reprogram LBR_SELECT in a PMI, as it
 	 * did not change.
diff --git a/arch/x86/events/perf_event.h b/arch/x86/events/perf_event.h
index e274802..a4aab81 100644
--- a/arch/x86/events/perf_event.h
+++ b/arch/x86/events/perf_event.h
@@ -473,6 +473,7 @@ struct cpu_hw_events {
 	unsigned long		active_mask[BITS_TO_LONGS(X86_PMC_IDX_MAX)];
 	unsigned long		dirty[BITS_TO_LONGS(X86_PMC_IDX_MAX)];
 	int			enabled;
+	int			lbr_enabled;
=20
 	int			n_events; /* the # of events in the below arrays */
 	int			n_added;  /* the # last events in the below arrays;
@@ -1676,8 +1677,11 @@ int amd_pmu_lbr_hw_config(struct perf_event *event);
=20
 static __always_inline void __amd_pmu_lbr_disable(void)
 {
+	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
 	u64 dbg_ctl, dbg_extn_cfg;
=20
+	cpuc->lbr_enabled =3D 0;
+
 	rdmsrq(MSR_AMD_DBG_EXTN_CFG, dbg_extn_cfg);
 	wrmsrq(MSR_AMD_DBG_EXTN_CFG, dbg_extn_cfg & ~DBG_EXTN_CFG_LBRV2EN);
=20
@@ -1829,13 +1833,18 @@ static __always_inline void __intel_pmu_pebs_disable_=
all(void)
=20
 static __always_inline void __intel_pmu_arch_lbr_disable(void)
 {
+	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
+
+	cpuc->lbr_enabled =3D 0;
 	wrmsrq(MSR_ARCH_LBR_CTL, 0);
 }
=20
 static __always_inline void __intel_pmu_lbr_disable(void)
 {
+	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
 	u64 debugctl;
=20
+	cpuc->lbr_enabled =3D 0;
 	rdmsrq(MSR_IA32_DEBUGCTLMSR, debugctl);
 	debugctl &=3D ~(DEBUGCTLMSR_LBR | DEBUGCTLMSR_FREEZE_LBRS_ON_PMI);
 	wrmsrq(MSR_IA32_DEBUGCTLMSR, debugctl);
