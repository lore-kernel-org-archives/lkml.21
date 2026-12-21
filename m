Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830924;
	b=uBs4DL5d2Ov9asbhR8+BuMPDmNrE9PRtA9am8OSdPdT+QJcGGhr+JxoxDWYCvLQneqjj
	 FDuswrs9HvsoMt2Te4mqY7bJelksfpuKHYPnHrXuolU8VYMUHE+pVKs51tgzfk48tNCKR
	 9lcYqt/M1C9L1VyTDCrC1AXeB6/K7BLXFkNIRnb6MGJblxOK2Vz1P2Wjjs1rDfL1PLJtT
	 ouX59HltDXuA8FxJ1tYvgTiefAHF9U4jYyHB7lrUkm8vG9rSXmERfX5ZDKNv/eSP7FfVv
	 vlSkrOMHgz8VD5JXmBnPSoheo2rS2XJQXNkvmME5rjBlGpxz3aZhxvPJDxWAwBqw8ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830924;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YU2KFQNdgadjYLU2i79OTZEWLRnr/ePxg+Y7i9S6oZU=;
	b=QGCowLCqt0oCLEQLvvOAK3K2F4Gu1Zvw2nYu0Idl0eCcFOKDou9gGPeBtF65Bg/a39NQ
	 U1mE7RJKkFN6R+KiKwqsdXAV03cWXzX5pOxqiMKqQqxhxH7ieTqDYUq1MPdwR6VGCL0b9
	 Qp4Yw3zdn4M2niAD5wahD5yofSVaJsVZurdlclEGcCQhpgBjDlFD2RyiIAXSrZ8ESnhj3
	 XfJp/WlVYMsKOj1/FVD2mMI7eNshapPJ6CdXIqcakh4dJh3fP5foUL9UreAP2Lo6hnNL1
	 skIjleqMtmiz/EhhvXzP/TzKxPCZpfU5zvWhPue+7azJW69IBhQ5GLhnKnHCnQRINuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=UCFr9v6R;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E963A606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E963A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=UCFr9v6R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=YU2KFQNdgadjYLU2i79OTZEWLRnr/ePxg+Y7i9S6oZU=;
	t=1797830923; x=2113190923; b=UCFr9v6Ry4bC/yshXrvLM4jhra+juCSryFvzWZJHj5AuPfd
	dFUcGBN87K6UlsE/2CGmCOmFFbpZ7ZDK84RaqdYEKE7ACMB11alWLZqECoKieQHrHil40EEf9UbtR
	XFsLj+Nk1NN9feVTDwRwlzbd/cEgkS+BPaGHYbJ/U3NVk0kMUdTGvtUEViZwAI8M6sHoVbi39fLNy
	FLml+G3IIcm+Dv+e/BsuBHTZIghRhAnEfesofLpe7Wjzw7meB+Ka6PsVOoW/e/NUYDma+YbX5oJY8
	7I1UedtMvP035maP8qw0SOnPENlPC2p59FGCFtHYXpW/ozzPCCqzjR+sCQtfAzyA==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xfVwl-00000008Zqu-2DJp;
	Mon, 21 Dec 2026 06:28:32 +0100
From: Changwoo Min <changwoo@igalia.com>
To: tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com
Cc: david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>,
	kernel-dev@igalia.com,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/7] sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
Date: Mon, 21 Dec 2026 14:28:17 +0900
Message-ID: <20261221052824.545151-1-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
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

BPF schedulers keep their per-task context in task local storage, or in
an arena allocation reached through it, and look it up in nearly every
callback. Each lookup is a bpf_task_storage_get() call.

This series adds p->scx.bpf_priv, an opaque u64 of the scheduler that
owns the task, typically an arena pointer to its task context. Any BPF
program, tracing programs included, reads it with a plain load.

ops.init_task() sets the value in scx_init_task_args, and
ops.exit_task() gets it back in scx_exit_task_args. The kernel installs
the value when the task switches to the scheduler and clears it before
ops.exit_task(). If the task never switches, ops.exit_task() still gets
the value back. So each scheduler gets back exactly what it set, and
p->scx.bpf_priv always holds the owner's value.

With sub-schedulers, a task that a scheduler reaches may belong to
another scheduler. scx_bpf_sched_id() returns the calling scheduler's
id, which is never reused, and scx_task_sched_id() in compat.bpf.h the
id of the task's owner. A reader holding the task's locks compares the
two, and a lockless one tags the value with its id.

- Patch 1 adds scx_bpf_sched_id() and scx_task_sched_id().
- Patch 2 moves common selftest helpers into util.c.
- Patch 4 adds p->scx.bpf_priv.
- Patch 5 converts scx_qmap as an example.
- Patches 3, 6 and 7 add selftests.

The scx side uses the field in its shared task data library and in
scx_lavd:

  https://github.com/multics69/scx/tree/changwoo/taskc-caching

scx_lavd without and with that branch was compared on a 2-socket AMD
EPYC 9R45 machine with 192 CPUs (SMT off), running 7.4-rc6 with this
series. Under sysbench OLTP against MariaDB, at a fixed request rate of
60% of the saturation throughput, bpf_stats shows ops.select_cpu() 12%
and ops.running() 18% cheaper per call. The BPF programs of scx_lavd
use 11% less of the total CPU time.

The other workloads were MariaDB at a fixed rate of 80% and with one
closed-loop connection per CPU, memcached under memtier, schbench,
stress-ng futex, fork and exec, and rt-app. None got worse.

The series is based on sched_ext/for-next (b9029d4fb8e6).

ChangeLog v5 -> v6:
 - Drop scx_bpf_task_set_priv(). ops.init_task() sets the value in
   scx_init_task_args, and ops.exit_task() gets it back in
   scx_exit_task_args, also when the task never switched. A cancelled
   init lost the value staged by the kfunc, and ops.exit_task() saw the
   value of the scheduler the task was still on (Tejun).
 - Clear p->scx.bpf_priv before ops.exit_task() instead of after it, as
   no BPF code can set it anymore.
 - With the kfunc gone, drop the task pinning helper and keep
   rq->scx.in_select_cpu.
 - Leave out p->scx.bpf_priv and its init/exit args on 32-bit kernels,
   where BPF schedulers can't run, so the compat helpers fall back.
 - compat.bpf.h: Replace scx_bpf_task_set_priv() with
   scx_init_task_args_set_priv() and scx_exit_task_args_priv().
 - scx_qmap: Set the value in qmap_init_task()'s args, and stop clearing
   it in qmap_exit_task().
 - Selftests: Check the values the kernel hands ops.init_task() and
   ops.exit_task(). In sub_handoff, cancel an init with a sub-scheduler
   whose ops.init_task() fails, and unload the root.
 - Drop Andrea's Reviewed-by from patches 4 to 7, which changed with the
   design.

ChangeLog v4 -> v5:
 - scx_bpf_task_set_priv(): Stage only a call from the ops.init_task()
   program itself, identified by its struct_ops member. An op that ran
   while ops.init_task() slept or was preempted saw the same current and
   could stage its value for the new scheduler (Tejun, Sashiko).
 - Selftests: Take the runner off SCHED_EXT before task_bpf_priv loads
   its scheduler (Tejun). Stop the sub_handoff target and wait for it
   with waitpid() instead of reading /proc, which may belong to another
   PID namespace (Tejun). Build util.o after libbpf installs its headers
   (Sashiko). Skip task_bpf_priv on kernels without
   scx_bpf_task_set_priv().

ChangeLog v3 -> v4:
 - Maintain p->scx.sched also without CONFIG_EXT_SUB_SCHED, so that
   scx_task_sched_id() is a single load under RCU. Drop the task state
   check and the scx_set_task_state() change (Tejun, Andrea).
 - Let ops.init_task() set the value. It's staged in
   p->scx.bpf_priv_oob and installed when p->scx.sched switches, which
   also clears the old scheduler's value (Tejun).
 - scx_bpf_task_set_priv(): Check the ownership with p->scx.sched alone
   and drop the fast path (Tejun). Pin the task with the op's lock or,
   with no lock held, its pi_lock, and trigger an error elsewhere, with
   a helper shared with select_cpu_from_kfunc() (Tejun). Publish the
   value with smp_store_release() (Tejun). Provide the kfunc only on
   64-bit kernels (Tejun, Andrea, Sashiko). Reject it from
   ops.sub_caps_updated() (Tejun, Sashiko). Make scx_bpf_task_priv()
   take a const pointer (Sashiko).
 - Drop rq->scx.in_select_cpu, which nothing reads anymore.
 - scx_qmap: Cache the value from qmap_init_task() and drop
   qmap_enable(). Don't overstate what the tag guards against (Sashiko).
 - Selftests: Don't match every child of the runner (Tejun) or
   dereference p->real_parent in ops.exit_task() (Sashiko). Test staging
   from ops.init_task() when the scheduler loads, on fork and in the
   sub-scheduler handoffs. Share common helpers in util.c (new
   patch 2, Sashiko), avoid SCX_EQ() evaluating calls twice (Sashiko),
   report why a scheduler exited when a check fails, and open the
   skeletons before creating the sub cgroup.

ChangeLog v2 -> v3:
 - Address all the review comments from Tejun, Andrea and Sashiko.
 - Drop "sched_ext: Reset task fields after ops.exit_task()", applied
   as 82cd5232be43.
 - Drop "sched_ext: Mark a task enabled before ops.enable()" (Tejun).
 - The value belongs to the task's owner, from after ops.init_task()
   until ops.exit_task(), and is cleared after ops.exit_task() (Tejun).
 - scx_bpf_task_set_priv() checks the ownership under the task's locks,
   like scx_bpf_cpuperf_set(), and tracing programs can't call it
   (Tejun). Publish the value with smp_wmb() and WRITE_ONCE().
 - Replace the scx_bpf_task_sched_id() kfunc with the CO-RE helper
   scx_task_sched_id() (Andrea), which reports 0 for an unowned task
   (Tejun). Set the task state in one store, as the helper reads it.
 - Document how a reader checks the owner: compare the ids under the
   task's locks, or tag the value.
 - scx_qmap: Clear the value in qmap_exit_task(), use it in
   qmap_dump_task() (Tejun), and read it with scx_bpf_task_priv().
 - Selftests: Test the new lifetime, the locking rules and
   ops.init_task() in sub-scheduler handoffs. Count only the test's own
   tasks and work in a PID namespace (Tejun). Associate the syscall
   programs with the scheduler, use SCHED_OTHER instead of SCHED_FIFO,
   fix the skeleton leaks and SCX_EQ() double evaluations, check that
   the ops and writes the tests depend on actually ran, and skip where
   sub-schedulers aren't supported (Sashiko).

ChangeLog v1 -> v2:
 - Rename p->scx.bpf_data to p->scx.bpf_priv, scx_bpf_task_set_data() to
   scx_bpf_task_set_priv() and the compat reader scx_bpf_task_data() to
   scx_bpf_task_priv() (Andrea).
 - Reset the task fields after ops.exit_task() instead of before it
   (new patch 1). ops.exit_task() could set a value that reached the
   next scheduler in a sub-scheduler handoff (reported by Andrea).
 - Mark a task enabled before ops.enable() (new patch 2, suggested by
   Andrea). scx_bpf_task_set_priv() now accepts only enabled tasks,
   which drops v1's exception for ops.enable().
 - Add a selftest for the sub-scheduler handoffs (new patch 8).

v1: https://lore.kernel.org/r/20261201054850.780664-1-changwoo@igalia.com
v2: https://lore.kernel.org/r/20261203045618.982539-1-changwoo@igalia.com
v3: https://lore.kernel.org/r/20261206053728.2026272-1-changwoo@igalia.com
v4: https://lore.kernel.org/r/20261209154450.1281432-1-changwoo@igalia.com
v5: https://lore.kernel.org/r/20261212014406.2730744-1-changwoo@igalia.com

Changwoo Min (7):
  sched_ext: Add scx_bpf_sched_id() and scx_task_sched_id()
  selftests/sched_ext: Share common test helpers in util.c
  selftests/sched_ext: Test scx_bpf_sched_id() and scx_task_sched_id()
  sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
  sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv
  selftests/sched_ext: Test p->scx.bpf_priv across class changes
  selftests/sched_ext: Test task field reset across sub-scheduler
    handoffs

 include/linux/sched/ext.h                     |  23 +-
 kernel/sched/ext/ext.c                        |  59 ++-
 kernel/sched/ext/internal.h                   |  11 +
 kernel/sched/ext/sub.c                        |   5 -
 kernel/sched/ext/sub.h                        |  21 +-
 tools/sched_ext/include/scx/compat.bpf.h      |  93 +++++
 tools/sched_ext/scx_qmap.bpf.c                |  58 ++-
 tools/testing/selftests/sched_ext/Makefile    |   5 +-
 .../selftests/sched_ext/cgroup_nr_cpus.c      |  26 +-
 .../selftests/sched_ext/sched_id.bpf.c        |  43 ++
 tools/testing/selftests/sched_ext/sched_id.c  | 119 ++++++
 .../selftests/sched_ext/sub_core_caps.c       |  69 +---
 .../selftests/sched_ext/sub_handoff.bpf.c     | 230 +++++++++++
 .../testing/selftests/sched_ext/sub_handoff.c | 370 ++++++++++++++++++
 .../selftests/sched_ext/task_bpf_priv.bpf.c   | 162 ++++++++
 .../selftests/sched_ext/task_bpf_priv.c       | 180 +++++++++
 .../selftests/sched_ext/task_bpf_priv.h       |  19 +
 tools/testing/selftests/sched_ext/util.c      |  82 ++++
 tools/testing/selftests/sched_ext/util.h      |   8 +
 19 files changed, 1483 insertions(+), 100 deletions(-)
 create mode 100644 tools/testing/selftests/sched_ext/sched_id.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sched_id.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_handoff.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_handoff.c
 create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.c
 create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.h


base-commit: b9029d4fb8e6c88085ed0cbc36c0db4bdaa43f1e
-- 
2.56.1

