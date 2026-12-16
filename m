Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415988;
	b=Z7gbGVk5Kg3kktw2XLhDKcFw2TZj/uIGkqkHd6ZdMhKOIpE/ZDQHh4VqA6kxLY03ZCvW
	 odMbiVXsqKnYaof2t/AJP+U1SOc4GDBAR/dA74ax7x/HKEHp8FVX/p5PwWCOaPPFg/qFS
	 D0FYmNQbkkzLt6DMq3LsV4CoMOlWHboee2xhzpv4XYJQERygq1w3lmQqTiK/IHKkg/vkY
	 Z5so8TZXLxIqff0nODhhShghPFAs8HJXzkbSUyENKs7iAJCQLYQuV3MdbgxukqONq8RUK
	 1ukEfBoEkNcI941XjIWsiJYFJAA/9kkgBUq6UAPttBCvLDzv8dNOvUEE1mvLENVmTcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415988;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=dRcUs0savaemUD9X/ePNO+iBdQLrV1bgp5vAiGmLngg=;
	b=h/+ZW7Wu+Mh1ersLtmr6jb2cOaL3oUWgxD8nZ3IP3iDSmbd20pi4x90uaIvR1xlwV/+g
	 llVSHcTkjZACLnMQl2kwe0pa5trRnK786mwpw/jZPiSceFLmjAdk7OaC/W0D4CUVH+8bd
	 moQkbpUJEhIjOvTs8PzDwCTwgd6rV8Au+WEg/sN6xlZCubPym/YjV0lWQlgcsXtCUSliB
	 rLgGTo/p/UTqt4rciOqmg3F1AnUtQXO1WRJXEKj+ApVnpwPo6o4UAhTSkw4sgoj66gZfr
	 cvpVLzS2AJC9SCCIcDzcd2dCQAOrmgbulEoYXjpBzorYp6nyRaz+D616HhN/OaGkOEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="4H0NJSZ/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=WCljM+2w;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0B7606A6A8;
	Wed, 16 Dec 2026 10:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D0B7606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=4H0NJSZ/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=WCljM+2w
Date: Wed, 16 Dec 2026 10:13:02 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415983;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dRcUs0savaemUD9X/ePNO+iBdQLrV1bgp5vAiGmLngg=;
	b=4H0NJSZ/iiWtcvgUg9JmiPfAzCe8qwtBIccXT3eYWiKaSnrwXeCT3e711UoCfv9tSjNF/m
	AHXHAnI9UgiDayT40iHF40Jqe4e3Exo9K/6S8iKIQOvq0QY1Ymme8ocb8EBd560VH2rdW/
	ynfu8W9u0uqxItBXZ2Y3jNCSElGSPj2vlhQT3OzfI+kaIe+qt8g0ceXkTHhPFopuPh0Gk+
	5twusCqNZsVVs9uI9hQjLjeOlPVZ6vm0pcdV7L7jgKX+Zb1ayuJytc/Oq4z3e5U+G3CYjH
	UvxCodMniwW3rHel2w3NOJIhriKPK4vE0RNoLsc4JFNf9TUsu/8Lhqgtl3fGNg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415983;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dRcUs0savaemUD9X/ePNO+iBdQLrV1bgp5vAiGmLngg=;
	b=WCljM+2wGgm20kOAA5zfNqMvPOubOU+syt3JADY1UQZQTaV1XTpxVWXRYMtKYAAYi8oHQw
	FjQNiqmOBZ6Jb3CQ==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel: Allow LBR read helpers to operate on
 explicit stacks
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-12-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-12-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598265.3929465.18400729123220079095.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     bbaee7c88a6327f27907b78c2e1f668acd6fb5fd
Gitweb:        https://git.kernel.org/tip/bbaee7c88a6327f27907b78c2e1f668acd6=
fb5fd
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:40 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:42 +01:00

perf/x86/intel: Allow LBR read helpers to operate on explicit stacks

The LBR read helpers currently assume the default stack,
cpuc->__lbr_stack, and therefore cannot be reused for other LBR
stacks that may be in use. Extend the *_lbr_read() helpers to take
an explicit LBR stack argument, so they can operate on any LBR stack
instead of only the default one.

Do the same for intel_pmu_store_lbr() and intel_pmu_lbr_filter(), and
pass the LBR counters array explicitly as well, since it is filtered
together with the stack.

No functional change intended.

Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-12-dapeng1.mi@linux.int=
el.com
---
 arch/x86/events/amd/brs.c    |  2 +-
 arch/x86/events/amd/lbr.c    |  2 +-
 arch/x86/events/intel/core.c |  4 +-
 arch/x86/events/intel/lbr.c  | 89 +++++++++++++++++++----------------
 arch/x86/events/perf_event.h | 16 +++---
 5 files changed, 64 insertions(+), 49 deletions(-)

diff --git a/arch/x86/events/amd/brs.c b/arch/x86/events/amd/brs.c
index 1906d12..475e369 100644
--- a/arch/x86/events/amd/brs.c
+++ b/arch/x86/events/amd/brs.c
@@ -316,7 +316,7 @@ void amd_brs_drain(void)
=20
 	num =3D tos - start + 1;
=20
-	cpu_init_lbr_stack(cpuc, num);
+	cpu_init_lbr_stack(cpu_lbr_stack(cpuc), num);
=20
 	/*
 	 * BRS is only one pass (saturation) from MSROFF to depth-1
diff --git a/arch/x86/events/amd/lbr.c b/arch/x86/events/amd/lbr.c
index 3e4e5e9..95898a1 100644
--- a/arch/x86/events/amd/lbr.c
+++ b/arch/x86/events/amd/lbr.c
@@ -179,7 +179,7 @@ void amd_pmu_lbr_read(void)
 		return;
 	}
=20
-	cpu_init_lbr_stack(cpuc, x86_pmu.lbr_nr);
+	cpu_init_lbr_stack(cpu_lbr_stack(cpuc), x86_pmu.lbr_nr);
=20
 	for (i =3D 0; i < x86_pmu.lbr_nr; i++) {
 		entry.from.full	=3D amd_pmu_lbr_get_from(i);
diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 5eb806f..becb591 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -2826,7 +2826,7 @@ __intel_pmu_snapshot_branch_stack(struct perf_branch_en=
try *entries,
 {
 	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
=20
-	intel_pmu_lbr_read();
+	intel_pmu_lbr_read(cpu_lbr_stack(cpuc), cpuc->lbr_counters);
 	cnt =3D min_t(unsigned int, cnt, cpu_lbr_stack(cpuc)->nr);
=20
 	memcpy(entries, cpu_lbr_stack(cpuc)->entries,
@@ -4063,7 +4063,7 @@ static int intel_pmu_handle_irq(struct pt_regs *regs)
=20
 	loops =3D 0;
 again:
-	intel_pmu_lbr_read();
+	intel_pmu_lbr_read(cpu_lbr_stack(cpuc), cpuc->lbr_counters);
=20
 	/*
 	 * Keep the LBR state frozen throughout PMI handling so that the PMI
diff --git a/arch/x86/events/intel/lbr.c b/arch/x86/events/intel/lbr.c
index 15d779f..b60719a 100644
--- a/arch/x86/events/intel/lbr.c
+++ b/arch/x86/events/intel/lbr.c
@@ -105,7 +105,9 @@
=20
 #define ARCH_LBR_CTL_MASK			0x7f000e
=20
-static void intel_pmu_lbr_filter(struct cpu_hw_events *cpuc);
+static void intel_pmu_lbr_filter(struct cpu_hw_events *cpuc,
+				 struct perf_branch_stack *lbr_stack,
+				 u64 *lbr_counters);
=20
 static __always_inline bool is_lbr_call_stack_bit_set(u64 config)
 {
@@ -740,13 +742,14 @@ void intel_pmu_lbr_disable_all(void)
 	}
 }
=20
-void intel_pmu_lbr_read_32(struct cpu_hw_events *cpuc)
+void intel_pmu_lbr_read_32(struct cpu_hw_events *cpuc,
+			   struct perf_branch_stack *lbr_stack)
 {
 	unsigned long mask =3D x86_pmu.lbr_nr - 1;
 	u64 tos =3D intel_pmu_lbr_tos();
 	int i;
=20
-	cpu_init_lbr_stack(cpuc, x86_pmu.lbr_nr);
+	cpu_init_lbr_stack(lbr_stack, x86_pmu.lbr_nr);
 	for (i =3D 0; i < x86_pmu.lbr_nr; i++) {
 		unsigned long lbr_idx =3D (tos - i) & mask;
 		union {
@@ -759,13 +762,13 @@ void intel_pmu_lbr_read_32(struct cpu_hw_events *cpuc)
=20
 		rdmsrq(x86_pmu.lbr_from + lbr_idx, msr_lastbranch.lbr);
=20
-		cpu_lbr_stack(cpuc)->entries[i] =3D (struct perf_branch_entry){
+		lbr_stack->entries[i] =3D (struct perf_branch_entry){
 			.from	=3D msr_lastbranch.from,
 			.to	=3D msr_lastbranch.to,
 		};
 	}
-	cpu_lbr_stack(cpuc)->nr =3D i;
-	cpu_lbr_stack(cpuc)->hw_idx =3D tos;
+	lbr_stack->nr =3D i;
+	lbr_stack->hw_idx =3D tos;
 }
=20
 /*
@@ -773,7 +776,8 @@ void intel_pmu_lbr_read_32(struct cpu_hw_events *cpuc)
  * is the same as the linear address, allowing us to merge the LIP and EIP
  * LBR formats.
  */
-void intel_pmu_lbr_read_64(struct cpu_hw_events *cpuc)
+void intel_pmu_lbr_read_64(struct cpu_hw_events *cpuc,
+			   struct perf_branch_stack *lbr_stack)
 {
 	bool need_info =3D false, call_stack =3D false;
 	unsigned long mask =3D x86_pmu.lbr_nr - 1;
@@ -788,7 +792,7 @@ void intel_pmu_lbr_read_64(struct cpu_hw_events *cpuc)
 			call_stack =3D true;
 	}
=20
-	cpu_init_lbr_stack(cpuc, num);
+	cpu_init_lbr_stack(lbr_stack, num);
 	for (i =3D 0; i < num; i++) {
 		unsigned long lbr_idx =3D (tos - i) & mask;
 		u64 from, to, mis =3D 0, pred =3D 0, in_tx =3D 0, abort =3D 0;
@@ -849,7 +853,7 @@ void intel_pmu_lbr_read_64(struct cpu_hw_events *cpuc)
 		if (abort && x86_pmu.lbr_double_abort && out > 0)
 			out--;
=20
-		cpu_lbr_stack(cpuc)->entries[out] =3D (struct perf_branch_entry){
+		lbr_stack->entries[out] =3D (struct perf_branch_entry){
 			.from		=3D from,
 			.to		=3D to,
 			.mispred	=3D mis,
@@ -860,8 +864,8 @@ void intel_pmu_lbr_read_64(struct cpu_hw_events *cpuc)
 		};
 		out++;
 	}
-	cpu_lbr_stack(cpuc)->nr =3D out;
-	cpu_lbr_stack(cpuc)->hw_idx =3D tos;
+	lbr_stack->nr =3D out;
+	lbr_stack->hw_idx =3D tos;
 }
=20
 static DEFINE_STATIC_KEY_FALSE(x86_lbr_mispred);
@@ -902,17 +906,19 @@ static __always_inline u16 get_lbr_cycles(u64 info)
=20
 static_assert((64 - PERF_BRANCH_ENTRY_INFO_BITS_MAX) > LBR_INFO_BR_CNTR_NUM =
* LBR_INFO_BR_CNTR_BITS);
=20
-static void intel_pmu_store_lbr(struct cpu_hw_events *cpuc,
-				struct lbr_entry *entries)
+static void intel_pmu_store_lbr(struct lbr_entry *entries,
+				struct perf_branch_stack *lbr_stack)
 {
+	struct perf_branch_entry *e;
 	struct lbr_entry *lbr;
 	u64 from, to, info;
 	bool mispred;
 	int i;
=20
-	cpu_init_lbr_stack(cpuc, x86_pmu.lbr_nr);
+	cpu_init_lbr_stack(lbr_stack, x86_pmu.lbr_nr);
 	for (i =3D 0; i < x86_pmu.lbr_nr; i++) {
 		lbr =3D entries ? &entries[i] : NULL;
+		e =3D &lbr_stack->entries[i];
=20
 		from =3D rdlbr_from(i, lbr);
 		/*
@@ -926,7 +932,7 @@ static void intel_pmu_store_lbr(struct cpu_hw_events *cpu=
c,
=20
 		mispred =3D get_lbr_mispred(info);
=20
-		cpu_lbr_stack(cpuc)->entries[i] =3D (struct perf_branch_entry){
+		*e =3D (struct perf_branch_entry){
 			.from		=3D from,
 			.to		=3D to,
 			.mispred	=3D mispred,
@@ -947,7 +953,7 @@ static void intel_pmu_store_lbr(struct cpu_hw_events *cpu=
c,
 		};
 	}
=20
-	cpu_lbr_stack(cpuc)->nr =3D i;
+	lbr_stack->nr =3D i;
 }
=20
 /*
@@ -998,37 +1004,41 @@ void intel_pmu_lbr_save_brstack(struct perf_sample_dat=
a *data,
 	perf_sample_save_brstack(data, event, cpu_lbr_stack(cpuc), NULL);
 }
=20
-static void intel_pmu_arch_lbr_read(struct cpu_hw_events *cpuc)
+static void intel_pmu_arch_lbr_read(struct cpu_hw_events *cpuc,
+				    struct perf_branch_stack *lbr_stack)
 {
-	intel_pmu_store_lbr(cpuc, NULL);
+	intel_pmu_store_lbr(NULL, lbr_stack);
 }
=20
-static void intel_pmu_arch_lbr_read_xsave(struct cpu_hw_events *cpuc)
+static void
+intel_pmu_arch_lbr_read_xsave(struct cpu_hw_events *cpuc,
+			      struct perf_branch_stack *lbr_stack)
 {
 	struct x86_perf_task_context_arch_lbr_xsave *xsave =3D cpuc->lbr_xsave;
=20
 	if (!xsave) {
-		intel_pmu_store_lbr(cpuc, NULL);
+		intel_pmu_store_lbr(NULL, lbr_stack);
 		return;
 	}
 	xsave->header.xfeatures =3D 0;
 	xsaves(&xsave->xsave, XFEATURE_MASK_LBR);
=20
 	if (xsave->header.xfeatures & XFEATURE_MASK_LBR) {
-		intel_pmu_store_lbr(cpuc, xsave->lbr.entries);
+		intel_pmu_store_lbr(xsave->lbr.entries, lbr_stack);
 	} else {
 		/* Clear the LBR stack to avoid leaking stale entries. */
-		cpu_lbr_stack(cpuc)->nr =3D 0;
+		lbr_stack->nr =3D 0;
 	}
 }
=20
-void intel_pmu_lbr_read(void)
+void intel_pmu_lbr_read(struct perf_branch_stack *lbr_stack,
+			u64 *lbr_counters)
 {
 	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
=20
 	if (!cpuc->lbr_users || vlbr_exclude_host()) {
-		/* Reset lbr_stack.nr to prevent stale data leakage. */
-		cpu_lbr_stack(cpuc)->nr =3D 0;
+		/* Reset lbr_stack->nr to prevent stale data leakage. */
+		lbr_stack->nr =3D 0;
 		return;
 	}
=20
@@ -1041,9 +1051,9 @@ void intel_pmu_lbr_read(void)
 	if (cpuc->lbr_users =3D=3D cpuc->lbr_pebs_users)
 		return;
=20
-	x86_pmu.lbr_read(cpuc);
+	x86_pmu.lbr_read(cpuc, lbr_stack);
=20
-	intel_pmu_lbr_filter(cpuc);
+	intel_pmu_lbr_filter(cpuc, lbr_stack, lbr_counters);
 }
=20
 /*
@@ -1226,7 +1236,9 @@ static const int arch_lbr_br_type_map[ARCH_LBR_BR_TYPE_=
MAP_MAX] =3D {
  * in PERF_SAMPLE_BRANCH_STACK sample may vary.
  */
 static void
-intel_pmu_lbr_filter(struct cpu_hw_events *cpuc)
+intel_pmu_lbr_filter(struct cpu_hw_events *cpuc,
+		     struct perf_branch_stack *lbr_stack,
+		     u64 *lbr_counters)
 {
 	int br_sel =3D cpuc->br_sel;
 	int i, j, type, from_plm, to_plm;
@@ -1239,8 +1251,8 @@ intel_pmu_lbr_filter(struct cpu_hw_events *cpuc)
 	    ((br_sel & X86_BR_TYPE_SAVE) !=3D X86_BR_TYPE_SAVE))
 		return;
=20
-	for (i =3D 0; i < cpu_lbr_stack(cpuc)->nr; i++) {
-		struct perf_branch_entry *be =3D &cpu_lbr_stack(cpuc)->entries[i];
+	for (i =3D 0; i < lbr_stack->nr; i++) {
+		struct perf_branch_entry *be =3D &lbr_stack->entries[i];
=20
 		from =3D be->from;
 		to =3D be->to;
@@ -1284,22 +1296,21 @@ intel_pmu_lbr_filter(struct cpu_hw_events *cpuc)
 		return;
=20
 	/* remove all entries with from=3D0 */
-	lbr_nr =3D cpu_lbr_stack(cpuc)->nr;
+	lbr_nr =3D lbr_stack->nr;
 	for (i =3D 0; i < lbr_nr; ) {
-		if (!cpu_lbr_stack(cpuc)->entries[i].from) {
+		if (!lbr_stack->entries[i].from) {
 			j =3D i;
 			while (++j < lbr_nr) {
-				cpu_lbr_stack(cpuc)->entries[j-1] =3D
-					cpu_lbr_stack(cpuc)->entries[j];
-				cpuc->lbr_counters[j-1] =3D cpuc->lbr_counters[j];
+				lbr_stack->entries[j-1] =3D lbr_stack->entries[j];
+				lbr_counters[j-1] =3D lbr_counters[j];
 			}
 			lbr_nr--;
-			if (!cpu_lbr_stack(cpuc)->entries[i].from)
+			if (!lbr_stack->entries[i].from)
 				continue;
 		}
 		i++;
 	}
-	cpu_lbr_stack(cpuc)->nr =3D lbr_nr;
+	lbr_stack->nr =3D lbr_nr;
 }
=20
 void intel_pmu_store_pebs_lbrs(struct lbr_entry *lbr)
@@ -1313,8 +1324,8 @@ void intel_pmu_store_pebs_lbrs(struct lbr_entry *lbr)
 	else
 		cpu_lbr_stack(cpuc)->hw_idx =3D intel_pmu_lbr_tos();
=20
-	intel_pmu_store_lbr(cpuc, lbr);
-	intel_pmu_lbr_filter(cpuc);
+	intel_pmu_store_lbr(lbr, cpu_lbr_stack(cpuc));
+	intel_pmu_lbr_filter(cpuc, cpu_lbr_stack(cpuc), cpuc->lbr_counters);
 }
=20
 /*
diff --git a/arch/x86/events/perf_event.h b/arch/x86/events/perf_event.h
index e3d625a..fa0af52 100644
--- a/arch/x86/events/perf_event.h
+++ b/arch/x86/events/perf_event.h
@@ -594,13 +594,13 @@ static __always_inline struct perf_branch_stack *cpu_lb=
r_stack(struct cpu_hw_eve
 	return (struct perf_branch_stack *)cpuc->__lbr_stack;
 }
=20
-static __always_inline void cpu_init_lbr_stack(struct cpu_hw_events *cpuc, i=
nt nr)
+static __always_inline void cpu_init_lbr_stack(struct perf_branch_stack *lbr=
_stack, int nr)
 {
 	/*
 	 * Initialize the branch-stack count before populating entries[]
 	 * to avoid UBSAN complaints from the __counted_by(nr) flexible array.
 	 */
-	cpu_lbr_stack(cpuc)->nr =3D nr;
+	lbr_stack->nr =3D nr;
 }
=20
 #define __EVENT_CONSTRAINT_RANGE(c, e, n, m, w, o, f) {	\
@@ -1207,7 +1207,8 @@ struct x86_pmu {
 	unsigned int	lbr_counters:4;
=20
 	void		(*lbr_reset)(void);
-	void		(*lbr_read)(struct cpu_hw_events *cpuc);
+	void		(*lbr_read)(struct cpu_hw_events *cpuc,
+				    struct perf_branch_stack *lbr_stack);
 	void		(*lbr_save)(void *ctx);
 	void		(*lbr_restore)(void *ctx);
=20
@@ -2007,11 +2008,14 @@ void intel_pmu_lbr_enable_all(bool pmi);
=20
 void intel_pmu_lbr_disable_all(void);
=20
-void intel_pmu_lbr_read(void);
+void intel_pmu_lbr_read(struct perf_branch_stack *lbr_stack,
+			u64 *lbr_counters);
=20
-void intel_pmu_lbr_read_32(struct cpu_hw_events *cpuc);
+void intel_pmu_lbr_read_32(struct cpu_hw_events *cpuc,
+			   struct perf_branch_stack *lbr_stack);
=20
-void intel_pmu_lbr_read_64(struct cpu_hw_events *cpuc);
+void intel_pmu_lbr_read_64(struct cpu_hw_events *cpuc,
+			   struct perf_branch_stack *lbr_stack);
=20
 void intel_pmu_lbr_save(void *ctx);
=20
