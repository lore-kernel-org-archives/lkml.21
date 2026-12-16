Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415988;
	b=LRJBiSHaJSTbhxYv/DNDKvdP4UWKn9m5qA6TvYOXsmBhusUUZDNH5eRJpnjyObJcdslJ
	 urKD+xIHdRGHle8z1O5TofmD2XO1ouUt8eNmL/FbeJn/Fa6qN/B/tKWl5o9BHZPd84xKg
	 dDc7ms3ZOyl3ECWIa0DT/M3aHgq9o8ay7CWhbp36KggUU2yxPZRJ44h3Ca+NTWEZ51qr6
	 3mE2CyMHgZS5qxR1S9lN8W5X/NZp5lKvWcnCJkcD+CmImm9pcq4zBUxLSpda2TImjtgrE
	 pmPbujeWERiuTwVYAKTZeJ5IGUC+jXeh290UK/6h+Kw8OWnoXE8SwOmnSOPJar5H7pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415988;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=De8iSndWJfxsxOi/aaGqfaJPsLgLmXybdMb2XufhLVw=;
	b=VNAM9ivWSIncf+BRJnqoIZa8kMbD187XOtGrAD/ktQ8dK0t/UwQlDKHWM9vD5V4jDTEI
	 YDDglgLPlD0ae3VHHgPIRmar4vAMomTPrLViy83Ie8x5knmF0kJ7dvmHY1sAPJZCTYgbT
	 jzb1SeFJ7KlK5bYrNI0Hv4EepKrZsrCv3AUH5n2v8Tjju3GCvQvszSNfD5KSZVQgMw4oV
	 rQzb4RtqPPv7A8PPASvkw9hESsEWH6C2mA0m3acbERjHFmtJiGFJVv/tCAiDtvpjwWA4g
	 dOnH9lii8kaj2llhFZ5n4kuV+PyeVxHwzAy/BduY5zEdm+6/EDXZFdjph5hswer8Sog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=S1mdxluy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=jtXUxc3k;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0EB606A6A9;
	Wed, 16 Dec 2026 10:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D0EB606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=S1mdxluy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=jtXUxc3k
Date: Wed, 16 Dec 2026 10:13:02 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415983;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=De8iSndWJfxsxOi/aaGqfaJPsLgLmXybdMb2XufhLVw=;
	b=S1mdxluyZCiT3Xe5L9/Wvc8UO0icmV+9RxLDyeKgUAa19ndpmINu/+ppnlOjeSktDlXM4X
	/KbwhIFd6WGeZhAZKGiVNWt6zytJMT3MPqVqb5Pf1dEcxvnODsxsdyGxcruORMILTjzEuA
	CFUpC1gNasjvQtZ9MWJrmv/7Eqa2IUZbnzMA10Se0eTvKhFaTpoJB1PZyFu4BZnhEN1dfX
	C8IzagPpbkI1487R8XjhZamKppM9ToQH2KwTX/KVPvCKBBsFTe+5HwTFoPiN2C9gxcLCRa
	NyFCRgCeIHnsW0Me/OK0zqsiCNW9MhktxjdPHFZ4pTOllQWlclOO7+AsxJUlQA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415983;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=De8iSndWJfxsxOi/aaGqfaJPsLgLmXybdMb2XufhLVw=;
	b=jtXUxc3kW7Rm7zWtLcyRB1BrH9UUc0qzFAxndxqu7jaKEet9ikneOPqdOlSIDXnhCf/z7p
	b90GFW7yFGwZ2xAA==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: perf/core] perf: Add counted-bounds tracking for perf_branch_stack
Cc: Peter Zijlstra <peterz@infradead.org>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-11-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-11-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598289.3929465.472205089052885011.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     5d282bc676dba0333919e496172a5ca0c939d8ea
Gitweb:        https://git.kernel.org/tip/5d282bc676dba0333919e496172a5ca0c93=
9d8ea
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:39 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:41 +01:00

perf: Add counted-bounds tracking for perf_branch_stack

struct perf_branch_stack uses a trailing flexible array member,
entries[], whose valid length is tracked by nr. When this structure
is embedded as a value member in cpu_hw_events, the compiler can treat
the trailing flexible array as having a fixed zero-length layout under
-fstrict-flex-arrays=3D3 and UBSan, which can lead to strict array-bounds
diagnostics when entries[] is indexed.

Annotate entries[] with __counted_by(nr) so the compiler and sanitizer
track the array length from the nr field. Because a structure containing
a counted flexible array cannot be embedded as a value member, switch
the per-CPU LBR/BHRB stacks to raw backing arrays and add accessors that
return the struct perf_branch_stack view.

Also initialize the branch-stack count before populating entries[] to
avoid false-positive bounds checks while the stack is being filled.

No functional change intended.

Suggested-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-11-dapeng1.mi@linux.int=
el.com
---
 arch/powerpc/perf/core-book3s.c | 47 +++++++++++------
 arch/x86/events/amd/brs.c       |  7 +--
 arch/x86/events/amd/core.c      | 10 ++--
 arch/x86/events/amd/lbr.c       | 44 +++++++++-------
 arch/x86/events/core.c          |  2 +-
 arch/x86/events/intel/core.c    |  5 +-
 arch/x86/events/intel/ds.c      | 12 ++--
 arch/x86/events/intel/lbr.c     | 89 ++++++++++++++++----------------
 arch/x86/events/perf_event.h    | 19 ++++++-
 drivers/perf/arm_brbe.c         |  5 ++-
 include/linux/perf_event.h      |  2 +-
 11 files changed, 149 insertions(+), 93 deletions(-)

diff --git a/arch/powerpc/perf/core-book3s.c b/arch/powerpc/perf/core-book3s.c
index 10ded86..07e54f6 100644
--- a/arch/powerpc/perf/core-book3s.c
+++ b/arch/powerpc/perf/core-book3s.c
@@ -30,6 +30,8 @@
 #define BHRB_PREDICTION		0x0000000000000001
 #define BHRB_EA			0xFFFFFFFFFFFFFFFCUL
=20
+#define BHRB_STACK_SIZE		struct_size_t(struct perf_branch_stack, entries, BH=
RB_MAX_ENTRIES)
+
 struct cpu_hw_events {
 	int n_events;
 	int n_percpu;
@@ -54,8 +56,7 @@ struct cpu_hw_events {
 	u64				bhrb_filter;	/* BHRB HW branch filter */
 	unsigned int			bhrb_users;
 	void				*bhrb_context;
-	struct	perf_branch_stack	bhrb_stack;
-	struct	perf_branch_entry	bhrb_entries[BHRB_MAX_ENTRIES];
+	u64				__bhrb_stack[BHRB_STACK_SIZE / sizeof(u64)];
 	u64				ic_init;
=20
 	/* Store the PMC values */
@@ -177,6 +178,20 @@ static bool regs_use_siar(struct pt_regs *regs)
 	return ((TRAP(regs) =3D=3D INTERRUPT_PERFMON) && regs->result);
 }
=20
+static __always_inline struct perf_branch_stack *cpu_bhrb_stack(struct cpu_h=
w_events *cpuc)
+{
+	return (struct perf_branch_stack *)cpuc->__bhrb_stack;
+}
+
+static __always_inline void cpu_init_bhrb_stack(struct cpu_hw_events *cpuc, =
int nr)
+{
+	/*
+	 * Initialize the branch-stack count before populating entries[]
+	 * to avoid UBSAN complaints from the __counted_by(nr) flexible array.
+	 */
+	cpu_bhrb_stack(cpuc)->nr =3D nr;
+}
+
 /*
  * Things that are specific to 64-bit implementations.
  */
@@ -487,12 +502,15 @@ static __u64 power_pmu_bhrb_to(u64 addr)
 /* Processing BHRB entries */
 static void power_pmu_bhrb_read(struct perf_event *event, struct cpu_hw_even=
ts *cpuhw)
 {
+	struct perf_branch_stack *bhrb =3D cpu_bhrb_stack(cpuhw);
+	int r_index, u_index, pred;
 	u64 val;
 	u64 addr;
-	int r_index, u_index, pred;
=20
 	r_index =3D 0;
 	u_index =3D 0;
+
+	cpu_init_bhrb_stack(cpuhw, ppmu->bhrb_nr);
 	while (r_index < ppmu->bhrb_nr) {
 		/* Assembly read function */
 		val =3D read_bhrb(r_index++);
@@ -541,9 +559,9 @@ static void power_pmu_bhrb_read(struct perf_event *event,=
 struct cpu_hw_events *
 				/* Target branches use two entries
 				 * (ie. computed gotos/XL form)
 				 */
-				cpuhw->bhrb_entries[u_index].to =3D addr;
-				cpuhw->bhrb_entries[u_index].mispred =3D pred;
-				cpuhw->bhrb_entries[u_index].predicted =3D ~pred;
+				bhrb->entries[u_index].to =3D addr;
+				bhrb->entries[u_index].mispred =3D pred;
+				bhrb->entries[u_index].predicted =3D ~pred;
=20
 				/* Get from address in next entry */
 				val =3D read_bhrb(r_index++);
@@ -554,22 +572,21 @@ static void power_pmu_bhrb_read(struct perf_event *even=
t, struct cpu_hw_events *
 					r_index--;
 					addr =3D 0;
 				}
-				cpuhw->bhrb_entries[u_index].from =3D addr;
+				bhrb->entries[u_index].from =3D addr;
 			} else {
 				/* Branches to immediate field=20
 				   (ie I or B form) */
-				cpuhw->bhrb_entries[u_index].from =3D addr;
-				cpuhw->bhrb_entries[u_index].to =3D
-					power_pmu_bhrb_to(addr);
-				cpuhw->bhrb_entries[u_index].mispred =3D pred;
-				cpuhw->bhrb_entries[u_index].predicted =3D ~pred;
+				bhrb->entries[u_index].from =3D addr;
+				bhrb->entries[u_index].to =3D power_pmu_bhrb_to(addr);
+				bhrb->entries[u_index].mispred =3D pred;
+				bhrb->entries[u_index].predicted =3D ~pred;
 			}
 			u_index++;
=20
 		}
 	}
-	cpuhw->bhrb_stack.nr =3D u_index;
-	cpuhw->bhrb_stack.hw_idx =3D -1ULL;
+	bhrb->nr =3D u_index;
+	bhrb->hw_idx =3D -1ULL;
 	return;
 }
=20
@@ -2332,7 +2349,7 @@ static void record_and_restart(struct perf_event *event=
, unsigned long val,
 			struct cpu_hw_events *cpuhw;
 			cpuhw =3D this_cpu_ptr(&cpu_hw_events);
 			power_pmu_bhrb_read(event, cpuhw);
-			perf_sample_save_brstack(&data, event, &cpuhw->bhrb_stack, NULL);
+			perf_sample_save_brstack(&data, event, cpu_bhrb_stack(cpuhw), NULL);
 		}
=20
 		if (event->attr.sample_type & PERF_SAMPLE_DATA_SRC &&
diff --git a/arch/x86/events/amd/brs.c b/arch/x86/events/amd/brs.c
index 54b13fa..1906d12 100644
--- a/arch/x86/events/amd/brs.c
+++ b/arch/x86/events/amd/brs.c
@@ -282,7 +282,6 @@ void amd_brs_drain(void)
 {
 	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
 	struct perf_event *event =3D cpuc->events[0];
-	struct perf_branch_entry *br =3D cpuc->lbr_entries;
 	union amd_debug_extn_cfg cfg;
 	u32 i, nr =3D 0, num, tos, start;
 	u32 shift =3D 64 - boot_cpu_data.x86_virt_bits;
@@ -317,6 +316,8 @@ void amd_brs_drain(void)
=20
 	num =3D tos - start + 1;
=20
+	cpu_init_lbr_stack(cpuc, num);
+
 	/*
 	 * BRS is only one pass (saturation) from MSROFF to depth-1
 	 * MSROFF wraps to zero when buffer is full
@@ -343,7 +344,7 @@ void amd_brs_drain(void)
 		if (!amd_brs_match_plm(event, from, to))
 			continue;
=20
-		br[nr] =3D (struct perf_branch_entry){
+		cpu_lbr_stack(cpuc)->entries[nr] =3D (struct perf_branch_entry){
 			.from	=3D from,
 			.to	=3D to,
 		};
@@ -351,7 +352,7 @@ void amd_brs_drain(void)
 	}
 empty:
 	/* Record number of sampled branches */
-	cpuc->lbr_stack.nr =3D nr;
+	cpu_lbr_stack(cpuc)->nr =3D nr;
 }
=20
 /*
diff --git a/arch/x86/events/amd/core.c b/arch/x86/events/amd/core.c
index 3f554ec..c3f5c1e 100644
--- a/arch/x86/events/amd/core.c
+++ b/arch/x86/events/amd/core.c
@@ -928,7 +928,8 @@ static int amd_pmu_handle_irq(struct pt_regs *regs)
  * details. It's up to caller to provide enough space in *entries* to fit all
  * LBR records, otherwise returned result will be truncated to *cnt* entries.
  */
-static int amd_pmu_v2_snapshot_branch_stack(struct perf_branch_entry *entrie=
s, unsigned int cnt)
+static int amd_pmu_v2_snapshot_branch_stack(struct perf_branch_entry *entrie=
s,
+					    unsigned int cnt)
 {
 	struct cpu_hw_events *cpuc;
 	unsigned long flags;
@@ -948,8 +949,9 @@ static int amd_pmu_v2_snapshot_branch_stack(struct perf_b=
ranch_entry *entries, u
 	__amd_pmu_lbr_disable();
=20
 	amd_pmu_lbr_read();
-	cnt =3D min(cnt, cpuc->lbr_stack.nr);
-	memcpy(entries, cpuc->lbr_entries, sizeof(struct perf_branch_entry) * cnt);
+	cnt =3D min(cnt, cpu_lbr_stack(cpuc)->nr);
+	memcpy(entries, cpu_lbr_stack(cpuc)->entries,
+	       sizeof(struct perf_branch_entry) * cnt);
=20
 	if (pmu_enabled) {
 		cpuc->enabled =3D 1;
@@ -1023,7 +1025,7 @@ static int amd_pmu_v2_handle_irq(struct pt_regs *regs)
 		if (!x86_perf_event_set_period(event))
 			continue;
=20
-		perf_sample_save_brstack(&data, event, &cpuc->lbr_stack, NULL);
+		perf_sample_save_brstack(&data, event, cpu_lbr_stack(cpuc), NULL);
=20
 		perf_event_overflow(event, &data, regs);
 	}
diff --git a/arch/x86/events/amd/lbr.c b/arch/x86/events/amd/lbr.c
index 400c94e..3e4e5e9 100644
--- a/arch/x86/events/amd/lbr.c
+++ b/arch/x86/events/amd/lbr.c
@@ -104,15 +104,18 @@ static void amd_pmu_lbr_filter(void)
 	bool compress =3D false;
 	bool fused_only =3D false;
 	u64 from, to;
+	int lbr_nr;
=20
 	/* If sampling all branches, there is nothing to filter */
 	if (((br_sel & X86_BR_ALL) =3D=3D X86_BR_ALL) &&
 	    ((br_sel & X86_BR_TYPE_SAVE) !=3D X86_BR_TYPE_SAVE))
 		fused_only =3D true;
=20
-	for (i =3D 0; i < cpuc->lbr_stack.nr; i++) {
-		from =3D cpuc->lbr_entries[i].from;
-		to =3D cpuc->lbr_entries[i].to;
+	for (i =3D 0; i < cpu_lbr_stack(cpuc)->nr; i++) {
+		struct perf_branch_entry *be =3D &cpu_lbr_stack(cpuc)->entries[i];
+
+		from =3D be->from;
+		to =3D be->to;
 		type =3D branch_type_fused(from, to, 0, &offset);
=20
 		/*
@@ -121,37 +124,41 @@ static void amd_pmu_lbr_filter(void)
 		 * actual branch
 		 */
 		if (offset) {
-			cpuc->lbr_entries[i].from +=3D offset;
+			be->from +=3D offset;
 			if (fused_only)
 				continue;
 		}
=20
 		/* If type does not correspond, then discard */
 		if (type =3D=3D X86_BR_NONE || (br_sel & type) !=3D type ||
-		    (!(br_sel & X86_BR_KERNEL) && kernel_ip(cpuc->lbr_entries[i].from))) {
-			cpuc->lbr_entries[i].from =3D 0;	/* mark invalid */
+		    (!(br_sel & X86_BR_KERNEL) && kernel_ip(be->from))) {
+			be->from =3D 0;	/* mark invalid */
 			compress =3D true;
 		}
=20
 		if ((br_sel & X86_BR_TYPE_SAVE) =3D=3D X86_BR_TYPE_SAVE)
-			cpuc->lbr_entries[i].type =3D common_branch_type(type);
+			be->type =3D common_branch_type(type);
 	}
=20
 	if (!compress)
 		return;
=20
 	/* Remove all invalid entries */
-	for (i =3D 0; i < cpuc->lbr_stack.nr; ) {
-		if (!cpuc->lbr_entries[i].from) {
+	lbr_nr =3D cpu_lbr_stack(cpuc)->nr;
+	for (i =3D 0; i < lbr_nr; ) {
+		if (!cpu_lbr_stack(cpuc)->entries[i].from) {
 			j =3D i;
-			while (++j < cpuc->lbr_stack.nr)
-				cpuc->lbr_entries[j - 1] =3D cpuc->lbr_entries[j];
-			cpuc->lbr_stack.nr--;
-			if (!cpuc->lbr_entries[i].from)
+			while (++j < lbr_nr) {
+				cpu_lbr_stack(cpuc)->entries[j - 1] =3D
+					cpu_lbr_stack(cpuc)->entries[j];
+			}
+			lbr_nr--;
+			if (!cpu_lbr_stack(cpuc)->entries[i].from)
 				continue;
 		}
 		i++;
 	}
+	cpu_lbr_stack(cpuc)->nr =3D lbr_nr;
 }
=20
 static const int lbr_spec_map[PERF_BR_SPEC_MAX] =3D {
@@ -164,15 +171,16 @@ static const int lbr_spec_map[PERF_BR_SPEC_MAX] =3D {
 void amd_pmu_lbr_read(void)
 {
 	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
-	struct perf_branch_entry *br =3D cpuc->lbr_entries;
 	struct branch_entry entry;
 	int out =3D 0, idx, i;
=20
 	if (!cpuc->lbr_users) {
-		cpuc->lbr_stack.nr =3D 0;
+		cpu_lbr_stack(cpuc)->nr =3D 0;
 		return;
 	}
=20
+	cpu_init_lbr_stack(cpuc, x86_pmu.lbr_nr);
+
 	for (i =3D 0; i < x86_pmu.lbr_nr; i++) {
 		entry.from.full	=3D amd_pmu_lbr_get_from(i);
 		entry.to.full	=3D amd_pmu_lbr_get_to(i);
@@ -204,7 +212,7 @@ void amd_pmu_lbr_read(void)
 		 */
 		idx =3D (entry.to.split.valid << 1) | entry.to.split.spec;
=20
-		br[out] =3D (struct perf_branch_entry){
+		cpu_lbr_stack(cpuc)->entries[out] =3D (struct perf_branch_entry){
 			.from		=3D sign_ext_branch_ip(entry.from.split.ip),
 			.to		=3D sign_ext_branch_ip(entry.to.split.ip),
 			.mispred	=3D entry.from.split.mispredict,
@@ -214,13 +222,13 @@ void amd_pmu_lbr_read(void)
 		out++;
 	}
=20
-	cpuc->lbr_stack.nr =3D out;
+	cpu_lbr_stack(cpuc)->nr =3D out;
=20
 	/*
 	 * Internal register renaming always ensures that LBR From[0] and
 	 * LBR To[0] always represent the TOS
 	 */
-	cpuc->lbr_stack.hw_idx =3D 0;
+	cpu_lbr_stack(cpuc)->hw_idx =3D 0;
=20
 	/* Perform further software filtering */
 	amd_pmu_lbr_filter();
diff --git a/arch/x86/events/core.c b/arch/x86/events/core.c
index a9d243d..97059db 100644
--- a/arch/x86/events/core.c
+++ b/arch/x86/events/core.c
@@ -2197,7 +2197,7 @@ int x86_pmu_handle_irq(struct pt_regs *regs)
=20
 		perf_sample_data_init(&data, 0, last_period);
=20
-		perf_sample_save_brstack(&data, event, &cpuc->lbr_stack, NULL);
+		perf_sample_save_brstack(&data, event, cpu_lbr_stack(cpuc), NULL);
=20
 		perf_event_overflow(event, &data, regs);
 	}
diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 91592cc..5eb806f 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -2827,9 +2827,10 @@ __intel_pmu_snapshot_branch_stack(struct perf_branch_e=
ntry *entries,
 	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
=20
 	intel_pmu_lbr_read();
-	cnt =3D min_t(unsigned int, cnt, cpuc->lbr_stack.nr);
+	cnt =3D min_t(unsigned int, cnt, cpu_lbr_stack(cpuc)->nr);
=20
-	memcpy(entries, cpuc->lbr_entries, sizeof(struct perf_branch_entry) * cnt);
+	memcpy(entries, cpu_lbr_stack(cpuc)->entries,
+	       sizeof(struct perf_branch_entry) * cnt);
=20
 	/*
 	 * This path may be entered from the PMI handler through
diff --git a/arch/x86/events/intel/ds.c b/arch/x86/events/intel/ds.c
index f094c6c..b733b58 100644
--- a/arch/x86/events/intel/ds.c
+++ b/arch/x86/events/intel/ds.c
@@ -2010,8 +2010,7 @@ void intel_pmu_pebs_disable_all(void)
 static int intel_pmu_pebs_fixup_ip(struct pt_regs *regs)
 {
 	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
-	unsigned long from =3D cpuc->lbr_entries[0].from;
-	unsigned long old_to, to =3D cpuc->lbr_entries[0].to;
+	unsigned long from, old_to, to;
 	unsigned long ip =3D regs->ip;
 	int is_64bit =3D 0;
 	void *kaddr;
@@ -2026,7 +2025,12 @@ static int intel_pmu_pebs_fixup_ip(struct pt_regs *reg=
s)
 	/*
 	 * No LBR entry, no basic block, no rewinding
 	 */
-	if (!cpuc->lbr_stack.nr || !from || !to)
+	if (!cpu_lbr_stack(cpuc)->nr)
+		return 0;
+
+	from =3D cpu_lbr_stack(cpuc)->entries[0].from;
+	to =3D cpu_lbr_stack(cpuc)->entries[0].to;
+	if (!from || !to)
 		return 0;
=20
 	/*
@@ -2318,7 +2322,7 @@ static void setup_pebs_fixed_sample_data(struct perf_ev=
ent *event,
 	if (x86_pmu.intel_cap.pebs_format >=3D 3)
 		setup_pebs_time(event, data, pebs->tsc);
=20
-	perf_sample_save_brstack(data, event, &cpuc->lbr_stack, NULL);
+	perf_sample_save_brstack(data, event, cpu_lbr_stack(cpuc), NULL);
 }
=20
 static void adaptive_pebs_save_regs(struct pt_regs *regs,
diff --git a/arch/x86/events/intel/lbr.c b/arch/x86/events/intel/lbr.c
index fe8b303..15d779f 100644
--- a/arch/x86/events/intel/lbr.c
+++ b/arch/x86/events/intel/lbr.c
@@ -200,7 +200,7 @@ void intel_pmu_lbr_reset(void)
=20
 	x86_pmu.lbr_reset();
=20
-	cpuc->lbr_stack.nr =3D 0;
+	cpu_lbr_stack(cpuc)->nr =3D 0;
 	cpuc->last_task_ctx =3D NULL;
 	cpuc->last_log_id =3D 0;
 	if (!cpu_feature_enabled(X86_FEATURE_ARCH_LBR) && cpuc->lbr_select)
@@ -743,10 +743,10 @@ void intel_pmu_lbr_disable_all(void)
 void intel_pmu_lbr_read_32(struct cpu_hw_events *cpuc)
 {
 	unsigned long mask =3D x86_pmu.lbr_nr - 1;
-	struct perf_branch_entry *br =3D cpuc->lbr_entries;
 	u64 tos =3D intel_pmu_lbr_tos();
 	int i;
=20
+	cpu_init_lbr_stack(cpuc, x86_pmu.lbr_nr);
 	for (i =3D 0; i < x86_pmu.lbr_nr; i++) {
 		unsigned long lbr_idx =3D (tos - i) & mask;
 		union {
@@ -759,14 +759,13 @@ void intel_pmu_lbr_read_32(struct cpu_hw_events *cpuc)
=20
 		rdmsrq(x86_pmu.lbr_from + lbr_idx, msr_lastbranch.lbr);
=20
-		*br =3D (struct perf_branch_entry){
+		cpu_lbr_stack(cpuc)->entries[i] =3D (struct perf_branch_entry){
 			.from	=3D msr_lastbranch.from,
 			.to	=3D msr_lastbranch.to,
 		};
-		br++;
 	}
-	cpuc->lbr_stack.nr =3D i;
-	cpuc->lbr_stack.hw_idx =3D tos;
+	cpu_lbr_stack(cpuc)->nr =3D i;
+	cpu_lbr_stack(cpuc)->hw_idx =3D tos;
 }
=20
 /*
@@ -778,7 +777,6 @@ void intel_pmu_lbr_read_64(struct cpu_hw_events *cpuc)
 {
 	bool need_info =3D false, call_stack =3D false;
 	unsigned long mask =3D x86_pmu.lbr_nr - 1;
-	struct perf_branch_entry *br =3D cpuc->lbr_entries;
 	u64 tos =3D intel_pmu_lbr_tos();
 	int i;
 	int out =3D 0;
@@ -790,6 +788,7 @@ void intel_pmu_lbr_read_64(struct cpu_hw_events *cpuc)
 			call_stack =3D true;
 	}
=20
+	cpu_init_lbr_stack(cpuc, num);
 	for (i =3D 0; i < num; i++) {
 		unsigned long lbr_idx =3D (tos - i) & mask;
 		u64 from, to, mis =3D 0, pred =3D 0, in_tx =3D 0, abort =3D 0;
@@ -850,7 +849,7 @@ void intel_pmu_lbr_read_64(struct cpu_hw_events *cpuc)
 		if (abort && x86_pmu.lbr_double_abort && out > 0)
 			out--;
=20
-		br[out] =3D (struct perf_branch_entry){
+		cpu_lbr_stack(cpuc)->entries[out] =3D (struct perf_branch_entry){
 			.from		=3D from,
 			.to		=3D to,
 			.mispred	=3D mis,
@@ -861,8 +860,8 @@ void intel_pmu_lbr_read_64(struct cpu_hw_events *cpuc)
 		};
 		out++;
 	}
-	cpuc->lbr_stack.nr =3D out;
-	cpuc->lbr_stack.hw_idx =3D tos;
+	cpu_lbr_stack(cpuc)->nr =3D out;
+	cpu_lbr_stack(cpuc)->hw_idx =3D tos;
 }
=20
 static DEFINE_STATIC_KEY_FALSE(x86_lbr_mispred);
@@ -906,15 +905,14 @@ static_assert((64 - PERF_BRANCH_ENTRY_INFO_BITS_MAX) > =
LBR_INFO_BR_CNTR_NUM * LB
 static void intel_pmu_store_lbr(struct cpu_hw_events *cpuc,
 				struct lbr_entry *entries)
 {
-	struct perf_branch_entry *e;
 	struct lbr_entry *lbr;
 	u64 from, to, info;
 	bool mispred;
 	int i;
=20
+	cpu_init_lbr_stack(cpuc, x86_pmu.lbr_nr);
 	for (i =3D 0; i < x86_pmu.lbr_nr; i++) {
 		lbr =3D entries ? &entries[i] : NULL;
-		e =3D &cpuc->lbr_entries[i];
=20
 		from =3D rdlbr_from(i, lbr);
 		/*
@@ -928,7 +926,7 @@ static void intel_pmu_store_lbr(struct cpu_hw_events *cpu=
c,
=20
 		mispred =3D get_lbr_mispred(info);
=20
-		*e =3D (struct perf_branch_entry){
+		cpu_lbr_stack(cpuc)->entries[i] =3D (struct perf_branch_entry){
 			.from		=3D from,
 			.to		=3D to,
 			.mispred	=3D mispred,
@@ -938,18 +936,18 @@ static void intel_pmu_store_lbr(struct cpu_hw_events *c=
puc,
 			.cycles		=3D get_lbr_cycles(info),
 			.type		=3D get_lbr_br_type(info),
 			/*
-			 * Leverage the reserved field of
-			 * cpuc->lbr_entries[i] to temporarily store the
-			 * branch counters information. The later code will
-			 * decide what content can be disclosed to the perf
-			 * tool. Pleae see intel_pmu_lbr_counters_reorder().
+			 * Leverage the reserved field of LBR entries to
+			 * temporarily store the branch counters information.
+			 * The later code will decide what content can be
+			 * disclosed to the perf tool.
+			 * Please see intel_pmu_lbr_counters_reorder().
 			 */
 			.reserved	=3D (info >> LBR_INFO_BR_CNTR_OFFSET) &
 					  LBR_INFO_BR_CNTR_FULL_MASK,
 		};
 	}
=20
-	cpuc->lbr_stack.nr =3D i;
+	cpu_lbr_stack(cpuc)->nr =3D i;
 }
=20
 /*
@@ -975,15 +973,15 @@ static void intel_pmu_lbr_counters_reorder(struct cpu_h=
w_events *cpuc,
=20
 	WARN_ON_ONCE(!pos);
=20
-	for (i =3D 0; i < cpuc->lbr_stack.nr; i++) {
-		src =3D cpuc->lbr_entries[i].reserved;
+	for (i =3D 0; i < cpu_lbr_stack(cpuc)->nr; i++) {
+		src =3D cpu_lbr_stack(cpuc)->entries[i].reserved;
 		dst =3D 0;
 		for (j =3D 0; j < pos; j++) {
 			cnt =3D (src >> (order[j] * LBR_INFO_BR_CNTR_BITS)) & LBR_INFO_BR_CNTR_MA=
SK;
 			dst |=3D cnt << j * LBR_INFO_BR_CNTR_BITS;
 		}
 		cpuc->lbr_counters[i] =3D dst;
-		cpuc->lbr_entries[i].reserved =3D 0;
+		cpu_lbr_stack(cpuc)->entries[i].reserved =3D 0;
 	}
 }
=20
@@ -993,11 +991,11 @@ void intel_pmu_lbr_save_brstack(struct perf_sample_data=
 *data,
 {
 	if (is_branch_counters_group(event)) {
 		intel_pmu_lbr_counters_reorder(cpuc, event);
-		perf_sample_save_brstack(data, event, &cpuc->lbr_stack, cpuc->lbr_counters=
);
+		perf_sample_save_brstack(data, event, cpu_lbr_stack(cpuc), cpuc->lbr_count=
ers);
 		return;
 	}
=20
-	perf_sample_save_brstack(data, event, &cpuc->lbr_stack, NULL);
+	perf_sample_save_brstack(data, event, cpu_lbr_stack(cpuc), NULL);
 }
=20
 static void intel_pmu_arch_lbr_read(struct cpu_hw_events *cpuc)
@@ -1020,7 +1018,7 @@ static void intel_pmu_arch_lbr_read_xsave(struct cpu_hw=
_events *cpuc)
 		intel_pmu_store_lbr(cpuc, xsave->lbr.entries);
 	} else {
 		/* Clear the LBR stack to avoid leaking stale entries. */
-		cpuc->lbr_stack.nr =3D 0;
+		cpu_lbr_stack(cpuc)->nr =3D 0;
 	}
 }
=20
@@ -1030,7 +1028,7 @@ void intel_pmu_lbr_read(void)
=20
 	if (!cpuc->lbr_users || vlbr_exclude_host()) {
 		/* Reset lbr_stack.nr to prevent stale data leakage. */
-		cpuc->lbr_stack.nr =3D 0;
+		cpu_lbr_stack(cpuc)->nr =3D 0;
 		return;
 	}
=20
@@ -1230,21 +1228,23 @@ static const int arch_lbr_br_type_map[ARCH_LBR_BR_TYP=
E_MAP_MAX] =3D {
 static void
 intel_pmu_lbr_filter(struct cpu_hw_events *cpuc)
 {
-	u64 from, to;
 	int br_sel =3D cpuc->br_sel;
 	int i, j, type, from_plm, to_plm;
 	bool compress =3D false;
+	u64 from, to;
+	int lbr_nr;
=20
 	/* if sampling all branches, then nothing to filter */
 	if (((br_sel & X86_BR_ALL) =3D=3D X86_BR_ALL) &&
 	    ((br_sel & X86_BR_TYPE_SAVE) !=3D X86_BR_TYPE_SAVE))
 		return;
=20
-	for (i =3D 0; i < cpuc->lbr_stack.nr; i++) {
+	for (i =3D 0; i < cpu_lbr_stack(cpuc)->nr; i++) {
+		struct perf_branch_entry *be =3D &cpu_lbr_stack(cpuc)->entries[i];
=20
-		from =3D cpuc->lbr_entries[i].from;
-		to =3D cpuc->lbr_entries[i].to;
-		type =3D cpuc->lbr_entries[i].type;
+		from =3D be->from;
+		to =3D be->to;
+		type =3D be->type;
=20
 		/*
 		 * Parse the branch type recorded in LBR_x_INFO MSR.
@@ -1256,9 +1256,9 @@ intel_pmu_lbr_filter(struct cpu_hw_events *cpuc)
 			to_plm =3D kernel_ip(to) ? X86_BR_KERNEL : X86_BR_USER;
 			type =3D arch_lbr_br_type_map[type] | to_plm;
 		} else
-			type =3D branch_type(from, to, cpuc->lbr_entries[i].abort);
+			type =3D branch_type(from, to, be->abort);
 		if (type !=3D X86_BR_NONE && (br_sel & X86_BR_ANYTX)) {
-			if (cpuc->lbr_entries[i].in_tx)
+			if (be->in_tx)
 				type |=3D X86_BR_IN_TX;
 			else
 				type |=3D X86_BR_NO_TX;
@@ -1272,31 +1272,34 @@ intel_pmu_lbr_filter(struct cpu_hw_events *cpuc)
 		 */
 		if (type =3D=3D X86_BR_NONE || (br_sel & type) !=3D type ||
 		    (!(br_sel & X86_BR_KERNEL) && (from_plm & X86_BR_KERNEL))) {
-			cpuc->lbr_entries[i].from =3D 0;
+			be->from =3D 0;
 			compress =3D true;
 		}
=20
 		if ((br_sel & X86_BR_TYPE_SAVE) =3D=3D X86_BR_TYPE_SAVE)
-			cpuc->lbr_entries[i].type =3D common_branch_type(type);
+			be->type =3D common_branch_type(type);
 	}
=20
 	if (!compress)
 		return;
=20
 	/* remove all entries with from=3D0 */
-	for (i =3D 0; i < cpuc->lbr_stack.nr; ) {
-		if (!cpuc->lbr_entries[i].from) {
+	lbr_nr =3D cpu_lbr_stack(cpuc)->nr;
+	for (i =3D 0; i < lbr_nr; ) {
+		if (!cpu_lbr_stack(cpuc)->entries[i].from) {
 			j =3D i;
-			while (++j < cpuc->lbr_stack.nr) {
-				cpuc->lbr_entries[j-1] =3D cpuc->lbr_entries[j];
+			while (++j < lbr_nr) {
+				cpu_lbr_stack(cpuc)->entries[j-1] =3D
+					cpu_lbr_stack(cpuc)->entries[j];
 				cpuc->lbr_counters[j-1] =3D cpuc->lbr_counters[j];
 			}
-			cpuc->lbr_stack.nr--;
-			if (!cpuc->lbr_entries[i].from)
+			lbr_nr--;
+			if (!cpu_lbr_stack(cpuc)->entries[i].from)
 				continue;
 		}
 		i++;
 	}
+	cpu_lbr_stack(cpuc)->nr =3D lbr_nr;
 }
=20
 void intel_pmu_store_pebs_lbrs(struct lbr_entry *lbr)
@@ -1306,9 +1309,9 @@ void intel_pmu_store_pebs_lbrs(struct lbr_entry *lbr)
 	/* Cannot get TOS for large PEBS and Arch LBR */
 	if (cpu_feature_enabled(X86_FEATURE_ARCH_LBR) ||
 	    (cpuc->n_pebs =3D=3D cpuc->n_large_pebs))
-		cpuc->lbr_stack.hw_idx =3D -1ULL;
+		cpu_lbr_stack(cpuc)->hw_idx =3D -1ULL;
 	else
-		cpuc->lbr_stack.hw_idx =3D intel_pmu_lbr_tos();
+		cpu_lbr_stack(cpuc)->hw_idx =3D intel_pmu_lbr_tos();
=20
 	intel_pmu_store_lbr(cpuc, lbr);
 	intel_pmu_lbr_filter(cpuc);
diff --git a/arch/x86/events/perf_event.h b/arch/x86/events/perf_event.h
index a4aab81..e3d625a 100644
--- a/arch/x86/events/perf_event.h
+++ b/arch/x86/events/perf_event.h
@@ -447,6 +447,8 @@ struct intel_excl_cntrs {
 struct x86_perf_task_context;
 #define MAX_LBR_ENTRIES		32
=20
+#define LBR_STACK_SIZE		struct_size_t(struct perf_branch_stack, entries, MAX=
_LBR_ENTRIES)
+
 enum {
 	LBR_FORMAT_32		=3D 0x00,
 	LBR_FORMAT_LIP		=3D 0x01,
@@ -525,8 +527,7 @@ struct cpu_hw_events {
 	 */
 	int				lbr_users;
 	int				lbr_pebs_users;
-	struct perf_branch_stack	lbr_stack;
-	struct perf_branch_entry	lbr_entries[MAX_LBR_ENTRIES];
+	u64				__lbr_stack[LBR_STACK_SIZE / sizeof(u64)];
 	u64				lbr_counters[MAX_LBR_ENTRIES]; /* branch stack extra */
 	union {
 		struct er_account		*lbr_sel;
@@ -588,6 +589,20 @@ struct cpu_hw_events {
 	struct pmu			*pmu;
 };
=20
+static __always_inline struct perf_branch_stack *cpu_lbr_stack(struct cpu_hw=
_events *cpuc)
+{
+	return (struct perf_branch_stack *)cpuc->__lbr_stack;
+}
+
+static __always_inline void cpu_init_lbr_stack(struct cpu_hw_events *cpuc, i=
nt nr)
+{
+	/*
+	 * Initialize the branch-stack count before populating entries[]
+	 * to avoid UBSAN complaints from the __counted_by(nr) flexible array.
+	 */
+	cpu_lbr_stack(cpuc)->nr =3D nr;
+}
+
 #define __EVENT_CONSTRAINT_RANGE(c, e, n, m, w, o, f) {	\
 	{ .idxmsk64 =3D (n) },		\
 	.code =3D (c),			\
diff --git a/drivers/perf/arm_brbe.c b/drivers/perf/arm_brbe.c
index 073d145..e2b32b2 100644
--- a/drivers/perf/arm_brbe.c
+++ b/drivers/perf/arm_brbe.c
@@ -763,6 +763,11 @@ void brbe_read_filtered_entries(struct perf_branch_stack=
 *branch_stack,
=20
 	prepare_event_branch_type_mask(branch_sample_type, event_type_mask);
=20
+	/*
+	 * Initialize the branch_stack->nr before populating entries[]
+	 * to avoid UBSAN complaints from the __counted_by(nr) flexible array.
+	 */
+	branch_stack->nr =3D nr_hw;
 	for (int bank =3D 0; bank < nr_banks; bank++) {
 		int nr_remaining =3D nr_hw - (bank * BRBE_BANK_MAX_ENTRIES);
 		int nr_this_bank =3D min(nr_remaining, BRBE_BANK_MAX_ENTRIES);
diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index 9da3809..77f8011 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -115,7 +115,7 @@ static __always_inline bool perf_raw_frag_last(const stru=
ct perf_raw_frag *frag)
 struct perf_branch_stack {
 	u64				nr;
 	u64				hw_idx;
-	struct perf_branch_entry	entries[];
+	struct perf_branch_entry	entries[] __counted_by(nr);
 };
=20
 struct task_struct;
