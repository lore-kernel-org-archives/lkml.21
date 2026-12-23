Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067651;
	b=kHP/XkGzlzLath1R4ipdD0x8Q6i8k/Tejh478osR5BAPOQnlH73Drd8ESsLZFsL22HtU
	 t88CifkzxSJhIwD8B5IajKwI+tVwLGb1LSUvJ3D7bDgGI2Ugi81/oZ3tUxmJ2j3nFXRBy
	 ZoQEOudl+xP9AR8f7GJsbaE5//4MmT8rtbnjVwfTibnOJqCpFk45njL+rtSOq4j3PRrvR
	 QUKAu1iXqzIRrTod1yoyLp4JJzn3D0R4k9hIDePdeUaMcxRThzT8U0tq6jYJJqEcJL1mf
	 vqVmIqPZMQDonK9B0nwfUwcm+JqA6XhOygkizJt/Cj1ZOLS4LGF/tO6zNxO5WuvBw8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067651;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:References:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=wyEgCxoSP4SdEdjppYe1etpC1N7wIaqGVv0VaP60hX0=;
	b=u8BjYVFwqf/r6X+sz2Wtcj7WARko4NWw8Icq/Nmx72lEWYElTFBMJFzlT/hkAuR92XSm
	 FJl5A15Moe5BHRAa/JFY2GwhPmt2tZSve1cWT+lHbC+feZO5JBr8hfYc5jD6BQrtUa5Jj
	 +erzLU4HILee+YQHGB9+UNgisTbmXPpvjOBLgsfnfyKsXG3MfIBqQ9kj7Q3u2vZA4ldIr
	 VjuaztrVKBMbI9zVB/P8zr7LjPHmIqP3NlCFpdoDHt3RYBJSOsHOW9eZ/D07MAZetgdJ2
	 2cutStT9WXvCCxX3kScuq0nMcApgeymsryIEdf0BJErzEBJlWii5XW3x0uxQ0oYG0fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMDhpQUC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4AE606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMDhpQUC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F018D1F000D9;
	Wed, 23 Dec 2026 23:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067651;
	bh=wyEgCxoSP4SdEdjppYe1etpC1N7wIaqGVv0VaP60hX0=;
	h=Date:From:To:Cc:Subject:References;
	b=XMDhpQUCqIqtGIa9OIBX8NW9RnurXyyqHoaRomq29yZZcHq5zzeo8aamgG5Yv4PlP
	 o8I8ESnat3DWDrdVLd8qPsPY1RWsjZm/X6mwiRiDRWifKS4hVn26IUklNUx1R28kNx
	 yyuPxG+plSy/0XIsT/eeS0dimqPJlWirjhXamJzHcQdJ04/EDEOFIECqmKNNAoqpkQ
	 VGrcqSZM/+l2OAo3aaZY3d7MO0rBcPHZUuZkbkUcQ1eMkCOq1MNFiuQbqn4geIa+98
	 Enu1HKEbD0JrAJPnuxjv2EewfkuPkNMcMxkh3st8P3F3O93Wx9U/zkAaeJzFLAfqH9
	 VXAtH1T2edUYw==
Date: Thu, 24 Dec 2026 00:14:08 +0100
From: Thomas Gleixner <tglx@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, x86@kernel.org
Subject: [GIT pull] timers/nohz for v7.5-rc1
References: <179806758089.2122741.8623621352650262847.tglx@fw13>
Message-ID: <179806758939.2122741.16904698233162845708.tglx@fw13>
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

please pull the latest timers/nohz branch from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers-nohz-2026=
-12-23

up to:  d878cb9a8d62: Documentation: no_hz: Add tick stop in polling idle


Updates for the NOHZ subsystem:

   - Re-evaluate the tick state on return to user space

     The requirements for keeping the tick alive or not can change between
     the current evaluation points and return to user space, which results
     in inconsistent state.

     Cure that by re-evaluating the state right before returning to user
     space instead of going all the way out and then coming back through a
     timer interrupt.

   - Don't handle dynamic ticks when idle=3Dpolling

     Treat the idle=3Dpolling case like a running user space task to avoid
     delayed timer interrupts when actually returning to user space.

   - Clear out stale NOHZ state when entering idle

     There is a race condition when exiting idle which allows the 'got idle
     tick' state to be set and stale, which causes the next idle invocation
     to observe this stale state.

     Clear it when entering idle so that the state only reflects the events
     related to the current idle period.

   - Small fixes, cleanups, documentation and self test updates

Thanks,

	tglx

------------------>
Kunwu Chan (2):
      rwonce: Add READ_ONCE_THIS_CPU() and WRITE_ONCE_THIS_CPU()
      timers/nohz: Mark got_idle_tick accesses as same-CPU races

Marco Crivellari (5):
      tick/nohz: Re-evaluate the tick on return to user space
      sched/idle: Don't handle polling idle as dynticks idle
      tick/nohz: Remove tick_nohz_idle_restart_tick()
      tick/nohz: Reset got_idle_tick when entering dynticks idle
      Documentation: no_hz: Add tick stop in polling idle

Sergey Shtylyov (1):
      tick/sched: Make kernel parameter skew_tick boolean


 Documentation/timers/no_hz.rst |  2 ++
 include/asm-generic/rwonce.h   | 11 ++++++
 include/linux/tick.h           | 10 ++++--
 kernel/context_tracking.c      | 12 +++++++
 kernel/sched/idle.c            | 13 +++++--
 kernel/time/tick-sched.c       | 77 +++++++++++++++++++++++-----------------=
--
 6 files changed, 86 insertions(+), 39 deletions(-)

diff --git a/Documentation/timers/no_hz.rst b/Documentation/timers/no_hz.rst
index 4006cab64079..86cea04d2a49 100644
--- a/Documentation/timers/no_hz.rst
+++ b/Documentation/timers/no_hz.rst
@@ -246,6 +246,8 @@ Known Issues
 		be even worse than that of dyntick-idle.  Furthermore,
 		this parameter effectively disables Turbo Mode on Intel
 		CPUs, which can significantly reduce maximum performance.
+		Note also that on nohz_full CPUs the scheduling-clock tick
+		is stopped while polling, as in the other idle states.
=20
 *	Adaptive-ticks slows user/kernel transitions slightly.
 	This is not expected to be a problem for computationally intensive
diff --git a/include/asm-generic/rwonce.h b/include/asm-generic/rwonce.h
index 52b969c7cef9..4d4e009a4489 100644
--- a/include/asm-generic/rwonce.h
+++ b/include/asm-generic/rwonce.h
@@ -61,6 +61,17 @@ do {									\
 	__WRITE_ONCE(x, val);						\
 } while (0)
=20
+/*
+ * {READ,WRITE}_ONCE_THIS_CPU() identify accesses to a per-CPU variable
+ * which are intended to race only with accesses from other execution
+ * contexts on the same CPU, e.g. task and interrupt context.
+ *
+ * For now, these are simple wrappers around READ_ONCE() and
+ * WRITE_ONCE().
+ */
+#define READ_ONCE_THIS_CPU(x)		READ_ONCE(x)
+#define WRITE_ONCE_THIS_CPU(x, val)	WRITE_ONCE(x, val)
+
 static __no_sanitize_or_inline
 unsigned long __read_once_word_nocheck(const void *addr)
 {
diff --git a/include/linux/tick.h b/include/linux/tick.h
index b121c5d53e30..686f7e58738b 100644
--- a/include/linux/tick.h
+++ b/include/linux/tick.h
@@ -130,7 +130,6 @@ extern bool tick_nohz_tick_stopped(void);
 extern bool tick_nohz_tick_stopped_cpu(int cpu);
 extern void tick_nohz_idle_stop_tick(void);
 extern void tick_nohz_idle_retain_tick(void);
-extern void tick_nohz_idle_restart_tick(void);
 extern void tick_nohz_idle_enter(void);
 extern void tick_nohz_idle_exit(void);
 extern void tick_nohz_irq_exit(void);
@@ -145,7 +144,6 @@ static inline int tick_nohz_tick_stopped(void) { return 0=
; }
 static inline int tick_nohz_tick_stopped_cpu(int cpu) { return 0; }
 static inline void tick_nohz_idle_stop_tick(void) { }
 static inline void tick_nohz_idle_retain_tick(void) { }
-static inline void tick_nohz_idle_restart_tick(void) { }
 static inline void tick_nohz_idle_enter(void) { }
 static inline void tick_nohz_idle_exit(void) { }
 static inline bool tick_nohz_idle_got_tick(void) { return false; }
@@ -269,6 +267,7 @@ static inline void tick_dep_clear_signal(struct signal_st=
ruct *signal,
 extern void tick_nohz_full_kick_cpu(int cpu);
 extern void __tick_nohz_task_switch(void);
 extern void __init tick_nohz_full_setup(cpumask_var_t cpumask);
+extern void __tick_nohz_user_enter(void);
 #else
 static inline bool tick_nohz_full_enabled(void) { return false; }
 static inline bool tick_nohz_full_cpu(int cpu) { return false; }
@@ -294,6 +293,7 @@ static inline void tick_dep_clear_signal(struct signal_st=
ruct *signal,
 static inline void tick_nohz_full_kick_cpu(int cpu) { }
 static inline void __tick_nohz_task_switch(void) { }
 static inline void tick_nohz_full_setup(cpumask_var_t cpumask) { }
+static inline void __tick_nohz_user_enter(void) { }
 #endif
=20
 static inline void tick_nohz_task_switch(void)
@@ -302,6 +302,12 @@ static inline void tick_nohz_task_switch(void)
 		__tick_nohz_task_switch();
 }
=20
+static inline void tick_nohz_user_enter(void)
+{
+	if (tick_nohz_full_enabled())
+		__tick_nohz_user_enter();
+}
+
 static inline void tick_nohz_user_enter_prepare(void)
 {
 	if (tick_nohz_full_cpu(smp_processor_id()))
diff --git a/kernel/context_tracking.c b/kernel/context_tracking.c
index a743e7ffa6c0..8e898b34977d 100644
--- a/kernel/context_tracking.c
+++ b/kernel/context_tracking.c
@@ -24,6 +24,7 @@
 #include <linux/export.h>
 #include <linux/kprobes.h>
 #include <trace/events/rcu.h>
+#include <linux/tick.h>
=20
=20
 DEFINE_PER_CPU(struct context_tracking, context_tracking) =3D {
@@ -470,6 +471,17 @@ void noinstr __ct_user_enter(enum ctx_state state)
 				vtime_user_enter(current);
 				instrumentation_end();
 			}
+
+			/*
+			 * On nohz_full CPUs the tick may have been left running in the
+			 * kernel, e.g. kept by a tick dependency that is now gone.
+			 * Stop it now rather than let it interrupt userspace once
+			 * more before the next IRQ exit notices.
+			 */
+			instrumentation_begin();
+			tick_nohz_user_enter();
+			instrumentation_end();
+
 			/*
 			 * Other than generic entry implementation, we may be past the last
 			 * rescheduling opportunity in the entry code. Trigger a self IPI
diff --git a/kernel/sched/idle.c b/kernel/sched/idle.c
index e0c10a5dbda2..e0e3c06da528 100644
--- a/kernel/sched/idle.c
+++ b/kernel/sched/idle.c
@@ -193,6 +193,8 @@ static void cpuidle_idle_call(bool stop_tick)
 		return;
 	}
=20
+	tick_nohz_idle_enter();
+
 	if (cpuidle_not_available(drv, dev)) {
 		idle_call_stop_or_retain_tick(stop_tick);
=20
@@ -303,7 +305,6 @@ static void do_idle(void)
 	 */
=20
 	__current_set_polling();
-	tick_nohz_idle_enter();
=20
 	while (!need_resched()) {
=20
@@ -349,7 +350,15 @@ static void do_idle(void)
 		 * idle as we know that the IPI is going to arrive right away.
 		 */
 		if (cpu_idle_force_poll || tick_check_broadcast_expired()) {
-			tick_nohz_idle_restart_tick();
+			/*
+			 * Polling idle is not dynticks idle: leave it before
+			 * polling so that the tick is managed on IRQ exit as for
+			 * a running task. On nohz_full CPUs it stays stopped and
+			 * nothing is left to do on wake-up that would delay the
+			 * task. On other CPUs, leaving dynticks idle restarts it
+			 * as before.
+			 */
+			tick_nohz_idle_exit();
 			cpu_idle_poll();
 		} else {
 			cpuidle_idle_call(got_tick);
diff --git a/kernel/time/tick-sched.c b/kernel/time/tick-sched.c
index c6d86e4da8a9..dbc70b22c602 100644
--- a/kernel/time/tick-sched.c
+++ b/kernel/time/tick-sched.c
@@ -269,7 +269,7 @@ static void tick_sched_do_timer(struct tick_sched *ts, kt=
ime_t now)
 	}
=20
 	if (tick_sched_flag_test(ts, TS_FLAG_INIDLE))
-		ts->got_idle_tick =3D 1;
+		WRITE_ONCE_THIS_CPU(ts->got_idle_tick, 1);
 }
=20
 static void tick_sched_handle(struct tick_sched *ts, struct pt_regs *regs)
@@ -1026,6 +1026,28 @@ static void tick_nohz_full_stop_tick(struct tick_sched=
 *ts, int cpu)
 	else
 		tick_nohz_retain_tick(ts);
 }
+
+void __tick_nohz_user_enter(void)
+{
+	struct tick_sched *ts;
+	int cpu;
+
+	lockdep_assert_irqs_disabled();
+
+	cpu =3D smp_processor_id();
+	if (!tick_nohz_full_cpu(cpu))
+		return;
+
+	ts =3D this_cpu_ptr(&tick_cpu_sched);
+	if (!tick_sched_flag_test(ts, TS_FLAG_NOHZ))
+		return;
+
+	if (tick_sched_flag_test(ts, TS_FLAG_STOPPED))
+		return;
+
+	if (can_stop_full_tick(cpu, ts))
+		tick_nohz_full_stop_tick(ts, cpu);
+}
 #endif /* CONFIG_NO_HZ_FULL */
=20
 static void tick_nohz_restart_sched_tick(struct tick_sched *ts, ktime_t now)
@@ -1203,23 +1225,24 @@ static void tick_nohz_clock_wakeup(struct tick_sched =
*ts)
 /**
  * tick_nohz_idle_enter - prepare for entering idle on the current CPU
  *
- * Called when we start the idle loop.
+ * Called with IRQs disabled on each idle loop iteration that enters
+ * cpuidle. Only the first call enters dynticks idle.
  */
 void tick_nohz_idle_enter(void)
 {
-	struct tick_sched *ts;
+	struct tick_sched *ts =3D this_cpu_ptr(&tick_cpu_sched);
=20
-	lockdep_assert_irqs_enabled();
+	lockdep_assert_irqs_disabled();
=20
-	local_irq_disable();
+	if (tick_sched_flag_test(ts, TS_FLAG_INIDLE))
+		return;
=20
-	ts =3D this_cpu_ptr(&tick_cpu_sched);
+	/* Only report the ticks of this dynticks idle period */
+	ts->got_idle_tick =3D 0;
 	WARN_ON_ONCE(ts->timer_expires_base);
 	tick_sched_flag_set(ts, TS_FLAG_INIDLE);
 	ts->idle_entrytime =3D ktime_get();
 	tick_nohz_clock_sleep(ts);
-
-	local_irq_enable();
 }
=20
 /**
@@ -1264,8 +1287,8 @@ bool tick_nohz_idle_got_tick(void)
 {
 	struct tick_sched *ts =3D this_cpu_ptr(&tick_cpu_sched);
=20
-	if (ts->got_idle_tick) {
-		ts->got_idle_tick =3D 0;
+	if (READ_ONCE_THIS_CPU(ts->got_idle_tick)) {
+		WRITE_ONCE_THIS_CPU(ts->got_idle_tick, 0);
 		return true;
 	}
 	return false;
@@ -1351,23 +1374,6 @@ static void tick_nohz_dyntick_stop(struct tick_sched *=
ts, ktime_t now)
 	kcpustat_dyntick_stop(now, ts->last_tick - TICK_NSEC);
 }
=20
-void tick_nohz_idle_restart_tick(void)
-{
-	struct tick_sched *ts =3D this_cpu_ptr(&tick_cpu_sched);
-
-	if (tick_sched_flag_test(ts, TS_FLAG_STOPPED)) {
-		/*
-		 * Update entrytime here in case the tick restart is due to temporary
-		 * polling on forced broadcast. The tick may be stopped again later within
-		 * the same idle trip. The idle_entrytime was updated recently but make su=
re
-		 * no tiny amount of idle time is accounted twice.
-		 */
-		ts->idle_entrytime =3D ktime_get();
-		tick_nohz_dyntick_stop(ts, ts->idle_entrytime);
-		tick_nohz_restart_sched_tick(ts, ts->idle_entrytime);
-	}
-}
-
 static void tick_nohz_idle_update_tick(struct tick_sched *ts, ktime_t now)
 {
 	if (tick_nohz_full_cpu(smp_processor_id()))
@@ -1391,15 +1397,20 @@ static void tick_nohz_idle_update_tick(struct tick_sc=
hed *ts, ktime_t now)
  *        as long as possible.
  *   2.2) If the tick has dependencies, restart the tick.
  *
+ * Also called before polling idle, which is not dynticks idle: it may
+ * therefore be called outside dynticks idle, with or without IRQs
+ * disabled.
  */
 void tick_nohz_idle_exit(void)
 {
 	struct tick_sched *ts =3D this_cpu_ptr(&tick_cpu_sched);
 	ktime_t now;
=20
-	local_irq_disable();
+	guard(irqsave)();
+
+	if (!tick_sched_flag_test(ts, TS_FLAG_INIDLE))
+		return;
=20
-	WARN_ON_ONCE(!tick_sched_flag_test(ts, TS_FLAG_INIDLE));
 	WARN_ON_ONCE(ts->timer_expires_base);
=20
 	tick_sched_flag_clear(ts, TS_FLAG_INIDLE);
@@ -1410,8 +1421,6 @@ void tick_nohz_idle_exit(void)
 		tick_nohz_dyntick_stop(ts, now);
 		tick_nohz_idle_update_tick(ts, now);
 	}
-
-	local_irq_enable();
 }
=20
 /*
@@ -1499,13 +1508,11 @@ void tick_irq_enter(void)
 	tick_nohz_irq_enter();
 }
=20
-static int sched_skew_tick;
+static bool sched_skew_tick __ro_after_init;
=20
 static int __init skew_tick(char *str)
 {
-	get_option(&str, &sched_skew_tick);
-
-	return 0;
+	return kstrtobool(str, &sched_skew_tick);
 }
 early_param("skew_tick", skew_tick);
=20

