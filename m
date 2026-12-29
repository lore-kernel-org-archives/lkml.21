Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580536;
	b=s9+6Znkk5Ex+FKzNmx8v2lLrio5R+jn4Ilc4vYWssgxrZVhUM6cPTwbUpQ4yD/7Acmnc
	 fVyI0vh2eYcr2xpE3W2ahfnEf7AY6y2gFDMgjjSNdj89xs+/XGtf/SN0wlKTq3bjjWnCr
	 l5JhyMvPPbSEorhcnB5fdv4FNj0iN5rHTV+2aLqh+apy/ows+9BDSUdy5SBLzVnSrxj7/
	 tPPxdBEUDZK3Olh8f48OSQdopruge/F6yr2GtlYW/CJteRDy7pCi8Y23PEBai3ueXSyhM
	 3dsXqf9OrvV/XOt1REIwYVg5qCfYH9CzpxXnUkHVlkhpQZ/fWp+5jt9AwaYWPAtmgKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ncHN1BacGlETfV8/3ZtyQCrptzzThFPAE51hgOGu+I8=;
	b=0QnwgPPajLzCeIdfaduL8BXM7F8JjC5JoYeSPDZ3Yep5Ga/iBidnhZRoQmPMvFrh7Kxj
	 HTNSvfr+XRyVGKBVPD0o9F6h3sN4w8igDumaNqTNNE69UQXCQfNHk9MWmMeiDm7Wc9hcA
	 +CdAKd+7SLU/uRUr9UiwCxtSSfQLO+P4e2Wr5AJWKOBfHJg6O8kMwYyzJLA9DmMXh4l1p
	 wJru2GH8Jez+l7DvcELFw6kunMjHEJO6zOBzkOeGxERl6r30LekEw0yY5dlMzu0zEs7sJ
	 d1/WIfH9BSh6KfpLTq8Jif0Y3AgjOhJMANScfOl+joQOrYD7ELW2rCrU5C/JHwZOhAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEHnnFyo;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F1B606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F1B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEHnnFyo
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5a82078eb6so87540666b.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798580535; x=1799185335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncHN1BacGlETfV8/3ZtyQCrptzzThFPAE51hgOGu+I8=;
        b=OEHnnFyoeXTlvHhGRsU4KgSOkp2KR8uWCE3mwJ/3Gi4vmSKh4mcGDiTASpx6GuotP6
         XuDiZmPcT4SbwiWqCFQnJKAqpyWPptPwd8wEwiP/gdcVElLgZkwpZCSku69aedurIi9i
         gT5DGPdAq2fvgLm1a35ebr6QpN/pAuLwH0q3MAGLOsefS/5XF6LYRNjQkLtwDQmBWQjK
         yYAjAzsMgaurXBFcBUag9af7XqUsa6+Pq8mI1YZ1TbD04pow2/C1hrv4itY7JrfUZKhH
         8WHmB037iV6CeWamNWmFPhK5wnDA8bUOTNLpr1ZTPgrCiDe8RD1hMM81eq824KCTp0Oe
         vU/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798580535; x=1799185335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ncHN1BacGlETfV8/3ZtyQCrptzzThFPAE51hgOGu+I8=;
        b=y9U+aV2HPdziu/qgxpcTtLKMmo2YxHD2SjVFeKrETFE7KpSlPCUS5EapKMXdCqtRCt
         RXTEMc6XYXDwWP634ZZBhlQSX1LRvwV/n/MdspdJQwIsPHBOprmS15vCFeNJ7r61py2M
         PSH2bxn5GV0lnREf2qqHzBQuxG5z7YfcOB20/9WP2bgnJ5Ql9a+VZhBFAG2JnNM8qSY5
         d6ihyCoADK6AXq5dwQVqST+0KUfwSbslyGE5QQVW58fPnXBcduJykSh6I2VtAVA8ZqDG
         vAYG3KQtATOgeW5FzlW2QKO3J0qwK8zvNw5uGfywppvoUhhTzgSA614ayZUIh/qkU0Vc
         FZWg==
X-Forwarded-Encrypted: i=1; AL+hErENnxwAHr+/1gR/KXcq9/fyNDYsL+nQpPAfD7TZy2f99odljzFjHgBElSfvnsV2fYdCFyl4Bc1GDKHsCcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmWC17+TnycA6nY/AS64bpanQEG8ePMKGaHpZq3DrFy7bPHQ/0
	b8V0l9IvNHQAVpinVq1c78RloomKSjTSKgNkCnI0nMMk0/tXWMx557OG
X-Gm-Gg: AZFdTZdmMAFiIVMYDYzLVL1uaGF75A21K8+G8ndZnIOGoTBNOZgrOAXrX5EDjgRQGxg
	93R53TBHlPZTPrS1Msb2bfUn2Cga2tMALf7RQWSoCxdjPk8C53GqqF+fmTOqondcBqW++JS6dM7
	cZelo6X/ctCJiKZqbF4LUA65KDBniRgKTj/pOetVPHNVDKik/pR78YGkGnnqVisMYFxBSe2oZlj
	kz/86jTdjDwSeHXUaLOROIkrjxAnlzWuMcymhOD1rEn84H3cZ358jtn2fLFPmHHj5qNYIVmzGVr
	vMVDVytqrC1Q/xPVoyR0NL34pjglRHL89LouPDWJCCrypIwAsWTGjSKeeL0sVrBRtz8w2er2Iu3
	HXBJYXGGaDR5qNJ4s6mAFzLbKIcfN4LTKwys2vVhrXia0rhxAHXOvOf3FJA5LPu6o3mL8E39qgJ
	fBytIojTmulGrIBqHKerFdQcuNJmyOE1un6OdkPHfq6//+IeCcKMeEWHGx9WodCNcBUL12eOMJg
	9BTaAHvejEXV3ZwDzup0fM8hD4IcVmxZ9o+Noo2aGoW51WDri2qHGfVxfEhVgPG16WUFGVmaKU6
	UhRuVS5V7uZQprwKxacurZLtl6hCFXBA17jl/7kBHjgsiRFzf/bAyaMGeC66hq87rKiO53jKfkt
	q5EwjRG98t+WLW9VUybHUoNWdH3h6lGZScg==
X-Received: by 2002:a17:907:d643:b0:c50:52b4:eb04 with SMTP id a640c23a62f3a-c59ea7f87bfmr1565404266b.16.1798580534641;
        Tue, 29 Dec 2026 13:42:14 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca754sm921534366b.20.2026.12.29.13.42.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:42:13 -0800 (PST)
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] cgroup: queue css release work from irq_work
Date: Tue, 29 Dec 2026 22:42:05 +0100
Message-ID: <20261229214205.389094-1-moha.bekh.pro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
References: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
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

kmalloc_nolock() is meant to be callable from any context, including
with a raw spinlock held. BPF uses it for local storage, so it runs from
sched_ext callbacks and from tracepoints with a runqueue lock held, and
charges the map's memory cgroup through __memcg_slab_post_alloc_hook().

That charge can drop the last css reference of an offline memcg: when
the per-CPU memcg stock has no free slot, refill_stock() evicts another
memcg with drain_stock(), which does css_put(). A memcg that went
offline while it still had live sockets (a container that exits) can be
pinned only by that stock slot. css_release() then queues
css->destroy_work, which takes the workqueue pool lock and wakes up a
worker: try_to_wake_up() takes the runqueue lock of another CPU while
this CPU holds its own.

This deadlocked a 24-CPU host running a sched_ext scheduler whose
ops.running() creates task local storage, with Docker containers being
started and stopped. CPU 16 holds its rq lock:

  raw_spin_rq_lock_nested+0x27/0xb0
  try_to_wake_up+0x261/0x860
  __queue_work+0x191/0x5c0
  queue_work_on+0x91/0xb0
  drain_stock+0xaa/0xb0
  refill_stock+0xb3/0x1d0
  obj_cgroup_uncharge_pages+0x47/0xe0
  __memcg_slab_post_alloc_hook+0x405/0x540
  __kmalloc_nolock_noprof+0x473/0x4c0
  _kmalloc_nolock_noprof+0x4b/0x70
  bpf_map_kmalloc_nolock+0x46/0x80
  bpf_selem_alloc+0x6e/0x250
  bpf_local_storage_update+0x3d0/0x6a0
  bpf_task_storage_get+0xb8/0xd0
  bpf_prog_a8bff38abf6f14c2_aegis_running+0x1e9/0x13a8
  bpf__sched_ext_ops_running+0x4c/0xac
  scx_start_task_running+0x10a/0x130
  set_next_task_scx+0x189/0x230
  __pick_next_task+0x1b1/0x230
  __schedule+0x155/0x17c0

while CPU 15, holding its own rq lock, waits for CPU 16's in
ops.dispatch() -> scx_bpf_dsq_move_to_local() -> switch_rq_lock(), and
other CPUs pile up behind both.

The same path can be hit without sched_ext: a tp_btf/sched_switch
program that creates task storage, with offline memcgs pinned by
sockets in the memcg stock of its CPU. In a 4-CPU lockdep VM, this gives
on the first trigger:

  WARNING: possible circular locking dependency detected
  memcg_nolock/114 is trying to acquire lock:
   (&pool->lock){-.-.}-{2:2}, at: __queue_work+0x110/0x780
  but task is already holding lock:
   (&rq->__lock){-.-.}-{2:2}, at: raw_spin_rq_lock_nested+0x28/0xc0
  [...]
   __queue_work+0x110/0x780
   queue_work_on+0x61/0xc0
   drain_stock+0x179/0x180
   refill_stock+0x1f0/0x360
   __refill_obj_stock+0xcf/0x340
   __memcg_slab_post_alloc_hook+0x4bc/0x720
   __kmalloc_nolock_noprof+0x5bc/0x650
   [...]
   bpf_task_storage_get+0xaf/0xc0
   bpf_prog_2d1adad092bd89be_mnl_switch+0x8f/0xb7
   bpf_trace_run4+0x1ce/0x480
   __schedule+0x952/0x1d10

and the CPU then hangs in try_to_wake_up() (RCU stall).

Any css_put() from such a context can hit this, not only the memcg
stocks. Do what obj_cgroup_release() already does for objcgs: have
css_release() add the css to a lockless list and queue an irq_work,
which queues css->destroy_work on cgroup_release_wq as before.
llist_add() and irq_work_queue() are safe in any context, including NMI.
The release work runs one interrupt later; nothing else changes.

The deadlock was found while developing a sched_ext scheduler, and the
analysis, the reproducer and this patch were prepared with the help of
Claude (Anthropic's AI coding assistant). I reviewed the change and the
test results myself.

Suggested-by: Roman Gushchin <roman.gushchin@linux.dev>
Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
---
v2: a different fix, as suggested by Roman Gushchin: instead of keeping
the memcg stocks from dropping css references under kmalloc_nolock(),
make the last css_put() safe from any context by queueing the release
work from irq_work, like obj_cgroup_release(). Nothing in mm/ changes.
v1: https://lore.kernel.org/all/20261229154955.141199-1-moha.bekh.pro@gmail.com/

Tested on a79543c10b20 with lockdep (PROVE_LOCKING, 4-CPU QEMU guest),
the reproducer from v1 (a tp_btf/sched_switch program creating task
storage while offline memcgs are pinned by sockets in the memcg stock):
- unpatched: "possible circular locking dependency" on the first
  trigger, then an RCU stall, 3 of 3 boots;
- patched: 5 boots x 200 rounds, 83-125 offline memcgs released right
  after the trigger per boot, no lockdep report, no WARN, no hang,
  debug_locks=1;
- tools/testing/selftests/cgroup: test_memcontrol 13 ok / 6 not ok, the
  same as unpatched; test_kmem 6/6 ok.
Not tested: PREEMPT_RT, the sched_ext host workload of the original
report on this kernel.

 include/linux/cgroup-defs.h |  1 +
 kernel/cgroup/cgroup.c      | 20 ++++++++++++++++++--
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 01b7b6ae1a..a26aa89d88 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -239,6 +239,7 @@ struct cgroup_subsys_state {
 	/* percpu_ref killing and RCU release */
 	struct work_struct destroy_work;
 	struct rcu_work destroy_rwork;
+	struct llist_node release_node;
 
 	/*
 	 * PI: the parent css.	Placed here for cache proximity to following
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index d10e455d35..c448714d77 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -6052,13 +6052,29 @@ static void css_release_work_fn(struct work_struct *work)
 	queue_rcu_work(cgroup_free_wq, &css->destroy_rwork);
 }
 
+static LLIST_HEAD(css_release_llist);
+
+static void css_release_irq_workfn(struct irq_work *work)
+{
+	struct llist_node *head = llist_del_all(&css_release_llist);
+	struct cgroup_subsys_state *css, *tmp;
+
+	llist_for_each_entry_safe(css, tmp, head, release_node) {
+		INIT_WORK(&css->destroy_work, css_release_work_fn);
+		queue_work(cgroup_release_wq, &css->destroy_work);
+	}
+}
+
+static DEFINE_IRQ_WORK(css_release_irq_work, css_release_irq_workfn);
+
 static void css_release(struct percpu_ref *ref)
 {
 	struct cgroup_subsys_state *css =
 		container_of(ref, struct cgroup_subsys_state, refcnt);
 
-	INIT_WORK(&css->destroy_work, css_release_work_fn);
-	queue_work(cgroup_release_wq, &css->destroy_work);
+	/* The last put may come from a context that cannot wake up a worker */
+	if (llist_add(&css->release_node, &css_release_llist))
+		irq_work_queue(&css_release_irq_work);
 }
 
 /*

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

