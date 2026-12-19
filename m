Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797659598;
	b=PV3h58BtKQ2sFYxz6e+yRWUGOVQ9rHmCIOm8YA8439FSaZH6DM6xaFUzKef9kOcRjGZ9
	 3ro4TdSEI8WnSKB/PFmfR9sAAYRw3Ia0qbO3xis4X8Zb46I0LiY95Hl60eHqE1FGjU8mT
	 UglYYu0WW9f9o1Cc2jMsgYqLZj1ze0PfGgYxrSB30YuMGbf/U/ztCKYgzqOOeFqY6UINC
	 aldqo81fYmLGOXqabihh8ir4z6INo0pr79q/VzbcRsgdeUKIxJoKj1o8JLgivU3o9p6dT
	 RCYHHK91TY6jTJU3b7mBtSoEzn2u+n00wtkNGVo9Z92XFZAAF6/jOCxvV8BPZ7IBJYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797659598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B6vksyKEINaYWLkkStlLcRgBWaPla3+Pqukd/7P6oXQ=;
	b=fV3kQVa0/ZuP0f2D0O1bC++I1VlHZ5kcPjMf09A0msLdhtvYLyfafOSJx77nuqXwB61k
	 tHmBHs8Sy8uDOpKPepYIK8WK21QQF5BtGiukLWeyL3IuTqGoGTlSZBNfdzvRkQvv38Anc
	 lyQu00ed6DhDjvLBrveXGuanp1aZuOc0TAwstCjuNRaNdk5Iiwy+qfENp5LyO73Sy0rR7
	 lBDsG6UjGK/r82IwRvtaB6uDfPGsfCUkZ++ZY7303r0YwK/mKe9gDeC2cmDrsw5fc0+VJ
	 dAsZNy9xZo+uWYtKvM2O9Uwp3+lpTiEGv0PdC89nP9DLs0muCl5LTJwMqskXezsC8Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=heapracer.io;
	spf=pass smtp.mailfrom=heapracer.io;
	dkim=pass header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sBdPuNYQ;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955F2606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 955F2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=heapracer.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heapracer.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sBdPuNYQ
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c7a39365bso23487585a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=heapracer-io.20260707.gappssmtp.com; s=20260707; t=1797659596; x=1798264396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6vksyKEINaYWLkkStlLcRgBWaPla3+Pqukd/7P6oXQ=;
        b=sBdPuNYQ7z/jBZjUr4kIAddrYOsQrjKlyOjzQgfzeaf9SXwYUnOGjPoeE2i8y3IjqP
         T9G84BdxySvV+Il82Rx1YwpKZF3IYD55DbyySFTM8iQH8hTQmudG5edSyd6uRsC6iHW+
         8ZaIJh9mSuzwRBsvuvA6PohKWp4TnFAh23LrVyuRRXy5XhUujINd1anYh51BByp1DgxA
         8iwAJwyXN3UJDd5PInlhwmJK92+SwCTaEXPxo7rKfn8AzrFEHBsZI3j9lXEM2cyR84VN
         xwAs9J029AbBJAHp76oZAs4Vror+P3NKe4kVjEFjpXTr/M9bIuDpRCjBDNw6actuLOWO
         Sd0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797659596; x=1798264396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B6vksyKEINaYWLkkStlLcRgBWaPla3+Pqukd/7P6oXQ=;
        b=yoeJxMUrsHHBBytCJYXU4gz2g6xrpZJtBssdwLHDKSwIS4KNiZPH21dbhzzVazPxEO
         CU5VdVqykK+3Zs9GubUGhER8wATB4a1qb1HNQuuU7SWRG2izvaIF/adE4Do09C6Y4kKH
         Pqb1kVpKLQoFY8+srjfW0jqTuSZqGqS4AQrZuNqW+sQqSJM+ridxI4qBVmz+Kz2ovg7K
         U/6GEwFc9IMIiH3S+EkSl7k679nFNY0fzouQklhgJHNCepHhduKeNDA5MhNf3CVaOdbt
         LAv0iMGEgROvCmi+2nWJyH26iQ1EBvHnoN4LGpFHKUshrFY78S5eNSya9WJARzb3Bg7P
         hsUQ==
X-Forwarded-Encrypted: i=1; AL+hErEozUFeR45hvO2l8XfvHVFEUDgPM7y7YKFg3q7Sfu6CkLPDNhDhGPsFofUv0QJZX7oRXDktTb49CcLZqX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOF8lAPbAfMHjhNhxJDYCXC1nlq13aBkPcMW4/UlltkATZh8O7
	vSehIk9B8lWLnJ3Kv5Z3bxrsGWaBmQvcuMdV+ic/Pdebe8PbAdeEfBJaKHEc1Edrnjjx
X-Gm-Gg: AZFdTZcSPYmDxCQpVXw0OFREZqIbm6vVYk2ztGnmTgrUNT7uc/FATr3fPx9/lTV+3aJ
	iFsrz7IpBTlG8xCyyG4XjRNaRLQKL/jV2DwKQE7bY8qjr+mZ6OzCUetSK4TG/MFiu2b6Q+UdmTt
	KsIDwblcvcyjzYScTm7NP/smI9SRJwbZT57jTXbgQTe7ckOpdLeLiViBq2/0YZEEx/JF6kj2WKo
	Uy5Ty46lTDq2X//rMa+nOIzg29cDPkKauBUZG/3hL2hkEblraH0EWTbKVV4pxeJgXLTRDVpLsZ/
	6+NWN4hOzxxrBl1yjk+zLPHlD1drPhufnsnmPr1w9856YpXkeF7nKLRfAlPormTzdqRlEuQRF11
	gVdc4xDeb94/k+wgE2TAfB+q+ywRqo3TtfB+4nzEVX8B2TvOjXKNs8/3ZGUImIpQABm7+lDlHWq
	1AlrV1yKNcYHHvhRyKRU+KTUT96hqyoeIpYFv8PzzxWIR0uuAfh2bmfJfNydoGgm7gh8KESJDkV
	SjBa7id1DNPxmi2QgXePLMcLDWUdPCDqTnjNQIHk9mDmcKqtfKC06fj7me4Guj5XXYJ9+3+uITD
	uJ5+GewIV/MB9TpNJI42s8alqvhFWTd+
X-Received: by 2002:a05:620a:a8cf:10b0:94c:9c7c:ab5c with SMTP id af79cd13be357-951e158cfa3mr126452385a.6.1797659596370;
        Fri, 18 Dec 2026 21:53:16 -0800 (PST)
Received: from heapracer.io ([152.232.133.162])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm59941885a.26.2026.12.18.21.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:53:16 -0800 (PST)
From: Xin Yi Hsu <xy@heapracer.io>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] perf/core: Prevent swevent hrtimer cross-CPU overflow
Date: Sat, 19 Dec 2026 05:53:15 +0000
Message-ID: <20261219055315.1446722-1-xy@heapracer.io>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219050608.88375-1-xy@heapracer.io>
References: <20261219050608.88375-1-xy@heapracer.io>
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

Two issues in the software-event hrtimer path allow
perf_swevent_hrtimer() to invoke perf_event_overflow() on a foreign CPU
after a task migrates:

1. perf_swevent_cancel_hrtimer() skips hrtimer_try_to_cancel() whenever
   hwc->interrupts == MAX_INTERRUPTS. When a sibling event throttles the
   perf group (perf_event_throttle() sets hwc->interrupts to
   MAX_INTERRUPTS before calling event->pmu->stop()), the clock event's
   pinned hrtimer is not cancelled on stop or on subsequent
   event_sched_out() -> event->pmu->del(), leaving it armed on the old
   CPU after the task migrates.

2. perf_swevent_hrtimer() checks event->state and PERF_HES_STOPPED, but
   does not verify that the event is still scheduled on the current CPU
   (READ_ONCE(event->oncpu) != smp_processor_id()). If the embedded
   hwc->hrtimer callback fires or is already executing on the old CPU
   while the task migrates to another CPU and event_sched_in()
   unthrottles the event and clears PERF_HES_STOPPED, the callback on the
   old CPU passes the guard and calls perf_event_overflow() while
   event->ctx->task is already running on the new CPU.

Since commit 34dc983cc162 ("perf: Fix sigtrap vs fast-switch"),
__perf_event_overflow() queues event->pending_task onto event->ctx->task
before incrementing event->refcount and event->ctx->nr_no_switch_fast.
That ordering relies on perf_event_overflow() running on the CPU that
owns the context, so task_work_run() cannot execute until the current IRQ
handler returns. When perf_swevent_hrtimer() runs on a foreign CPU,
task_work_add(event->ctx->task, ...) wakes the CPU running the task,
which can execute perf_pending_task() -> put_event(event) before
__perf_event_overflow() calls atomic_long_inc_not_zero(&event->refcount).
This drops the open file descriptor's sole reference (1 -> 0) and frees
the live perf_event via RCU while it remains installed in ctx and
referenced by the open fd, causing a slab-use-after-free.

Fix both defects without introducing lock or NMI deadlocks on throttle:

- Keep the hwc->interrupts != MAX_INTERRUPTS guard in
  perf_swevent_cancel_hrtimer() so throttling from NMI context (hardware
  PMU sibling) or while holding base->cpu_base->lock (tracepoint/kprobe
  sibling such as timer:hrtimer_start or timer:hrtimer_cancel) never
  calls hrtimer_try_to_cancel(). Instead, call hrtimer_try_to_cancel()
  for sampling events in cpu_clock_event_del() and task_clock_event_del(),
  which are only called from event_sched_out() under ctx->lock (never in
  NMI or under cpu_base->lock). When the timer was already cancelled in
  stop(), hrtimer_try_to_cancel() returns via its lockless
  !hrtimer_active() fast path; when throttled, it cancels the armed
  hrtimer on the local CPU before migration.

- In perf_swevent_hrtimer(), load event->state with READ_ONCE(), order it
  with smp_rmb() (matching smp_wmb() in event_sched_in()), and return
  HRTIMER_NORESTART if READ_ONCE(event->oncpu) != smp_processor_id() or
  READ_ONCE(event->hw.state) & PERF_HES_STOPPED. Pair these READ_ONCE()
  loads with WRITE_ONCE() updates to event->oncpu in event_sched_out()
  and the event_sched_in() error path, and to event->hw.state in
  {cpu,task}_clock_event_{start,stop}().

This issue was discovered by an AI-assisted code review agent and
validated on an unmodified v7.4-rc7 (c562ba94045a) KASAN kernel in QEMU
without kernel modifications or error injection. A standalone reproducer
was shared privately with the maintainers. v2 was verified against the
reproducer on a rebuilt v7.4-rc7 KASAN kernel; kernel selftests were not
run.

Fixes: bc4394e5e79c ("perf: Fix the throttle error of some clock events")
Fixes: 34dc983cc162 ("perf: Fix sigtrap vs fast-switch")
Cc: stable@vger.kernel.org
Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
---
Changes in v2 (addressing Sashiko AI review feedback):
- Keep the hwc->interrupts != MAX_INTERRUPTS guard in
  perf_swevent_cancel_hrtimer() to avoid NMI self-deadlock (hardware PMU
  sibling throttle) and recursive base->cpu_base->lock deadlock
  (tracepoint/kprobe sibling throttle); cancel throttled sampling
  hrtimers only in cpu_clock_event_del() / task_clock_event_del().
- Pair READ_ONCE() loads in perf_swevent_hrtimer() with WRITE_ONCE()
  stores to event->hw.state and event->oncpu, and add smp_rmb() matching
  event_sched_in()'s smp_wmb().
- Fix the first Fixes: trailer to cite bc4394e5e79c ("perf: Fix the
  throttle error of some clock events") instead of eb3182ef0405.

 kernel/events/core.c | 43 +++++++++++++++++++++++++++++--------------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df6..561e7128049f 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -2526,7 +2526,7 @@ event_sched_out(struct perf_event *event
 	perf_pmu_disable(event->pmu);
 
 	event->pmu->del(event, 0);
-	event->oncpu = -1;
+	WRITE_ONCE(event->oncpu, -1);
 
 	if (event->pending_disable) {
 		event->pending_disable = 0;
@@ -2893,7 +2893,7 @@ event_sched_in(struct perf_event *event,
 
 	if (event->pmu->add(event, PERF_EF_START)) {
 		perf_event_set_state(event, PERF_EVENT_STATE_INACTIVE);
-		event->oncpu = -1;
+		WRITE_ONCE(event->oncpu, -1);
 		ret = -EAGAIN;
 		goto out;
 	}
@@ -12482,8 +12482,19 @@ static enum hrtimer_restart perf_swevent
 
 	event = container_of(hrtimer, struct perf_event, hw.hrtimer);
 
-	if (event->state != PERF_EVENT_STATE_ACTIVE ||
-	    event->hw.state & PERF_HES_STOPPED)
+	if (READ_ONCE(event->state) != PERF_EVENT_STATE_ACTIVE)
+		return HRTIMER_NORESTART;
+
+	/*
+	 * Orders the ->state and ->oncpu loads such that if we see
+	 * ACTIVE we must also see the right ->oncpu.
+	 *
+	 * Matches the smp_wmb() from event_sched_in().
+	 */
+	smp_rmb();
+
+	if (READ_ONCE(event->oncpu) != smp_processor_id() ||
+	    READ_ONCE(event->hw.state) & PERF_HES_STOPPED)
 		return HRTIMER_NORESTART;
 
 	event->pmu->read(event);
@@ -12530,13 +12541,13 @@ static void perf_swevent_cancel_hrtimer(
 
 	/*
 	 * Careful: this function can be triggered in the hrtimer handler,
-	 * for cpu-clock events, so hrtimer_cancel() would cause a
-	 * deadlock.
+	 * from NMI context (when a hardware sibling throttles the group),
+	 * or from a tracepoint/kprobe sibling while cpu_base->lock is held.
 	 *
-	 * So use hrtimer_try_to_cancel() to try to stop the hrtimer,
-	 * and the cpu-clock handler also sets the PERF_HES_STOPPED flag,
-	 * which guarantees that perf_swevent_hrtimer() will stop the
-	 * hrtimer once it sees the PERF_HES_STOPPED flag.
+	 * Use hrtimer_try_to_cancel() only when not throttled; on throttle
+	 * (hwc->interrupts == MAX_INTERRUPTS), PERF_HES_STOPPED stops
+	 * perf_swevent_hrtimer() and ->del() cancels any armed hrtimer on
+	 * sched-out.
 	 */
 	if (is_sampling_event(event) && (hwc->interrupts != MAX_INTERRUPTS)) {
 		ktime_t remaining = hrtimer_get_remaining(&hwc->hrtimer);
@@ -12592,14 +12603,14 @@ static void cpu_clock_event_update(struc
 
 static void cpu_clock_event_start(struct perf_event *event, int flags)
 {
-	event->hw.state = 0;
+	WRITE_ONCE(event->hw.state, 0);
 	local64_set(&event->hw.prev_count, local_clock());
 	perf_swevent_start_hrtimer(event);
 }
 
 static void cpu_clock_event_stop(struct perf_event *event, int flags)
 {
-	event->hw.state = PERF_HES_STOPPED;
+	WRITE_ONCE(event->hw.state, PERF_HES_STOPPED);
 	perf_swevent_cancel_hrtimer(event);
 	if (flags & PERF_EF_UPDATE)
 		cpu_clock_event_update(event);
@@ -12617,6 +12628,8 @@ static int cpu_clock_event_add(struct pe
 static void cpu_clock_event_del(struct perf_event *event, int flags)
 {
 	cpu_clock_event_stop(event, PERF_EF_UPDATE);
+	if (is_sampling_event(event))
+		hrtimer_try_to_cancel(&event->hw.hrtimer);
 }
 
 static void cpu_clock_event_read(struct perf_event *event)
@@ -12673,14 +12686,14 @@ static void task_clock_event_update(stru
 
 static void task_clock_event_start(struct perf_event *event, int flags)
 {
-	event->hw.state = 0;
+	WRITE_ONCE(event->hw.state, 0);
 	local64_set(&event->hw.prev_count, event->ctx->time.time);
 	perf_swevent_start_hrtimer(event);
 }
 
 static void task_clock_event_stop(struct perf_event *event, int flags)
 {
-	event->hw.state = PERF_HES_STOPPED;
+	WRITE_ONCE(event->hw.state, PERF_HES_STOPPED);
 	perf_swevent_cancel_hrtimer(event);
 	if (flags & PERF_EF_UPDATE)
 		task_clock_event_update(event, event->ctx->time.time);
@@ -12698,6 +12711,8 @@ static int task_clock_event_add(struct p
 static void task_clock_event_del(struct perf_event *event, int flags)
 {
 	task_clock_event_stop(event, PERF_EF_UPDATE);
+	if (is_sampling_event(event))
+		hrtimer_try_to_cancel(&event->hw.hrtimer);
 }
 
 static void task_clock_event_read(struct perf_event *event)
