Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654785;
	b=dFXVEuahpX3OTr+y3/MSyNbJSa0ihohAn/eFlY4VD1X9W0Zlyx/gpDEaoHGHKOMvPunx
	 pkhUuGD4E/MLScIgyEGxkmVNUgdycko5s7tBE6iQLABLoiLnVz0q69RKVtNDARST2fSGd
	 Nu9jdv87qs3MP+3aWpGvRPKMuPpDhaoe2obaATkdJGjYmdsfRJ9XqF2XDQVrVIrZt+YiF
	 gYH7Ju4xcf6jmGs9giGo2RFuHff8okEUIzm+mZCufnHXhnHaUfEMBhfvPB+zc1qa4++HH
	 L1ukyoaj2SII6WIERvx2knYZ6qI1HR83JYp8etxglNfXwiHaWzPGXkUjsHaGRmWmq0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654785;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WupSvN95xYLPb/es84vnDZzXE8zlsXctuYPDsLrr15M=;
	b=UJd/o1VCSxGyf5adoSbIXxwOB1yA6fdO/9dqCwQHpFQ1ialhCEUNxb6ekoCLIAEVGgU2
	 conDy/EU7c+xY7mEZJfcikaiJRB2vRiB5fVBSONw+Z3hI4cLAPpv/yi8iXFRQc7Tulu42
	 ToDB6CuOI1xh2cLFZbi+JiWPzJcPIwkx9hwBHM31hyBUd1k5+xV7/fGoYtaKNK5kimi46
	 DBWLwBxcsDUKn5Mm9csPjAvdpfYIkG1My3JOqsZKF61HUErU0qZyhey4FaJD1+rjlUEFN
	 k1l/e4CikTwkR7SFZa+eNTiXiMqs8qHHuUhd5n4eL100Lo8EsZsywNwCUR2DwQQ3H6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=HtaVx1JN;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9127606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9127606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=HtaVx1JN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=WupSvN95xYLPb/es84vnDZzXE8zlsXctuYPDsLrr15M=;
  b=HtaVx1JNtFQWXQOxNsJ93TgLEKi5Ob/N6tflYRsNvE5J1z5rfX9PiHbR
   b11xkkDWQye4lPCOcvp/UWin7ImVmDnWqHcFYZYJ5e1h51fAPZ0KKy+/t
   JJvkQIaUxl3DTNnnkz9Xqn7Zzg2Gqvl86tB6ceDC+BO6KIcov11GGsKaM
   A=;
X-CSE-ConnectionGUID: eaaUk83OQpOUGcfkC/gL7g==
X-CSE-MsgGUID: nN/jX370RY2CcnIP/bBY+Q==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,84,1794870000"; 
   d="scan'208";a="309303517"
Received: from nr-lil-536.grid5000.fr (HELO gros-12.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 15:46:23 +0100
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
Subject: [PATCH] sched/deadline: Use rd->online for DL affinity checks
Date: Mon,  7 Dec 2026 15:45:04 +0100
Message-Id: <20261207144504.294612-1-keisuke.nishimura@inria.fr>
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
in the root_domain. If a CPU goes offline and the CPU is moved to
def_root_domain, a new DL task cannot be created on the def_root_domain
(e.g., in an isolated cpuset partition); the span of def_root_domain
includes the offline CPU, but the CPU cannot be in the affinity of a
task in the partition.

Check the online CPUs, instead of the span of a root domain. The same
applies to the affinity check of an existing DL task.

This issue was found through random testing. I used coding agents to
help write this patch.

Fixes: e4099a5e9294 ("sched/deadline: Fix up the smp-affinity mask tests")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
 kernel/sched/syscalls.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index d12d3ef9cd1c..6524adb79800 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -646,7 +646,7 @@ int __sched_setscheduler(struct task_struct *p,
 			 * the entire root_domain to become SCHED_DEADLINE. We
 			 * will also fail if there's no bandwidth available.
 			 */
-			if (!cpumask_subset(rd->span, &p->cpus_mask) ||
+			if (!cpumask_subset(rd->online, &p->cpus_mask) ||
 			    rq->rd->dl_bw.bw == 0) {
 				retval = -EPERM;
 				goto unlock;
@@ -1149,7 +1149,7 @@ int dl_task_check_affinity(struct task_struct *p, const struct cpumask *mask)
 	 * root_domain.
 	 */
 	guard(rcu)();
-	if (!cpumask_subset(rcu_dereference_root_domain(task_rq(p)->rd)->span, mask))
+	if (!cpumask_subset(rcu_dereference_root_domain(task_rq(p)->rd)->online, mask))
 		return -EBUSY;
 
 	return 0;
-- 
2.34.1

