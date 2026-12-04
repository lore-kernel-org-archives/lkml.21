Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419174;
	b=cqrZ/Ry3t5PAdgfX+uGjMa5FGj1kvsNm6S6PfN1VbraGd1WZ6m0ROfohvFLEWFVLapRV
	 gJvB9DLcX1fJ4yypLHOPlWCbBCmcgEib9EZteWfWhpB46BgTldJILgBLv5VhhRevPWvSL
	 jilpqfNPnNNyiujN0PGLmEkc1eBTJkm9lHbBANXRsEQ4tCBmKtDkdvo5OtzEqKTFsWssk
	 M5ZO9KlPa4X5+MJ9Lbn83rbIWYvcFbBioqhwetw7Xnlbd98ipZp1Phf4t30CrVZmbMkmu
	 tLH6yIZazIzWyK4AS+wSE9OcZfMQwoCKjP9NwAfYf7PVlAZ7n1SO27KiVoEruFZ8JJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419174;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=xIZZMs/cb8PpdBD2Qe7+TSWKo7L7wI3TXDzsWmdtcwM=;
	b=t5qUFBfBv8fcNN/cU610313mXs1zwMzDZnWTF6YIUvkH459GT6o3CDp1tYHjDjJQ/Ehp
	 oKI6mkZs9y1g9ahYTKQFgyOCvJ6zw0+O7wSArtXRxKO2e1CiHZBUKXPhXNtaf9/o5Amuu
	 Fz6QOuL9AD4G18Pt2e3rFYt2HSK5U1UhRFazEfnFen42V0/ATk1pbWc611ETvjiUs+7Ud
	 9GSwbJj372+T77rP/aDitzeZjJUSFut96GgV+FhlSYpjiOevjfXkfuPHMdg23aAzvgiUu
	 Iw1TvoPf+ELEnwGk/fJlOcAO0ddA0MLJH9SvP7qd+zvqJw/6SYAm75oSh75dGwc+vsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=spCuTTrG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ap5tTCeH;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC540606A32C;
	Fri,  4 Dec 2026 21:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC540606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=spCuTTrG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ap5tTCeH
Date: Fri, 04 Dec 2026 21:19:24 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796419172;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xIZZMs/cb8PpdBD2Qe7+TSWKo7L7wI3TXDzsWmdtcwM=;
	b=spCuTTrGg3RvUw/TgqQyVdFbPZclfSpW7zTJYXui/OK41S4hNZAsihK+z9rVsBFbLQ6sAX
	2Y4B+4cMkB6jkr/E/pLj9crIbQmQb/mM/mZWqszhd2forIU635y7FoOoGirezBncmfbwqJ
	f15IYi9Kgaw3+swYdOeu6ISuJhFGQvIDzzsx6d4Hew/FHVtqCi+bVyukV2ElqVpZc58FoS
	KfCdW7wGO7FuMt4xa+Y3ZF5YbwwCAqFrOQB0ujKLzfUDxiJ30MY7ZPfVTMu/ZyudckE81x
	TG882dw3C4yWrfS/5iB1zNNhBuFZYHxAojT3EXxX2Aq51oulVRg5PwAXAh5Uwg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796419172;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xIZZMs/cb8PpdBD2Qe7+TSWKo7L7wI3TXDzsWmdtcwM=;
	b=ap5tTCeHhwDnVn+5nbb+2vceQWQK3FXodRuWrbBIhnYmM1sT9FWR+cbRkN67RipMJr5KIQ
	rGzw4MhujNIl/xDg==
From: "tip-bot2 for Marco Crivellari" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/nohz] tick/nohz: Re-evaluate the tick on return to user space
Cc: Frederic Weisbecker <frederic@kernel.org>,
 Marco Crivellari <marco.crivellari@suse.com>,
 Thomas Gleixner <tglx@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261112163813.524336-2-marco.crivellari@suse.com>
References: <20261112163813.524336-2-marco.crivellari@suse.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179641916494.2082270.479536174301501188.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/nohz branch of tip:

Commit-ID:     726f0bebc686cd2fa96b98342266cf9a91dcab39
Gitweb:        https://git.kernel.org/tip/726f0bebc686cd2fa96b98342266cf9a91d=
cab39
Author:        Marco Crivellari <marco.crivellari@suse.com>
AuthorDate:    Thu, 12 Nov 2026 17:38:09 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 04 Dec 2026 22:12:44 +01:00

tick/nohz: Re-evaluate the tick on return to user space

On nohz_full CPUs the tick is re-evaluated on IRQ exit and on idle exit.

This is not enough on return to user space. If the tick is left running in
the kernel, for example because a tick dependency was cleared
(tick_nohz_dep_clear*() don't kick the CPU) or a timer that kept it
running was cancelled, it fires at least once in userspace before
tick_nohz_irq_exit() stops it.

Stop it from context tracking right before resuming userspace. When the
tick is already stopped, the common case, this costs a few flag tests on
each return to userspace.

Suggested-by: Frederic Weisbecker <frederic@kernel.org>
Signed-off-by: Marco Crivellari <marco.crivellari@suse.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Aaron Tomlin <atomlin@atomlin.com>
Reviewed-by: Frederic Weisbecker <frederic@kernel.org>
Link: https://patch.msgid.link/20261112163813.524336-2-marco.crivellari@suse.=
com
---
 include/linux/tick.h      |  8 ++++++++
 kernel/context_tracking.c | 12 ++++++++++++
 kernel/time/tick-sched.c  | 22 ++++++++++++++++++++++
 3 files changed, 42 insertions(+)

diff --git a/include/linux/tick.h b/include/linux/tick.h
index b121c5d..8bfbb05 100644
--- a/include/linux/tick.h
+++ b/include/linux/tick.h
@@ -269,6 +269,7 @@ static inline void tick_dep_clear_signal(struct signal_st=
ruct *signal,
 extern void tick_nohz_full_kick_cpu(int cpu);
 extern void __tick_nohz_task_switch(void);
 extern void __init tick_nohz_full_setup(cpumask_var_t cpumask);
+extern void __tick_nohz_user_enter(void);
 #else
 static inline bool tick_nohz_full_enabled(void) { return false; }
 static inline bool tick_nohz_full_cpu(int cpu) { return false; }
@@ -294,6 +295,7 @@ static inline void tick_dep_clear_signal(struct signal_st=
ruct *signal,
 static inline void tick_nohz_full_kick_cpu(int cpu) { }
 static inline void __tick_nohz_task_switch(void) { }
 static inline void tick_nohz_full_setup(cpumask_var_t cpumask) { }
+static inline void __tick_nohz_user_enter(void) { }
 #endif
=20
 static inline void tick_nohz_task_switch(void)
@@ -302,6 +304,12 @@ static inline void tick_nohz_task_switch(void)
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
index a743e7f..8e898b3 100644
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
diff --git a/kernel/time/tick-sched.c b/kernel/time/tick-sched.c
index 2554883..354ca9f 100644
--- a/kernel/time/tick-sched.c
+++ b/kernel/time/tick-sched.c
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
