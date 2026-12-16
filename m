Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415988;
	b=tO7LAptxRqYiWDsk0Z00DP4tUiCP4jM9BIad9k6jWviEN/f3VcMUkupwEjqS+EI97K22
	 htk64GlCxW+f5iTw8eGfp1yDd7U8/HNFFXZ7Ey9wbEDQmOYY1gA7s/KMxeolu5ETAKWOJ
	 4dV+cI36EDe6PsSmUaU1L0tjGwrSGHW/7hjXOM3fagHMP1XaLS3UNfOc6zkDNRlR9yf85
	 a5XnCmQnMNrdJVed+32QFAD7GmarBbYjv5zzhC0q7yAonyTJA6ZEjbyOZOGZ0tIQc31j+
	 1or0BRNAvEQL6sc4Ftz8P6HKjtzmnCu1KdOiyqTCEc7sccp8Xvnd40d01WwTDAYR4hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415988;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=ikOIP0Nqgt1a2IxDwzF9O6e5i+CwGjpoznGwUt7DKYQ=;
	b=qn1HCJlATWIKMKnINgp0JTacrhsTVtuWqODffR7u1Pq6IDwhRflxPmy2GRi2czWb+Ni2
	 tbnSfs3u13HIuhzX79HryBAFDE3ssJQfqPe/1AsqXMvqHmbCH6gVma6gh50UAakESEQwB
	 ROvDbEdjk8Wv/bIguur1AnZxiqbzQezv2M2GeWBvBpRE8ETsF7hCiyno4zOHtXj6jNAU6
	 dl4PbMGhOVZobMS5WsdT8YK6QoLRlKsitgXaSmsINFHT9N/CB42mimD/7TJcz+5VdPgAd
	 sTpkx7sWKUSYKaOPUkm6gKyVIqIsczvclXTT01o8PmrFHJNy+sk9ECRybr4SKsysjpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=n3wHoNIq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cZ74r4ni;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE9B606A6A5;
	Wed, 16 Dec 2026 10:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE9B606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=n3wHoNIq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cZ74r4ni
Date: Wed, 16 Dec 2026 10:13:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ikOIP0Nqgt1a2IxDwzF9O6e5i+CwGjpoznGwUt7DKYQ=;
	b=n3wHoNIqYWkNjlXRNGJyyeH/olV3OKx55D3bQa+UB6Q+lUrJwcn2lpvYa2N+cQ5uAF0ofc
	aHnlRW1Owbhuk39r8OEgbOvWYCWBFKOQMudblOU1IBCowNE0r5L7+h++s//or/6nK1UF/M
	jDLU/eeIYJbIXcJYl5EzlfkOwHdv3Bpo3DA3uUltTAZKHvv5cRZYCFh77UsSTE2UaR30D5
	/BV786q8US42QzxZBsmlO4FDi6B0fycIOgiRbEePwI/wGulIzhgGY3sXW/LWcti4kJUw8T
	J6t/u5bNp2wPg9f4CvRsn/hyJ5F3YT0TT7T7zippgYkBQZjr4bQR8r7rF6aaTw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ikOIP0Nqgt1a2IxDwzF9O6e5i+CwGjpoznGwUt7DKYQ=;
	b=cZ74r4niXLQIcDLSOxb4YI674wUj0VlAXu+hxxSmPB4TD83neHFzv9yjE8T24rbJU8gSmW
	smolPrDz60mzf4AQ==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel: Refresh LBR stack for non-PEBS LBR
 events when needed
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-18-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-18-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598133.3929465.3123084193499936223.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     94a87618147c38b707af9892c61bf7813a5d45ef
Gitweb:        https://git.kernel.org/tip/94a87618147c38b707af9892c61bf7813a5=
d45ef
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:46 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:44 +01:00

perf/x86/intel: Refresh LBR stack for non-PEBS LBR events when needed

PEBS and non-PEBS events share the same LBR stack in cpuc->__lbr_stack.
In the PMI handler, the non-PEBS path refreshes the LBR state before the
PEBS buffer is drained.

When PEBS and non-PEBS LBR events overflow in the same PMI, draining the
PEBS buffer can overwrite the shared LBR stack with the PEBS snapshot.
This leaves stale LBR data from the PEBS record in place, so userspace
can see the wrong branch stack instead of the live LBR state at PMI
entry.

Track whether the LBR stack still contains the live state from PMI entry
with a cpuc->lbr_stack_live flag. The flag starts out clear on each pass
of the PMI handler and is set once the live LBR state has been read.
Draining PEBS records with LBR data clears it again, so a non-PEBS LBR
event re-reads the stack only when it is needed. Since the LBR state is
frozen for the duration of PMI handling, it only needs to be read once
for multiple non-PEBS LBR events in the same PMI.

Fixes: c22497f5838c ("perf/x86/intel: Support adaptive PEBS v4")
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-18-dapeng1.mi@linux.int=
el.com
---
 arch/x86/events/intel/core.c | 18 ++++++++++++++----
 arch/x86/events/intel/lbr.c  |  1 +
 arch/x86/events/perf_event.h |  1 +
 3 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 3a87a51..f514c2d 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -4054,8 +4054,14 @@ static int handle_pmi_common(struct pt_regs *regs, u64=
 status)
=20
 		perf_sample_data_init(&data, 0, last_period);
=20
-		if (has_branch_stack(event))
+		if (has_branch_stack(event)) {
+			if (!cpuc->lbr_stack_live) {
+				intel_pmu_lbr_read(cpu_lbr_stack(cpuc),
+						   cpuc->lbr_counters);
+				cpuc->lbr_stack_live =3D true;
+			}
 			intel_pmu_lbr_save_brstack(&data, cpuc, event);
+		}
=20
 		x86_pmu_clear_perf_regs(regs);
 		x86_pmu_update_perf_regs(event, &data, regs, false);
@@ -4111,12 +4117,16 @@ static int intel_pmu_handle_irq(struct pt_regs *regs)
=20
 	loops =3D 0;
 again:
+	cpuc->lbr_stack_live =3D false;
 	/*
-	 * No need to read the LBR stack when all LBR users are PEBS events,
-	 * since the PEBS handler updates it.
+	 * If PEBS can't record LBRs, draining PEBS can't overwrite the
+	 * LBR stack, so read it here at PMI entry. Otherwise, it is read
+	 * after PEBS draining when needed.
 	 */
-	if (cpuc->lbr_users !=3D cpuc->lbr_pebs_users)
+	if (cpuc->lbr_users > 0 && !intel_pmu_has_pebs_lbr(cpuc->pmu)) {
 		intel_pmu_lbr_read(cpu_lbr_stack(cpuc), cpuc->lbr_counters);
+		cpuc->lbr_stack_live =3D true;
+	}
=20
 	/*
 	 * Keep the LBR state frozen throughout PMI handling so that the PMI
diff --git a/arch/x86/events/intel/lbr.c b/arch/x86/events/intel/lbr.c
index 3a28235..740d5a5 100644
--- a/arch/x86/events/intel/lbr.c
+++ b/arch/x86/events/intel/lbr.c
@@ -1317,6 +1317,7 @@ void intel_pmu_store_pebs_lbrs(struct lbr_entry *lbr)
=20
 	intel_pmu_store_lbr(lbr, cpu_lbr_stack(cpuc));
 	intel_pmu_lbr_filter(cpuc, cpu_lbr_stack(cpuc), cpuc->lbr_counters);
+	cpuc->lbr_stack_live =3D false;
 }
=20
 /*
diff --git a/arch/x86/events/perf_event.h b/arch/x86/events/perf_event.h
index 8d64bfc..4e6cf5c 100644
--- a/arch/x86/events/perf_event.h
+++ b/arch/x86/events/perf_event.h
@@ -525,6 +525,7 @@ struct cpu_hw_events {
 	/*
 	 * Intel LBR bits
 	 */
+	bool				lbr_stack_live; /* If LBR stack holds the live LBR state */
 	int				lbr_users;
 	int				lbr_pebs_users;
 	u64				__lbr_stack[LBR_STACK_SIZE / sizeof(u64)];
