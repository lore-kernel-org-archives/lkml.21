Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067624;
	b=XYRzbv0YT0Kv3sSS4g96fOBGMuQkm7e/OoZgFrIA5Ecdo88+2fK8eJyEIrgXEoCIbJtV
	 yBg+4gojDeKo+nH8ZmdwUFpR6bIr/bDY5D6hnOgBXhIuUYzG5LaaxS+U01XUG1sFYYSJH
	 jbp53/s1WLWQOo/IOn9r0dTXt1KhGYFYG+Ns2Is9vZJY2x2fEWV01vy0n+5LeU8+gZtsD
	 E6y3WSzBCZmEzFVT+bIppx9ln+LtiWjsoJZ6O9YwBanQgMdBcVDovBTounqmlYbC6fzLh
	 +tiAw3fXA/QaObX/tyL9c19mWRruoMdH5wzvX7w2s0Q9N7aAkSd8xSOrjpOXuQTe65w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067624;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:References:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=o75xvduNFY2VSfZ8iq9/JLbnIPkRrUA9Drs9Y2EDGZU=;
	b=giXEF8vOVz+u5YOt4ayUbHQvtJCc4lOSiq7MD8JXJ+Xh08WnkCsLYVGhzEQ6dpAkBYcp
	 +F/x809RkNGy13cmpPWwYE4U/6lDON0Ry+pWt+c5f+DX+j6aR/qZxTvX6rHd6EKJBASXK
	 HIrlUJqFN3jHBKAtRDUBfR53O6rsZGFB6mzKkT28i8VQN4mjfLMs30bh/usn28ez7840K
	 gDggGHuwxm9Cd/f5jAVirxY+mNDrOlnMFo9kD7H9rqctoTSDfvqxnwq/cfZufb9aT4jxf
	 LwL2HNCvh0FjpFqs0b5a3+hEdp+zoG65giwydOLXxvLd+EAvklyuRrQfJHOah4I0SoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ff3lZG34;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0587A606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ff3lZG34
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 161711F000D9;
	Wed, 23 Dec 2026 23:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067623;
	bh=o75xvduNFY2VSfZ8iq9/JLbnIPkRrUA9Drs9Y2EDGZU=;
	h=Date:From:To:Cc:Subject:References;
	b=ff3lZG34kFVnmfYqkZqoweWMgNWajDwWJTVULNsxmb0IOQpAxdgGOTyOcvyafgYoV
	 /bY8FTYiXs5NOG+R6Jmd3XQ2is2cpbEixt6ikjcp61fsIAYrqFCCK4watjXy9QhE/d
	 bH8zbK8rXjjg/HDGxovGN/yK044aOjeFisObfCQxb8+te2FGCUt5d0lt3846IjTadL
	 wTSCKtyxLOM49WwgOx+zYSsYd90r3Q+TW3U4eyfwcKAD0zsSwg2jazM3cCbkG+Igk6
	 Xp5VFyZi93Vcj/kP3yKq9z92WTXYZ3fRRaEDGPajoM8wFf9Gb04jrOtloTIMBcpawi
	 OcWjtMRsnsWCw==
Date: Thu, 24 Dec 2026 00:13:40 +0100
From: Thomas Gleixner <tglx@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, x86@kernel.org
Subject: [GIT pull] irq/core for v7.5-rc1
References: <179806758089.2122741.8623621352650262847.tglx@fw13>
Message-ID: <179806758210.2122741.17730947633228445580.tglx@fw13>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Linus,

please pull the latest irq/core branch from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq-core-2026-12=
-23

up to:  db1f5947682a: softirq: Limit the BH count warning to RT BH lock users


Updates for the interrupt core subsystem:

  - Prevent UAF in irq_work on PREEMPT_RT

    The check whether a work entry is marked hard or soft in
    irq_work_single() happens after the BUSY flag is cleared, which is
    wrong because once the BUSY flag is cleared a waiter in irq_work_sync()
    can rightfully assume that the work entry can be freed.

    Cure this by checking the cached state of the entry instead.

  - Handle the accounting of managed interrupts on offline CPUs correctly
    in the matrix allocator.

    Changes to the managed interrupts reservations are not accounted
    correctly on offline CPUs, which causes the vector availability to be
    over- or under-estimated.

    Cure this by updating the per CPU matrix accounting correctly even on
    offline CPUs.

  - Ignore the aggregate counter for all per CPU interrupts.

    The aggregate interrupt counter is only updated in regular interrupt
    flow handlers. Per CPU interrupt handlers only update the per CPU
    statistics to avoid an atomic operation on the aggregate counter.

    The /proc/interrupt output routine optimizes on the aggregate counter
    when possible to detect interrupts with zero events.

    That works except for interrupts which use the handle_percpu_irqs()
    flow. As the aggregate counter stays zero it fails to output the actual
    interrupt counts. Check for this case explicitely.

  - Confine the bottom half counter warning to PREEMPT_RT bottom half lock
    usage.

    When the softirq lock usage was made optional the warning stayed in the
    common code path, but it's meaningless for the no-lock scenario and
    causes false positives.

  - Optimize the interrupt descriptor walk in CPU hotplug

    Utilize the maple tree iterator instead of walking the linear interrupt
    space one by one. That speeds up the iteration with sparse interrupts
    significantly.

  - The usual minor fixes and improvements

Thanks,

	tglx

------------------>
Andrea Parri (1):
      irq_work: Fix use-after-free of hard irq_work on PREEMPT_RT

Avi Weiss (4):
      genirq/msi: Avoid freeing borrowed firmware nodes
      genirq/spurious: Recognize handled IRQs with threaded wakeups
      genirq/matrix: Update availability for offline managed IRQ changes
      genirq: Resend pending interrupts after handle_simple_irq()

Evangelos Petrongonas (1):
      genirq/cpuhotplug: Look up each descriptor once in the hotplug walks

Rosen Penev (1):
      genirq: Ignore tot_count for handle_percpu_irq() interrupts

Yiyang Chen (1):
      softirq: Limit the BH count warning to RT BH lock users

yangfeng (1):
      genirq/debug: Re-implement flags printks in print_irq_desc()


 kernel/irq/chip.c       |  2 ++
 kernel/irq/cpuhotplug.c | 10 +++-------
 kernel/irq/debug.h      | 13 ++++++-------
 kernel/irq/internals.h  | 22 ++++++++++++++++++++--
 kernel/irq/irqdesc.c    | 19 ++++++++++++++++---
 kernel/irq/matrix.c     |  8 ++++----
 kernel/irq/msi.c        |  3 ++-
 kernel/irq/proc.c       |  7 +++----
 kernel/irq/spurious.c   |  2 +-
 kernel/irq_work.c       |  2 +-
 kernel/softirq.c        |  2 +-
 11 files changed, 59 insertions(+), 31 deletions(-)

diff --git a/kernel/irq/chip.c b/kernel/irq/chip.c
index de754db414d1..4a131dd72196 100644
--- a/kernel/irq/chip.c
+++ b/kernel/irq/chip.c
@@ -626,6 +626,8 @@ void handle_simple_irq(struct irq_desc *desc)
=20
 	kstat_incr_irqs_this_cpu(desc);
 	handle_irq_event(desc);
+	if (unlikely(desc->istate & IRQS_PENDING))
+		check_irq_resend(desc, false);
 }
 EXPORT_SYMBOL_GPL(handle_simple_irq);
=20
diff --git a/kernel/irq/cpuhotplug.c b/kernel/irq/cpuhotplug.c
index cd5689e383b0..6669e4547d8b 100644
--- a/kernel/irq/cpuhotplug.c
+++ b/kernel/irq/cpuhotplug.c
@@ -171,12 +171,10 @@ static bool migrate_one_irq(struct irq_desc *desc)
 void irq_migrate_all_off_this_cpu(void)
 {
 	struct irq_desc *desc;
-	unsigned int irq;
=20
-	for_each_active_irq(irq) {
+	for_each_active_irq_desc(desc) {
 		bool affinity_broken;
=20
-		desc =3D irq_to_desc(irq);
 		scoped_guard(raw_spinlock, &desc->lock) {
 			affinity_broken =3D migrate_one_irq(desc);
 			if (affinity_broken && desc->affinity_notify)
@@ -184,7 +182,7 @@ void irq_migrate_all_off_this_cpu(void)
 		}
 		if (affinity_broken) {
 			pr_debug_ratelimited("IRQ %u: no longer affine to CPU%u\n",
-					    irq, smp_processor_id());
+					    irq_desc_get_irq(desc), smp_processor_id());
 		}
 	}
 }
@@ -233,11 +231,9 @@ static void irq_restore_affinity_of_irq(struct irq_desc =
*desc, unsigned int cpu)
 int irq_affinity_online_cpu(unsigned int cpu)
 {
 	struct irq_desc *desc;
-	unsigned int irq;
=20
 	irq_lock_sparse();
-	for_each_active_irq(irq) {
-		desc =3D irq_to_desc(irq);
+	for_each_active_irq_desc(desc) {
 		scoped_guard(raw_spinlock_irq, &desc->lock)
 			irq_restore_affinity_of_irq(desc, cpu);
 	}
diff --git a/kernel/irq/debug.h b/kernel/irq/debug.h
index 8ccb326d2977..451439135bed 100644
--- a/kernel/irq/debug.h
+++ b/kernel/irq/debug.h
@@ -3,10 +3,9 @@
  * Debugging printout:
  */
=20
-#define ___P(f) if (desc->status_use_accessors & f) printk("%14s set\n", #f)
-#define ___PS(f) if (desc->istate & f) printk("%14s set\n", #f)
-/* FIXME */
-#define ___PD(f) do { } while (0)
+#define ___P(f) if (desc->status_use_accessors & f) printk("%20s set\n", #f)
+#define ___PS(f) if (desc->istate & f) printk("%20s set\n", #f)
+#define ___PD(f) if (__irqd_to_state(&(desc->irq_data)) & f) printk("%20s se=
t\n", #f)
=20
 static inline void print_irq_desc(unsigned int irq, struct irq_desc *desc)
 {
@@ -39,9 +38,9 @@ static inline void print_irq_desc(unsigned int irq, struct =
irq_desc *desc)
 	___PS(IRQS_WAITING);
 	___PS(IRQS_PENDING);
=20
-	___PD(IRQS_INPROGRESS);
-	___PD(IRQS_DISABLED);
-	___PD(IRQS_MASKED);
+	___PD(IRQD_IRQ_INPROGRESS);
+	___PD(IRQD_IRQ_DISABLED);
+	___PD(IRQD_IRQ_MASKED);
 }
=20
 #undef ___P
diff --git a/kernel/irq/internals.h b/kernel/irq/internals.h
index 703a062be878..b6e841b6eb26 100644
--- a/kernel/irq/internals.h
+++ b/kernel/irq/internals.h
@@ -79,6 +79,8 @@ enum {
 	IRQS_SYSFS		=3D 0x00004000,
 };
=20
+#define __irqd_to_state(d) ACCESS_PRIVATE((d)->common, state_use_accessors)
+
 #include "debug.h"
 #include "settings.h"
=20
@@ -156,6 +158,12 @@ static inline void irq_proc_update_valid(struct irq_desc=
 *desc) { }
 #endif
=20
 struct irq_desc *irq_find_desc_at_or_after(unsigned int offset);
+struct irq_desc *irq_get_next_desc(unsigned int offset);
+
+/* sparse_irq_lock must be held across the walk */
+#define for_each_active_irq_desc(desc)					\
+	for (desc =3D irq_get_next_desc(0); desc;				\
+	     desc =3D irq_get_next_desc(irq_desc_get_irq(desc) + 1))
=20
 extern bool irq_can_set_affinity_usr(unsigned int irq);
=20
@@ -218,8 +226,6 @@ static inline class_irqdesc_lock_t class_irqdesc_lock_con=
structor(unsigned int i
=20
 #define scoped_irqdesc		((struct irq_desc *)(__guard_ptr(irqdesc_lock)(&scop=
e)))
=20
-#define __irqd_to_state(d) ACCESS_PRIVATE((d)->common, state_use_accessors)
-
 static inline unsigned int irqd_get(struct irq_data *d)
 {
 	return __irqd_to_state(d);
@@ -302,6 +308,18 @@ static inline bool irq_is_nmi(struct irq_desc *desc)
 	return desc->istate & IRQS_NMI;
 }
=20
+/*
+ * Per CPU interrupts, NMIs and interrupts handled by handle_percpu_irq()
+ * only update the per CPU statistics and leave desc::tot_count alone.
+ */
+static inline bool irq_desc_has_tot_count(struct irq_desc *desc)
+{
+	return !irq_settings_is_per_cpu_devid(desc) &&
+	       !irq_settings_is_per_cpu(desc) &&
+	       !irq_is_nmi(desc) &&
+	       desc->handle_irq !=3D handle_percpu_irq;
+}
+
 #ifdef CONFIG_PM_SLEEP
 void irq_pm_handle_wakeup(struct irq_desc *desc);
 void irq_pm_install_action(struct irq_desc *desc, struct irqaction *action);
diff --git a/kernel/irq/irqdesc.c b/kernel/irq/irqdesc.c
index 7cbcc3fb9e6d..960dca673468 100644
--- a/kernel/irq/irqdesc.c
+++ b/kernel/irq/irqdesc.c
@@ -946,6 +946,21 @@ unsigned int irq_get_next_irq(unsigned int offset)
 	return desc ? irq_desc_get_irq(desc) : total_nr_irqs;
 }
=20
+/**
+ * irq_get_next_desc - get the next allocated interrupt descriptor
+ * @offset:	where to start the search
+ *
+ * The caller has to keep the returned descriptor alive, usually by holding
+ * sparse_irq_lock. RCU only covers the search itself.
+ *
+ * Return: the descriptor at or after @offset, or NULL if there is none.
+ */
+struct irq_desc *irq_get_next_desc(unsigned int offset)
+{
+	guard(rcu)();
+	return irq_find_desc_at_or_after(offset);
+}
+
 struct irq_desc *__irq_get_desc_lock(unsigned int irq, unsigned long *flags,=
 bool bus,
 				     unsigned int check)
 {
@@ -1020,9 +1035,7 @@ static unsigned int kstat_irqs_desc(struct irq_desc *de=
sc, const struct cpumask
 	unsigned int sum =3D 0;
 	int cpu;
=20
-	if (!irq_settings_is_per_cpu_devid(desc) &&
-	    !irq_settings_is_per_cpu(desc) &&
-	    !irq_is_nmi(desc))
+	if (irq_desc_has_tot_count(desc))
 		return data_race(desc->tot_count);
=20
 	for_each_cpu(cpu, cpumask)
diff --git a/kernel/irq/matrix.c b/kernel/irq/matrix.c
index faafb43a4e61..5a6adf884490 100644
--- a/kernel/irq/matrix.c
+++ b/kernel/irq/matrix.c
@@ -225,10 +225,10 @@ int irq_matrix_reserve_managed(struct irq_matrix *m, co=
nst struct cpumask *msk)
 		if (bit >=3D m->alloc_end)
 			goto cleanup;
 		cm->managed++;
-		if (cm->online) {
+		if (cm->initialized)
 			cm->available--;
+		if (cm->online)
 			m->global_available--;
-		}
 		trace_irq_matrix_reserve_managed(bit, cpu, m, cm);
 	}
 	return 0;
@@ -275,10 +275,10 @@ void irq_matrix_remove_managed(struct irq_matrix *m, co=
nst struct cpumask *msk)
 		clear_bit(bit, cm->managed_map);
=20
 		cm->managed--;
-		if (cm->online) {
+		if (cm->initialized)
 			cm->available++;
+		if (cm->online)
 			m->global_available++;
-		}
 		trace_irq_matrix_remove_managed(bit, cpu, m, cm);
 	}
 }
diff --git a/kernel/irq/msi.c b/kernel/irq/msi.c
index b22d74496af1..e1d85035dbc8 100644
--- a/kernel/irq/msi.c
+++ b/kernel/irq/msi.c
@@ -1129,7 +1129,8 @@ void msi_remove_device_irq_domain(struct device *dev, u=
nsigned int domid)
 	if (irq_domain_is_msi_device(domain))
 		fwnode =3D domain->fwnode;
 	irq_domain_remove(domain);
-	irq_domain_free_fwnode(fwnode);
+	if (!(info->flags & MSI_FLAG_USE_DEV_FWNODE))
+		irq_domain_free_fwnode(fwnode);
 	kfree(container_of(info, struct msi_domain_template, info));
 }
=20
diff --git a/kernel/irq/proc.c b/kernel/irq/proc.c
index 0c0df16de581..c985515f5030 100644
--- a/kernel/irq/proc.c
+++ b/kernel/irq/proc.c
@@ -559,11 +559,10 @@ static int irq_seq_show(struct seq_file *p, void *v)
 	seq_putc(p, ':');
=20
 	/*
-	 * Always output per CPU interrupts. Output device interrupts only when
-	 * desc::tot_count is not zero.
+	 * Always output interrupts which do not maintain desc::tot_count.
+	 * Output the others only when desc::tot_count is not zero.
 	 */
-	if (irq_settings_is_per_cpu(desc) || irq_settings_is_per_cpu_devid(desc) ||
-	    data_race(desc->tot_count))
+	if (!irq_desc_has_tot_count(desc) || data_race(desc->tot_count))
 		irq_proc_emit_counts(p, &desc->kstat_irqs->cnt);
 	else
 		irq_proc_emit_zero_counts(p, num_online_cpus());
diff --git a/kernel/irq/spurious.c b/kernel/irq/spurious.c
index 73280ccb74b0..48d3ef35e763 100644
--- a/kernel/irq/spurious.c
+++ b/kernel/irq/spurious.c
@@ -68,7 +68,7 @@ static bool try_one_irq(struct irq_desc *desc, bool force)
 	/* Mark it poll in progress */
 	desc->istate |=3D IRQS_POLL_INPROGRESS;
 	do {
-		if (handle_irq_event(desc) =3D=3D IRQ_HANDLED)
+		if (handle_irq_event(desc) & IRQ_HANDLED)
 			ret =3D true;
 		/* Make sure that there is still a valid action */
 		action =3D desc->action;
diff --git a/kernel/irq_work.c b/kernel/irq_work.c
index 73eabcbdcd50..0969f62d94c7 100644
--- a/kernel/irq_work.c
+++ b/kernel/irq_work.c
@@ -227,7 +227,7 @@ void irq_work_single(void *arg)
 	 */
 	(void)atomic_cmpxchg(&work->node.a_flags, flags, flags & ~IRQ_WORK_BUSY);
=20
-	if ((IS_ENABLED(CONFIG_PREEMPT_RT) && !irq_work_is_hard(work)) ||
+	if ((IS_ENABLED(CONFIG_PREEMPT_RT) && !(flags & IRQ_WORK_HARD_IRQ)) ||
 	    !arch_irq_work_has_interrupt())
 		rcuwait_wake_up(&work->irqwait);
 }
diff --git a/kernel/softirq.c b/kernel/softirq.c
index 7fc2200392cd..f64f6b594951 100644
--- a/kernel/softirq.c
+++ b/kernel/softirq.c
@@ -195,7 +195,7 @@ void __local_bh_disable_ip(unsigned long ip, unsigned int=
 cnt)
=20
 			/* Required to meet the RCU bottomhalf requirements. */
 			rcu_read_lock();
-		} else {
+		} else if (IS_ENABLED(CONFIG_PREEMPT_RT_NEEDS_BH_LOCK)) {
 			DEBUG_LOCKS_WARN_ON(this_cpu_read(softirq_ctrl.cnt));
 		}
 	}

