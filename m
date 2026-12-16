Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415989;
	b=KQ8oHhKYH3od+2O6szz1YCT8w2WmeQXP/ssskec0WVhfSO1OA+RjJc0t84MACN0u4tpK
	 +ge1Gr8vQIaSYEYO0KKdhoEYo6d80yU7HAOiF+98iAd/AWPWxEs7JKZsYbSaO7nra9MT8
	 to1eYXETwTzSics9McncQSu48yGRIQAqVvRvQqz7OcNS3+AmtDAHuCr3zsideS1zZW49S
	 FCi/Ow3vv1/SCCCXxiC+NyITYO/8z/jMn3aE/9T3VgBQp/roCM+B42Q1v3WhoB82LDZKU
	 RQSUEFmsq4tgdKs6Yr1fRYb0BiaM7p2zWvWJGEvRgx8gAJIsplxs1Mgn2kFCG/zCbXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415989;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=lBagdhnZhJM27UnP8OGpZGuNbzF7YGqYntN5trwkuEs=;
	b=OUNQbey46ZTEUHEGGCKR4lLcO5xiif1Uqee/pGUsQLthr8S1sMk/p3ghg48tvo3pytGT
	 RxmYarQ53Uli69iu8/joNFMxkkpbhAFGWunxMbAJkynOxOwai8SH6/vFU69UBFE8MObtn
	 1GoBpr0ysXT9zHjX8gM24Ix8xbAylbbG/q0uAVxmELwergVAIWJg32oRFUzd4z4nnKbdj
	 hA6Q1HFRh/wHW60wf5tr2yPV9FBxb+bQ7aQZnvEW+WURHjSYGENt0E8EElc+edVX8JqYB
	 EXE4LCDTKB/PMCoqzvapHZNX4CLXIpnvEhXk4ekDju4dQsYFvxnUckoqmSjVLZXjg8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=G6pFjDFy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="iENBO/qS";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC360606A689;
	Wed, 16 Dec 2026 10:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC360606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=G6pFjDFy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=iENBO/qS
Date: Wed, 16 Dec 2026 10:13:03 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415983;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lBagdhnZhJM27UnP8OGpZGuNbzF7YGqYntN5trwkuEs=;
	b=G6pFjDFymutU5K1W+XZ/aFeNxGcrYpG5qigZdoNZyjeCnCzDmbx92hbGoOQ9368OHQ9gFr
	nIhCtgtV0kS+f8a2PGADd6inWgMJ8ompVIE+f2U2D6yBY5iomNJthmOrv4mSh3IDG5Nfae
	ypvlFDa4/KfaC735ELLh8ZxX0vD+lyhI6vc+3uOprVwDMp61AfBq9kc7HFwwk/Knvn41Ec
	DiqXT6v+eSkA6YoXQu58RLZ3CNO1c7Has9XDof70xh7Ct2n1hDP3WDi8ugHH3F3Xa1AFcH
	O4RKKCH1juojHv2u/7bnH4bAhdywiQX/ZCseXj2uaC+sjntM86W6buSovNWA4A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415983;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lBagdhnZhJM27UnP8OGpZGuNbzF7YGqYntN5trwkuEs=;
	b=iENBO/qSxTHwyz32DQbo2fitKpzMocVyLcgjpQoo66QrdTePhImt79f0Kxx72B0F0Ir17R
	nRx+TMNe0OON4CCA==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel: Add helper to enable PMU without LBR
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-8-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-8-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598354.3929465.12818801526834223289.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     0500e0a230de0a605e0baaf9a964cdf3e0b079a1
Gitweb:        https://git.kernel.org/tip/0500e0a230de0a605e0baaf9a964cdf3e0b=
079a1
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:36 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:40 +01:00

perf/x86/intel: Add helper to enable PMU without LBR

Currently, __intel_pmu_enable_all() also re-enables LBR in addition to
the PMU. Split out the PMU-only path into a new helper,
___intel_pmu_enable_all(), so the PMU can be enabled independently. This
allows the branch snapshot path to re-enable the PMU without touching LBR.

Also remove the unused added argument from __intel_pmu_enable_all().

No functional change intended.

Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-8-dapeng1.mi@linux.inte=
l.com
---
 arch/x86/events/intel/core.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 8f308ea..9cdd1ef 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -2783,13 +2783,11 @@ static __always_inline void intel_pmu_disable_all(voi=
d)
 	intel_pmu_lbr_disable_all();
 }
=20
-static void __intel_pmu_enable_all(int added, bool pmi)
+static void ___intel_pmu_enable_all(void)
 {
 	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
 	u64 intel_ctrl =3D hybrid(cpuc->pmu, intel_ctrl);
=20
-	intel_pmu_lbr_enable_all(pmi);
-
 	if (cpuc->fixed_ctrl_val !=3D cpuc->active_fixed_ctrl_val) {
 		wrmsrq(MSR_ARCH_PERFMON_FIXED_CTR_CTRL, cpuc->fixed_ctrl_val);
 		cpuc->active_fixed_ctrl_val =3D cpuc->fixed_ctrl_val;
@@ -2809,10 +2807,16 @@ static void __intel_pmu_enable_all(int added, bool pm=
i)
 	}
 }
=20
+static void __intel_pmu_enable_all(bool pmi)
+{
+	intel_pmu_lbr_enable_all(pmi);
+	___intel_pmu_enable_all();
+}
+
 static void intel_pmu_enable_all(int added)
 {
 	static_call_cond(x86_pmu_pebs_enable_all)();
-	__intel_pmu_enable_all(added, false);
+	__intel_pmu_enable_all(false);
 }
=20
 static noinline int
@@ -4056,7 +4060,7 @@ done:
 	/* Only restore PMU state when it's active. See x86_pmu_disable(). */
 	cpuc->enabled =3D pmu_enabled;
 	if (pmu_enabled)
-		__intel_pmu_enable_all(0, true);
+		__intel_pmu_enable_all(true);
 	intel_bts_enable_local();
=20
 	/*
