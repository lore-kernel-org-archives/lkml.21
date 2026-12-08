Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739962;
	b=EhrgIkIg+ZzLH6QlqfcXsk9oHriUptF9kYf1oK74tb9ZKeUCMY1OvSjVQIJqxg85WjNm
	 BH2dmiZYfldzoVA3aRfxumULrAEqQoLiIy8grnx5Py5XZ7Fp9cepBOJ/KRmGLKWcB+7BQ
	 mXBNDu881ry1MPDkPri4C7mtmvviMeT8RezdqvGI/7PHCu1v/U8KIqIxRM0cvXTjGYch/
	 JvQSTyT60h6NscBTEUWlGEFHeVaAzLObvvmDv18vuEmRxFcmOOtU/mH2m29K3IRkW+O7z
	 NZr+M7cn/wC1jlQZ+zztue/vEXC36VSiCh6WO2ygtq+MAHaH0YPaHB9SxvUHTQYmPQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739962;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=xYwAbJWcGb3seSUr3l7WzwLathKEWiVtF1gZpR11G90=;
	b=nEMpCOcGQeRvKr29S7p8oCT81kudLXPyHH0pSkIxWdLttxz7YJQgrASnIkTdFcjQBXk/
	 RzWAEuo/JoWx4vo9gaO/fKM7fS45GYDMtcfpAhniMb0YmO9RNjrdiHUXqRTWHsCWKrblQ
	 WYsEnwK1bX4PDrXGBPP0gDLYDH7CAIAhAGjDzHaZdu6eu0hpmtn3dpV2ODAQDiPy9Pli0
	 w65tpj5u31fXu6RGUnx4fXZZbO7qv9UIYpu3Cc4WAGVObw5mJC4ievEI7+LQJixd1ZdSI
	 vWuDID+bkF066RogH9nRFpSkwQAwKprfge28k7/NWVvp1Y+HI6Dsk9e6fDFgmjEjMRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=u7XxKJol;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2jHPMu2y;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C733606A32D;
	Tue,  8 Dec 2026 14:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C733606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=u7XxKJol;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2jHPMu2y
Date: Tue, 08 Dec 2026 14:25:58 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796739959;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xYwAbJWcGb3seSUr3l7WzwLathKEWiVtF1gZpR11G90=;
	b=u7XxKJolqxlRhEVggHYU1TIEbAEbjOcIJq8DhQRCTu+DgyIwraearX+JUoKLMhAVLvxJxe
	xtY+nkFZChVD5dg2ReZ5QtuP8AKoHj1aJ3TOAw3jvQwJgSlbnUYCJDn1jzeCpW2H+S4PDz
	UrBf9Lqg6rVcVUa1LtRnNUeGrPhZBgNnaV0f++9QVYMopfAK7I5yvdR3sy9VcU63mQXtK8
	gtbf6soqQZZIoV1Mnwc697nlZBIqLtnlFKyFRdBGjt4zFFOyKEPK9k2FCd7Ar9eiFFfyzD
	9k+9tQC9OylQFxjU2QdGH2iazwFPGnsHToH9c5ejDBzxrbXRPUe8pr5HhGB14w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796739959;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xYwAbJWcGb3seSUr3l7WzwLathKEWiVtF1gZpR11G90=;
	b=2jHPMu2yxef+QOi1viRUT48Slw9uw2nVJUgVbtSPWDGQaTHFp4nPPB9CJmXYaDW2H+4ePk
	MTAeZLthteStAxAg==
From: "tip-bot2 for Ian Rogers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/core: Add PERF_EVENT_STATE_ON to fix filtered
 event enabled time
Cc: Peter Zijlstra <peterz@infradead.org>, Ian Rogers <irogers@google.com>,
 Ingo Molnar <mingo@kernel.org>, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To:
 <ed76be2c2d97d398770d742df8028634925da3e4.1796365469.git.irogers@google.com>
References:
 <ed76be2c2d97d398770d742df8028634925da3e4.1796365469.git.irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179673995802.2286038.3811345520499178045.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     9798c6fa273e62edb62e17bff585117e9efa123c
Gitweb:        https://git.kernel.org/tip/9798c6fa273e62edb62e17bff585117e9ef=
a123c
Author:        Ian Rogers <irogers@google.com>
AuthorDate:    Thu, 03 Dec 2026 22:27:46 -08:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 15:14:40 +01:00

perf/core: Add PERF_EVENT_STATE_ON to fix filtered event enabled time

Perf events that are filtered out during sched_in (via pmu->filter() on
hybrid/heterogeneous systems, or event_filter_match() for task+CPU and
cgroup events) remain unscheduled while the context is active. Because
enabled events previously rested in PERF_EVENT_STATE_INACTIVE, context
time accrued into total_time_enabled even when the event could not be
scheduled on the current CPU or PMU, while total_time_running did not
increase. Tools assume total_time_enabled > total_time_running implies
counter multiplexing and scale counts by enabled / running, producing
severely inaccurate counts:
https://lore.kernel.org/lkml/20250627192417.1157736-13-irogers@google.com/

For example:
- A task+CPU event opened on 1 CPU of a 128-CPU system accrues enabled
  time whenever the task runs on the other 127 CPUs, potentially scaling
  the count 128x.
- On hybrid systems, unpinned task events accrue enabled time while the
  task runs on a different core type, causing bogus multiplexing scaling
  (such as the 28.05% / 96.79% scaling on cpu_atom and cpu_core seen in
  commit d9db9c8db56c ("perf test: Fix perf stat --bpf-counters on
  hybrid machines"), which caused count mismatches until
  commit b02027776ac5 ("perf tests: Fix flakiness in BPF counters test
  on hybrid systems") pinned the workload to a single CPU) and
  preventing perf stat from accurately merging common hybrid events
  across core types.

Enabled time has accrued for any state > PERF_EVENT_STATE_OFF since the
original event state machine, so this isn't a regression from a
particular commit; hybrid and big.LITTLE PMU support just made the
problem far more visible in practice.

Introduce PERF_EVENT_STATE_ON (0) for events that are enabled and not
scheduled, reserving PERF_EVENT_STATE_INACTIVE (1) for flexible events
that matched filters during merge_sched_in() but failed to go onto the
PMU due to insufficient counters or exclusivity constraints:

- total_time_enabled only accrues in PERF_EVENT_STATE_INACTIVE and
  PERF_EVENT_STATE_ACTIVE; filtered-out events stay in
  PERF_EVENT_STATE_ON and accrue neither enabled nor running time.
- During sched_in, merge_sched_in() is the only place moving events from
  ON to {ERROR, INACTIVE}: pinned groups that fail to schedule enter ERROR,
  while flexible groups that fail move (with their enabled siblings) to
  INACTIVE via group_set_inactive(), which replaces
  group_update_userpage(), and are placed on epc->flexible_active
  behind the ACTIVE groups. event_sched_in() and partial group rollback
  in group_sched_in() return events to ON.
- event_sched_out() and group_sched_out() handle INACTIVE events by
  moving them back to ON without calling pmu->del() or adjusting
  active_oncpu/nr_freq, so context switch and rotation reset INACTIVE
  groups via the existing flexible_active walk.
- Enabling a sibling whose group leader is INACTIVE moves it straight to
  INACTIVE in __perf_event_enable() so it accrues enabled time with the
  group.
- perf_promote_sibling_to_leader() adds promoted ACTIVE siblings to the
  head and INACTIVE siblings to the tail of flexible_active so
  ctx_event_to_rotate() keeps picking an ACTIVE group first.
- perf_event_read() serializes on ctx->lock for both ON and INACTIVE
  events.

Suggested-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Ian Rogers <irogers@google.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Link: https://patch.msgid.link/ed76be2c2d97d398770d742df8028634925da3e4.17963=
65469.git.irogers@google.com
---
 include/linux/perf_event.h |  63 +++++++++-----
 kernel/events/core.c       | 165 +++++++++++++++++++++---------------
 2 files changed, 140 insertions(+), 88 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348e..9da3809 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -639,28 +639,48 @@ struct perf_addr_filter_range {
 /*
  * The normal states are:
  *
- *            ACTIVE    --.
- *               ^        |
- *               |        |
- *       sched_{in,out}() |
- *               |        |
- *               v        |
- *      ,---> INACTIVE  --+ <-.
- *      |                 |   |
- *      |                {dis,en}able()
- *   sched_in()           |   |
- *      |       OFF    <--' --+
- *      |                     |
- *      `--->  ERROR    ------'
+ *                 OFF <----disable()---.
+ *                  |         |         |
+ *    .----------enable()     |         |
+ *    |             |  .------'         |
+ *    |             v /                 |
+ *  ERROR           ON <----------.     |
+ *    ^             |             |     |
+ *    |         sched_in()  sched_out() |
+ *    |             |             |     |
+ *    +-(no space)--+             |     |
+ *    |             |             |     |
+ *    v             v             |     |
+ *  INACTIVE      ACTIVE          |     |
+ *    |             |             |     |
+ *    '-------------+-------------+-----'
  *
  * That is:
  *
- * sched_in:       INACTIVE          -> {ACTIVE,ERROR}
- * sched_out:      ACTIVE            -> INACTIVE
- * disable:        {ACTIVE,INACTIVE} -> OFF
- * enable:         {OFF,ERROR}       -> INACTIVE
+ * sched_in:       ON                   -> {ERROR,INACTIVE,ACTIVE}
+ * sched_out:      {INACTIVE,ACTIVE}    -> ON
+ * disable:        {ON,INACTIVE,ACTIVE} -> OFF
+ * enable:         {OFF,ERROR}          -> ON
  *
- * Where {OFF,ERROR} are disabled states.
+ * Where {ON,INACTIVE,ACTIVE} are enabled states and {OFF,ERROR} are disabled
+ * states.
+ *
+ * ON differs from INACTIVE as enabled time only increases for INACTIVE and
+ * ACTIVE events, running time only increases for ACTIVE events. A filter,
+ * such as the task, cgroup, CPU, or PMU an event should be scheduled on, can
+ * cause an event during sched_in to remain in the ON state, while lack of
+ * counters or exclusivity constraints move pinned events to ERROR and
+ * flexible events to INACTIVE.
+ *
+ * Additional special-case transitions not shown above:
+ *
+ *  - sched_out() with pending_disable moves {INACTIVE,ACTIVE} directly to O=
FF;
+ *
+ *  - enable() of a group sibling whose leader is INACTIVE moves it directly
+ *    to INACTIVE;
+ *
+ *  - detaching a group sibling that requires a group leader (such as
+ *    aux_output or PERF_EV_CAP_SIBLING) disables it into ERROR.
  *
  * Then we have the {EXIT,REVOKED,DEAD} states which are various shades of
  * defunct events:
@@ -682,9 +702,10 @@ enum perf_event_state {
 	PERF_EVENT_STATE_REVOKED	=3D -4, /* pmu gone, must not touch */
 	PERF_EVENT_STATE_EXIT		=3D -3, /* task died, still inherit */
 	PERF_EVENT_STATE_ERROR		=3D -2, /* scheduling error, can enable */
-	PERF_EVENT_STATE_OFF		=3D -1,
-	PERF_EVENT_STATE_INACTIVE	=3D  0,
-	PERF_EVENT_STATE_ACTIVE		=3D  1,
+	PERF_EVENT_STATE_OFF		=3D -1, /* regular disabled event */
+	PERF_EVENT_STATE_ON		=3D  0, /* enabled but not scheduled */
+	PERF_EVENT_STATE_INACTIVE	=3D  1, /* not scheduled due to lack of counters =
*/
+	PERF_EVENT_STATE_ACTIVE		=3D  2, /* scheduled and counting */
 };
=20
 struct file;
diff --git a/kernel/events/core.c b/kernel/events/core.c
index b905343..7a517bf 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -2031,7 +2031,7 @@ list_add_event(struct perf_event *event, struct perf_ev=
ent_context *ctx)
 static inline void perf_event__state_init(struct perf_event *event)
 {
 	event->state =3D event->attr.disabled ? PERF_EVENT_STATE_OFF :
-					      PERF_EVENT_STATE_INACTIVE;
+					      PERF_EVENT_STATE_ON;
 }
=20
 static int __perf_event_read_size(u64 read_format, int nr_siblings)
@@ -2381,6 +2381,8 @@ static void perf_promote_sibling_to_leader(struct perf_=
event *sibling,
 		add_event_to_groups(sibling, ctx);
=20
 		if (sibling->state =3D=3D PERF_EVENT_STATE_ACTIVE)
+			list_add(&sibling->active_list, get_event_list(sibling));
+		else if (sibling->state =3D=3D PERF_EVENT_STATE_INACTIVE)
 			list_add_tail(&sibling->active_list, get_event_list(sibling));
 	}
=20
@@ -2481,14 +2483,15 @@ event_sched_out(struct perf_event *event, struct perf=
_event_context *ctx)
 {
 	struct perf_event_pmu_context *epc =3D event->pmu_ctx;
 	struct perf_cpu_pmu_context *cpc =3D this_cpc(epc->pmu);
-	enum perf_event_state state =3D PERF_EVENT_STATE_INACTIVE;
+	enum perf_event_state state =3D PERF_EVENT_STATE_ON;
+	bool active =3D (event->state =3D=3D PERF_EVENT_STATE_ACTIVE);
=20
 	// XXX cpc serialization, probably per-cpu IRQ disabled
=20
 	WARN_ON_ONCE(event->ctx !=3D ctx);
 	lockdep_assert_held(&ctx->lock);
=20
-	if (event->state !=3D PERF_EVENT_STATE_ACTIVE)
+	if (event->state < PERF_EVENT_STATE_INACTIVE)
 		return;
=20
 	/*
@@ -2498,10 +2501,11 @@ event_sched_out(struct perf_event *event, struct perf=
_event_context *ctx)
 	 */
 	list_del_init(&event->active_list);
=20
-	perf_pmu_disable(event->pmu);
-
-	event->pmu->del(event, 0);
-	event->oncpu =3D -1;
+	if (active) {
+		perf_pmu_disable(event->pmu);
+		event->pmu->del(event, 0);
+		event->oncpu =3D -1;
+	}
=20
 	if (event->pending_disable) {
 		event->pending_disable =3D 0;
@@ -2511,16 +2515,23 @@ event_sched_out(struct perf_event *event, struct perf=
_event_context *ctx)
=20
 	perf_event_set_state(event, state);
=20
-	if (!is_software_event(event))
-		cpc->active_oncpu--;
-	if (is_event_in_freq_mode(event)) {
-		ctx->nr_freq--;
-		epc->nr_freq--;
-	}
-	if (event->attr.exclusive || !cpc->active_oncpu)
-		cpc->exclusive =3D 0;
+	if (active) {
+		if (!is_software_event(event))
+			cpc->active_oncpu--;
+		if (is_event_in_freq_mode(event)) {
+			ctx->nr_freq--;
+			epc->nr_freq--;
+		}
+		if (event->attr.exclusive || !cpc->active_oncpu)
+			cpc->exclusive =3D 0;
=20
-	perf_pmu_enable(event->pmu);
+		perf_pmu_enable(event->pmu);
+	} else if (refcount_read(&event->mmap_count)) {
+		/*
+		 * active events get this through ->del().
+		 */
+		perf_event_update_userpage(event);
+	}
 }
=20
 static void
@@ -2528,7 +2539,7 @@ group_sched_out(struct perf_event *group_event, struct =
perf_event_context *ctx)
 {
 	struct perf_event *event;
=20
-	if (group_event->state !=3D PERF_EVENT_STATE_ACTIVE)
+	if (group_event->state < PERF_EVENT_STATE_INACTIVE)
 		return;
=20
 	perf_assert_pmu_disabled(group_event->pmu_ctx->pmu);
@@ -2710,7 +2721,7 @@ static void __perf_event_disable(struct perf_event *eve=
nt,
 				 struct perf_event_context *ctx,
 				 void *info)
 {
-	if (event->state < PERF_EVENT_STATE_INACTIVE)
+	if (event->state < PERF_EVENT_STATE_ON)
 		return;
=20
 	perf_pmu_disable(event->pmu_ctx->pmu);
@@ -2724,8 +2735,7 @@ static void __perf_event_disable(struct perf_event *eve=
nt,
 		group_sched_out(event, ctx);
=20
 	/*
-	 * But only mark the leader OFF; the siblings will remain
-	 * INACTIVE.
+	 * But only mark the leader OFF; the siblings will remain ON.
 	 */
 	__event_disable(event, ctx, PERF_EVENT_STATE_OFF);
=20
@@ -2867,7 +2877,7 @@ event_sched_in(struct perf_event *event, struct perf_ev=
ent_context *ctx)
 	perf_log_itrace_start(event);
=20
 	if (event->pmu->add(event, PERF_EF_START)) {
-		perf_event_set_state(event, PERF_EVENT_STATE_INACTIVE);
+		perf_event_set_state(event, PERF_EVENT_STATE_ON);
 		event->oncpu =3D -1;
 		ret =3D -EAGAIN;
 		goto out;
@@ -2894,7 +2904,7 @@ group_sched_in(struct perf_event *group_event, struct p=
erf_event_context *ctx)
 	struct perf_event *event, *partial_group =3D NULL;
 	struct pmu *pmu =3D group_event->pmu_ctx->pmu;
=20
-	if (group_event->state =3D=3D PERF_EVENT_STATE_OFF)
+	if (group_event->state <=3D PERF_EVENT_STATE_OFF)
 		return 0;
=20
 	pmu->start_txn(pmu, PERF_PMU_TXN_ADD);
@@ -3258,6 +3268,8 @@ again:
 	raw_spin_unlock_irq(&ctx->lock);
 }
=20
+static inline void event_set_inactive(struct perf_event *event);
+
 /*
  * Cross CPU call to enable a performance event
  */
@@ -3269,13 +3281,13 @@ static void __perf_event_enable(struct perf_event *ev=
ent,
 	struct perf_event *leader =3D event->group_leader;
 	struct perf_event_context *task_ctx;
=20
-	if (event->state >=3D PERF_EVENT_STATE_INACTIVE ||
+	if (event->state >=3D PERF_EVENT_STATE_ON ||
 	    event->state <=3D PERF_EVENT_STATE_ERROR)
 		return;
=20
 	ctx_time_freeze(cpuctx, ctx);
=20
-	perf_event_set_state(event, PERF_EVENT_STATE_INACTIVE);
+	perf_event_set_state(event, PERF_EVENT_STATE_ON);
 	perf_cgroup_event_enable(event, ctx);
=20
 	if (!ctx->is_active)
@@ -3286,10 +3298,19 @@ static void __perf_event_enable(struct perf_event *ev=
ent,
=20
 	/*
 	 * If the event is in a group and isn't the group leader,
-	 * then don't put it on unless the group is on.
-	 */
-	if (leader !=3D event && leader->state !=3D PERF_EVENT_STATE_ACTIVE)
+	 * then don't put it on unless the group is on. If the leader
+	 * is INACTIVE (waiting for counters), match its state so the
+	 * sibling accrues enabled time with the group.
+	 */
+	if (leader !=3D event && leader->state !=3D PERF_EVENT_STATE_ACTIVE) {
+		if (leader->state =3D=3D PERF_EVENT_STATE_INACTIVE) {
+			/* Avoid PMU interrupts nesting the userpage update. */
+			perf_pmu_disable(event->pmu_ctx->pmu);
+			event_set_inactive(event);
+			perf_pmu_enable(event->pmu_ctx->pmu);
+		}
 		return;
+	}
=20
 	task_ctx =3D cpuctx->task_ctx;
 	if (ctx->task)
@@ -3312,7 +3333,7 @@ static void _perf_event_enable(struct perf_event *event)
 	struct perf_event_context *ctx =3D event->ctx;
=20
 	raw_spin_lock_irq(&ctx->lock);
-	if (event->state >=3D PERF_EVENT_STATE_INACTIVE ||
+	if (event->state >=3D PERF_EVENT_STATE_ON ||
 	    event->state <  PERF_EVENT_STATE_ERROR) {
 out:
 		raw_spin_unlock_irq(&ctx->lock);
@@ -4115,26 +4136,27 @@ static noinline int visit_groups_merge(struct perf_ev=
ent_context *ctx,
  *
  * IOW, we must not miss EVENT_TIME edges.
  */
-static inline bool event_update_userpage(struct perf_event *event)
+static inline void event_set_inactive(struct perf_event *event)
 {
+	perf_event_set_state(event, PERF_EVENT_STATE_INACTIVE);
+
 	if (likely(!refcount_read(&event->mmap_count)))
-		return false;
+		return;
=20
-	perf_event_update_time(event);
 	perf_event_update_userpage(event);
-
-	return true;
 }
=20
-static inline void group_update_userpage(struct perf_event *group_event)
+static inline void group_set_inactive(struct perf_event *group_event)
 {
 	struct perf_event *event;
=20
-	if (!event_update_userpage(group_event))
-		return;
+	event_set_inactive(group_event);
+	for_each_sibling_event(event, group_event) {
+		if (event->state <=3D PERF_EVENT_STATE_OFF)
+			continue;
=20
-	for_each_sibling_event(event, group_event)
-		event_update_userpage(event);
+		event_set_inactive(event);
+	}
 }
=20
 struct merge_sched_data {
@@ -4162,29 +4184,38 @@ static int merge_sched_in(struct perf_event *event, v=
oid *data)
 	    !(msd->event_type & EVENT_GUEST))
 		return 0;
=20
-	if (group_can_go_on(event, msd->can_add_hw)) {
-		if (!group_sched_in(event, ctx))
-			list_add_tail(&event->active_list, get_event_list(event));
+	if (group_can_go_on(event, msd->can_add_hw) &&
+	    !group_sched_in(event, ctx)) {
+		list_add_tail(&event->active_list, get_event_list(event));
+		return 0;
 	}
=20
-	if (event->state =3D=3D PERF_EVENT_STATE_INACTIVE) {
-		msd->can_add_hw =3D 0;
-		if (event->attr.pinned) {
-			perf_cgroup_event_disable(event, ctx);
-			perf_event_set_state(event, PERF_EVENT_STATE_ERROR);
+	/*
+	 * Partial group rollback in group_sched_in() may have consumed
+	 * pending_disable and moved the event to OFF.
+	 */
+	if (event->state <=3D PERF_EVENT_STATE_OFF)
+		return 0;
=20
-			if (*perf_event_fasync(event))
-				event->pending_kill =3D POLL_ERR;
+	msd->can_add_hw =3D 0;
+	if (event->attr.pinned) {
+		perf_cgroup_event_disable(event, ctx);
+		perf_event_set_state(event, PERF_EVENT_STATE_ERROR);
=20
-			event->pending_wakeup =3D 1;
-			irq_work_queue(&event->pending_irq);
-		} else {
-			struct perf_cpu_pmu_context *cpc =3D this_cpc(event->pmu_ctx->pmu);
+		if (*perf_event_fasync(event))
+			event->pending_kill =3D POLL_ERR;
=20
-			event->pmu_ctx->rotate_necessary =3D 1;
-			perf_mux_hrtimer_restart(cpc);
-			group_update_userpage(event);
-		}
+		event->pending_wakeup =3D 1;
+		irq_work_queue(&event->pending_irq);
+	} else {
+		struct perf_cpu_pmu_context *cpc =3D this_cpc(event->pmu_ctx->pmu);
+
+		event->pmu_ctx->rotate_necessary =3D 1;
+		perf_mux_hrtimer_restart(cpc);
+
+		group_set_inactive(event);
+		list_add_tail(&event->active_list,
+			      &event->pmu_ctx->flexible_active);
 	}
=20
 	return 0;
@@ -4710,10 +4741,10 @@ static int event_enable_on_exec(struct perf_event *ev=
ent,
 		return 0;
=20
 	event->attr.enable_on_exec =3D 0;
-	if (event->state >=3D PERF_EVENT_STATE_INACTIVE)
+	if (event->state >=3D PERF_EVENT_STATE_ON)
 		return 0;
=20
-	perf_event_set_state(event, PERF_EVENT_STATE_INACTIVE);
+	perf_event_set_state(event, PERF_EVENT_STATE_ON);
=20
 	return 1;
 }
@@ -5040,13 +5071,13 @@ again:
 		preempt_enable();
 		ret =3D data.ret;
=20
-	} else if (state =3D=3D PERF_EVENT_STATE_INACTIVE) {
+	} else if (state >=3D PERF_EVENT_STATE_ON) {
 		struct perf_event_context *ctx =3D event->ctx;
 		unsigned long flags;
=20
 		raw_spin_lock_irqsave(&ctx->lock, flags);
-		state =3D event->state;
-		if (state !=3D PERF_EVENT_STATE_INACTIVE) {
+		if (event->state !=3D state) {
+			state =3D event->state;
 			raw_spin_unlock_irqrestore(&ctx->lock, flags);
 			goto again;
 		}
@@ -9169,7 +9200,7 @@ perf_iterate_ctx(struct perf_event_context *ctx,
=20
 	list_for_each_entry_rcu(event, &ctx->event_list, event_entry) {
 		if (!all) {
-			if (event->state < PERF_EVENT_STATE_INACTIVE)
+			if (event->state < PERF_EVENT_STATE_ON)
 				continue;
 			if (!event_filter_match(event))
 				continue;
@@ -9193,7 +9224,7 @@ static void perf_iterate_sb_cpu(perf_iterate_f output, =
void *data)
 		if (!smp_load_acquire(&event->ctx))
 			continue;
=20
-		if (event->state < PERF_EVENT_STATE_INACTIVE)
+		if (event->state < PERF_EVENT_STATE_ON)
 			continue;
 		if (!event_filter_match(event))
 			continue;
@@ -13593,7 +13624,7 @@ perf_event_alloc(struct perf_event_attr *attr, int cp=
u,
 	event->ns		=3D get_pid_ns(task_active_pid_ns(current));
 	event->id		=3D atomic64_inc_return(&perf_event_id);
=20
-	event->state		=3D PERF_EVENT_STATE_INACTIVE;
+	event->state		=3D PERF_EVENT_STATE_ON;
=20
 	if (parent_event)
 		event->event_caps =3D parent_event->event_caps;
@@ -14639,7 +14670,7 @@ static void __perf_pmu_install_event(struct pmu *pmu,
 	event->pmu_ctx =3D epc;
=20
 	if (event->state >=3D PERF_EVENT_STATE_OFF)
-		event->state =3D PERF_EVENT_STATE_INACTIVE;
+		event->state =3D PERF_EVENT_STATE_ON;
 	perf_install_in_context(ctx, event, cpu);
=20
 	/*
@@ -15077,8 +15108,8 @@ inherit_event(struct perf_event *parent_event,
 	 * not its attr.disabled bit.  We hold the parent's mutex,
 	 * so we won't race with perf_event_{en, dis}able_family.
 	 */
-	if (parent_state >=3D PERF_EVENT_STATE_INACTIVE)
-		child_event->state =3D PERF_EVENT_STATE_INACTIVE;
+	if (parent_state >=3D PERF_EVENT_STATE_ON)
+		child_event->state =3D PERF_EVENT_STATE_ON;
 	else
 		child_event->state =3D PERF_EVENT_STATE_OFF;
=20
