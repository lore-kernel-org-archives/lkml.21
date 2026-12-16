Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415985;
	b=IIGOKURVVDERVp4aN1RiM8qgYyKWziU31KfajJtk3fmQcvlwBfUikqeFlAF44ists170
	 33IHAMxFN3zjO3JZ16ghE7u8cbh4FpSgK00uAD9W6rC8vDWW7wltmY+BebzrJ466YLKPw
	 8hqC/neg0lLguiohhMX0IZgTY5Au1zFZKZ6SYiyC8d64Od4OKuOYYDn90SReEjlQQRBFu
	 +5KOxrxlXM+YXXSlScNOxdUjncyNEsdGAo1Sl+ska5K9Xeoiv51L3z4asxn0iUb8gcLOP
	 xSU/ZuSANY6wv0J8MrwJC1aVY4D3CjTDfceD9amNXU0U7xu6ea9VAD113YGijaFkmGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415985;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=2ayVGvgNdCxDdMNsDsQcPHkoUF+tqfbj6tE6YPl94Xc=;
	b=vKiIjPuf09NY912iPKPVBZffHcIsC6Bh5HZ34WJUwUJNHhkVDzzpir9RsSxuDY/ZJNXI
	 lM6gAfqVBwkFoYP0AeOc/zvAObGzW/nBy2okFn/851hRWGF2BzrS5CJLKDj6CIrgN3SlA
	 JpgD6lHaAYZ10b33k7RPNI6kG9sRoodhbCXZqSjrs3ExFFfvSEYIqHY5WM2Q7RcNLf+i4
	 W07ba33svRIxOvAe6TfPIfxK8vkZi+47tIQ8LHd7RwDU3JvIeLllBWPQeqsGfiyZjNnnq
	 hOWBKmUedykaSav36uT2mbqXTl/orH6F72xssN5GAw5TlPdU2oTVNRaO2pGP42rwzQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gY3JmTok;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ITZ1ioM3;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC01B606A324;
	Wed, 16 Dec 2026 10:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC01B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gY3JmTok;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ITZ1ioM3
Date: Wed, 16 Dec 2026 10:13:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415980;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2ayVGvgNdCxDdMNsDsQcPHkoUF+tqfbj6tE6YPl94Xc=;
	b=gY3JmTok09DoB+MvUSzXN4oA8yFbJLvJs/oXpBvDCBl03bJVou6BRIx4Zddf3Ylf74U0AZ
	dRX5zExCU5sSd9yUEQ3m9wdVWX4t2R4TMGJIeLaih5WCyU9r7zY7v1pkH6uy+WUj3pLB3N
	CUfvPqz9eQqSjW5DpxOU3vds8QnXQaaHJip3z/LQ+IGV6v+JltkYixZr5e6QdbnnQNz6Cn
	9pOEd6K143GtIH3+VKzOL7yyA0WjHcGaj+86sn6Lr+a5s6/M0dmnDjHVo9l4l0gLzKODIe
	1ydecD/jgon+MtsA2qEM9UJ8jHNYdofZMBJXDxqU3191LImSp+chgqGz5FjIUg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415980;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2ayVGvgNdCxDdMNsDsQcPHkoUF+tqfbj6tE6YPl94Xc=;
	b=ITZ1ioM3b8vLG+rljUWelTi8UQb7tga1FZMJVEU2tqz/63gYYFeQqKewbOVMdiiMyvGcRS
	e4xT006aefe3TKDA==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel: Pass LBR stack size into
 intel_pmu_store_lbr()
Cc: Sashiko <sashiko-bot@kernel.org>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-23-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-23-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598021.3929465.12622124400843979150.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     5ca9af74a9d67a603265222586963c0a84567470
Gitweb:        https://git.kernel.org/tip/5ca9af74a9d67a603265222586963c0a845=
67470
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:51 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:45 +01:00

perf/x86/intel: Pass LBR stack size into intel_pmu_store_lbr()

intel_pmu_store_lbr() assumes the LBR stack always contains
x86_pmu.lbr_nr entries, but arch-PEBS can use a smaller configured depth.
This can result in out-of-bounds reads when the stack is shallower than
the hardware maximum.

Add a lbr_nr parameter to the helper so the code only processes the
available entries and avoids overrunning the LBR buffer.

Fixes: d21954c8a0ff ("perf/x86/intel: Process arch-PEBS records or record fra=
gments")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-23-dapeng1.mi@linux.int=
el.com
---
 arch/x86/events/intel/ds.c   | 11 ++++++-----
 arch/x86/events/intel/lbr.c  | 18 ++++++++++--------
 arch/x86/events/perf_event.h |  2 +-
 3 files changed, 17 insertions(+), 14 deletions(-)

diff --git a/arch/x86/events/intel/ds.c b/arch/x86/events/intel/ds.c
index 56f5ac9..895b6d1 100644
--- a/arch/x86/events/intel/ds.c
+++ b/arch/x86/events/intel/ds.c
@@ -2603,12 +2603,13 @@ static void setup_pebs_adaptive_sample_data(struct pe=
rf_event *event,
=20
 	if (format_group & PEBS_DATACFG_LBRS) {
 		struct lbr_entry *lbr =3D next_record;
-		int num_lbr =3D ((format_group >> PEBS_DATACFG_LBR_SHIFT)
-					& 0xff) + 1;
+		unsigned int num_lbr;
+
+		num_lbr =3D ((format_group >> PEBS_DATACFG_LBR_SHIFT) & 0xff) + 1;
 		next_record =3D next_record + num_lbr * sizeof(struct lbr_entry);
=20
 		if (has_branch_stack(event)) {
-			intel_pmu_store_pebs_lbrs(lbr);
+			intel_pmu_store_pebs_lbrs(lbr, num_lbr);
 			intel_pmu_lbr_save_brstack(data, cpuc, event);
 		}
 	}
@@ -2789,7 +2790,7 @@ again:
 	if (header->lbr) {
 		struct arch_pebs_lbr_header *lbr_header =3D next_record;
 		struct lbr_entry *lbr;
-		int num_lbr;
+		unsigned int num_lbr;
=20
 		next_record =3D lbr_header + 1;
 		lbr =3D next_record;
@@ -2800,7 +2801,7 @@ again:
 		next_record +=3D num_lbr * sizeof(struct lbr_entry);
=20
 		if (has_branch_stack(event)) {
-			intel_pmu_store_pebs_lbrs(lbr);
+			intel_pmu_store_pebs_lbrs(lbr, num_lbr);
 			intel_pmu_lbr_save_brstack(data, cpuc, event);
 		}
 	}
diff --git a/arch/x86/events/intel/lbr.c b/arch/x86/events/intel/lbr.c
index 4736deb..73b3fbb 100644
--- a/arch/x86/events/intel/lbr.c
+++ b/arch/x86/events/intel/lbr.c
@@ -906,7 +906,7 @@ static __always_inline u16 get_lbr_cycles(u64 info)
=20
 static_assert((64 - PERF_BRANCH_ENTRY_INFO_BITS_MAX) > LBR_INFO_BR_CNTR_NUM =
* LBR_INFO_BR_CNTR_BITS);
=20
-static void intel_pmu_store_lbr(struct lbr_entry *entries,
+static void intel_pmu_store_lbr(struct lbr_entry *entries, unsigned int lbr_=
nr,
 				struct perf_branch_stack *lbr_stack)
 {
 	struct perf_branch_entry *e;
@@ -915,8 +915,8 @@ static void intel_pmu_store_lbr(struct lbr_entry *entries,
 	bool mispred;
 	int i;
=20
-	cpu_init_lbr_stack(lbr_stack, x86_pmu.lbr_nr);
-	for (i =3D 0; i < x86_pmu.lbr_nr; i++) {
+	cpu_init_lbr_stack(lbr_stack, lbr_nr);
+	for (i =3D 0; i < lbr_nr; i++) {
 		lbr =3D entries ? &entries[i] : NULL;
 		e =3D &lbr_stack->entries[i];
=20
@@ -1020,7 +1020,7 @@ void intel_pmu_lbr_save_brstack(struct perf_sample_data=
 *data,
 static void intel_pmu_arch_lbr_read(struct cpu_hw_events *cpuc,
 				    struct perf_branch_stack *lbr_stack)
 {
-	intel_pmu_store_lbr(NULL, lbr_stack);
+	intel_pmu_store_lbr(NULL, x86_pmu.lbr_nr, lbr_stack);
 }
=20
 static void
@@ -1030,14 +1030,15 @@ intel_pmu_arch_lbr_read_xsave(struct cpu_hw_events *c=
puc,
 	struct x86_perf_task_context_arch_lbr_xsave *xsave =3D cpuc->lbr_xsave;
=20
 	if (!xsave) {
-		intel_pmu_store_lbr(NULL, lbr_stack);
+		intel_pmu_store_lbr(NULL, x86_pmu.lbr_nr, lbr_stack);
 		return;
 	}
 	xsave->header.xfeatures =3D 0;
 	xsaves(&xsave->xsave, XFEATURE_MASK_LBR);
=20
 	if (xsave->header.xfeatures & XFEATURE_MASK_LBR) {
-		intel_pmu_store_lbr(xsave->lbr.entries, lbr_stack);
+		intel_pmu_store_lbr(xsave->lbr.entries,
+				    x86_pmu.lbr_nr, lbr_stack);
 	} else {
 		/* Clear the LBR stack to avoid leaking stale entries. */
 		lbr_stack->nr =3D 0;
@@ -1317,7 +1318,7 @@ intel_pmu_lbr_filter(struct cpu_hw_events *cpuc,
 	lbr_stack->nr =3D lbr_nr;
 }
=20
-void intel_pmu_store_pebs_lbrs(struct lbr_entry *lbr)
+void intel_pmu_store_pebs_lbrs(struct lbr_entry *lbr, unsigned int lbr_nr)
 {
 	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
=20
@@ -1328,7 +1329,8 @@ void intel_pmu_store_pebs_lbrs(struct lbr_entry *lbr)
 	else
 		cpu_lbr_stack(cpuc)->hw_idx =3D intel_pmu_lbr_tos();
=20
-	intel_pmu_store_lbr(lbr, cpu_lbr_stack(cpuc));
+	intel_pmu_store_lbr(lbr, min(lbr_nr, x86_pmu.lbr_nr),
+			    cpu_lbr_stack(cpuc));
 	intel_pmu_lbr_filter(cpuc, cpu_lbr_stack(cpuc), cpuc->lbr_counters);
 	cpuc->lbr_stack_live =3D false;
 }
diff --git a/arch/x86/events/perf_event.h b/arch/x86/events/perf_event.h
index 733123f..4269a47 100644
--- a/arch/x86/events/perf_event.h
+++ b/arch/x86/events/perf_event.h
@@ -1982,7 +1982,7 @@ void intel_pmu_pebs_late_setup(struct cpu_hw_events *cp=
uc);
=20
 void intel_pmu_drain_pebs_buffer(void);
=20
-void intel_pmu_store_pebs_lbrs(struct lbr_entry *lbr);
+void intel_pmu_store_pebs_lbrs(struct lbr_entry *lbr, unsigned int lbr_nr);
=20
 void intel_pebs_init(void);
=20
