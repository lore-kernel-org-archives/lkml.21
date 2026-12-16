Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415987;
	b=4YaihnvuAO0Mft3ww2VWso78xPyMBe5J6/syOQN1YpakNT7HKe80YWnXxEYLgFHJiu0x
	 gWlicZ/5i6nlUl1meQnN7B1/Kh7fmUvqjKIZHaaDHOyEGvrhb/mFvCaNXNl1foBsbwKMR
	 zj6xpcbOV0UXup595ppbdadaEpGrTEFkTbj4LxjXBjo+uv0lfRgkUZVyKlIIgeHoo751O
	 av9LnSH1TQAooEMuITJgyfEcbBx7FUi1bK5YqkDEQl+z5URDtYn/oxhqzBX+bl05yW0oi
	 OTeMuWIYV75jJlK+scF5I9jDxVc6vqedp7+rAQ7KD6qCKq9moN4i911eFXcokkRcWSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415987;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=bxWdJzk8o2FWpCtX/jFRhUG0ZIOAmvQzF1EmeqaE0E8=;
	b=LAKTFJLLTnKzWrW9RkCwi8HfUnh+sf0gLo0kDZkvKJKQ/eWcqbrk8rZtd8rtorXGQ+Vo
	 Bz0MExYyywzf9u+zGdBy7H3WbEBmpuY2LgltheKJ8Z9zRF5gLQMHi5BNTavj79oqPj1I1
	 022iPsY4e9XLGtlOBtTMhOhigt5Az3bg/FkR8A1XPlLD7ZrxPhRXJlSOuCVlxm/mohsFa
	 YbAfPCp4YopZBC2pENIlxP2+iGECjcXqaRcH9a5xtbjWiw7kGMIAPm0ICSnoDBoSWy55L
	 2ESf4dGjKy6pem0vJI/NCwt1ckEIj5mAIXoHFIOa+RVISLAx7oV1fqUeJNNh+TCTsEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=e0HJtkwb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ldyJlT7m;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD35606A6A0;
	Wed, 16 Dec 2026 10:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD35606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=e0HJtkwb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ldyJlT7m
Date: Wed, 16 Dec 2026 10:13:02 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bxWdJzk8o2FWpCtX/jFRhUG0ZIOAmvQzF1EmeqaE0E8=;
	b=e0HJtkwbzrOjBYoJpv/SCdNrA4DAM/1/GD4JdXHuICB9cWG43VTFvq1nClPjrSRVB6pXpA
	dpsk3gyiVbKpZdnKyRSBzb1kLxqQ7vWTQQ4pSykOyR/E5smegBakSeaOzt+OLe2BIaBTHM
	AItPj6emGaXzi2TmRY41J+B3+HIco9eC4PX5xc8OmQlRt42Ov6Vuawn8QnBHYbNAXURBrl
	66VG/A4gDRR3QdszzZ/2RtNQtO60t96QOluaf13Y1fD6fkvj1N+Afh2vPd2v8LGMBXU7Jv
	1gzcON381Q5tAF5KheBuB1FFvvWgA9jRHal1MxBBsspVCkEeXWNi85I/wF7dhg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bxWdJzk8o2FWpCtX/jFRhUG0ZIOAmvQzF1EmeqaE0E8=;
	b=ldyJlT7mCc4ZEdcHTWOdOUwRo4F3x9btTtm+v0RY8a0XPDb673Esxfxvs+whPqliydkZbq
	tPYEASJMMiIOnPAg==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: perf/core] perf/x86/intel: Account lbr_pebs_users for arch-PEBS events
Cc: Sashiko <sashiko-bot@kernel.org>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-15-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-15-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598209.3929465.4455420273422998023.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     fc4fffa36dc584b6d1870cc85f43aa48841fe75d
Gitweb:        https://git.kernel.org/tip/fc4fffa36dc584b6d1870cc85f43aa48841=
fe75d
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:43 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:43 +01:00

perf/x86/intel: Account lbr_pebs_users for arch-PEBS events

lbr_pebs_users tracks how many PEBS events are currently using LBR.
It is updated for legacy PEBS events, but arch-PEBS events were missing
from that accounting.

Add the missing lbr_pebs_users accounting for arch-PEBS as well.

Fixes: d243d0bb64af ("perf/x86/intel: Initialize architectural PEBS")
Closes: https://lore.kernel.org/all/sashiko-outbox-179823@kernel.org/
Fixes: 52448a0a7390 ("perf/x86/intel: Setup PEBS data configuration and enabl=
e legacy groups")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-15-dapeng1.mi@linux.int=
el.com
---
 arch/x86/events/intel/lbr.c  | 4 ++--
 arch/x86/events/perf_event.h | 7 +++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/lbr.c b/arch/x86/events/intel/lbr.c
index 6c7123c..3a28235 100644
--- a/arch/x86/events/intel/lbr.c
+++ b/arch/x86/events/intel/lbr.c
@@ -616,7 +616,7 @@ void intel_pmu_lbr_add(struct perf_event *event)
 	 * be 'new'. Conversely, a new event can get installed through the
 	 * context switch path for the first time.
 	 */
-	if (x86_pmu.intel_cap.pebs_baseline && event->attr.precise_ip > 0)
+	if (intel_pmu_has_pebs_lbr(event->pmu) && event->attr.precise_ip > 0)
 		cpuc->lbr_pebs_users++;
 	perf_sched_cb_inc(event->pmu);
 	if (!cpuc->lbr_users++ && !event->total_time_running)
@@ -687,7 +687,7 @@ void intel_pmu_lbr_del(struct perf_event *event)
 	if (event->hw.flags & PERF_X86_EVENT_LBR_SELECT)
 		cpuc->lbr_select =3D 0;
=20
-	if (x86_pmu.intel_cap.pebs_baseline && event->attr.precise_ip > 0)
+	if (intel_pmu_has_pebs_lbr(event->pmu) && event->attr.precise_ip > 0)
 		cpuc->lbr_pebs_users--;
 	cpuc->lbr_users--;
 	WARN_ON_ONCE(cpuc->lbr_users < 0);
diff --git a/arch/x86/events/perf_event.h b/arch/x86/events/perf_event.h
index fa0af52..8d64bfc 100644
--- a/arch/x86/events/perf_event.h
+++ b/arch/x86/events/perf_event.h
@@ -2096,6 +2096,13 @@ static inline bool intel_pmu_has_pebs(void)
 	return x86_pmu.ds_pebs || x86_pmu.arch_pebs;
 }
=20
+static inline bool intel_pmu_has_pebs_lbr(struct pmu *pmu)
+{
+	if (x86_pmu.arch_pebs)
+		return hybrid(pmu, arch_pebs_cap).caps & ARCH_PEBS_LBR;
+	return x86_pmu.intel_cap.pebs_baseline;
+}
+
 #else /* CONFIG_CPU_SUP_INTEL */
=20
 static inline void reserve_ds_buffers(void)
