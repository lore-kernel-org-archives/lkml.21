Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559415;
	b=l7OmdtoqPJwDLqppdOqSurxhDMFxmwYmWKIqx56sKrLzPDL973IrYATp+YDU4QWa/a6b
	 7sbUipCkowubxQiUodvOYQJy/iDp/+FuFTPx9vIoVsJp18P5EbENwz1RdNrkkFjZAEckO
	 GmhGgDuI4V83e0t47LtQcmgE5juQm6s7IDqs1/7MC+nHWBO4U4XtfU9mEwIOsRvT/LqOi
	 l4eDOG+Mt3Ckw4O4Mn3fc03QqOz9ajDLCvbFMhfHVCtdS4uDJ0DwAJTEhsPRHXq6rnYe/
	 XHK6atP8nxxD0yOnjfeiO84FwpMu2LqrK4vo3HlHG+zQO3besBeH/hl7O4PLl9eZrVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P9JeUTq5dSoHOD5LLo9U2a22vCW++RDSuwVAzRwaTn8=;
	b=cEp1QjyH/z5rtv8IuD64eSZFZIyoNDXBzvaNuoBH6FNUOHW9B6/zDb/NnCGoD+7PqQfP
	 J48mrcWOSb7MB5uFVbx26l2vYUlLj7/GGc1PHNVKeQwxQ6KCnynS+SGThfIFNk5T4fEmz
	 iG8Mf6SEl3oNk1ttcmeYReSL/VmTaB/hONYCLHKe38ErJWIXcXGw0J8BWOYPPQrwIKKDh
	 Pppei/AitlGI+Kg/7yo+l+27l7hsDfrC1xwz3GTsKghWQV6Tovp9KSbcTZYZ5ZlgDMqog
	 mmaXSpXCSGc17gTDtg/zEUdxCgfUXcuF66TnKjmAabKnPYvRkMh+9hfapVhdpX4g3Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5iW+DgD;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE31F606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE31F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5iW+DgD
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c56b64846dbso1153428466b.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798559413; x=1799164213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P9JeUTq5dSoHOD5LLo9U2a22vCW++RDSuwVAzRwaTn8=;
        b=Q5iW+DgD3vH+f+GkTiMSjE1VigJcno0pByjsmmvsVPrvz3b2yzJkh1En5a7hS58OwZ
         AE8MJYgq/LxpfqTJChGCI0Xz5KMAQOgpl8h1/U65i4XC58dKTFTxOtUy4OnBTaJjkQ6X
         pHabdUmWBketLS/yuwB+00UIvR86fKJV9XPRMjHlVWY4o/K3+oBfZI/As6sbfdCmHPeV
         8xOv2Z4y91qR4v5apk4WBO4EB08+1dT0jidB1mHTAOECdhCaoyw8Sx4tuKSrob4fwVNF
         XV6L/dcKpJqn1KAD4XrDQcxNfv1kEAebr99Sre19L55ubb5BGqXoK9klzWkOISwnRbbP
         cokA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559413; x=1799164213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P9JeUTq5dSoHOD5LLo9U2a22vCW++RDSuwVAzRwaTn8=;
        b=tn2GMxlMjSZ4qD2TBTUFChuD4mm0PX+JpfpRn5Hl1+DnWkqHAGjU5j3Ju+tbIYukud
         PPmPAtRnsnqlV0DyhkAbKOzIAOm0+QAetw7Xc64lS2k+GjekLxq2TCkNHzZlMvetGCV7
         1ALsF9Wgf1554o8s2711FW9TN43OkAYk1HRFKHT9cRv4dUcPLFgLnJ8wwa158E4yGu2a
         kRPwJx1N91lZ4WkWES1P4zFBGtvmqPerKhaEIyfsPWmEmux3f23vbn0PkWDLeaTSO1vc
         l9ZwRazhAWYNoKwQX8Aa4MclCQgilGZBSmtvq4vWiGNAbSfvGOZ/Rn6qUMh/Cy71BpgN
         Gphg==
X-Forwarded-Encrypted: i=1; AL+hErHzt63eHtmorJFy76jvYCGGr0LirJ0fH5zvH3uZ2RZtX5abL3XYMj4bsysaYJYZvyGgapVgJ7vyX26eI/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUvwzKfC7I+DFjo6TwncK2F6T/vlRxR5KiXmURJNoppS9rlzFI
	Wyjkr5xENgRYPWlIMcHilf27e/i7PvTm0jVfpx+DyvtEnV8QBttoQJFV
X-Gm-Gg: AZFdTZf5lMDeg9HROAx54C9YWM9g4tvyfh5YSyso8PoD5kn7i5U3QmOUfcsL0bkzyrv
	w8i4++r4Aw4BmhFcGYOV+wU2TlNvsC66AI8oG1R49WyB01H6cYv31ej9ku7Xijpwiz6yhWFd89r
	N5OLI8ZGYdn+mj5tgC/TIW+1cFKg1omX4yUW7Ift7ug3lgYQVx+m7DOt5bkwbFpHAK6V26yiXYF
	Qi4siO86UBbhULtsT1RFhSUbji1mIs5CxlKgIYCM8/jOaVpuTyxVGkfmJhMM5/O3kSeCfNiEsaC
	4YQShuZ1KOu0WEcWcOxNPY82TNSCNmZ1EasbFEknN0x7T+GkNXnUpmDLgqjvroatSaW6shXzysu
	ySwZQg9ns8gB5v+Glv/DLkGriuasKko8ksPzGIVxBrKrUs0bs9cEZyAz/uVao3aYXsbY4554DUJ
	Kt8kIRPe+gXmCphbrunG51j0e7tL9+yKRPiVhsC4beIz/quWJpw8MgpxpPrGRCuh3sAdvuCeDPG
	MV/gluoxt0RhBksFNJfiGKLfb8V6kZ9YiHTT7e8657DKBQQD4T0OWG+RVchg2TYNf19hELsnyaL
	AwQCuGVolBZbxnIWoTj7DME/p30MWjQYnNJzOPK7G+9jj6b43cPFvOJ6x387tcp0zco8L2aKw/K
	Lf5Zyqo8Katur2HEkfGb6CG8bpIDiNm3I0A==
X-Received: by 2002:a17:907:ea6:b0:c59:b492:fe78 with SMTP id a640c23a62f3a-c59ea7f8778mr1420592366b.13.1798559412950;
        Tue, 29 Dec 2026 07:50:12 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43eb7dsm889786766b.9.2026.12.29.07.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:50:12 -0800 (PST)
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/1] mm: memcg: kmalloc_nolock() can release a dying memcg under a runqueue lock
Date: Tue, 29 Dec 2026 16:49:54 +0100
Message-ID: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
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

Hi,

A sched_ext scheduler whose ops.running() creates BPF task local storage
deadlocked a 24-CPU machine (v7.3.7) while Docker containers were being
started and stopped. The BPF allocation goes through kmalloc_nolock()
with the runqueue lock held and charges the map's memcg. The objcg stock
refill then uncharges a page into the memcg stock. refill_stock() evicts
another memcg there, and the css_put() of that slot is the last
reference of an offline memcg (a container that exited with live
sockets: its socket memory is charged and uncharged through the stock
after rmdir). css_release() then queues a work item and try_to_wake_up()
spins on another CPU's runqueue lock. Meanwhile that CPU waits for ours
in sched_ext's switch_rq_lock():

  CPU 16 (rq lock held)                  CPU 15 (rq lock held)
  __schedule                             __schedule
   set_next_task_scx                      ops.dispatch
    ops.running -> bpf_task_storage_get    scx_bpf_dsq_move_to_local
     kmalloc_nolock                         switch_rq_lock
      __memcg_slab_post_alloc_hook           raw_spin_rq_lock_nested (rq 16)
       obj_cgroup_uncharge_pages
        refill_stock -> drain_stock (v7.3.7)
         css_put -> css_release -> queue_work
          try_to_wake_up
           raw_spin_rq_lock_nested (rq 15)

This does not need sched_ext. The reproducer below, a
tp_btf/sched_switch program that creates task storage, hangs a 4-vCPU
lockdep VM within the first few rounds (6/6 boots on v7.3.7, 3/3 on
mainline) once offline memcgs pinned by sockets sit in the CPU's memcg
stock. The first lockdep report is either the circular dependency
rq->__lock -> pool->lock (refill_stock's css_put() -> queue_work) or
"Invalid wait context" on objcg_lock (drain_obj_stock_slot ->
obj_cgroup_release). The CPU then hangs in try_to_wake_up() under that
css_put().

The objcg part overlaps with bug 1 of Harry's RFC "[PATCH RFC 0/4]
memcg,slab: kmalloc_nolock() fixes" (June 2026), and the
__refill_obj_stock() hunk here follows the same idea as its patch 1/4.
The memcg stock path (refill_stock() evicting a slot -> css_put() ->
css_release() -> queue_work()) is not covered by the RFC, and it is the
one that deadlocked the machine. This is also the realistic scenario
asked for in that thread: an ordinary BPF user and an ordinary workload.

The patch makes the nolock uncharge bypass the memcg stock: it uncharges
the page counters directly, under RCU instead of a css reference, and it
does not evict another objcg from the objcg stock. That mirrors
try_charge_memcg(), which already skips the stock refill when spinning
is not allowed.

Testing (KVM guest, 4 vCPUs, x86_64_defconfig + kvm_guest.config +
MEMCG + PROVE_LOCKING + DEBUG_SPINLOCK):
- v7.3.7 without the patch: 6/6 boots hang (RCU stall, lockdep report
  as above).
- v7.3.7 with the patch: 0/15 boots report anything (2830 trigger
  rounds, debug_locks still 1 at the end). After the map is destroyed
  and memory.max is set to 0, memory.current matches
  anon+file+kernel+sock exactly (0 pages off, 2/2 boots), so the direct
  uncharge neither leaks nor over-uncharges.
- cgroup selftests (test_memcontrol, test_kmem): the same results with
  and without the patch. test_kmem_memcg_deletion is flaky on both
  kernels in this guest (per-CPU precharge above its 256-page margin).
- mainline a79543c10b20 (the base of this patch), same guest: without
  the patch 3/3 boots hang (the same circular dependency, then RCU
  stall in try_to_wake_up() under refill_stock()'s css_put()); with the
  patch 0/5 boots report anything (1000 trigger rounds). Selftests:
  test_memcontrol 13 ok / 6 not ok and test_kmem 5 or 6 of 6 on both
  kernels (again only test_kmem_memcg_deletion fails, on both).

Not covered by this patch: the obj_cgroup_put() at the end of
__memcg_slab_free_hook() under kfree_nolock() (bug 1 of the RFC),
free_pages_nolock() of an accounted page (the flag would have to cross
the page allocator API), and the memory.high schedule_work() for
!in_task() nolock charges. The kfree_nolock() path through
__refill_obj_stock() is patched but my reproducer does not exercise it.

About the Fixes: tag: af92793e52c3 is where kmalloc_nolock() started to
charge memcg. Tell me if you prefer the commit that added the
multi-memcg percpu charge cache, or the one that moved BPF local
storage to kmalloc_nolock().

This work was prepared with the help of Claude (Anthropic's AI coding
assistant): the analysis of the host lockup, the reproducer, the patch and
the test runs. I reviewed them and ran the tests described above.

Reproducer (run as root on cgroup v2; build: bpftool btf dump file
/sys/kernel/btf/vmlinux format c > vmlinux.h, clang -O2 -g -target bpf
-c memcg_nolock.bpf.c, bpftool gen skeleton memcg_nolock.bpf.o name memcg_nolock_bpf >
memcg_nolock.bpf.skel.h, cc memcg_nolock.c -lbpf;
usage: ./memcg_nolock [rounds] [cpu]):

---8<--- memcg_nolock.bpf.c
// SPDX-License-Identifier: GPL-2.0
/*
 * MEMCG-NOLOCK reproducer, BPF side.
 *
 * tp_btf/sched_switch runs inside __schedule() with the runqueue lock held
 * and interrupts off. Creating a task local storage element there allocates
 * with kmalloc_nolock() and charges the map's memory cgroup
 * (bpf_map_kmalloc_nolock()), the same path as a sched_ext ops.running()
 * callback calling bpf_task_storage_get(BPF_LOCAL_STORAGE_GET_F_CREATE).
 *
 * The value is sized so that the element lands in kmalloc-4k: every charge
 * then needs two pages and leaves a remainder of almost a page in the per-CPU
 * objcg stock, which makes the objcg stock refill uncharge a page (and hence
 * refill the memcg stock) whenever the map's objcg is not cached on the CPU.
 */
#include "vmlinux.h"
#include <bpf/bpf_helpers.h>
#include <bpf/bpf_tracing.h>

char _license[] SEC("license") = "GPL";

#define VALUE_SIZE 3900

struct value {
	char data[VALUE_SIZE];
};

struct {
	__uint(type, BPF_MAP_TYPE_TASK_STORAGE);
	__uint(map_flags, BPF_F_NO_PREALLOC);
	__type(key, int);
	__type(value, struct value);
} tstore SEC(".maps");

/* set by user space before attach */
const volatile int target_cpu = 1;
const volatile int target_tgid = 0;	/* trigger children have this parent tgid */

__u64 nr_created;
__u64 nr_failed;

SEC("tp_btf/sched_switch")
int BPF_PROG(mnl_switch, bool preempt, struct task_struct *prev,
	     struct task_struct *next, unsigned int prev_state)
{
	struct value *v;

	if (bpf_get_smp_processor_id() != target_cpu)
		return 0;
	/* only the trigger tasks forked by the driver */
	if (!next->real_parent || next->real_parent->tgid != target_tgid ||
	    next->tgid == target_tgid)
		return 0;

	v = bpf_task_storage_get(&tstore, next, NULL,
				 BPF_LOCAL_STORAGE_GET_F_CREATE);
	if (v)
		__sync_fetch_and_add(&nr_created, 1);
	else
		__sync_fetch_and_add(&nr_failed, 1);
	return 0;
}
---8<--- memcg_nolock.c
// SPDX-License-Identifier: GPL-2.0
/*
 * MEMCG-NOLOCK reproducer, user space driver (run as root, cgroup v2 mounted
 * at /sys/fs/cgroup, at least 2 CPUs).
 *
 * Goal: make a kmalloc_nolock() charge, issued with a runqueue lock held,
 * evict a per-CPU memcg stock slot whose css reference is the last reference
 * of an offline memcg. On an unpatched kernel css_release() then queues a
 * work item from under the runqueue lock: lockdep reports the inversion
 * (rq->__lock -> pool->lock -> p->pi_lock -> rq->__lock) on the first hit.
 *
 * Everything runs pinned to one CPU (TARGET_CPU):
 *  1. The BPF map is created from a non-root cgroup "mnl/map", so the BPF
 *     allocations charge that memcg (the map memcg, M).
 *  2. Each round fills the CPU's memcg stock (NR_MEMCG_STOCK = 7 slots) with
 *     offline memcgs: open a TCP socket from inside each of 7 fresh cgroups
 *     (sk->sk_memcg pins it), leave and rmdir the cgroups, then send data
 *     and abort the connections. The socket memory charges and
 *     uncharges after rmdir go through the memcg stock of this CPU
 *     (try_charge_memcg() refill, mem_cgroup_uncharge_skmem()), and closing
 *     the socket drops its css reference: the stock slot then holds the last
 *     reference of a dying memcg, exactly as when a container exits with
 *     live sockets. The 7 socket allocations also cycle the objcg stock
 *     (NR_OBJ_STOCK = 5), so M's objcg is evicted and leaves its sub-page
 *     remainder in objcg->nr_charged_bytes.
 *  3. A trigger child is forked on the CPU. When it is switched in, the BPF
 *     program creates its task storage: kmalloc_nolock() charges M, the objcg
 *     stock refill (new slot, nr_charged_bytes + remainder > PAGE_SIZE)
 *     uncharges a page, obj_cgroup_uncharge_pages() -> refill_stock(M)
 *     evicts a slot -> drain_stock() -> css_put() of a dying memcg.
 *
 * The driver prints, per round, the number of dying memory cgroups below
 * mnl/ before and after the trigger: a drop after the trigger means a dying
 * memcg was released from the BPF program's context.
 */
#define _GNU_SOURCE
#include <arpa/inet.h>
#include <errno.h>
#include <fcntl.h>
#include <netinet/in.h>
#include <sched.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <unistd.h>
#include <bpf/libbpf.h>
#include "memcg_nolock.bpf.skel.h"

#define CG "/sys/fs/cgroup"
#define NR_SLOTS 7	/* NR_MEMCG_STOCK in mm/memcontrol.c */

static int target_cpu = 1;

static void die(const char *what)
{
	fprintf(stderr, "memcg_nolock: %s: %s\n", what, strerror(errno));
	exit(2);
}

static void write_file(const char *path, const char *val)
{
	int fd = open(path, O_WRONLY);

	if (fd < 0 || write(fd, val, strlen(val)) < 0)
		die(path);
	close(fd);
}

static void enter_cgroup(const char *cg)
{
	char path[256], pid[32];

	snprintf(path, sizeof(path), CG "/%s/cgroup.procs", cg);
	snprintf(pid, sizeof(pid), "%d", getpid());
	write_file(path, pid);
}

static long cg_stat(const char *cg, const char *key)
{
	char path[256], line[256];
	long v = -1;
	FILE *f;

	snprintf(path, sizeof(path), CG "/%s/cgroup.stat", cg);
	f = fopen(path, "r");
	if (!f)
		return -1;
	while (fgets(line, sizeof(line), f)) {
		size_t n = strlen(key);

		if (!strncmp(line, key, n) && line[n] == ' ')
			v = atol(line + n + 1);
	}
	fclose(f);
	return v;
}

static long cg_long(const char *cg, const char *file)
{
	char path[256];
	long v = -1;
	FILE *f;

	snprintf(path, sizeof(path), CG "/%s/%s", cg, file);
	f = fopen(path, "r");
	if (f) {
		if (fscanf(f, "%ld", &v) != 1)
			v = -1;
		fclose(f);
	}
	return v;
}

static long cg_stat_file(const char *cg, const char *file, const char *key)
{
	char path[256], line[256];
	size_t n = strlen(key);
	long v = -1;
	FILE *f;

	snprintf(path, sizeof(path), CG "/%s/%s", cg, file);
	f = fopen(path, "r");
	if (!f)
		return -1;
	while (fgets(line, sizeof(line), f))
		if (!strncmp(line, key, n) && line[n] == ' ')
			v = atol(line + n + 1);
	fclose(f);
	return v;
}

/* memory.current against what memory.stat explains (as test_kmem does) */
static void print_map_cgroup(const char *when)
{
	long cur = cg_long("mnl/map", "memory.current");
	long anon = cg_stat_file("mnl/map", "memory.stat", "anon");
	long file = cg_stat_file("mnl/map", "memory.stat", "file");
	long kernel = cg_stat_file("mnl/map", "memory.stat", "kernel");
	long sock = cg_stat_file("mnl/map", "memory.stat", "sock");

	printf("map_cgroup %s: memory.current=%ld anon=%ld file=%ld kernel=%ld sock=%ld unexplained_pages=%ld nr_cpus=%ld\n",
	       when, cur, anon, file, kernel, sock,
	       (cur - anon - file - kernel - sock) / sysconf(_SC_PAGESIZE),
	       sysconf(_SC_NPROCESSORS_ONLN));
}

static void pin(int cpu)
{
	cpu_set_t set;

	CPU_ZERO(&set);
	CPU_SET(cpu, &set);
	if (sched_setaffinity(0, sizeof(set), &set))
		die("sched_setaffinity");
}

static int listen_sock(int *port)
{
	struct sockaddr_in a = { .sin_family = AF_INET };
	socklen_t len = sizeof(a);
	int s = socket(AF_INET, SOCK_STREAM, 0);

	a.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
	if (s < 0 || bind(s, (void *)&a, sizeof(a)) || listen(s, 64) ||
	    getsockname(s, (void *)&a, &len))
		die("listen");
	*port = ntohs(a.sin_port);
	return s;
}

/*
 * Fill this CPU's memcg stock with NR_SLOTS offline memcgs whose last css
 * reference is the stock's. All cgroups are removed before any of them is
 * charged again, because the drain_all_stock() of each rmdir empties the
 * whole local stock.
 */
static void make_dying_memcgs(int lsock, int port, int round)
{
	static char buf[64 * 1024];
	struct sockaddr_in a = { .sin_family = AF_INET };
	struct linger lg = { .l_onoff = 1, .l_linger = 0 };
	int c[NR_SLOTS], srv[NR_SLOTS], k;
	char name[64], path[128];

	a.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
	a.sin_port = htons(port);
	for (k = 0; k < NR_SLOTS; k++) {
		snprintf(name, sizeof(name), "mnl/r%dc%d", round, k);
		snprintf(path, sizeof(path), CG "/%s", name);
		if (mkdir(path, 0755))
			die("mkdir");
		enter_cgroup(name);
		c[k] = socket(AF_INET, SOCK_STREAM, 0); /* sk_memcg = this cgroup */
		enter_cgroup("");
		if (c[k] < 0)
			die("socket");
		if (connect(c[k], (void *)&a, sizeof(a)))
			die("connect");
		srv[k] = accept(lsock, NULL, NULL);
		if (srv[k] < 0)
			die("accept");
	}
	for (k = 0; k < NR_SLOTS; k++) {
		snprintf(path, sizeof(path), CG "/mnl/r%dc%d", round, k);
		if (rmdir(path))		/* offline, drain_all_stock() */
			die("rmdir");
	}
	usleep(20000);
	for (k = 0; k < NR_SLOTS; k++) {
		/* charge after offline: the stock caches the dying memcg */
		if (send(c[k], buf, sizeof(buf), MSG_DONTWAIT) < 0 &&
		    errno != EAGAIN)
			die("send");
		setsockopt(c[k], SOL_SOCKET, SO_LINGER, &lg, sizeof(lg));
		close(c[k]);			/* abort: uncharge, css_put */
		close(srv[k]);
	}
}

int main(int argc, char **argv)
{
	int rounds = argc > 1 ? atoi(argv[1]) : 200;
	struct memcg_nolock_bpf *skel;
	int lsock, port, r, hits = 0;

	if (argc > 2)
		target_cpu = atoi(argv[2]);
	setvbuf(stdout, NULL, _IOLBF, 0);

	write_file(CG "/cgroup.subtree_control", "+memory");
	mkdir(CG "/mnl", 0755);
	write_file(CG "/mnl/cgroup.subtree_control", "+memory");
	mkdir(CG "/mnl/map", 0755);

	/* the map (and every element) is charged to mnl/map */
	enter_cgroup("mnl/map");
	skel = memcg_nolock_bpf__open();
	if (!skel)
		die("open skeleton");
	skel->rodata->target_cpu = target_cpu;
	skel->rodata->target_tgid = getpid();
	if (memcg_nolock_bpf__load(skel) || memcg_nolock_bpf__attach(skel))
		die("load/attach BPF");
	/*
	 * The driver itself runs in the root cgroup (root charges bypass the
	 * stocks) and never faults in new memory inside the dying cgroups.
	 */
	enter_cgroup("");
	if (mlockall(MCL_CURRENT | MCL_FUTURE))
		perror("mlockall");
	pin(target_cpu);
	lsock = listen_sock(&port);

	printf("memcg_nolock: rounds=%d cpu=%d\n", rounds, target_cpu);
	for (r = 0; r < rounds; r++) {
		long before, after;
		pid_t pid;

		make_dying_memcgs(lsock, port, r);
		usleep(20000);	/* percpu_ref kill confirmed after a grace period */
		before = cg_stat("mnl", "nr_dying_descendants");

		pid = fork();
		if (pid < 0)
			die("fork");
		if (!pid)
			_exit(0);	/* switched in on target_cpu: BPF creates storage */
		waitpid(pid, NULL, 0);
		usleep(20000);
		after = cg_stat("mnl", "nr_dying_descendants");
		if (after < before)
			hits++;
		printf("round %d dying_before=%ld dying_after=%ld created=%llu failed=%llu hits=%d\n",
		       r, before, after,
		       (unsigned long long)skel->bss->nr_created,
		       (unsigned long long)skel->bss->nr_failed, hits);
	}
	printf("memcg_nolock: done rounds=%d hits=%d created=%llu\n", rounds, hits,
	       (unsigned long long)skel->bss->nr_created);
	memcg_nolock_bpf__destroy(skel);
	/*
	 * Accounting check of the nolock uncharge path: once the map and its
	 * elements are gone, what mnl/map still has charged beyond what
	 * memory.stat explains (anon/file pages faulted in by the loader, kernel
	 * memory) is the per-CPU stock precharge, up to MEMCG_CHARGE_BATCH pages
	 * per CPU.
	 */
	sleep(3);
	print_map_cgroup("before drain");
	/*
	 * memory.max = 0 makes the kernel drain every CPU's stocks for this
	 * memcg (drain_all_stock()) before it tries to reclaim. With no task
	 * inside, the write then gives up. What is left charged is the real
	 * residue: kernel memory still accounted, plus objcg->nr_charged_bytes
	 * (less than a page). A page_counter underflow would WARN instead.
	 */
	write_file(CG "/mnl/map/memory.max", "0");
	sleep(1);	/* remote stock drains run from a workqueue */
	print_map_cgroup("after drain");
	return 0;
}
---8<---

Mohamed Bekheira (1):
  mm: memcg: do not drop stock references from kmalloc_nolock()

 mm/memcontrol.c | 67 +++++++++++++++++++++++++++++++++++++------------
 mm/slab.h       |  3 ++-
 mm/slub.c       | 16 ++++++------
 3 files changed, 61 insertions(+), 25 deletions(-)

-- 
2.56.1
