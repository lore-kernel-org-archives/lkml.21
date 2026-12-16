Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415987;
	b=2ctSjRuD3uVAkMElS7ckeBqj59ioY2fkVu2fc7T74hw2yxO0sxD8O6KxKXD8Ewxfz+2C
	 B54Xag3aU/YJFVBp6GyT7L5IGDCXbXjTNDs1cT/p5Y79aOm3Rv64BYO/Ek7mDsavrtd8L
	 oDdprLzSL/udJ8D7vC76LkZkK2KSd7nhhYJqdygTi48GaUZebwp46/U3nhYdGKLqz7EcO
	 D1HhgxXzEGAANqolOhCUkKS6yV15DfWDSZ2SC83P4BpSrKlodsrxT++Qr24UgCxOpot/c
	 pFq8MR8IZwnA8MOCf64yN+3spW+BXfzMiChwsn6ULNY5i3qAZts0f1j3F6g8A/ZeEiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415987;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=s+07PWiklqRghwdCuDJ2EXH/GQ3f6Y6nwNy7Mwakrkk=;
	b=A/2SMjX49ki2fnFKhZ/SVD0RcfdBgR05bjYMvKCBc5rqhvn1n1JvlDiLYhJhfwDRzcSo
	 xe51/2Lj9qRWmj3zDlrj/wX28/jQ2hiETL4+glQJHLm4xVP6iFQZQLSQXasgrQXmHOeDX
	 0xwCwaZqtFPiVAFvmbIv+/hcm+eApWlw91wuuTrHYkTLvzhhwPRXrQIN5ypAaeF0t2lSC
	 Od+Rp5T7QePBv6qvqHelDXw8z/KVn9c87y4oopJ+yNOncjaolA1bH72FbLb2xv9IJdExZ
	 vZIRdTEeSzBm2dmM0PEfHnIO3SRD6HhOpAiSp7pk91TIEZE93ADfPXhLd3xAIFgwElw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xL+3EPXq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="+3/Ahx/a";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 106EA606A32D;
	Wed, 16 Dec 2026 10:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 106EA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xL+3EPXq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+3/Ahx/a
Date: Wed, 16 Dec 2026 10:13:02 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=s+07PWiklqRghwdCuDJ2EXH/GQ3f6Y6nwNy7Mwakrkk=;
	b=xL+3EPXqQ+nC1u1IWCzSBjCR/oC4mc1S5nXLaf2Sz7ovOyHwLxonIW/zmS12vpvEnXJms0
	bKpbYH74oAG6Dgq7VJfPZsvYSlZpIaVK75yB9p2AXcPkG4snPbgFnILJrV4an/DoC0XQVH
	Q1CQznvGO+pTXdlSTaalYwKcJtKge5BrRUl2gnQo7PcyZlxkEcBxsuNN6vlCXbtTc87wL/
	B2FcnBOSWtgm+CvvXFaeyM/6Y0Ze+bQD5d3XU9aVO7ladQxDajT8KrLYWS1xNoIA1bSaaI
	O8hiKUchlfWWdTkyJPvfDdrwcarrUIQ3Qm9xb4WJpVOf4RA5NkWaeqhBc3FWLQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=s+07PWiklqRghwdCuDJ2EXH/GQ3f6Y6nwNy7Mwakrkk=;
	b=+3/Ahx/aSrftSqCTEHRmwk/KAmASJFGVzkCHbz7gd7O0RoMTg/tYUKoVv9Nslq/2Tvyvpn
	0F6LUeoayzMftJDg==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel: Use a dedicated LBR stack for BPF
 snapshotting
Cc: Sashiko <sashiko-bot@kernel.org>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-13-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-13-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598247.3929465.16952704464392746251.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     430ab0c79a6958c749e0492196117165fdc2229d
Gitweb:        https://git.kernel.org/tip/430ab0c79a6958c749e0492196117165fdc=
2229d
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:41 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:42 +01:00

perf/x86/intel: Use a dedicated LBR stack for BPF snapshotting

BPF LBR snapshotting currently reuses the default LBR stack
(cpuc->__lbr_stack) when storing sampled data. This is unsafe when the
BPF helper runs in PMI context via bpf_overflow_handler(): it can
overwrite the cached LBR state for active PEBS LBR events, causing
incorrect LBR data to be reported to userspace. When the PEBS and BPF
stacks have different depths, this can also lead to out-of-bounds reads
when the LBR stack is later exported.

Use a dedicated LBR stack for BPF snapshotting so the BPF path no
longer clobbers the shared LBR state used by other perf events.

Fixes: c22ac2a3d4bd ("perf: Enable branch record for software events")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-13-dapeng1.mi@linux.int=
el.com
---
 arch/x86/events/intel/core.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index becb591..6c607d6 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -2819,17 +2819,26 @@ static void intel_pmu_enable_all(int added)
 	__intel_pmu_enable_all(false);
 }
=20
+struct lbr_snapshot {
+	u64 __lbr_stack[LBR_STACK_SIZE / sizeof(u64)];
+	u64 counters[MAX_LBR_ENTRIES];
+};
+static DEFINE_PER_CPU(struct lbr_snapshot, lbr_snapshot);
+
 static noinline int
 __intel_pmu_snapshot_branch_stack(struct perf_branch_entry *entries,
 				  unsigned int cnt, unsigned long flags,
 				  int pmu_enabled, int lbr_enabled)
 {
 	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
+	struct lbr_snapshot *bpf =3D this_cpu_ptr(&lbr_snapshot);
+	struct perf_branch_stack *lbr_stack;
=20
-	intel_pmu_lbr_read(cpu_lbr_stack(cpuc), cpuc->lbr_counters);
-	cnt =3D min_t(unsigned int, cnt, cpu_lbr_stack(cpuc)->nr);
+	lbr_stack =3D (struct perf_branch_stack *)bpf->__lbr_stack;
+	intel_pmu_lbr_read(lbr_stack, bpf->counters);
+	cnt =3D min_t(unsigned int, cnt, lbr_stack->nr);
=20
-	memcpy(entries, cpu_lbr_stack(cpuc)->entries,
+	memcpy(entries, lbr_stack->entries,
 	       sizeof(struct perf_branch_entry) * cnt);
=20
 	/*
