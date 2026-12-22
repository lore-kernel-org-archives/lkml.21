Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921540;
	b=3hHCT2gd6W+rWfyrfeWRH0sBzmcv1egWNrC7uWmWaip8zNEXzVKUAjidQe3caPa8zKdn
	 f4xsW8gpzDr68j+CEZBnpXwo+ru0OHoVnSV+XBGJAFP4XH8Vsz6rvGoPLr5SBrM6SHnht
	 +nn2hjlp7rYF6/rXawAQ41ju4f6t5cHznY+uhUSsTmPIemx2GpHiBGf/dHbxMsMuiFzey
	 GKjxkooZTatHiQ4n/2OuQ0iTzRhQzZahiCYnQ2oov79vaMwrr0c0WZ0/T8NzZUg51neVB
	 k31mBMr4Tc0qT3SP+DZerd663icWKTPzmhqiWDhMGWBHi5XDiLf1C1PlwETu50MtCwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921540;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=an9rt5dRTrWD6EvGLLI0F8hZ4At97IOj8+WNrNEm02o=;
	b=I6YYOo/c0qnM7pkSZSgsYFsENjdemBtKU8lbDzZ77s1NjxwwZbHGkegJYiXFTTFOBWbI
	 ZLV9EnyE9njoQjiQ8JNjCfdWVzyR3wsw6gkgu4N+lamgtSdu0MVzyL86h/FElgHX+VaNI
	 2ESwnlzGXOoppr5Rp883ew1eHQZ24hc5MpqumGdMKxkxdU0RmfoWOf50ODTDlv0pSA3mH
	 8vx+BkudyxkTfjcwhvzf2wJ+s6rukKlTAGGe65ftCjKm7O6NI1UMNm/2m0A975tvfqsSJ
	 68UTsSklUkcQybVGYok07yiPlDCng6MKFkjVqHFvEPPnZCXVTV2Ds0q8AbDmaJLR5bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=bCVzjP7Q;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB85D606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB85D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=bCVzjP7Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=an9rt5dRTrWD6EvGLLI0F8hZ4At97IOj8+WNrNEm02o=;
  b=bCVzjP7QTc2x+0r8lfN0O73sL4twdTNziu5pvP86R4t6mpbEyjOCO2Zu
   FB3Nv76/4OmpKKsW8Fzisiy9/oVOF+Q8wy3QtQIT1XWRlrh1YHCzV0swn
   m2r720SsvVwDo4ZzZ6KwfAMuNFvnC5Y1fr+FSVdg8+14sV6qqPvX9P/EV
   A=;
X-CSE-ConnectionGUID: EGwwV045QpazFsdUoXJoJA==
X-CSE-MsgGUID: P0oWEB9jSp+DAdnniQkMNw==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="166292165"
Received: from nr-lil-536.grid5000.fr (HELO grappe-3.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:38:49 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Barret Rhoden <brho@google.com>,
	David Vernet <dvernet@meta.com>,
	Josh Don <joshdon@google.com>,
	Hao Luo <haoluo@google.com>
Cc: sched-ext@lists.linux.dev,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] sched_ext: Sync cgroup weight when disabling cpu.idle
Date: Tue, 22 Dec 2026 07:36:42 +0100
Message-Id: <20261222063641.340607-1-keisuke.nishimura@inria.fr>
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

Writing to cpu.weight updates both tg->shares and tg->scx.weight to keep
the cgroup weights of CFS and sched_ext in sync. However, disabling
cpu.idle resets tg->shares to NICE_0_LOAD without updating
tg->scx.weight, leaving sched_ext with the weight from before the cgroup
became idle.

Call scx_group_set_weight() to update tg->scx.weight when disabling
cpu.idle, so that it matches tg->shares.

This issue was found through random testing. I used coding agents to
help write this patch.

Fixes: 819513666966 ("sched_ext: Add cgroup support")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
 kernel/sched/core.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4d6353082339..5d6664d526ff 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -10328,14 +10328,22 @@ static s64 cpu_idle_read_s64(struct cgroup_subsys_state *css,
 static int cpu_idle_write_s64(struct cgroup_subsys_state *css,
 				struct cftype *cft, s64 idle)
 {
+	struct task_group *tg = css_tg(css);
 	int ret;
 
 	guard(mutex)(&cpu_weight_mutex);
 
-	ret = sched_group_set_idle(css_tg(css), idle);
-	if (!ret)
-		scx_group_set_idle(css_tg(css), idle);
-	return ret;
+	ret = sched_group_set_idle(tg, idle);
+	if (ret)
+		return ret;
+
+	scx_group_set_idle(tg, idle);
+
+	/* Leaving idle resets the fair group weight to the default. */
+	if (!idle)
+		scx_group_set_weight(tg, sched_weight_to_cgroup(tg_weight(tg)));
+
+	return 0;
 }
 #endif /* CONFIG_GROUP_SCHED_WEIGHT */
 
-- 
2.34.1

