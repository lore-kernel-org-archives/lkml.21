Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614207;
	b=vIlZVWl9BNWgzsopkznAyfmnzl9F7XIjRUlrfMW1K3NH9PovdMtf5+PgrZgy8JO3D6ZB
	 zJONmfSV/prQ3qCIHWPxMnW4uNavryEszjVnleiHva/4f1kj6CA95qqxfpp2rAOcUF27o
	 LKj138Pb/dYeivWmD2UKWzId2xco7fJKVdV+Qt0cPMwLDHlqFCrnAWWN9lKi7xpp+4SCQ
	 DNxpflZgto0mAYBlwtxA0xMJ36x2SIUUBI+ucOYwrb+ueUVQCzo+JW5v/G2Z0a/A6S2Jq
	 tHPlo2BNRKVa3TST30wEi9qFAjO1V/ZPabk/HyPnZqArYZCpX5taBS9GzVOO9vsqRgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614207;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bv2a0sFnYt5W8v2z2LwLmLwSOI0ot+olZpNDtz4x3ag=;
	b=CixOIe63mzQi23NZyvkHp6XyPaz+LTf3RVR0LrPdq+5kSbq+EcTYXHHJGTDC//3zKSH9
	 ih5V/Z/P5LI0wUjgnFOnwQ1i6K0o78Cwv9sTsUCe9zFXpYXMCa3QIs2QgkqppckD+yY8h
	 1rnDhC32i/8oAr9VprjnNR6uHky1t9psdpICTffyllfR99GBbTipG23LVMWHlyMznCXOP
	 57M6ooGx0GeZZIHWqiVNqNJtEuTd4Gj9HpnJm0TXe/N/UNqOTFOqJ9cEVXH4XY5s55FbE
	 YsRSGxjoQOXE2TYunMNcwLzS7Y88QlEakyF/edslP4aQlLlDinWzMr6LbDEENfueEWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ptn0K4Qb;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DBF606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7DBF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ptn0K4Qb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614206;
	bh=Bv2a0sFnYt5W8v2z2LwLmLwSOI0ot+olZpNDtz4x3ag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ptn0K4Qb8o6d62SksKxQHrTnKzHkVaLPjDWbAn3G8YZbdJny9pcbOQnHm2P4lMYwM
	 BQEJazJhwNTpXxU8iVMtsXVuyk0Xh47LUrd0Ccm0UgLiMGD26HuTtx+BCGM08EGclY
	 0B41szNR9CJrql2sLMn2byo9hDEhQFVUAB7BbtWDHuorvDvQh7Cq0yyRtKcEF1AkL1
	 uiy4CY3rFp1MAHwye1FlQ/YZPRbV4v+Er/pX1I7M5x6XSBziG9GCjcnqgFzvilCbpu
	 nQ1qnGJ5gca0n9pC8/bVtLi1LJJb6+If/Xenpxe1Aoy+lFTzmkH29+ZE8odp1o8hkE
	 LH822OEsDWXfQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ7x6mdmzj6g;
	Fri, 18 Dec 2026 12:16:45 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	keisuke.nishimura@inria.fr
Subject: [RFC PATCH v17 02/51] sched/deadline: Count the offline isolated CPUs in the affinity checks
Date: Fri, 18 Dec 2026 12:15:54 -0500
Message-ID: <21bf4980d7b8a39f50557eeb51de965cca3bcd49.1797611986.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

The previous patch checks the mask of a deadline task against the
active CPUs of its root domain. The span of def_root_domain also holds
the offline CPUs. Each one goes back to a root domain when it comes
online. An offline housekeeping CPU goes back to the housekeeping root
domain, so the check is right to leave it out. An offline isolated CPU
stays in def_root_domain. Leaving it out admits a mask which does
not cover def_root_domain once that CPU is back.

A later offline can then move the task to the housekeeping root domain,
which never admitted it. This was reproduced in a guest with 4 CPUs
booted with isolcpus=domain,1,2. CPUs 0 and 3 form the housekeeping root
domain. Thread M does every step. It hotplugs the CPUs through sysfs,
and makes the system calls on threads A, B and C. Each deadline task
runs 90ms every 100ms.

  M                             def_root_domain {1, 2}        housekeeping {0, 3}
  ----------------------------  ----------------------------  -------------------
  offline CPU 2                 active CPUs: {1}
  sched_setaffinity(A, {1})     A runs on CPU 1
  sched_setattr(A, DEADLINE)    {1} covers {1}: admitted
  online CPU 2                  active CPUs: {1, 2}
  sched_setaffinity(A, {1})     {1} misses CPU 2: EBUSY
  sched_setaffinity(B, {0, 3})
  sched_setaffinity(C, {0, 3})
  sched_setattr(B, DEADLINE)
  sched_setattr(C, DEADLINE)                                  total_bw: 1.90
  offline CPU 1                 A: no active CPU in mask
                                select_fallback_rq() gives A
                                its cpuset: {0, 2, 3}
                                A runs on CPU 3 ----------->  total_bw: 2.80

The 1.90 is B, C and the 2 fair servers. The housekeeping root domain
then holds 2.80 for 2 CPUs. B and C would miss their deadlines. The
patch "sched/deadline: Keep a task in the root domain that counts its
bandwidth" keeps A in def_root_domain, but A still loses its pinning.

Fix this by also requiring the offline isolated CPUs in the mask. The
check still requires an active CPU. sched_setattr() on A then fails
with EPERM, as before the previous patch.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 kernel/sched/syscalls.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 209c9e559f8d..c679f315d6f7 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -520,8 +520,10 @@ static bool fair_params_changed(struct task_struct *p,
 }
 
 /*
- * Return true if @mask covers the active CPUs of @rd, and false if
- * there are none.
+ * Return true if @mask covers the active CPUs of @rd and its offline
+ * isolated CPUs. Return false if @rd has no active CPU. An offline
+ * isolated CPU stays in @rd. An offline housekeeping CPU goes back to
+ * another root domain when it comes online.
  */
 static bool dl_rd_active_subset(struct root_domain *rd,
 				const struct cpumask *mask)
@@ -529,10 +531,12 @@ static bool dl_rd_active_subset(struct root_domain *rd,
 	bool any = false;
 	int cpu;
 
-	for_each_cpu_and(cpu, rd->span, cpu_active_mask) {
+	for_each_cpu(cpu, rd->span) {
+		if (!cpu_active(cpu) && !cpu_is_isolated(cpu))
+			continue;
 		if (!cpumask_test_cpu(cpu, mask))
 			return false;
-		any = true;
+		any |= cpu_active(cpu);
 	}
 
 	return any;
@@ -687,9 +691,9 @@ int __sched_setscheduler(struct task_struct *p,
 
 			/*
 			 * Don't allow tasks with an affinity mask smaller than
-			 * the active CPUs of the root_domain to become
-			 * SCHED_DEADLINE. We will also fail if there's no
-			 * bandwidth available.
+			 * the active and offline isolated CPUs of the
+			 * root_domain to become SCHED_DEADLINE. We will also
+			 * fail if there's no bandwidth available.
 			 */
 			if (!dl_rd_active_subset(rd, &p->cpus_mask) ||
 			    rq->rd->dl_bw.bw == 0) {
@@ -1241,8 +1245,8 @@ int dl_task_check_affinity(struct task_struct *p, const struct cpumask *mask)
 	/*
 	 * Since bandwidth control happens on root_domain basis,
 	 * if admission test is enabled, we only admit -deadline
-	 * tasks allowed to run on all the active CPUs in the task's
-	 * root_domain.
+	 * tasks allowed to run on all the active and offline
+	 * isolated CPUs in the task's root_domain.
 	 */
 	guard(rcu)();
 	if (!dl_rd_active_subset(rcu_dereference_root_domain(task_rq(p)->rd), mask))
-- 
2.47.3

