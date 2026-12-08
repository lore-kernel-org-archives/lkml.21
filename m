Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736753;
	b=J8zxAK+JwFmjBaE50QC3/4kubRR+RAjRrSMLZ+RQsk7tEWuUC1Ft2DQIHCGHTxjW56p+
	 PCtvacn6FkkIczeX9mWyvf8YwqQrFMutj42axzWpqazFE/aS1w8BKHvpZiu5tEq6cpiTm
	 bS9q5WX52KwoAB/QGd46byOgroH0bLGq78YfWDHn822Ugtu1MDc8P8BpvXEDcgUoLc1k6
	 EUGkvArsK/7M7n3inUg6w4IJJNro5MY+OmHBLcxIqK1e7W3xw6EWImp4pZrRf6PtWepzT
	 kiXKttK2i7Un0pUxkcIU4XhZB62lvdFS/ROL/vp2gtTJRgCFRGxdaAk7f31dkLNdnIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736753;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=sPX+lcs0Lzp3ejLoOmcaVtH36uTprNAjFo2JIKOg5Zo=;
	b=MlsRm3P3ymcz01tPDFURyhq/K33RuQFFHZtkB6hvneIrvF3zVjgmFUp5FYzVdHzqr2tL
	 3lCVW2d/4mDqWD6nBH52IGThXM43eWu+CmzDIrQhHEXqlXMt3L0z4tqgG+fhRvVB2u0uY
	 sksMlsqqoqvzuHeO5iuK4iTu+006Tc55/Ps4AcXiLgUFgB75fm+hlN8GU9kiBFfQA1DRI
	 Qal+mNN6O3lHOkgxsVsZaWKt53vWskQ9MvDDmhohY2yW7sm1ykdD4p0O2waHY+jTiJoZZ
	 ccOacDEiDl6fbHdq9QYHyGiix6yBKWrUKWkBEILhXK5HRzzpCER/SesGvDixddzQ9Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qKsgyumm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=VBiWGm4A;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC871606A333;
	Tue,  8 Dec 2026 13:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC871606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qKsgyumm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=VBiWGm4A
Date: Tue, 08 Dec 2026 13:32:29 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796736751;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sPX+lcs0Lzp3ejLoOmcaVtH36uTprNAjFo2JIKOg5Zo=;
	b=qKsgyummNC0Gjcaq7ubgYw32PlQelptgZHTbgbt02uo+fHmthzo1RhWiY1xfPXLpWecWmJ
	uE/YWQgag1lDXBAwuwhBNhsPRG8KOLlmVGW4B3/PK1O7xwY2/vdPnq8ECAGWBPAaM2nN68
	/83JgMUltnR/KmJnRedcXx6x0b2pmdVHvDivbPAzuwNtiyd7c87j9WDpqYSY8v9B4CUlu7
	BfaeIgBD5ZM3GprU31aqYiGJCTOYS0Wt1W7zcwbuIOfLUnnfgPimaCZZzdopSH8lvSkq1k
	KogEr3Tr6yNPlv9/aV8Mdc3RxUfN4I7J3ri4ro9n57M589wSQ/K3wHH32csY0Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796736751;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sPX+lcs0Lzp3ejLoOmcaVtH36uTprNAjFo2JIKOg5Zo=;
	b=VBiWGm4AvxWQfnMOUHja9k1NXnXdYNe5Zr28BQHpLzuGeUD1Z3RtZlJr9EDrtDM5NP+h/9
	b0/S4yYWPsfAm8BA==
From: "tip-bot2 for Andrea Righi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/core] sched/numa: Don't migrate memory on stale placement state
Cc: Andrea Righi <arighi@nvidia.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261124070011.2498455-3-arighi@nvidia.com>
References: <20261124070011.2498455-3-arighi@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179673674952.2286038.4455840170306103221.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     e05dc0731e7665ca241b1b9196c60382808d28f0
Gitweb:        https://git.kernel.org/tip/e05dc0731e7665ca241b1b9196c60382808=
d28f0
Author:        Andrea Righi <arighi@nvidia.com>
AuthorDate:    Tue, 24 Nov 2026 07:59:08 +01:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 14:23:30 +01:00

sched/numa: Don't migrate memory on stale placement state

When NUMA balancing is disabled or NUMA_BALANCING_NORMAL is cleared at
runtime, the memory side of NUMA balancing doesn't stop right away:

 - PTEs and PMDs armed for hinting faults before the change can fault
   much later, and should_numa_migrate_memory() then migrates the folio
   based on the last cpupid, the numa_group statistics and
   p->numa_preferred_nid, as if NUMA_BALANCING_NORMAL was still set.

 - A task_numa_work() queued before NUMA balancing is disabled still
   runs a full scan pass, arming the folios on the slower memory tiers
   for hinting faults.

In should_numa_migrate_memory(), keep the promotion of folios from the
slower tiers, which only depends on the memory tiering mode and the
fault latency, and only migrate the other folios with
NUMA_BALANCING_NORMAL set, so that a leftover hinting fault just
restores the mapping. This covers a disabled NUMA balancing as well,
since the mode is 0 then.

Skip the scan in task_numa_work() when sched_numa_balancing is disabled,
after re-arming the work, so it can be queued again when NUMA balancing
is re-enabled. The memory tiering mode alone still needs the scan to
promote folios, so it is not affected.

Signed-off-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Link: https://patch.msgid.link/20261124070011.2498455-3-arighi@nvidia.com
---
 kernel/sched/fair.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 547ade1..d387946 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -2910,6 +2910,15 @@ bool should_numa_migrate_memory(struct task_struct *p,=
 struct folio *folio,
 		return !numa_promotion_rate_limit(pgdat, rate_limit, nr);
 	}
=20
+	/*
+	 * Past this point the folio is migrated based on the task placement
+	 * state, which only NUMA_BALANCING_NORMAL does. If it was cleared,
+	 * or NUMA balancing disabled, since this hinting fault was armed, just
+	 * restore the mapping.
+	 */
+	if (!(sysctl_numa_balancing_mode & NUMA_BALANCING_NORMAL))
+		return false;
+
 	this_cpupid =3D cpu_pid_to_cpupid(dst_cpu, current->pid);
 	last_cpupid =3D folio_xchg_last_cpupid(folio, this_cpupid);
=20
@@ -4314,6 +4323,13 @@ static void task_numa_work(struct callback_head *work)
 		return;
=20
 	/*
+	 * NUMA balancing may have been disabled after this work was queued,
+	 * don't arm new hinting faults.
+	 */
+	if (!static_branch_likely(&sched_numa_balancing))
+		return;
+
+	/*
 	 * Memory is pinned to only one NUMA node via cpuset.mems, naturally
 	 * no page can be migrated.
 	 */
