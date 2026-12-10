Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914254;
	b=yjeueWcxYYLeFdbJpC+HGqdOKfo34YJospOr74Snbn8VUhN6NrDXcp5Tdpd3rT0NxFjr
	 nME615I9w6FaxWRarps2AUIamyRAKg0BMF5a9U4XadI9T1MhY6jJiEs0xxP6XJMgpOntb
	 mXCn5oNWkaBpahGfqJ7MnUn74E934ZCAHZRR+kO4UNbjbxUR3+b6wjttr5ynK6jjg4/iy
	 nOJ8W5S+oTmblCm7N52zylxY7SZJTQ/DQVY5bkF+hFfnVgzcq75qkYb9RrUWiCTQTAO9j
	 hnyEUlLhxlNUXeOtsawcwhBg2Ez4qQ6O/9kak0aFkLPMyESRvETSrWlHZ4+/elOEjxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914254;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jLn4nwj/EEOg4BVm2WcAQrulJis4UJZspBjodl3hGIA=;
	b=QGyWKvCNojftPOWDv8CvQpOzzopubCDpC/NPBDIngsTu4vHeTd8hhIQSd+mR7Qd1A+kl
	 y0X2Y81BdRCN9Vu6NPTXdmy1dPWO7yENMVDdmrP8S3oNzoiri8EpySLQbZRC7MONpurO+
	 BShmq0QVf6gUOYtb2rDAY4EJQw9izF7fDvfz/N7FdoTwl5OiIO+RqGosTEncSvKBQ8ogk
	 a6fLqIMVJmFJSZOkJ5rk+LnUVkHEloq9SWMi/jK+UGKdMtJn3uXwM1RcT69lEO3Tlq40t
	 vsHKoo9HBWdxgUhEs4ZnL2r1u6fcaHD9Mubtmo/B0BbCswygwt2IgBMYveFR2wZKy5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=IGnS84wg;
	arc=none smtp.remote-ip=192.134.164.81
Received: from mail2-smtp-roc.national.inria.fr (mail2-smtp-roc.national.inria.fr [192.134.164.81])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB856606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB856606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=IGnS84wg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=jLn4nwj/EEOg4BVm2WcAQrulJis4UJZspBjodl3hGIA=;
  b=IGnS84wgvUzepGyIi5GhVwu5cSys/2XgI6OCwp/Xq+MnR1ytWPaKJ8j8
   1wGyEmhop7IMRp+xbKApDON+2qmdOIXUJhKJTuXeH5ZsHz/Fw4ku2QZ1x
   AEiheFN0BFVMJEmBdBSlOQtpvhLMCJ4vZpmb22PCH1TWo7jE8/hxfTHwY
   A=;
X-CSE-ConnectionGUID: SSBMNOz4Rl2UjN5L0reu6Q==
X-CSE-MsgGUID: De/0LZz4RcWijpMSakCzpQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,90,1794870000"; 
   d="scan'208";a="309906376"
Received: from nr-lil-536.grid5000.fr (HELO gros-12.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 15:50:44 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Kees Cook <kees@kernel.org>,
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
	Wanpeng Li <wanpeng.li@hotmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Rik van Riel <riel@redhat.com>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Frederic Weisbecker <frederic@kernel.org>,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH] sched/cputime: Fix leaked and duplicated vtime at switch and fork
Date: Thu, 10 Dec 2026 15:49:49 +0100
Message-Id: <20261210144948.361872-1-keisuke.nishimura@inria.fr>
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

With generic vtime, CPU time below TICK_NSEC stays pending in
task_struct->vtime. A forked child inherits the parent's pending vtime,
which is then accounted twice. As pointed out in a previous discussion
[1], prev's pending vtime is not accounted to the CPU's kcpustat at
context switch, and it is discarded at exit. The duplication at fork and
the loss at exit have opposite effects and can partly cancel out.

If the accounted system time is zero (e.g., the pending vtime was
discarded), cputime_adjust() counts all runtime as user time. With many
short-lived children, this biases the children's times towards user
time.

Flush pending vtime when switching a task out. All CPU time accumulated
during its execution is accounted before it becomes inactive. Also,
clear the pending vtime of a new task.

To measure the effect, I ran UnixBench (spawn and shell1) and the GNU
coreutils 9.5 test suite ("make -j1 check-TESTS") on tmpfs in a QEMU/KVM
guest. The workloads ran on a nohz_full vCPU in an isolated cgroup v2
cpuset partition. UnixBench throughput is in loops per second (lps) for
spawn and loops per minute (lpm) for shell1. For coreutils, the last
column is the wall time of the test suite. The table shows the mean of
five runs.

                    GNU time        cgroup v2 cpu.stat
Workload  Kernel    user      sys      user    system   Throughput/Wall
spawn     Before  21.30s    8.69s     6.91s    23.09s         12701 lps
          Patch    6.85s   23.14s     6.84s    23.16s         12391 lps
shell1    Before  46.84s   13.15s    30.06s    29.94s         13166 lpm
          Patch   29.93s   30.06s    29.93s    30.07s         13248 lpm
coreutils Before  36.48s   16.72s    24.55s    29.64s            88.22s
          Patch   24.27s   28.67s    24.66s    29.26s            87.99s

In GNU time, user+sys is about the same on both kernels. Before the
patch, much of the system time is counted as user time. With the patch,
GNU time matches cgroup v2.

This bug was found with the help of verification and random testing. I
used coding agents to help write this patch.

Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
Link: https://lore.kernel.org/all/YzQB8afi2rCPvuC1@hirez.programming.kicks-ass.net/ [1]
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
 kernel/fork.c          |  1 +
 kernel/sched/cputime.c | 12 ++++++++++++
 2 files changed, 13 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index 5efceb8d58a7..ebf5efa58423 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2229,6 +2229,7 @@ __latent_entropy struct task_struct *copy_process(
 	seqcount_init(&p->vtime.seqcount);
 	p->vtime.starttime = 0;
 	p->vtime.state = VTIME_INACTIVE;
+	p->vtime.utime = p->vtime.stime = p->vtime.gtime = 0;
 #endif
 
 #ifdef CONFIG_IO_URING
diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 17f3cbd5d403..035b483d44f7 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -1001,6 +1001,18 @@ void vtime_task_switch_generic(struct task_struct *prev)
 		__vtime_account_idle(vtime);
 	else
 		__vtime_account_kernel(prev, vtime);
+	if (vtime->utime) {
+		account_user_time(prev, vtime->utime);
+		vtime->utime = 0;
+	}
+	if (vtime->stime) {
+		account_system_index_time(prev, vtime->stime, CPUTIME_SYSTEM);
+		vtime->stime = 0;
+	}
+	if (vtime->gtime) {
+		account_guest_time(prev, vtime->gtime);
+		vtime->gtime = 0;
+	}
 	vtime->state = VTIME_INACTIVE;
 	vtime->cpu = -1;
 	write_seqcount_end(&vtime->seqcount);
-- 
2.34.1

