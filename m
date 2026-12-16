Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415989;
	b=Nkx65tRBcJBMPDP6BUEGnJCC4VCIgaoqO92O9M+y22KMtbWnDZJyj5SUr4cnotA5VAEQ
	 U2+IZXsVdC/XoFenxdlG5E90byXa53wIOHTG8wI6xRIf+j/meHnDH10V4TIURkywoAtNq
	 vMA39tMCkchCuPvup3tqwn9JNvAgfu0m9QHvBw+Aze9/vYpi6SrBp6Yj+/gKxt9+unr+W
	 Ig+zHy8h12QjA3R7UYEjNdqePqANAkF+bA9w186XCpmOj4WhI2sEkLKplgLbdNqokZjR1
	 XEqqmF01MNWZZNztACfLwD8tEoDicSZJWm0rzTD8y+j/J3Hb7VG4O+xbyRyWv3a5dCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415989;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=QjQ3xeMbTgL2VICT+aEpUzDPkbwjPZ3v9sDpnhqSqng=;
	b=rCCk9k6Uia+F7X8NmwosbPhriYmGO2/vDIqc1hHOP2YpVIBqUOJV45MW+3EOWOfXzz6o
	 7r+3wbmlv6Y4O/++Z8XHy3HfCCm+Dsj7RtmiPet5XrYOtbmulCNyV9cNVa8tOyAcJ//kF
	 7FVBFr5xXVxAVOIacCyI6ijYhZJSIseIbmMBm0mwmglYwvmzyLjTmeeebG1hZ5Dyqh0GV
	 uvPBl9A1RL6a9SwL2LkIgkzeuQTObP+M5oJWrtVbrredZla7flwmTpa48Z5I8brVcsWbe
	 MDF3m8IwBp+KIW19U6ZePlebb6I2PGoIfsMWzbf2Vbjav6sMUauYnktTJpmqkOJPCww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=45nc48A9;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=jPdWo+Fq;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE34606A6BE;
	Wed, 16 Dec 2026 10:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE34606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=45nc48A9;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=jPdWo+Fq
Date: Wed, 16 Dec 2026 10:13:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415984;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QjQ3xeMbTgL2VICT+aEpUzDPkbwjPZ3v9sDpnhqSqng=;
	b=45nc48A9pQuKs9FhuG5L8yu/hz+kfGJM1watGgaWcQ1sbm4QDIhxd519e3D8OskuCosAu1
	qpGNPD7FP/jXzVPJ5PNn6Kn3KQDm4BfoUnYfP9qw1ddfw/e8vcNjOeZuUls9QoS1IlBR+H
	QtlOYnLDcl4PURpu9pN34R1aOw1yd8O31+tzibW0VfrmcHdEYbUYUB/WjBc4AGO0ZYnV7a
	CjeCTvp2Vqfom6b8ay/j24r1RweFdv6kVUSOXfxNdwWKiq47PRfW/AP9cpOOeJ/8jIgyKq
	li5bxsgTMcfn3R9Xuhey3TXRMlkwaZ83tgrR0sBEzEFXwHLVnsZ+hu4UaxvJ2g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415984;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QjQ3xeMbTgL2VICT+aEpUzDPkbwjPZ3v9sDpnhqSqng=;
	b=jPdWo+FqDyVWCs6zXUaTUmWY2z7s1Srk3T+SbQTglcSAOt2a/23tL3X29iu5TxJWm5kqWm
	MAVp4XQ52G0DPkAA==
From: "tip-bot2 for Sandipan Das" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: perf/core] perf/x86/amd/lbr: Limit branch snapshots to valid entries
Cc: Sashiko <sashiko-bot@kernel.org>, Sandipan Das <sandipan.das@amd.com>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-4-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-4-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598438.3929465.9221641794845809133.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     75120b08b5ad03a16c0d5cbdab2628abacae5d32
Gitweb:        https://git.kernel.org/tip/75120b08b5ad03a16c0d5cbdab2628abaca=
e5d32
Author:        Sandipan Das <sandipan.das@amd.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:32 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:39 +01:00

perf/x86/amd/lbr: Limit branch snapshots to valid entries

The branch snapshot callback used by bpf_get_branch_snapshot() copies
up to x86_pmu.lbr_nr entries from cpuc->lbr_entries[], even when the
last LBR read kept fewer branches. The entries past lbr_stack.nr are
invalid, but they end up reaching BPF programs.

Limit copying to lbr_stack.nr entries and also reset lbr_stack.nr when
amd_pmu_lbr_read() skips reading the registers, so that a stale count
is never reused.

Fixes: a4d18112e531 ("perf/x86/amd: Support capturing LBR from software event=
s")
Closes: https://lore.kernel.org/all/sashiko-outbox-163130@kernel.org/
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Sandipan Das <sandipan.das@amd.com>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Link: https://patch.msgid.link/20261118031453.1353625-4-dapeng1.mi@linux.inte=
l.com
---
 arch/x86/events/amd/core.c | 2 +-
 arch/x86/events/amd/lbr.c  | 4 +++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/amd/core.c b/arch/x86/events/amd/core.c
index 791d435..79ac0cc 100644
--- a/arch/x86/events/amd/core.c
+++ b/arch/x86/events/amd/core.c
@@ -944,7 +944,7 @@ static int amd_pmu_v2_snapshot_branch_stack(struct perf_b=
ranch_entry *entries, u
 	cpuc =3D this_cpu_ptr(&cpu_hw_events);
=20
 	amd_pmu_lbr_read();
-	cnt =3D min(cnt, x86_pmu.lbr_nr);
+	cnt =3D min(cnt, cpuc->lbr_stack.nr);
 	memcpy(entries, cpuc->lbr_entries, sizeof(struct perf_branch_entry) * cnt);
=20
 	amd_pmu_v2_enable_all(0);
diff --git a/arch/x86/events/amd/lbr.c b/arch/x86/events/amd/lbr.c
index a55646f..6c93b80 100644
--- a/arch/x86/events/amd/lbr.c
+++ b/arch/x86/events/amd/lbr.c
@@ -168,8 +168,10 @@ void amd_pmu_lbr_read(void)
 	struct branch_entry entry;
 	int out =3D 0, idx, i;
=20
-	if (!cpuc->lbr_users)
+	if (!cpuc->lbr_users) {
+		cpuc->lbr_stack.nr =3D 0;
 		return;
+	}
=20
 	for (i =3D 0; i < x86_pmu.lbr_nr; i++) {
 		entry.from.full	=3D amd_pmu_lbr_get_from(i);
