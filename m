Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707771;
	b=sfyYcs/l4LiOfa+RS02/GAVhYzIbxQv63blCZreONCMOQuQB9ptBgNNfPDVITZOvg47D
	 vErCHMb7ezCsmxdlNbTIxNEMkHi8JSlj1vLZi1XPnKHsxw17DydKtt240LmNl9GHLQQGn
	 G/877znC/CgccBIipkGal3bPZDpXluY1gdep6xcZJT+OpwmRtfxhqWlPvx1daicpkNAcD
	 4GwRAW8EWc3LjfpBeh6Iy7muCSbq8s98TBhCWusQ6QNgj5RLBw+2ltzetlh0tf18hmnnM
	 bC2XUZ0x7Iw5/GMGvIfoQIoIlKLp1CLtkaEqUaXtqfbScifu5+tZTlLr+2RlqMLDqXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UARUHzgdxIrWgN6oOKBx4CI+L6WO++3hTcdylyQYnb8=;
	b=dttczFyTKKjDujbRaXoMInTRMw/0q+6OjzlV8fN7Qq4wVxf1Eukm81JCSSvSm7KOWuRc
	 drgeyyUiy5MYisZ4yFXosmLP0rQcpm9NXBueZan+jrs24GoVmKWbpw9riejcmPmRz3jPT
	 OJJVsgpwn4hd0wJ5cUdT62+5E9iWUt9PYMZbV96Hr8FZy5c3HUDsTTipp3uG5bFkDdz81
	 kIaDRaw/idVHUbE+6xJ4tRDzr1h+BuGqjk+SJKBnDYMdNANw8yNp3DNSGtLBGYGc5ZnYz
	 UjVof/DSsbP7J4vaVWcjCEYElnM8+6y1/ykrpZDPyJ/IwStMyAF0Ny1u/sXtlOslNig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=heapracer.io;
	spf=pass smtp.mailfrom=heapracer.io;
	dkim=pass header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Ur1/awms";
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A37D606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A37D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=heapracer.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heapracer.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ur1/awms
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-920fae3b36eso3415386d6.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=heapracer-io.20260707.gappssmtp.com; s=20260707; t=1797707770; x=1798312570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UARUHzgdxIrWgN6oOKBx4CI+L6WO++3hTcdylyQYnb8=;
        b=Ur1/awmsfNodS7/jHRHD1lmwlR+IgBevBmmRuZCF+SdprLzaFvwhpCf5EdN5UEd8Xu
         vzYTqAyR9Iye5fDMdOnVlQS8P5Mnt2M2k2vq33gQkOv00h5xH6Jk+2g8LYlq1HZPnMDL
         MKjuUCABtmrxBI//fNj+eMLan0jHFjjw03fseXW3BY1664WIAReV9RblBOI2OUM1yJNT
         adwDxd3zJEgOk83Hwnz+ELMZsP4C/qUSd0z3lLyTbpK2+5Lm8VtnwX6ZpXKGLX+Zzq5/
         K/qjJYD8t8sBaitlsD+iYH28bqx5GtJsz+Ivbtx3hyx0SL9HJhwCA+ULtyKMK1WYSmJM
         zViQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797707770; x=1798312570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UARUHzgdxIrWgN6oOKBx4CI+L6WO++3hTcdylyQYnb8=;
        b=2hYdkIqSrKBDLdUHfwpNpLzKL+5f39jOWP3Cv1yYTPPzSsU68AfOTjVj1cYXVL3NPl
         0Mpa6zDaWVyMh9I6L3eYOlfkVqVcD3g1vdTaJ+YdMmCE2V8sGxrBkFbstccZhOePksk2
         j+CN+hnSGyvhhnh4q76GpZPd44l/KCUQMr6JwM59m0/yOt9ZGG8Vx8WEvIMoER27sxbf
         mWzdzN19Ali3P8xS+0z6F4AJTm44PPEYz8FWgDj1Yj9hBa+FRT4IxTfzOO8VVOI+veUJ
         +X7T14f7BFch7kzXYmUk034nulqZNVx52Coi9yubsnzliZYJDh7fZ2D/sL/OIVQtvI1X
         H88Q==
X-Forwarded-Encrypted: i=1; AL+hErEOffP4i4jhf1gPemQlAbJgdLhSIwIaMjU9q1/AGeOIPpNQYUkUwq7821LckY3uxRBQ9pERo0OPZXKFCAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmNNWA0paQO7UXUqwVGaQ3czQeOr39a3+pX5pGC+qIAU/8ecCg
	+vaS9Oeap1U3GWYCrPuCKVwDq2n6+vBQqZ5CEgGEvGEnZ+Bwc/5JhPFybwsEMNruY4/ALOzE3iS
	pn8M8Ku7pkX4=
X-Gm-Gg: AZFdTZfhVh13ZV+Gpxd9XRkARKTuekTyJ2F4ehlJquHx8Ay1vKshrD4Zx+KTClvuF9r
	+rZAifb0cHa1euQplWBhXDZ5xZDjJsJuzXqEueYWN7uam/rcy/R0cInMk4CFIzwWl607UDRj7jY
	iDoWsreXbqFX5cUGmNOzH1riGYDbkx0uhah5PI2kJtX60f3ohlIjsQkGDwO1PUUrlPDFS3ctKmx
	6Yhlh2XLHmwJPKzDPITWh09VPJRq5Kxw25BcXuTeFVapxBDtWrfBw9cDSx1Ab4dV+z9SD/6h7ZY
	KB3PUKEQwp36BOcd5C6RVCqCBrELEoPg7grgh6yNzXs4OyY9aXfnVt3sA5ZrNvCRtmj2BNZa2hU
	bXD47l56xPfx3Z3QydbButs0Tjbq8/HWoDPK7F0f8iHz1hU8yCqda+c5H+tSMuwuRXCNjs64g3k
	eQLDFb57af/RfByAHfSI1u7Ff9y1QZdIt+ifMRxh/WDkLOK1CSYRdtlMXCVieo/n4b076eWd8qP
	f7nfidpyTp/zh/YpOGoxEk9/b4/z1Jl3yi/wDA8Lh112RvaQV/qh1AmAXbzjpYt5tD1NhQo/0cK
	uCjsGxOm6LnS0aWhVrD02ihlnWseQC1H
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-951ddaab6e7mr415490885a.2.1797707770430;
        Sat, 19 Dec 2026 11:16:10 -0800 (PST)
Received: from heapracer.io ([152.232.133.162])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm184231285a.5.2026.12.19.11.16.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:16:10 -0800 (PST)
From: Xin Yi Hsu <xy@heapracer.io>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net/sched: defer mini_Qdisc_pair publication until attach
Date: Sat, 19 Dec 2026 19:16:08 +0000
Message-ID: <20261219191608.130920-1-xy@heapracer.io>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

When replacing an attached ingress or clsact qdisc A with a new qdisc B,
qdisc_create() runs B's ->init() before qdisc_graft() destroys A.  Both
ingress_init() and clsact_init() currently initialize B's mini_Qdisc_pair
with p_miniq pointing directly at the device's live tcx_entry->miniq slot
and then call tcf_block_get_ext().  When B binds to an already-populated
shared block, tcf_chain0_head_change_cb_add() immediately invokes
mini_qdisc_pair_swap() on B (and subsequent concurrent lockless filter
updates arrive via tcf_chain0_head_change()), publishing B's embedded
mini_Qdisc into tcx_entry->miniq while A is still attached.

Because A and B are bound to different shared blocks, concurrent RTNL-less
filter requests on A's block (e.g. flower) serialize on A's block->lock
while B's initial callback in tcf_chain0_head_change_cb_add() runs under
B's chain0->filter_chain_lock and subsequent callbacks run under B's
block->lock (or B fails in qdisc_create() / qdisc_graft() and rolls back
via ->destroy() + qdisc_free_rcu()).  This aliases tcx_entry->miniq
across two Qdiscs and leads to:

1. A KASAN slab-use-after-free write in mini_qdisc_pair_swap(): A's
   lockless swap reads miniq_old pointing to B's embedded mini_Qdisc,
   waits in synchronize_rcu_expedited() (or is preempted) while B is
   aborted and freed via qdisc_free_rcu(), and then writes
   miniq_old->rcu_state = start_poll_synchronize_rcu() into the freed
   Qdisc slab.
2. Persistent filter blackholing: if B fails creation or grafting, B's
   ->destroy() clears tcx_entry->miniq to NULL even though A remains
   attached; conversely, on a successful replacement, qdisc_graft()
   destroys A after B's ->init(), clearing B's already-published
   tcx_entry->miniq to NULL.

Commit 84ad0af0bccd ("net/sched: qdisc_destroy() old ingress and clsact
Qdiscs before grafting") intended to prevent old and new qdiscs from
sharing the per-device miniq pointer, but could not prevent B from
publishing into it during ->init() before qdisc_graft() runs.

Fix this by keeping each newly initialized mini_Qdisc_pair pointed at a
private miniq_staging slot during ->init() while saving the destination
live slot in p_miniq_live.  Only after qdisc_graft() has destroyed the
old qdisc and grafted the new one does ->attach() invoke
mini_qdisc_pair_attach(), which under block->lock switches p_miniq to
p_miniq_live and publishes any staged mini_Qdisc.  (As before, there
remains a brief window between qdisc_destroy(old) and ->attach() where
tcx_entry->miniq is NULL, but replacement no longer leaves filters
persistently blackholed.)

If qdisc creation or grafting fails before ->attach(), ->destroy() only
touches the private miniq_staging slot, leaving the currently installed
qdisc's software tcx_entry->miniq slot undisturbed.  Keeping the 3-arg
mini_qdisc_pair_init() signature preserves backportability, and
mini_qdisc_pair_inited() becomes true in ->init() and remains true
whether or not ->attach() runs, preserving init/destroy rollback
symmetry.

Testing and tooling disclosure:
This bug was identified and analyzed with AI-assisted tooling and
reproduced on an unmodified v7.4-rc7 KASAN kernel without fault
injection.  This patch was built with W=1 (0 warnings) on v7.4-rc7 with
KASAN, PROVE_LOCKING, DEBUG_MUTEXES, and DEBUG_ATOMIC_SLEEP enabled, and
verified in QEMU/KVM across 20,000 replacement cycles of the private
unprivileged userns reproducer with no KASAN or lockdep warnings (kernel
selftests were not run).  The patch and changelog were drafted with AI
assistance and reviewed by the author.  Per
Documentation/process/security-bugs.rst, the reproducer is omitted here
and available privately to maintainers upon request.

Fixes: 51ab2994c387 ("net: sched: allow ingress and clsact qdiscs to share filter blocks")
Cc: stable@vger.kernel.org
Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
---

 include/net/sch_generic.h  |  5 +++++
 net/sched/sch_api.c        |  9 ++++++---
 net/sched/sch_generic.c    | 29 ++++++++++++++++++++++++++---
 net/sched/sch_ingress.c    | 17 +++++++++++++++++
 4 files changed, 54 insertions(+), 6 deletions(-)

diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
index 1acaadb3e2cf..c0e869ab4c97 100644
--- a/include/net/sch_generic.h
+++ b/include/net/sch_generic.h
@@ -1523,13 +1523,18 @@ static inline void mini_qdisc_qstats_cpu
 struct mini_Qdisc_pair {
 	struct mini_Qdisc miniq1;
 	struct mini_Qdisc miniq2;
+	/* Private staging slot before attach; __rcu only matches p_miniq. */
+	struct mini_Qdisc __rcu *miniq_staging;
 	struct mini_Qdisc __rcu **p_miniq;
+	struct mini_Qdisc __rcu **p_miniq_live;
 };
 
 void mini_qdisc_pair_swap(struct mini_Qdisc_pair *miniqp,
 			  struct tcf_proto *tp_head);
 void mini_qdisc_pair_init(struct mini_Qdisc_pair *miniqp, struct Qdisc *qdisc,
 			  struct mini_Qdisc __rcu **p_miniq);
+void mini_qdisc_pair_attach(struct mini_Qdisc_pair *miniqp,
+			    struct tcf_block *block);
 void mini_qdisc_pair_block_init(struct mini_Qdisc_pair *miniqp,
 				struct tcf_block *block);
 
diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
index f36c41224bcc..75e027b58525 100644
--- a/net/sched/sch_api.c
+++ b/net/sched/sch_api.c
@@ -1217,14 +1217,17 @@ static int qdisc_graft(struct net_device
 		} else {
 			old = dev_graft_qdisc(dev_queue, NULL);
 
-			/* {ingress,clsact}_destroy() @old before grafting @new to avoid
-			 * unprotected concurrent accesses to net_device::miniq_{in,e}gress
-			 * pointer(s) in mini_qdisc_pair_swap().
+			/* {ingress,clsact}_destroy() @old before grafting and
+			 * attaching @new so @old clears tcx_entry->miniq and
+			 * unregisters its chain0 callbacks before @new takes
+			 * ownership of the slot via ->attach().
 			 */
 			qdisc_notify(net, skb, n, classid, old, new, extack);
 			qdisc_destroy(old);
 
 			dev_graft_qdisc(dev_queue, new);
+			if (new && new->ops->attach)
+				new->ops->attach(new);
 		}
 
 skip:
diff --git a/net/sched/sch_generic.c b/net/sched/sch_generic.c
index d2e0d20f3ba1..77499aa0642c 100644
--- a/net/sched/sch_generic.c
+++ b/net/sched/sch_generic.c
@@ -1626,8 +1626,10 @@ EXPORT_SYMBOL(psched_ppscfg_precompute);
 void mini_qdisc_pair_swap(struct mini_Qdisc_pair *miniqp,
 			  struct tcf_proto *tp_head)
 {
-	/* Protected with chain0->filter_chain_lock.
-	 * Can't access chain directly because tp_head can be NULL.
+	/* Initial cb_add runs under chain0->filter_chain_lock before attach;
+	 * subsequent swaps and cb_del hold block->lock, which also serializes
+	 * mini_qdisc_pair_attach().  Can't access chain directly because
+	 * tp_head can be NULL.
 	 */
 	struct mini_Qdisc *miniq_old =
 		rcu_dereference_protected(*miniqp->p_miniq, 1);
@@ -1679,6 +1681,27 @@ void mini_qdisc_pair_init(struct mini_Qd
 	miniqp->miniq2.cpu_qstats = qdisc->cpu_qstats;
 	miniqp->miniq1.rcu_state = get_state_synchronize_rcu();
 	miniqp->miniq2.rcu_state = miniqp->miniq1.rcu_state;
-	miniqp->p_miniq = p_miniq;
+	RCU_INIT_POINTER(miniqp->miniq_staging, NULL);
+	miniqp->p_miniq = &miniqp->miniq_staging;
+	miniqp->p_miniq_live = p_miniq;
 }
 EXPORT_SYMBOL(mini_qdisc_pair_init);
+
+/* Redirect an initialized mini_Qdisc_pair from its private staging slot to the
+ * live destination slot once the caller exclusively owns *p_miniq_live.
+ */
+void mini_qdisc_pair_attach(struct mini_Qdisc_pair *miniqp,
+			    struct tcf_block *block)
+{
+	struct mini_Qdisc *miniq;
+
+	mutex_lock(&block->lock);
+	miniq = rcu_dereference_protected(miniqp->miniq_staging,
+					  lockdep_is_held(&block->lock));
+	RCU_INIT_POINTER(miniqp->miniq_staging, NULL);
+	miniqp->p_miniq = miniqp->p_miniq_live;
+	if (miniq)
+		rcu_assign_pointer(*miniqp->p_miniq, miniq);
+	mutex_unlock(&block->lock);
+}
+EXPORT_SYMBOL(mini_qdisc_pair_attach);
diff --git a/net/sched/sch_ingress.c b/net/sched/sch_ingress.c
index c3e18bae8fbf..5ecab1b2048e 100644
--- a/net/sched/sch_ingress.c
+++ b/net/sched/sch_ingress.c
@@ -109,6 +109,13 @@ static int ingress_init(struct Qdisc *sc
 	return 0;
 }
 
+static void ingress_attach(struct Qdisc *sch)
+{
+	struct ingress_sched_data *q = qdisc_priv(sch);
+
+	mini_qdisc_pair_attach(&q->miniqp, q->block);
+}
+
 static void ingress_destroy(struct Qdisc *sch)
 {
 	struct ingress_sched_data *q = qdisc_priv(sch);
@@ -163,6 +170,7 @@ static struct Qdisc_ops ingress_qdisc_op
 	.priv_size		=	sizeof(struct ingress_sched_data),
 	.static_flags		=	TCQ_F_INGRESS | TCQ_F_CPUSTATS,
 	.init			=	ingress_init,
+	.attach			=	ingress_attach,
 	.destroy		=	ingress_destroy,
 	.dump			=	ingress_dump,
 	.ingress_block_set	=	ingress_ingress_block_set,
@@ -289,6 +297,14 @@ static int clsact_init(struct Qdisc *sch
 	return tcf_block_get_ext(&q->egress_block, sch, &q->egress_block_info, extack);
 }
 
+static void clsact_attach(struct Qdisc *sch)
+{
+	struct clsact_sched_data *q = qdisc_priv(sch);
+
+	mini_qdisc_pair_attach(&q->miniqp_ingress, q->ingress_block);
+	mini_qdisc_pair_attach(&q->miniqp_egress, q->egress_block);
+}
+
 static void clsact_destroy(struct Qdisc *sch)
 {
 	struct bpf_mprog_entry *ingress_entry, *egress_entry;
@@ -339,6 +355,7 @@ static struct Qdisc_ops clsact_qdisc_ops
 	.priv_size		=	sizeof(struct clsact_sched_data),
 	.static_flags		=	TCQ_F_INGRESS | TCQ_F_CPUSTATS,
 	.init			=	clsact_init,
+	.attach			=	clsact_attach,
 	.destroy		=	clsact_destroy,
 	.dump			=	ingress_dump,
 	.ingress_block_set	=	clsact_ingress_block_set,
-- 
2.47.0
