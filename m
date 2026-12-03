Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302431;
	b=x0CNoEQX+or5KWo1sVu0o0EOcNRoEGEmxaHj2dd4HRMiSLrZwD8E3kqcpirZAgKtnzfO
	 rYBzXMTwbdel52wKD3Tb4rt9Wc2snDYJW0JdqdTKYVo/EQ8gJA8XD4W+f/npx/JRCgob7
	 TddCmvo5vKE5SvJ12uP7kOaG9UIY+4oIfgreRXAQk3UGEtFf4i/GpuI9yn892B//LsVTU
	 zpYVFbfXNn6vul37W7oeSktoW5K2kuRCm4xSTRBFPdMKRZ5Xe2KKgorR6GchjnV06lcLk
	 n3JY5SuOjPpUKPVo+xBFV2mTJ30m7PFC5X1BCM8l08/V0Myen734jQptZEbUS3DESyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302431;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xqfZSP2HNNTfKCuI4Uv72YFcolExyxTeMO+bYrZDC8Y=;
	b=tohpHrxcU5nDwNg9GahnbdQtl0B6cMVCagD7CXbPWyjk2Y59nbiSLQTf8XsFyVthehzi
	 7eiFV4cI6Evqw6zP9pYOt9KWow2Wbfwa5hdZBfLLdGXSPAnEYwMx4hapZFnuUCAdgrQF9
	 o8WmC3TH/5xC66XOTdktUsb4TkkOGgbn+g0J/x7P2gHmonkmmNWNYKVVN43IVLkZF4Ued
	 V50n9zf+SiO7LxkLr49zzu3wpIAZIiN3O2Gok3uD+rBNtgAum+IQC5wLbWdR5g9hct0AR
	 s4+XgX1oWdlXxdbNzpo+FvgUo0u0kqoLG60AcxyD4kc4wj4rq+jQjt38ZcH7TCn7sLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=PPNIWCeT;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906E8606A33C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 906E8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=PPNIWCeT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=xqfZSP2HNNTfKCuI4Uv72YFcolExyxTeMO+bYrZDC8Y=;
  b=PPNIWCeTzodJjseS5ohE1JOrQ1FC1Ak5CqfukCk2NFIIssSe3tpjRaF5
   71cG0/nMmm430PKen+cdfGNSir+06dwjWbycRzcGsY3xOXGkJFc6F2hGf
   z/2p7u8SlFMMRMocwUdunIU58ZZThhQSSlq06NWgL70L4Yg91YY1oYXJQ
   A=;
X-CSE-ConnectionGUID: GnPg2WHWTAulR4LSiPjyJQ==
X-CSE-MsgGUID: Rxe8pGqVRHS/Us9vCcbNQA==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,248,1794870000"; 
   d="scan'208";a="164655673"
Received: from nr-lil-536.grid5000.fr (HELO gros-124.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:53:34 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH 1/2] sched/topology: Preserve shared claims for single-CPU domains
Date: Thu,  3 Dec 2026 13:52:34 +0100
Message-Id: <20261203125235.180354-1-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A single-CPU domain may temporarily use an already claimed
sched_domain_shared object because the domain degenerates later. If it
overwrites alloc_flags, subsequent CPUs in the span of the original
domain can skip that object and claim a second one for the same span.

Keep the existing claim when a single-CPU domain temporarily uses a
sched_domain_shared object.

Fixes: 9e005ed21152 ("sched/topology: Allow multiple domains to claim sched_domain_shared")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
 kernel/sched/topology.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
index 528897a58aff..c9f91da1462b 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -2977,12 +2977,16 @@ init_sched_domain_shared(struct s_data *d, struct sched_domain *sd, int flags)
 		sds = *per_cpu_ptr(d->sds, cpu);
 
 		if (!sds->alloc_flags ||
-		    sd->span_weight == 1 ||
 		    sds->alloc_flags == flags) {
 			sds->alloc_flags = flags;
 			sd->shared = sds;
 			break;
 		}
+
+		if (sd->span_weight == 1) {
+			sd->shared = sds;
+			break;
+		}
 	}
 
 	/*
-- 
2.34.1

