Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553596;
	b=Q5BiNgOahEf3k+rtz7KPTa7q4ZHWNSyGqoJc4f+FeKRzz4sOgqYBiAZzt+cVy513G7c8
	 B+qea7DfjlXJp7szYebMV3roYVyBX2yfL3MnPO1bagwRccxmP+v7JJClygQ636m87qLRe
	 i3QvgJAupBzm5hv0ptY1+4vQ4YJujTF9ntppNfbMgdAglvCmJRUpf942TFm6C8cfZw1a8
	 lRuyO7UG8Hz+E2OMlNr+pxMbVGFdV4qb1wLH9XgUTwgb59DsITvFH3w0oaLCbmBxvTi4K
	 U+BySwxgepiutObFA8vzMP5EBwtS90Cz/68bPBqlddaGEubyD+/EkKcRaeIT4UlER9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553596;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3fU0iMt6bjVMBCfVWdrXr5tTD77SdCAUY5ODXBx8M1M=;
	b=kYe3t/B1nG4ozl336WZWFqqdr+tz4Q/4RKWjV6jZ9wvkZ3R6Hk5OaCOugQJrl+oyFNP3
	 t6iDraxB41QP4MB+DT6XuO8M5ZgFl07iwt5Uuk0ldF6Jc+NJeB01EKEP1F6hrrJefl/hO
	 tHzDGogglxS1rJenVZyBBaNgRWTqS78O5HfPBjRfC8+0iblJ7q9bclk2kg83StjBI7qxV
	 h57V+VWKAEry5Pr7y+nUVOLza0TtMlxABSCKZHJiwh+uU7Qlz0HVbnY/4O2+jrpoll9BZ
	 DVmC/q82T5nI9rrzNGy1Z/w5AqJaCAkYanUaPbuwxUrxopONZcsX9kFJ78xzAh0Ge/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=EhkBr9xp;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A6C606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A6C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=EhkBr9xp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=3fU0iMt6bjVMBCfVWdrXr5tTD77SdCAUY5ODXBx8M1M=;
  b=EhkBr9xp1ROWkWXA3AoYpZJ0Q4BTF6EgluU774KKrHJxQAIvmQbO/oQj
   JqWxm68S8XcASThhltn9Fxq889oM1MRg+R/beRy/ZJfPJXHhIpLkBTkpe
   +aKrKtPptwnYZW2Zp9anBZGLowLd3R6m9iqCDFBwtH88qwKAK1YwSwKEm
   A=;
X-CSE-ConnectionGUID: mR42zwPnQZGJVnDeS1tsdw==
X-CSE-MsgGUID: bjyjWE9mRoerUmgRCuMF0w==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; 
   d="scan'208";a="166011002"
Received: from nr-lil-536.grid5000.fr (HELO gros-100.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 01:26:33 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Ingo Molnar <mingo@redhat.com>,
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
Subject: [PATCH v2] sched/deadline: Use active CPUs of root domain for DL affinity checks
Date: Fri, 18 Dec 2026 01:26:31 +0100
Message-Id: <20261218002631.799257-1-keisuke.nishimura@inria.fr>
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

When creating a new DL task, its affinity needs to cover all the CPUs
in the root_domain. A task on an isolated CPU (i.e., isolated by a
cpuset partition or the isolcpus= kernel parameter) belongs to
def_root_domain. If another CPU goes offline and the CPU is moved to
def_root_domain, the task cannot become a DL task; the span of
def_root_domain includes the offline CPU, which cannot be in the
affinity of the task.

Check the active CPUs of a root domain, over which its DL bandwidth is
accounted, instead of its span. The same applies to the affinity check
of an existing DL task. Fail the check if there are no such CPUs, e.g.,
for a DL task asleep on an offline CPU.

This does not fix the case of two isolated partitions, whose CPUs all
share def_root_domain.

This issue was found through random testing. I used coding agents to
help write this patch.

Fixes: e4099a5e9294 ("sched/deadline: Fix up the smp-affinity mask tests")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
v2:
- Test rd->span & cpu_active_mask instead of rd->online, and fail
  when it is empty (Juri, Sashiko)
- Update comments and changelog
v1: https://lore.kernel.org/all/20261207144504.294612-1-keisuke.nishimura@inria.fr/
---
 kernel/sched/syscalls.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index d12d3ef9cd1c..7f81bf88f8ca 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -510,6 +510,25 @@ static bool fair_params_changed(struct task_struct *p,
 	return false;
 }
 
+/*
+ * Return true if @mask covers the active CPUs of @rd, and false if
+ * there are none.
+ */
+static bool dl_rd_active_subset(struct root_domain *rd,
+				const struct cpumask *mask)
+{
+	bool any = false;
+	int cpu;
+
+	for_each_cpu_and(cpu, rd->span, cpu_active_mask) {
+		if (!cpumask_test_cpu(cpu, mask))
+			return false;
+		any = true;
+	}
+
+	return any;
+}
+
 int __sched_setscheduler(struct task_struct *p,
 			 const struct sched_attr *attr,
 			 bool user, bool pi)
@@ -643,10 +662,11 @@ int __sched_setscheduler(struct task_struct *p,
 
 			/*
 			 * Don't allow tasks with an affinity mask smaller than
-			 * the entire root_domain to become SCHED_DEADLINE. We
-			 * will also fail if there's no bandwidth available.
+			 * the active CPUs of the root_domain to become
+			 * SCHED_DEADLINE. We will also fail if there's no
+			 * bandwidth available.
 			 */
-			if (!cpumask_subset(rd->span, &p->cpus_mask) ||
+			if (!dl_rd_active_subset(rd, &p->cpus_mask) ||
 			    rq->rd->dl_bw.bw == 0) {
 				retval = -EPERM;
 				goto unlock;
@@ -1145,11 +1165,11 @@ int dl_task_check_affinity(struct task_struct *p, const struct cpumask *mask)
 	/*
 	 * Since bandwidth control happens on root_domain basis,
 	 * if admission test is enabled, we only admit -deadline
-	 * tasks allowed to run on all the CPUs in the task's
+	 * tasks allowed to run on all the active CPUs in the task's
 	 * root_domain.
 	 */
 	guard(rcu)();
-	if (!cpumask_subset(rcu_dereference_root_domain(task_rq(p)->rd)->span, mask))
+	if (!dl_rd_active_subset(rcu_dereference_root_domain(task_rq(p)->rd), mask))
 		return -EBUSY;
 
 	return 0;
-- 
2.34.1

