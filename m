Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415989;
	b=Ru1VB5rAkS9d6ikWjWhQNAejxcJ39HLjTrAC3tf2zAad30GqeEJ/D2aBtmQtSacUCoob
	 7qc+BUZJx03dwbr9dWZYjcYJDwEC5xllPGFhMk14tvBbcyJT8L82QKWb6j6yAQx4WMI41
	 Brpzc4an2Vh0Tn/rbDqzgzV+6zqnbFmYaXSRP1lPULhWhHb7EwVH6cNmZAj7X0lNWleqH
	 SzS6rZIyUuw/fi4KrsUyI60OcrvYIJffUYN0FjRlVUNBV01ug+tgUmer0VX9zLDb37JEo
	 z7nLvQ/LOgd9RRaMvbox/uIBnwN34VGCI2bF3nNgqR8zux8F1pKqKZfOD7xSZpU37rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415989;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=nD2srSYzVGJU2zT1d4mVxp88udStObBIt5ksL+Ro3+w=;
	b=iat8VRXAl3DHgUTTph78ET+fip5NPzi/m2InQNynbEXDOy2Jxa0hgIMQDO2Pjya5IJdu
	 IWhKObdBsPUDy/noxtM6n1g9dyNECoDqCOJPG/Md2fPXxGBhIhYzTWOsw7QtOni2rRyAO
	 A/iyTqhCZHUcxeskVCRt1x62axRiPBvdENRLxMFw5GtgcbvaLfR7nTriKfNZSBnJcePgR
	 X58pOTDG126Nc7D+8uVj86RMedfNDW6Xq4kL/DKMc85OqAKHkBGU+xYeBzuLvb8z4oIw2
	 kbYiJ7pu4f26Qt86xWmOe0onVxnwiVrkO3iZ3C069wLtkWbhjSweX6y+6h0QYWqnfSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Qh0a5syH;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GWaT5kwl;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC39D606A6BB;
	Wed, 16 Dec 2026 10:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC39D606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Qh0a5syH;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GWaT5kwl
Date: Wed, 16 Dec 2026 10:13:03 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415984;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nD2srSYzVGJU2zT1d4mVxp88udStObBIt5ksL+Ro3+w=;
	b=Qh0a5syHB5+qtld+zxliRIT/SsZRdjSiRpN1gluKEntu5bcBv1TY4igwjHHTNH9OvgYxqb
	2pLL4QgMP6dGb0GZ8mnBGWmLqaReOrj2EygoHLgnbplcRNV6lG+6+ikSM+1WK/sg7wFcYC
	gvUGoKk6g9hszucBY8Jnq0Yo7exvOq6/XyUg+1J5nIz3CVb4LGnWT2tyEJV88nVWJbA/l5
	yGbBpNwYU1f11ZptbGQBtU/+QnfQOaXmOGvF/XLBdjOgZZOAytyyG+f1rjJqhmL4/8bfFG
	R0aOqXRH+xM0AuJxomAsGIpMna/I3epi/a2GXu3i7yX4bFri04hu2cZ3o40zzw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415984;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nD2srSYzVGJU2zT1d4mVxp88udStObBIt5ksL+Ro3+w=;
	b=GWaT5kwlRwyCIoJvmUjfT86QDRYDfiH0lAH6/cq+/QEC1iPhX35BPa2/t+QQSpiUEIjiqL
	+RBO27fbKctQ5UCw==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/amd: Avoid re-enabling PMU and LBR for BPF
 when disabled
Cc: Sashiko <sashiko-bot@kernel.org>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-7-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-7-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598375.3929465.14784128815723738625.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     0a54269d9dd810b5afaf1b42c9e089a5f512e4fe
Gitweb:        https://git.kernel.org/tip/0a54269d9dd810b5afaf1b42c9e089a5f51=
2e4fe
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:35 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:40 +01:00

perf/x86/amd: Avoid re-enabling PMU and LBR for BPF when disabled

amd_pmu_v2_snapshot_branch_stack() currently re-enables the PMU and LBR
unconditionally even when they were already disabled in PMI context.
This can cause events such as cycles and instructions to be counted
while the PMI handler is running, which is not intended.

Only restore the PMU and LBR on the BPF path if they were originally
enabled.

Fixes: a4d18112e531 ("perf/x86/amd: Support capturing LBR from software event=
s")
Closes: https://lore.kernel.org/all/sashiko-outbox-179823@kernel.org/
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-7-dapeng1.mi@linux.inte=
l.com
---
 arch/x86/events/amd/core.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/arch/x86/events/amd/core.c b/arch/x86/events/amd/core.c
index 79ac0cc..3f554ec 100644
--- a/arch/x86/events/amd/core.c
+++ b/arch/x86/events/amd/core.c
@@ -932,22 +932,31 @@ static int amd_pmu_v2_snapshot_branch_stack(struct perf=
_branch_entry *entries, u
 {
 	struct cpu_hw_events *cpuc;
 	unsigned long flags;
+	int pmu_enabled;
+	int lbr_enabled;
=20
 	/*
 	 * The sequence of steps to freeze LBR should be completely inlined
 	 * and contain no branches to minimize contamination of LBR snapshot
 	 */
 	local_irq_save(flags);
+	cpuc =3D this_cpu_ptr(&cpu_hw_events);
+	pmu_enabled =3D cpuc->enabled;
+	lbr_enabled =3D cpuc->lbr_enabled;
+	cpuc->enabled =3D 0;
 	amd_pmu_core_disable_all();
 	__amd_pmu_lbr_disable();
=20
-	cpuc =3D this_cpu_ptr(&cpu_hw_events);
-
 	amd_pmu_lbr_read();
 	cnt =3D min(cnt, cpuc->lbr_stack.nr);
 	memcpy(entries, cpuc->lbr_entries, sizeof(struct perf_branch_entry) * cnt);
=20
-	amd_pmu_v2_enable_all(0);
+	if (pmu_enabled) {
+		cpuc->enabled =3D 1;
+		amd_pmu_core_enable_all();
+	}
+	if (lbr_enabled)
+		amd_pmu_lbr_enable_all();
 	local_irq_restore(flags);
=20
 	return cnt;
