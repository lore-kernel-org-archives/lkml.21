Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613202;
	b=vVSHQs/tHg0SuU6XoqzLhpUf94b17Ucl9nKpGvYbcNprgnbnh22412QyiRWiDcFbRUgy
	 X8/vXzV3VGvS7TzugwYy+B+ELHml18hI3QsNENN2dY+shPwLg2Ykp07CDnIQ8W3LRhAqn
	 W9eiI8ZvLuamUmytlmGwdiwPBlmKLrhggvgWLZPT9blSrcrtel02GEoUiahmu5P3ZOVEi
	 yx+w+C/Z9mz0puAIkNqdsC6Gyu9VEsTTJXrV6xA4nsQDxkPops02MVcHKKxVzRht7LjBw
	 lC9otT9MU5xNlKfzTVzar2ITt5eDxNQzvtz+WcVubKB3u83iwCHgCZr+OhuZMBwAR8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613202;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dosQhPIPc//vg6f3rfbjzSQPiJVbaCKVZYfOGwgH2NA=;
	b=pZi5UP3af4JL1CSPsCCOPU12TkDRFiLo1/zmi6xsfyE9JjDjOx0CdGuAYF1eHizuOF9s
	 mKRKIk9o2LTnID0Gtjv/ScXSzrkfPIYBB2jBqCxjVVgl3De2abmtQ2QkUxLLe/zgQ/Gln
	 uY3dmxejjbxEI5KraIuMXAWj3jDas6x/757MXXLVriGLZbGTyISQnDaeMkr7lB7SooV6U
	 tLPd3jbb3j5S8DY1eXS7TU4Nyl28+eZcx1YiFsSAiG2YpMs8EX0uZS+SFpVYfPG2/3q79
	 gY0swmsz6BawTtTp3Q4cWcjQdvlmhirMUJ7888DeLCDhWts0wRzE1xizcFBatuKCQ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=nUSKFCNp;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CD3606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CD3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=nUSKFCNp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=dosQhPIPc//vg6f3rfbjzSQPiJVbaCKVZYfOGwgH2NA=;
  b=nUSKFCNpOm3Jdh2TzuX8lZ2YiO9LkgAXZiuJ4nBbHIjZffsBctirfJgN
   J55YJcbq+LVz8BWyLHcC5esepT6VpsV5ufegdmXMb9M0AIOe2UChqTZ1u
   FVzac3FGXcRTdDR656Z2+WLlcuLJvNKDWdIyFCDc2KssJjGQUqg22DALP
   c=;
X-CSE-ConnectionGUID: xeIEXyHLRte7VdelDj/IXA==
X-CSE-MsgGUID: oJ3zd3GMT9+rFkr/wI6EDA==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,113,1794870000"; 
   d="scan'208";a="311257639"
Received: from nr-lil-536.grid5000.fr (HELO gros-8.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 17:59:50 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Valentin Schneider <vschneid@redhat.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH v2 1/2] sched/topology: Preserve shared claims for single-CPU domains
Date: Fri, 18 Dec 2026 17:59:35 +0100
Message-Id: <20261218165937.235056-1-keisuke.nishimura@inria.fr>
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

Consider the following topology after offlining CPU 1.

  CPU                        0      1      2      3
  Capacity                  512    512    1024   1024
  LLC (hardware)          [------------][------------]
  LLC domain              [-----]       [------------]
  Asym capacity domain    [---------x----------------]
  Asym shared (current)    SDS[0]   -    SDS[2] SDS[2]
  Asym shared (patch)      SDS[0]   -    SDS[0] SDS[0]

The current code assigns shared objects in CPU order.

  1. CPU 0's asymmetric domain claims SDS[0] with SD_ASYM_CPUCAPACITY.
  2. CPU 0's single-CPU LLC domain reuses SDS[0] and overwrites
     alloc_flags with SD_SHARE_LLC.
  3. CPU 2's asymmetric domain skips SDS[0] because the flag no longer
     matches and claims SDS[2]. CPU 3 also uses SDS[2].

Keep the existing claim when a single-CPU domain temporarily uses a
sched_domain_shared object.

This issue was found through random testing. I used coding agents to
help write this patch.

Fixes: 9e005ed21152 ("sched/topology: Allow multiple domains to claim sched_domain_shared")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
v2:
- Add a figure and its explanation  in the commit message.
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

