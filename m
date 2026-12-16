Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415989;
	b=whOZw0Hn2a8wNoTmssKrN/d+I3xoCMeij5NbfehJAlNpw1NFn9wFuDh0bSZYNeH79pHi
	 RH6uHoYNL604blrBaQ0L8W+oAeAxue8xFwXk0o0fyL6TULJyo318DqU8kV/BfN9zrNJwh
	 RyZKvCoGn9PnOqAA5arLBZJFfQ8XygO/G0JcpUlY0x8QN5iy6b7njg3ZdfIixh68J2uWa
	 an9Riy40LTaPVCJd2sUcRoQPN6EfYOrbXxXGw6H9lniYkA8fPb3oWh/tQbTn1K4Y5OdJk
	 1EyKnAKoogfzTRI+7vBkrp6tXuddwO59Ti63Lv/Qifto/55H9b7oEvP2aBzxBkEEBxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415989;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=w4Bc1xfLpkQQUIE5976F+V/ZYAV9E2eCNaxlMpZlxAA=;
	b=OCq7F3Ngh2gxaKLCyq0krR4wp4N0eQlD2+lfLtiECdKTVUHFOxVCW1vvkAFf7T+JvjoV
	 CyYHs49mJ+filkzGFMcHkpsS1lT4z4EqYpWuezZugIspBThvNNIlDjXfZgvXN/HCUFA/e
	 Rm7kqrEWYwwu+nUM3bm6iO+3mldiJxZ8Pzsi5JkihhB442OD+KtzSx56LBtwoDnRTielW
	 LwoA7GkYAnTRH7s7nt5xjch3ysyjWYsk2zIbixC14yqDVyeNIQoZAj19BhK2OmmHvW7JE
	 AGEb6ohG4JWTRoOw6vqbLzMzF/YKkAFn5SDPasS/2mBK70U9sP6adwD6kFkv6q6ASCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cmB5Ka0k;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qHhZkObt;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76E1606A68B;
	Wed, 16 Dec 2026 10:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D76E1606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cmB5Ka0k;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qHhZkObt
Date: Wed, 16 Dec 2026 10:13:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415984;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w4Bc1xfLpkQQUIE5976F+V/ZYAV9E2eCNaxlMpZlxAA=;
	b=cmB5Ka0k82qk6QBaoNMw0jT6pBVU3CprKTVgELsakS3c3n0O+l/kE65hNk25g3KXeqfJJI
	HGz3WKly4oRRqIXS/xDIkLDIfGXPclKPCKgEnvaK5QqFlv/bvfcWwNhOjnqGFuAEwtIgg9
	wXzD2pkaF24X5l9sAEcHXTeXLs/rNxg2Hg9h3Srv7x9NrJz2HDF9dV1+saedoqx6RC21ld
	f4AAuPhog7gdbNyQ7j6luXtmSt52Xh5t0IMZwtJhamrPLCMJV6vRiSiZEKIcNl3dGlmBlq
	k3IXDm1nkVi+W/9JfdI4qM/OQwMiikz1RINm/YS1Z6OO5Vk/kG6XSWHh5b2BRQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415984;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w4Bc1xfLpkQQUIE5976F+V/ZYAV9E2eCNaxlMpZlxAA=;
	b=qHhZkObtgr3zqC/MFq4J7nHuJgd1N1+62rod0I6+nxZ2hIJAwBluscdGItBKI4akX80uIS
	91/Sy5SQ5RaoPcAg==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: perf/core] perf/x86/intel: Limit branch snapshots to valid entries
Cc: Sashiko <sashiko-bot@kernel.org>, Sandipan Das <sandipan.das@amd.com>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-5-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-5-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598418.3929465.17949256390855293430.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     459416c128f7b99d836ed696485c6e808495d92b
Gitweb:        https://git.kernel.org/tip/459416c128f7b99d836ed696485c6e80849=
5d92b
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:33 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:39 +01:00

perf/x86/intel: Limit branch snapshots to valid entries

The branch snapshot callback used by bpf_get_branch_snapshot() always
copies x86_pmu.lbr_nr entries from cpuc->lbr_entries[], even when the
last LBR read kept fewer branches. The entries past lbr_stack.nr hold
invalid branches which end up reaching BPF programs.

Limit copying to lbr_stack.nr entries, and reset lbr_stack.nr when there
are no active LBR events or the guest owns the LBR hardware, so that
stale or guest LBR data can't leak.

For the case where all LBR events are PEBS events, hardware LBR reads are
currently skipped; that can leave stale LBR stack data from previous PEBS
sampling in place and may be inconsistent with the intended semantics of
bpf_get_branch_snapshot(). This will be addressed by making the BPF
snapshot always read the live hardware LBR state.

Fixes: c22ac2a3d4bd ("perf: Enable branch record for software events")
Closes: https://lore.kernel.org/all/sashiko-outbox-163130@kernel.org/
Reported-by: Sashiko <sashiko-bot@kernel.org>
Co-developed-by: Sandipan Das <sandipan.das@amd.com>
Signed-off-by: Sandipan Das <sandipan.das@amd.com>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-5-dapeng1.mi@linux.inte=
l.com
---
 arch/x86/events/intel/core.c |  2 +-
 arch/x86/events/intel/lbr.c  |  9 +++++++--
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 4004ff3..d8d2412 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -2822,7 +2822,7 @@ __intel_pmu_snapshot_branch_stack(struct perf_branch_en=
try *entries,
 	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
=20
 	intel_pmu_lbr_read();
-	cnt =3D min_t(unsigned int, cnt, x86_pmu.lbr_nr);
+	cnt =3D min_t(unsigned int, cnt, cpuc->lbr_stack.nr);
=20
 	memcpy(entries, cpuc->lbr_entries, sizeof(struct perf_branch_entry) * cnt);
 	intel_pmu_enable_all(0);
diff --git a/arch/x86/events/intel/lbr.c b/arch/x86/events/intel/lbr.c
index 3d41385..79303fb 100644
--- a/arch/x86/events/intel/lbr.c
+++ b/arch/x86/events/intel/lbr.c
@@ -1026,14 +1026,19 @@ void intel_pmu_lbr_read(void)
 {
 	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
=20
+	if (!cpuc->lbr_users || vlbr_exclude_host()) {
+		/* Reset lbr_stack.nr to prevent stale data leakage. */
+		cpuc->lbr_stack.nr =3D 0;
+		return;
+	}
+
 	/*
 	 * Don't read when all LBRs users are using adaptive PEBS.
 	 *
 	 * This could be smarter and actually check the event,
 	 * but this simple approach seems to work for now.
 	 */
-	if (!cpuc->lbr_users || vlbr_exclude_host() ||
-	    cpuc->lbr_users =3D=3D cpuc->lbr_pebs_users)
+	if (cpuc->lbr_users =3D=3D cpuc->lbr_pebs_users)
 		return;
=20
 	x86_pmu.lbr_read(cpuc);
