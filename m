Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419167;
	b=riJQzTTJbaSZFuRiJ6iRwd0jD6wC7wQJR08VgHCn5dYoFX9FAhc4Q2V4ScjyHzHrtyUZ
	 n8p4cC1Rczy2zp4Wbb1yaLs5ayhXcFXzYxK4yTtExsWXrYY+S7wHgdIpP3eHdUZSsZdBI
	 czlSFmwko++Pbw52aK/pKlTkZKyPkHGhb8qrLLQa+26CP7597smnKVMvxgOvrYzvQiQEo
	 C1hiAWwHUQ0K9UdpjPSUgkLr7ePeppZzGGOr6x1dAHkpzge68MCvVrLoE/eNlpH9zktaI
	 7BPleJhZPx+AFEuRXE2iIFZpgNddXD5mqbNEii2HCRuteuYIaLzUAnOt6qnM6feKrwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419167;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=14EMY/rM9AkDlFLbZ1jnz/e18CxkdQlI8Ve8CfOd0fI=;
	b=qhnZY7MhP0hOouvAFi3hxGrMFAEgriPuOoKTXagEzNuSS/ni7qc71BfpLJs8tWWC91kY
	 8SVfW/JWv3vU5VUjUbqOrSuOeWY0ZkaHOULNyYql9BhYv+Sq4DC3JAEkCdeicj4avWRq9
	 pmgO570yKUCXhUmtcEV9c21IU51freCrDNLY3/MyXCugiBAcY4HjHZE+tJL9lL1EhppK2
	 ty5CmrCPH2r2wRjMNxmTh0f9To34Zty+QhOXZ/rMTMaeZ5a7rNIXepgsUTGMdThwZcg1X
	 3VcdzkFrDXQtgx7jbqR5/lqvWuH5Cxs3XT4dqXmRNxvyiLbGcHYBKoiyk8ZjXCf4Oug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=B69gMWeP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6Z4D3L+k;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD1B606A339;
	Fri,  4 Dec 2026 21:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD1B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=B69gMWeP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6Z4D3L+k
Date: Fri, 04 Dec 2026 21:19:23 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796419165;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=14EMY/rM9AkDlFLbZ1jnz/e18CxkdQlI8Ve8CfOd0fI=;
	b=B69gMWeP4eIFueM8Fu5FY32CC7vMBBdkv2O6Bdp45lA4Z4wbhgoLYQOAruqOXN9dV2aiF7
	LtN7k0U11K4wyh1PUWXPUvXtTN8EV0VcuKsrBhr1C3aqnhX6IhuNfdHeBNPYoXcjRc2Z+D
	rzclwO9K1575/Kx0OcGN1XJlsoTwhGA4jIVJrsphSHHzIPHC7AUozY8yBH1AuK5zVz/rpH
	Zq44Gs37jiQ7BOPDGyqctUIJSXeL9Q7hyeBs2yBnsEIlieElRR+QJza4t072oY/RX8idba
	DcJrhOmigR0JxJQ/Po+THiDBYQkQNzqhj8cHR83dDafwbSmmT8vYjczT1noBSw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796419165;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=14EMY/rM9AkDlFLbZ1jnz/e18CxkdQlI8Ve8CfOd0fI=;
	b=6Z4D3L+kZlNkF3uJ8LOm4ZOzJxzdxGMCf5RT0LWBDLQb69dQjpv9WhywxOfjkf+WQsEGAY
	gu2DakxOyOWU9ZBQ==
From: "tip-bot2 for Marco Crivellari" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/nohz] sched/idle: Don't handle polling idle as dynticks idle
Cc: Frederic Weisbecker <frederic@kernel.org>,
 Marco Crivellari <marco.crivellari@suse.com>,
 Thomas Gleixner <tglx@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261112163813.524336-3-marco.crivellari@suse.com>
References: <20261112163813.524336-3-marco.crivellari@suse.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179641916334.2082270.13345766416757529497.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/nohz branch of tip:

Commit-ID:     9a4096ac122968008f4ef7215b67ee92d242c3fe
Gitweb:        https://git.kernel.org/tip/9a4096ac122968008f4ef7215b67ee92d24=
2c3fe
Author:        Marco Crivellari <marco.crivellari@suse.com>
AuthorDate:    Thu, 12 Nov 2026 17:38:10 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 04 Dec 2026 22:12:44 +01:00

sched/idle: Don't handle polling idle as dynticks idle

TS_FLAG_INIDLE tells nohz whether the tick is managed by the idle loop or
on IRQ exit. With idle=3Dpoll it is set while polling, but cpu_idle_poll()
doesn't run the idle loop again on interrupts: a nohz_full kick or the
expiry of a stopped tick isn't re-evaluated until something sets
TIF_NEED_RESCHED. The tick is therefore restarted before polling, and on
nohz_full CPUs it then keeps running after the wake-up and interrupts
userspace.

Enter dynticks idle only on the cpuidle path, from cpuidle_idle_call(),
and leave it before cpu_idle_poll(). While polling, the tick is then
managed on IRQ exit as for a running task: on nohz_full CPUs it stays
stopped if possible, and nothing is left to do on wake-up, so the task
doesn't pay for a tick stop after waking up. On other CPUs, leaving
dynticks idle restarts the tick as before.

tick_nohz_idle_enter() may now be called on each idle loop iteration and
always runs with interrupts disabled; tick_nohz_idle_exit() may be called
outside dynticks idle and with interrupts disabled.

Suggested-by: Frederic Weisbecker <frederic@kernel.org>
Signed-off-by: Marco Crivellari <marco.crivellari@suse.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Aaron Tomlin <atomlin@atomlin.com>
Reviewed-by: Frederic Weisbecker <frederic@kernel.org>
Link: https://lore.kernel.org/all/aQiWfnnSzxsnwa2o@tpad/
Link: https://patch.msgid.link/20261112163813.524336-3-marco.crivellari@suse.=
com
---
 kernel/sched/idle.c      | 13 +++++++++++--
 kernel/time/tick-sched.c | 24 +++++++++++++-----------
 2 files changed, 24 insertions(+), 13 deletions(-)

diff --git a/kernel/sched/idle.c b/kernel/sched/idle.c
index e0c10a5..e0e3c06 100644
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
index 354ca9f..bb89c9f 100644
--- a/kernel/time/tick-sched.c
+++ b/kernel/time/tick-sched.c
@@ -1225,23 +1225,22 @@ static void tick_nohz_clock_wakeup(struct tick_sched =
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
 	WARN_ON_ONCE(ts->timer_expires_base);
 	tick_sched_flag_set(ts, TS_FLAG_INIDLE);
 	ts->idle_entrytime =3D ktime_get();
 	tick_nohz_clock_sleep(ts);
-
-	local_irq_enable();
 }
=20
 /**
@@ -1413,15 +1412,20 @@ static void tick_nohz_idle_update_tick(struct tick_sc=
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
@@ -1432,8 +1436,6 @@ void tick_nohz_idle_exit(void)
 		tick_nohz_dyntick_stop(ts, now);
 		tick_nohz_idle_update_tick(ts, now);
 	}
-
-	local_irq_enable();
 }
=20
 /*
