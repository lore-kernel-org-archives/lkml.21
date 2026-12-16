Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415985;
	b=1tvFLwvD+xEp6wqlApNjvC0v+9T3CglQH7lGUIfImiPG3AOSO+eAy6WRcOJPS78PF0Oq
	 LoNxmFPDIWuSY+h9VMSMfBGK4NvHX7Y7U1Jw7aAxc97MtdSJXs3XYXdEA7vAusQ1ED4sv
	 87q83mfNKInDPg3qE2cLkL2u6t5kKlck9v4fa6AE94YPJHNWImQ3PSxQJ3lmbtiLmpZzt
	 yn6urpERWkj5JfQqYb//s3IA0AszirYaHkK9K45tZYog4Wfmp+h2X+5iveq6NAbFEfJVx
	 2XNcHKoAM2QsA7HyyX+bCe0CbbCID1jAJwqd3knZSPSkjq/tBmTuIk+uahfzTjWjCFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415985;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=jxUCWKejxEklNI1UGEOxJW1MpnxHGTRYYoAsp4MSiOc=;
	b=DfammQG6dHJ/NB/BzsG5Tw+AGF3v6r30E+Qp3nomtwM29BrV05j91xCe1awPjfCOXNNf
	 ZZddmazCmlRd9F0C5FS3PQSbIQL0gj2QBEEkHj+a6x+dKS3GJHblVoSaBMBq/ey5QpDsI
	 kLU6mihkw+pNcFSqm3r9oGIuv757K/P+2c9WAGWAR16JaLVPbGEROwlAcBKWr8sSDGF2u
	 KQhyAAKFDAY55x+ZUMSPg9wB86j53jqDGS8yVKZPVdAXDVPXmz/HFCwdG9Vdm6WYUQlsJ
	 ZO51Joj/BycY691IcLd37asvHk0iyRqirOtRzzzI5RLJV5a+MwI4CTz3eYoBNZlUK1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=i5xZi2OS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Clvh9mPw;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFBC606A321;
	Wed, 16 Dec 2026 10:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBFBC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=i5xZi2OS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Clvh9mPw
Date: Wed, 16 Dec 2026 10:13:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415981;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jxUCWKejxEklNI1UGEOxJW1MpnxHGTRYYoAsp4MSiOc=;
	b=i5xZi2OSAPHr5lN+U/KT7E2o6LYpH/4bPsTrwnJL0nZPlonHOAY+nzQ+SutftLLr2nyuFN
	xDLbD3cu0FbdvLSZKNVV5G+OL0fYc8XWIxV5SyGeDd+apT4I6SrqmTQD97sMPd6JriDCzw
	s3dvz+cmHtsSLQ9DGmdnaehW5PsDcNwqlVv0p1f3P+6Z8xAIDZOsMvVwgwyT1o96y4hc+v
	Jieq1N21aGCToXgv4I4MrbWz1uiDZx2K/JItWtKWRw1owBFi1TE9P2Yjk9lTprVUpxuHPF
	RoYyUXiNXyu0tyNuDGkScfUMwE+6vBvmG52qx3+LR8ArBf4ebTwiY0UAghQkyA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415981;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jxUCWKejxEklNI1UGEOxJW1MpnxHGTRYYoAsp4MSiOc=;
	b=Clvh9mPwbu51PKyDwmnnVi5X+y/jAA4PWRSvjfDOwN3Si8/JpmgAOfEOeQQhSqSeyZG5Z9
	6ObcbmYpu2hZHjDg==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: perf/core] perf/x86/intel: Clear raw LBR counters in the LBR stack
Cc: Sashiko <sashiko-bot@kernel.org>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-21-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-21-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598066.3929465.17548373067394705835.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     85868c7179ec47a9f658b3e14428f325b69d4a8e
Gitweb:        https://git.kernel.org/tip/85868c7179ec47a9f658b3e14428f325b69=
d4a8e
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:49 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:44 +01:00

perf/x86/intel: Clear raw LBR counters in the LBR stack

The raw branch counters are stored in the reserved field of each LBR
entry. The branch counters path clears that field after reordering
the counters, but the BPF snapshot path and the regular branch stack
path leave the raw values in place, so they leak to userspace.

Clear the raw counters on those paths too.

Fixes: 33744916196b ("perf/x86/intel: Support branch counters logging")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-21-dapeng1.mi@linux.int=
el.com
---
 arch/x86/events/intel/core.c |  1 +
 arch/x86/events/intel/lbr.c  | 13 +++++++++++++
 arch/x86/events/perf_event.h |  2 ++
 3 files changed, 16 insertions(+)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 0867f47..5f44095 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -2836,6 +2836,7 @@ __intel_pmu_snapshot_branch_stack(struct perf_branch_en=
try *entries,
=20
 	lbr_stack =3D (struct perf_branch_stack *)bpf->__lbr_stack;
 	intel_pmu_lbr_read(lbr_stack, bpf->counters);
+	intel_pmu_lbr_clear_raw_counters(lbr_stack);
 	cnt =3D min_t(unsigned int, cnt, lbr_stack->nr);
=20
 	memcpy(entries, lbr_stack->entries,
diff --git a/arch/x86/events/intel/lbr.c b/arch/x86/events/intel/lbr.c
index 740d5a5..4736deb 100644
--- a/arch/x86/events/intel/lbr.c
+++ b/arch/x86/events/intel/lbr.c
@@ -991,6 +991,18 @@ static void intel_pmu_lbr_counters_reorder(struct cpu_hw=
_events *cpuc,
 	}
 }
=20
+void intel_pmu_lbr_clear_raw_counters(struct perf_branch_stack *lbr_stack)
+{
+	int i;
+
+	if (!(x86_pmu.flags & PMU_FL_BR_CNTR))
+		return;
+
+	/* The reserved field holds the raw branch counters. */
+	for (i =3D 0; i < lbr_stack->nr; i++)
+		lbr_stack->entries[i].reserved =3D 0;
+}
+
 void intel_pmu_lbr_save_brstack(struct perf_sample_data *data,
 				struct cpu_hw_events *cpuc,
 				struct perf_event *event)
@@ -1001,6 +1013,7 @@ void intel_pmu_lbr_save_brstack(struct perf_sample_data=
 *data,
 		return;
 	}
=20
+	intel_pmu_lbr_clear_raw_counters(cpu_lbr_stack(cpuc));
 	perf_sample_save_brstack(data, event, cpu_lbr_stack(cpuc), NULL);
 }
=20
diff --git a/arch/x86/events/perf_event.h b/arch/x86/events/perf_event.h
index 4e6cf5c..733123f 100644
--- a/arch/x86/events/perf_event.h
+++ b/arch/x86/events/perf_event.h
@@ -1986,6 +1986,8 @@ void intel_pmu_store_pebs_lbrs(struct lbr_entry *lbr);
=20
 void intel_pebs_init(void);
=20
+void intel_pmu_lbr_clear_raw_counters(struct perf_branch_stack *lbr_stack);
+
 void intel_pmu_lbr_save_brstack(struct perf_sample_data *data,
 				struct cpu_hw_events *cpuc,
 				struct perf_event *event);
