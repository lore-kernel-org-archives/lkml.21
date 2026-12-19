Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678972;
	b=jsLLyWDnOYYVT9J2fiHxMrmdQG+rtxTur2rOX31nqdXZGSxiO4TCXN0eoj3A5whHsd1d
	 SzeGQk/vE7qTP87Y3RkJcpeepZkbZQBmpJh7u0U2c+2lod1aEdRbKiDey9f/KnzrV68Gb
	 OfnBa0un+Bh45K39tc3LlBtv/IVxd88MGboPWN2RD0Uw0Gh4Jdbo0RhubIi9l/f9Sb1Og
	 SEX7cUG93HEBSvpeL+085b6IGY2VfSIU4ulxQbira7zI7cC06hGwNhNYlCDaf+MYT/uPh
	 Jd15gQESX/7EfPZcSEwV510xPP1DtS2ySXZz8PtzDjX7+QnRGG0SYrjDqHuQBCCzQbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678972;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=9TuKacXgHD5NpS/9GaBCw3axpzRTCzaAjHxy6pTqoSs=;
	b=ALXmtE22gR2tiIQCd0U2vu8vYUIWKgRNIFxeijjqHW6PCvhybYR9VrQapKzTh1d6OzoN
	 KdBto72BYb8OflehqMzbuhEJuLsaAzqZmOCsmuEYBTgICTtt7JVRe+y9QpiWJxSohKk9R
	 iDMFv6AyziSx74DmhKI8PrKm99omzv2M+DHPT6H79mx1bOUrd4afJpx+IKHZrPDwrLm9p
	 lV78ZI+xb5RKl+lbiMd9uhCuneiciNuViDdS0xMemiVVN1BtF2umSCZVtOOSIL1+IApyo
	 iE7lZjHpTumQUg+yBYDViQcdp0BKyP9iDyhlOiFpEjXbThwMHjiqMGGLb6CVS27Fabw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUUAkA86;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2772606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUUAkA86
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C24C1F000D9;
	Sat, 19 Dec 2026 11:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678972;
	bh=9TuKacXgHD5NpS/9GaBCw3axpzRTCzaAjHxy6pTqoSs=;
	h=Date:From:To:Cc:Subject;
	b=fUUAkA86IB7RyMHt0d7Dl+RVR4WpXKPDVQLJYkt3h44XGr2qSPaKCNgDCTM/TQDwB
	 /bVXQdj3VIClsrexLkYXvksSjyWMuCQHZl0zfKHwr8J3oo5Zb2w9NTULSSoGd9RYzE
	 fL5YJwLshknhVW/f6e8AD85CfBdmFCqMG64nxTmJmU7BwD5cYnABWmarvOM8NwDULs
	 w3Uwt4LkiDP8jYm5HxCNyFpaxeRynduSuGhCxFkje4xk4UN766UkdkSlilGHJ+GKmQ
	 2dgsjZdgp4beAYABLfug4w98FZQbYbDgpAQw1q8nt4b89NfslOwTabMzETIn7ee7nP
	 ZL8zyuIv7pURw==
Date: Sat, 19 Dec 2026 12:16:06 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Mel Gorman <mgorman@suse.de>,
	Tejun Heo <tj@kernel.org>, Valentin Schneider <vschneid@redhat.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Andrea Righi <arighi@nvidia.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	John Stultz <jstultz@google.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>
Subject: [GIT PULL] Scheduler updates for v7.5
Message-ID: <ayZndtVZi8E6hwli@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Linus,

Please pull the latest sched/core Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched-core-2026-12-19

for you to fetch changes up to 225ee624ae3a8f070d51f99429a895faa3de765c:

Scheduler updates:

RT/DL scheduler updates:

 - Deadline scheduler bandwidth accounting fixes, cleanups
   and tests (Mathieu Desnoyers, with fixes by Juri Lelli
   and Andrea Parri)

Fair scheduler updates:

 - Avoid redundant updates for unchanged default slices (Chengfeng Lin)

 - Fix load accounting and improve imbalance calculation
   (Srikar Dronamra)

NUMA scheduling updates:

 - Don't act on stale NUMA placement state (Andrea Righi)

Cache-aware scheduling updates:

 - Reduce the overhead of task_cache_work by only scan the visisted cpus
   (Luo Gengkun)

 - Don't use fits_capacity() to compare thread and CPU counts
   (Zhan Xusheng)

Core facilities updates:

 - Check notrace preempt-count updates (Karl Mehltretter, Hongyan Xia)

 - Do not touch SMT siblings that have not joined the core yet
   (Seiji Nishikawa)

Debugging updates:

 - Introduce per-CPU debugfs files (Aaron Tomlin)

 - Add a self-test for stuck forced idle under core scheduling
   (Ibrahim Elshahed)

Kconfig updates:

 - Decouple PREFERRED_CPU from PARAVIRT (Mete Durlu)

Misc fixes, updates and cleanups by Andrea Parri, Ingo Molnar,
Kuba Piecuch, Peter Zijlstra, Radu Toader, Shrikanth Hegde,
Srikar Dronamraju, Vincent Guittot and Yury Norov.

 Thanks,

	Ingo

------------------>
Aaron Tomlin (6):
      sched/debug: Protect lockless rq->curr access in print_cpu()
      sched/debug: Protect p->mm access in sched_show_numa()
      sched/fair: Use list_for_each_entry_rcu() in print_cfs_stats()
      sched/debug: Introduce per-CPU debugfs files
      sched/core: Annotate rq->rd with __rcu and update lockless readers
      sched/debug: Protect lockless rq->rd access in print_dl_rq()

Andrea Parri (4):
      sched/deadline: Fix spurious -EPERM for migration-disabled tasks
      sched/uclamp: Reject clamp values above SCHED_CAPACITY_SCALE
      sched: Fix cpuset_mutex double unlock in __sched_setscheduler()
      sched/deadline: Check SCHED_DEADLINE affinity under the rq lock

Andrea Righi (3):
      sched/numa: Ignore stale task placement state
      sched/numa: Don't migrate memory on stale placement state
      sched/numa: Only pick a fair task as a swap partner

Chengfeng Lin (1):
      sched/fair: Avoid redundant updates for unchanged default slices

Hongyan Xia (1):
      arm64: Always inline raw preempt count updates

Ibrahim Elshahed (1):
      selftests/sched: Add a test for stuck forced idle under core scheduling

Ingo Molnar (2):
      sched/cpufreq: Fix typos, grammar and a stale function name in the CONFIG_SCHED_HW_PRESSURE help text
      sched/cpufreq: Improve update_hw_load_avg() comments

Juri Lelli (1):
      sched/deadline: Reject SCHED_DEADLINE on exited tasks

Karl Mehltretter (2):
      arm64: Always inline preempt count and reschedule checks
      sched/preempt: Check preempt counts in notrace helpers

Kuba Piecuch (1):
      sched/core: Skip empty source rqs in try_steal_cookie()

Luo Gengkun (1):
      sched/cache: Reduce the overhead of task_cache_work by only scan the visisted cpus

Mathieu Desnoyers (15):
      sched/core: Refuse SCHED_FLAG_KEEP_PARAMS that would change the policy or the class
      sched/deadline: Do not admit bandwidth for parameters that are kept
      sched/deadline: Let a task boosted by a deadline waiter change its policy
      sched/deadline: Do not divide by zero active CPUs of a root domain
      sched/deadline: Refuse dl_server debugfs writes while the rq is offline
      sched/deadline: Take cpuset_mutex for a deadline policy change only with PI
      sched/deadline: Do not lose a throttled task switched out and back
      sched/deadline: Do not replenish a boost from cleared parameters
      sched/deadline: Reset the deadline and the runtime with the parameters
      sched/deadline: Fix an overflow of the 0-lag time with long periods
      sched/deadline: Release the bandwidth of a task that leaves the class asleep
      sched/deadline: Fix this_bw when a task is changed during a remote wakeup
      sched/debug: Show the deadline bandwidth of each runqueue
      selftests/sched: Add a test of SCHED_DEADLINE policy round trips
      selftests/sched: Add a test of SCHED_DEADLINE bandwidth accounting

Mete Durlu (1):
      sched/config: Decouple PREFERRED_CPU from PARAVIRT

Peter Zijlstra (5):
      sched/core: Rename/clarify sched_class::task_tick(.queued) argument
      sched/fair: Fold cfs_rq_of(se) into for_each_sched_entity()
      sched/fair: Extend for_each_sched_entity() with a back-link
      sched/fair: Rework/fix task_h_load()
      sched/fair: Don't let task_tick_fair() IPI isolated CPUs

Radu Toader (1):
      softirq: Treat an interrupted idle task as idle in tick_irq_exit()

Seiji Nishikawa (1):
      sched/core: Do not touch SMT siblings that have not joined the core yet

Shrikanth Hegde (2):
      sched/rt: cpupri_find: Use cpumask_intersects where applicable
      cpu/hotplug: Use cpumask_intersects where applicable

Srikar Dronamraju (4):
      sched/hotplug: Remove unused idle_task_exit
      sched/fair: Exclude delayed-dequeued tasks from sum_nr_running
      sched/fair: Use runnable task imbalance for asymmetric groups
      sched/topology: Simplify cache_nice_tries initialization

Vincent Guittot (1):
      sched/fair: Use task_delayed everywhere in __dequeue_task()

Yury Norov (1):
      virt: steal_governor: store only the sampling delay

Zhan Xusheng (1):
      sched/cache: Don't use fits_capacity() to compare thread and CPU counts


 arch/Kconfig                                       |    8 +
 arch/arm/kernel/smp.c                              |    2 -
 arch/arm64/include/asm/preempt.h                   |   10 +-
 arch/arm64/kernel/smp.c                            |    2 -
 arch/csky/kernel/smp.c                             |    2 -
 arch/loongarch/kernel/smp.c                        |    2 -
 arch/mips/cavium-octeon/smp.c                      |    1 -
 arch/mips/kernel/smp-bmips.c                       |    1 -
 arch/mips/kernel/smp-cps.c                         |    1 -
 arch/mips/loongson64/smp.c                         |    1 -
 arch/parisc/kernel/process.c                       |    2 -
 arch/powerpc/platforms/85xx/smp.c                  |    2 -
 arch/powerpc/platforms/powermac/smp.c              |    2 -
 arch/powerpc/platforms/powernv/smp.c               |    1 -
 arch/powerpc/platforms/pseries/Kconfig             |    1 +
 arch/powerpc/platforms/pseries/hotplug-cpu.c       |    2 -
 arch/powerpc/platforms/pseries/pmem.c              |    1 -
 arch/riscv/kernel/cpu-hotplug.c                    |    2 -
 arch/s390/Kconfig                                  |    1 +
 arch/s390/kernel/smp.c                             |    1 -
 arch/sh/kernel/smp.c                               |    1 -
 arch/sparc/kernel/smp_64.c                         |    2 -
 arch/x86/kernel/smpboot.c                          |    2 -
 arch/xtensa/kernel/smp.c                           |    1 -
 drivers/virt/Kconfig                               |    2 +-
 drivers/virt/steal_governor.c                      |   18 +-
 include/linux/preempt.h                            |   23 +-
 include/linux/sched.h                              |    9 +-
 include/linux/sched/hotplug.h                      |    2 -
 init/Kconfig                                       |    9 +-
 kernel/Kconfig.preempt                             |    2 +-
 kernel/cpu.c                                       |    3 +-
 kernel/sched/core.c                                |   81 +-
 kernel/sched/cpupri.c                              |    2 +-
 kernel/sched/deadline.c                            |  291 +-
 kernel/sched/debug.c                               |  105 +-
 kernel/sched/ext/ext.c                             |    2 +-
 kernel/sched/fair.c                                |  449 +-
 kernel/sched/idle.c                                |    2 +-
 kernel/sched/pelt.c                                |   18 +-
 kernel/sched/pelt.h                                |    7 +
 kernel/sched/rt.c                                  |   66 +-
 kernel/sched/sched.h                               |   63 +-
 kernel/sched/syscalls.c                            |  157 +-
 kernel/sched/topology.c                            |   22 +-
 kernel/softirq.c                                   |   12 +-
 kernel/trace/Kconfig                               |    1 +
 tools/testing/selftests/Makefile                   |    1 +
 tools/testing/selftests/sched/.gitignore           |    1 +
 tools/testing/selftests/sched/Makefile             |    1 +
 tools/testing/selftests/sched/cs_forceidle_test.c  |  471 ++
 tools/testing/selftests/sched/deadline/.gitignore  |    2 +
 tools/testing/selftests/sched/deadline/Makefile    |    8 +
 tools/testing/selftests/sched/deadline/config      |    5 +
 .../selftests/sched/deadline/deadline_bw_test.c    | 4960 ++++++++++++++++++++
 .../sched/deadline/deadline_switch_test.c          | 1115 +++++
 tools/testing/selftests/sched/deadline/settings    |    1 +
 57 files changed, 7519 insertions(+), 443 deletions(-)
 create mode 100644 tools/testing/selftests/sched/cs_forceidle_test.c
 create mode 100644 tools/testing/selftests/sched/deadline/.gitignore
 create mode 100644 tools/testing/selftests/sched/deadline/Makefile
 create mode 100644 tools/testing/selftests/sched/deadline/config
 create mode 100644 tools/testing/selftests/sched/deadline/deadline_bw_test.c
 create mode 100644 tools/testing/selftests/sched/deadline/deadline_switch_test.c
 create mode 100644 tools/testing/selftests/sched/deadline/settings
