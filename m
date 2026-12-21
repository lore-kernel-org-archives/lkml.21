Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845707;
	b=ieOCFu3DUQfaIIQT+opQubro6TtzzQibs7PHReknSshjvA8qoL2xj99sneqPJQ0PLngK
	 pgdEkZW69TYSPVoWreZwjbtWf+zuE4bcxa++TMn/Kb1z9mPgZVPNnE3U2TcbL7erNuxyR
	 SPfWR12JWQByuZZh9W19VgmEzHty/rI4r+FRCV3djxs91g0ABM16IjJO2JOTOWuc9tsWe
	 t2s22Xh3Z0TroWiQaJT/7egnV/7tpuiM5X7x4uK+BjNlPxIT7A4CTb6ssacbBDTU7OxkV
	 UwsiD6HltJyONTPSNC9ol3tg0fUf7EVmI+VwZQAUzqM7Ani24odzSO5f7Dv/qJGdQUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845707;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yVjezmAZyliMC1gwrNdoZHfRoV4qFsU7XytviNWoQEo=;
	b=xIbsXS5Lz/uNzXnUAnokt5BP+rjq87kLORBWTwugEDuMv6Wy3Aj7iuRm5vbyUoWLaZm8
	 DERdLMg4TtkSC9NQgnewbgOHibl7R3BFGnvg9SyFi8xf1K8uEXgW9j7+/IKVDjpV/fGOq
	 ZviXspH418l/4xBjGyPhLv7qB9UTh2Y4yKA4Qa6HujaMYdlmhBVv3PPoDEwY7mLhbZMwO
	 Xq0mI0B+zQZtCGvfTcS2MFDuK3WBHy+lXsLtBjC4bHHHz+MBONbyJ21vHBZcLhs6P7JJU
	 8n/w7TEk0WdqqICN3XwlUrbMHRlknbFuJIvgHjFqnOHKKbL+tMOOZyUauYcf9vje/CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=LfyrQ0cj;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E103B606A339
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E103B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=LfyrQ0cj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=yVjezmAZyliMC1gwrNdoZHfRoV4qFsU7XytviNWoQEo=;
  b=LfyrQ0cjvXXK4w+A+YaZadDoFhrvctwoHbIGIdrjiIcfU2binlAZFdJ7
   5EvIswiSpmeNr5zgPXyi14F2LhUVmO6bspjsoX7hC6UEhYUQAdVmOWpyi
   vzwepa9vqi3S0qXNG72dgNmCRKpMShNjBjsp1vn3Ahiqn5scPkZGmYuzo
   c=;
X-CSE-ConnectionGUID: zBGO7c6CRYaTY0MeFxMVtg==
X-CSE-MsgGUID: qc1TSnxSQ2+NzTLSYyaKjg==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,118,1794870000"; 
   d="scan'208";a="311451186"
Received: from nr-lil-536.grid5000.fr (HELO gros-91.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 10:34:55 +0100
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
Subject: [PATCH v3] sched/deadline: Use active CPUs of root domain for DL affinity checks
Date: Mon, 21 Dec 2026 10:34:45 +0100
Message-Id: <20261221093444.119245-1-keisuke.nishimura@inria.fr>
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
accounted, instead of its span. Also keep its offline isolated CPUs in
the check, since they come back to the same root domain when they go
online, while offline housekeeping CPUs go back to another root
domain. The same applies to the affinity check of an existing DL task.
Fail the check if the root domain has no active CPU, e.g., for a DL
task asleep on an offline CPU.

This does not fix the case of two isolated partitions, whose CPUs all
share def_root_domain.

This issue was found through random testing. I used coding agents to
help write this patch.

Fixes: e4099a5e9294 ("sched/deadline: Fix up the smp-affinity mask tests")
Suggested-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
v3:
- Keep offline isolated CPUs of the root domain in the check (Mathieu)
v2:
- Test rd->span & cpu_active_mask instead of rd->online, and fail
  when it is empty (Juri, Sashiko)
- Update comments and changelog
v1: https://lore.kernel.org/all/20261207144504.294612-1-keisuke.nishimura@inria.fr/
---
 kernel/sched/syscalls.c | 38 ++++++++++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index d12d3ef9cd1c..883343d57b0d 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -510,6 +510,31 @@ static bool fair_params_changed(struct task_struct *p,
 	return false;
 }
 
+/*
+ * Return true if @mask covers the active CPUs of @rd and its offline
+ * isolated CPUs, and false if @rd has no active CPU.
+ *
+ * An offline isolated CPU comes back to @rd when it goes online, while an
+ * offline housekeeping CPU goes back to another root domain. Keep the
+ * former in the check, so that @rd is not overcommitted once it is back.
+ */
+static bool dl_rd_active_subset(struct root_domain *rd,
+				const struct cpumask *mask)
+{
+	bool any = false;
+	int cpu;
+
+	for_each_cpu(cpu, rd->span) {
+		if (!cpu_active(cpu) && !cpu_is_isolated(cpu))
+			continue;
+		if (!cpumask_test_cpu(cpu, mask))
+			return false;
+		any |= cpu_active(cpu);
+	}
+
+	return any;
+}
+
 int __sched_setscheduler(struct task_struct *p,
 			 const struct sched_attr *attr,
 			 bool user, bool pi)
@@ -643,10 +668,11 @@ int __sched_setscheduler(struct task_struct *p,
 
 			/*
 			 * Don't allow tasks with an affinity mask smaller than
-			 * the entire root_domain to become SCHED_DEADLINE. We
-			 * will also fail if there's no bandwidth available.
+			 * the active and offline isolated CPUs of the
+			 * root_domain to become SCHED_DEADLINE. We will also
+			 * fail if there's no bandwidth available.
 			 */
-			if (!cpumask_subset(rd->span, &p->cpus_mask) ||
+			if (!dl_rd_active_subset(rd, &p->cpus_mask) ||
 			    rq->rd->dl_bw.bw == 0) {
 				retval = -EPERM;
 				goto unlock;
@@ -1145,11 +1171,11 @@ int dl_task_check_affinity(struct task_struct *p, const struct cpumask *mask)
 	/*
 	 * Since bandwidth control happens on root_domain basis,
 	 * if admission test is enabled, we only admit -deadline
-	 * tasks allowed to run on all the CPUs in the task's
-	 * root_domain.
+	 * tasks allowed to run on all the active and offline isolated
+	 * CPUs in the task's root_domain.
 	 */
 	guard(rcu)();
-	if (!cpumask_subset(rcu_dereference_root_domain(task_rq(p)->rd)->span, mask))
+	if (!dl_rd_active_subset(rcu_dereference_root_domain(task_rq(p)->rd), mask))
 		return -EBUSY;
 
 	return 0;
-- 
2.34.1

