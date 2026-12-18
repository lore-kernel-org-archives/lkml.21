Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614209;
	b=0/0jh1xXZ8AA9/jdR2ZJAM0/XjfgWrjzUDqf++s7UIxHHIkgkghg6q2/fMRiMnyiAcUs
	 wQCCYBPaiWR+hR8T4WdLqCW5/i6kuMehpzfCG+v2mtBnGR9UO77jpGCWsguMLqX3L3fcS
	 J4IbHJ2kUAYBlMW18ws2BAgvv1t3Xfh8oz7i6cac+m5bSF2Zhf2uIS922Jr/0CPi9+7u0
	 8+Pqe1HYxEz9+vNInRRdzxD3MG5wO5/Z7zb+x1aMSfPfUyp0wk+xvM+zqbFiOtqA25ZLW
	 2eFHbSk+BRDYE2QxS71WMtCnk2bKwgvZtfEIwPVi4Q9E4SumJ5WBUdyiMIs6w/WSGiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614209;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nwxF8DutAiUPZPTKv9oIG5jCTJMlEf4oqNkOJO8Zo98=;
	b=t8j4jm4eOLUz/Q0MeGE2p6WWHKdM+fmORKvse6867bw/gsLRFEJS+QgQHQ5w6FYzcAcl
	 +Inf6RdAEDHxi24UBISnb181xBWpIVAZAj+69LKADYaerH6EOQILzh6RRaVmkgrqCuaj4
	 QMePRA85bkKKKAp7IjTUICsfnGh8rxhG5xjTZKamTu43Bb+Glv/nDkfZaPl3JOkBo56SC
	 GezK0fGdk5xOBudUqU9ncXy17uAfy/dGeT9UmEu3Z+DR6+8gjdkQEWpgIF5URdnmly6CC
	 VzHCFPsSuqkhPrE6ONaconwl7v+51gfInRCXsIwSsG01DffSTZxRLfr1WvL+D/FwMtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JCklPwV3;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFE8606A68A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AFE8606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JCklPwV3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614206;
	bh=nwxF8DutAiUPZPTKv9oIG5jCTJMlEf4oqNkOJO8Zo98=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JCklPwV3Jp0JmzBWoK9g1zza8rCEKBh6Z8qqcDiOr1YIf7qAAhi4ceeLxNHjLfAn5
	 xF/W4Fvey41hK1G5s2YCpxo9CXEMusmilfgLte5Emjy7Pnz3ow8aoziO0NlrIB1J+p
	 pf15LwebIJS+x2AMcx8PKCP1OrFYOFtsRiH45QLpkF+LU7Db7sqvVHIC3gc6Nkt9uX
	 7J5UNvbkwKPLoshUFcx/7aYJ75F7BVDTb6RW8M0GkX/SfG2TRZ7mNT9xFnfrEIkKlx
	 OFz3S/Fw8COv7foBB9FIvVswesux5Jy9LKimMnT+5ESLLA/mVuzfpvctLRcjEqjsa5
	 XuBq1gEd8X6Xw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ7y35MhzhKr;
	Fri, 18 Dec 2026 12:16:46 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 06/51] sched/deadline: Leave a sugov kthread out of a bandwidth move
Date: Fri, 18 Dec 2026 12:15:58 -0500
Message-ID: <6fd589ba7ae6f8ad45974bb3f4c934c799541091.1797611986.git.mathieu.desnoyers@efficios.com>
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

When a cpufreq driver does not support fast switching, a sugov kthread
changes the CPU frequency for all other tasks. So it is a special
SCHED_DEADLINE task. Its bandwidth of 1 ms every 10 ms is fake.
Neither admission control nor a rebuild of the root domains'
accounting counts it.

When a deadline task moves to another root domain,
set_cpus_allowed_dl() takes its bandwidth from the source. A cpuset
move first adds it to the destination, in cpuset_can_attach(). Neither
skips a sugov kthread. So its move takes 10% of a CPU from a root
domain that never counted it.

When schedutil sets up a policy, it makes its new kthread
SCHED_DEADLINE while the kthread is still on a CPU of kthreadd. Then
it binds the kthread to the CPUs of the policy. With isolcpus=domain
or a cpuset partition, these CPUs can all be in another root domain.
If the driver sets dvfs_possible_from_any_cpu, the kthread is not
bound. Root can then move it with sched_setaffinity() or a cpuset.

The root domain that loses the bandwidth would admit deadline tasks
beyond its capacity. If it counts less than 10% of a CPU, its total_bw
would wrap around. It would then refuse small deadline tasks with
EBUSY, and admit large ones. It could also refuse a CPU offline. The
destination of a cpuset move would refuse tasks that fit. The errors
add up until the next rebuild.

Fix this by returning false from dl_task_needs_bw_move() for a special
entity. set_cpus_allowed_dl() and cpuset_can_attach() both call it.

This was found by reading.

Trees without commit 5dd74441cbf4 ("cgroup/cpuset: Reserve DL bandwidth
only for root-domain moves") need the check in set_cpus_allowed_dl()
and in cpuset_can_attach() instead. Before v6.5, the second check goes
in task_can_attach().

Fixes: 794a56ebd9a5 ("sched/cpufreq: Change the worker kthread to SCHED_DEADLINE")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 1069e2c31320..616bfecce42b 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3754,6 +3754,13 @@ static void set_cpus_allowed_dl(struct task_struct *p,
 bool dl_task_needs_bw_move(struct task_struct *p,
 			   const struct cpumask *new_mask)
 {
+	/*
+	 * No root domain counts the bandwidth of a special entity:
+	 * sched_dl_overflow() and dl_add_task_root_domain() leave it out.
+	 */
+	if (dl_entity_is_special(&p->dl))
+		return false;
+
 	guard(rcu)();
 	return !cpumask_intersects(rcu_dereference_root_domain(task_rq(p)->rd)->span, new_mask);
 }
-- 
2.47.3

