Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614208;
	b=3jRGrPMJo4xx2lzhmuneH3h8DTxtlBdMtv37X5oX+Fmsg63RKoi65f1XIO47sIlCmym6
	 HM55pgEmmsXA6xs/2aP1mmYHzOgsoaSctuB4rGHLqNyhCE4XR4p5ze6E9xo6GfdJDGcEc
	 6PWnFNZ/7zXk7j+9wTGfYjPEhuQSMDiPhAFc+y9a8Cg5OysjD5UoNr5cwc5JIBvg6CZ0y
	 sZhzrPiJrjXmuzajsqivIisOBWIaSMbBlyC3/KxObGCTiezCgrREK4PEVteXxG5Hh97SK
	 aDvlfOA/zOkJTR8fveBZxVY9zIU4WlYQCu+U/TnwMpM0wtjoWWQVR4b0mZFXSdj6rCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614208;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1i5owavj/J3tGzfez+mMtgCQiW5ubQI90/d5YXBMvQQ=;
	b=pOn3SMXE/evxSMQD+hTAdXJ6EkLTXSQ+ienRk6QKh6MAlKABbiwllqVQjsy8CK1SR36T
	 KFTHsLJsK8O4T3Np3XAEFCgaGq1+8saWILT6knBVQJ4bAVk3JTcCwgJK42G2xjMso0z63
	 +HDb5jGUhuf8QgzTMjwfg0BolVYTz6mCFK5MufES48L63wOVLAAAPIpZJruUYqNNnzr6K
	 6Ot3sWddsfFVG8BbcOiEc0jLhfeEEotZlpa32NGNqXnxzZ/ExjkHCKgxDDTI68NXBPqc+
	 4hw0/UG7V8Y42v/KaegQm3mzahWsbrCbV9B78OAF7nl4/bpTRki2iZSzpxBp7dbGSEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=EZVKA4kk;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C6B606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C6B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=EZVKA4kk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614205;
	bh=1i5owavj/J3tGzfez+mMtgCQiW5ubQI90/d5YXBMvQQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=EZVKA4kksd8TfpM7KNofRQuG5DBAGGvWlvBGKvc7D0DQarmqX3WOSIDA2kforsg6M
	 kWkl0ZNh37DjYytDyi52ptNkinbN3lKnbY6WQ5UWucrNC97+7+UJ1OTaxn5nC81n+D
	 qTUbLE7nu4NNpKeM1fa2w6WP5lVHrO2DFcsEZpmZoaPdCbg46G8/f/EA6KOuODx28d
	 M0AEEpPURuCzhAwwEOHa1ThIh+8iPDLGx9a57eqzOUxeBZzj4ax7wOXn5+M688xUTT
	 xNPRLmq12yojH/K+VCiccnbksAaLEPNRuVsbWtAFPjngC8lYHBiDuq7UsoTk+EaVhH
	 vjFLankxuEBaw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ7x5zwgzhZS;
	Fri, 18 Dec 2026 12:16:45 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	linux-kernel@vger.kernel.org,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: [RFC PATCH v17 01/51] sched/deadline: Use active CPUs of root domain for DL affinity checks
Date: Fri, 18 Dec 2026 12:15:53 -0500
Message-ID: <06de4e46aa216f543b4048467d7d5b88a6c3f01d.1797611986.git.mathieu.desnoyers@efficios.com>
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

From: Keisuke Nishimura <keisuke.nishimura@inria.fr>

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
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 kernel/sched/syscalls.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 0c896ec5d652..209c9e559f8d 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -519,6 +519,25 @@ static bool fair_params_changed(struct task_struct *p,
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
@@ -668,10 +687,11 @@ int __sched_setscheduler(struct task_struct *p,
 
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
@@ -1221,11 +1241,11 @@ int dl_task_check_affinity(struct task_struct *p, const struct cpumask *mask)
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
2.47.3

