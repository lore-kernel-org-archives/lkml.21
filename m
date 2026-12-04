Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424030;
	b=3mxMoOypqu0JwYlrG2Og88IILTsfNPh3ztA00uKtpRcNrjPCoKFzbjLHwc6cA2SrkYUg
	 S65G6OrglXaAUkWAAz4nnINGgaPHCdQz+c9id5S7sLYpOCrEHknsVONhBW1QV8IeNuwMF
	 uT7v/sW3JkTgQ+5UWuTpp9EED4OYbAxAE3QYz7GtlAveuQmsFSlc9gPDWbsRRfBZfZULE
	 XyACqUENEH7fpA4swgHJFq1vmjWRWp4kRZtjhuv/G/ZTQ55i6QWMOrHfeWvupdA5n+OpF
	 9olPDnaTntaeN+zAcZr4OAJP6X7yx4ouUDEr9HByes401S/6y/AeY7Ettf3itiFmfCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424030;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HeGNzG9J++qDY7YKAfy4uq29wp2WYiBH2vxyyiHEuEA=;
	b=G66r/Lm7KOhiIf1oJMJN9N7w7HIwg8xorfavjvQGuq7L6U40Pz3KMFzqRSOoDNEL+iWR
	 EhTz25qKuN6WCRUqKSgRXetfzAAsZa/5uHKykNaY6R+o4K4rZ/VmMc0+x5F2czfBnQsGC
	 Q1l827uP2KDPCYBSOOMh5dPIYXtS6exvhejWOdmagMhSjWcu0KqEeamVAKrHHZC2GA1Lo
	 +eqcpLPdTn4WfPyfvF/HOhFg96xHNmpn4Ca0zOtoxouRwyBu083QUt2YjRWCL1HUYM61Z
	 XVAFUhsk/Rdo22Nfmu/T4yCOHphYrqXDT/PHnaEfVynP2k1NVjrX6xFfmqaH6re34ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LiJyyX5O;
	arc=none smtp.remote-ip=95.215.58.75
Received: from mta1.migadu.com (out-75.mta1.migadu.com [95.215.58.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB95606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EB95606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LiJyyX5O
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gnIHUeMuDNMb/Cu0K0RhBjmX+QlydJwcJQxIxb1r9cE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796424027; v=1; x=1797028827;
 b=LiJyyX5OBu+vLTwkGRkkXO9nAUnk4QlfcidZ602l5JPjQUbM7YzkZeQtH/G+06ObP1leAnJV
 Xo5bZcKzFrFhxc5oH5wXg9iDc+amlcPy9+srTaMZHvgfVtR0MlWJkvwbpQbIsJ7vSV7Q6S9HdhZ
 h3Gglj6YE+fGRX34+CxOoKvY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 48970c2db55c258f;
	Fri, 04 Dec 2026 22:40:23 +0000
X-Mizu-Trace-ID: 48970c2db55c258f
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	David Vernet <void@manifault.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Meta kernel team <kernel-team@meta.com>
Subject: [PATCH 0/2] percpu_ref: make gets, puts and releases NMI safe
Date: Fri,  4 Dec 2026 14:40:14 -0800
Message-ID: <20261204224016.325944-1-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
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

percpu_ref gets and puts can run in NMI. BPF tracing programs take and
drop cgroup references there, and memcg charging from kmalloc_nolock()
and alloc_pages_nolock() takes and drops css and objcg references.

This series fixes two problems:

1. Where this_cpu ops are not NMI safe, as on powerpc and sparc64, a get
   or put in NMI can interrupt one on the same counter, and an update is
   lost. Patch 1 keeps NMI updates in a separate atomic counter and adds
   it in when the ref switches to atomic mode.

2. On any architecture, the last put can happen in NMI, but release
   functions are not NMI safe. Patch 2 runs the release function from
   irq_work when the count drops to zero in NMI.

I fixed this in percpu_ref because the problem comes from both cgroup
core (BPF cgroup kptrs) and memcg. The other option is to defer the
release in css_release() and obj_cgroup_release() separately.

Cost: patch 2 puts its list node in the same memory as ->rcu, so struct
percpu_ref_data does not grow. Patch 1 adds a long to it and an in_nmi()
test to gets and puts, but only where atomics are NMI safe and this_cpu
ops are not. Nothing changes on x86, arm64, s390 or loongarch.

Not covered:

- Architectures without NMI safe atomics, such as mips. memcg already
  treats them as NMI unsafe (CONFIG_MEMCG_NMI_UNSAFE).
- Deadlocks outside NMI, when the caller holds a lock that the release
  function needs. For example, a BPF program on the
  workqueue_queue_work tracepoint runs with the pool lock held. If it
  drops the last cgroup reference, queue_work() in css_release() can
  deadlock. percpu_ref can't detect this.

The series is based on mm-nonmm-unstable, which has "percpu_ref:
replace the global switch lock with hashed locks". A separate memcg
series fixes memcg stat updates made in NMI. The two series don't
depend on each other.

Testing:

- Builds with W=1 on x86-64, and with LLVM on ppc64le (4K and 64K
  pages) and ppc32, where the new NMI code is compiled in. pahole shows
  struct percpu_ref_data at 56 bytes on x86-64 (unchanged), 64 on
  ppc64le (was 56) and 32 on ppc32 (was 28).
- An NMI test on x86-64, with ARCH_HAS_NMI_SAFE_THIS_CPU_OPS turned off
  so the new code runs. It enters NMI with a self NMI IPI. Each case ran
  three times:
  - Last put in NMI: the release runs once, from irq_work. Without
    patch 2 it runs in NMI.
  - Gets and puts in NMI in percpu mode: they go to the new counter,
    and the ref is released once, after percpu_ref_kill().
  - A get of LONG_MAX in NMI, put back outside, then percpu_ref_kill():
    one release, after the kill. If the NMI updates go to ->count
    instead, the ref is released during percpu_ref_kill() and again at
    the switch.
- cgroup selftests test_core, test_kmem and test_memcontrol in a VM:
  same results as the base kernel.

Shakeel Butt (2):
  percpu_ref: make get and put NMI safe where this_cpu ops are not
  percpu_ref: defer the release function when the last put is in NMI

 include/linux/percpu-refcount.h | 98 ++++++++++++++++++++++++++++++---
 lib/percpu-refcount.c           | 63 +++++++++++++++++++--
 2 files changed, 149 insertions(+), 12 deletions(-)


base-commit: d2cb9e321d95e790c9e7517b4c556e9d3f592cfe
-- 
2.53.1-Meta

