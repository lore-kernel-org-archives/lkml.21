Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082245;
	b=dvlRFh3D6Hlfm+J3lmvYi29d96gxTBu/zweUW3JhCv2rfZ60B8fFYTOeVRVzi9GlDfkB
	 I+S0voOenNpLvLZTOYES1NSsXgPvLUpQf6WD8Sp8GwzHB4t2vcACWmM8BtTVUyaHAl3E6
	 JDloZT87/154XnCt/uWM2PE2kaQPT/zBPaNIX7uWvUVoifCflqvQ8Tk26yZhALGeAjNDk
	 /0DhI4vI/0izLAa+KUfINX8y7ytSEtTn3ROg+fsRnulapwAVRacsTX8HByMlGAQ9zJlA+
	 XLwtPI+VrDaa+M+5w1asg7UUkG17zz3ywAVvxw5to5PYel7ofBJqUNS1tiSsA2znQtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RTQyLMzeMYfXLfZIdq/Tczb45T8H8bZa55oeyq6mV4g=;
	b=hDLIdl7LKKCdBypBql4xZlVAoTxIOrIc0WX6Vbj/IBNNvU5pPL7s7WlpwG306C7FuHfL
	 IEWl0lwxJAaKqKqfOFL7Z0GaACEOJ8Arv2gy+JOT+J2enKTx3SMsHUztPtO5Nl5eWe0U2
	 Riyp1KwGU+ZXYqxI1cf8vengH4jgiGxoYJdBF7jYXReZ8Fj0SjyojY3PY6END/GDTeDAL
	 1m9wz79dEPGxXVxxyvVJFAQ6pDkGVkwdD5XqMIfgfpv1i4+dItuhdZOm8X7YoYndVq2Jk
	 3WUz7BoSm42EWp8uigDoYxL3o1QNupX0VH75p+wicKI2h3N/W8rAbpYMMtaOSQ8dFeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hV9Rtv+T;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD03606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD03606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hV9Rtv+T
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so2160501eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798082244; x=1798687044; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTQyLMzeMYfXLfZIdq/Tczb45T8H8bZa55oeyq6mV4g=;
        b=hV9Rtv+T0c3VpivnkwxdLtHuvou35lbu8FOAeS012yNa7bbQMlKmTu8shV/cZTHP7i
         EAmnv69X6F4nVKCZB738sF3yyQVrUSs465LdRxA9fKmKIF3PQrQxS4CE4s2nfgQKCLI8
         XlI8en3bjBcc7xi1cOQPvqcFsjfQ+AXvgI9jvm193RmVBSUNK/M7lJVCwG38cs/UeC76
         xCf3JgKUXaa673dlVkOkVx/HQA/3tXGkwsnZ23OL8d5b0cp3O+xWR/b7I885cR629Clv
         Ay+ulfvDTshGWw5cwPkyMLbEvx+ylC9VQJbtjks/e0eSx0zzDd9ZFI3VT2HPLQIVyO14
         G/sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798082244; x=1798687044;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RTQyLMzeMYfXLfZIdq/Tczb45T8H8bZa55oeyq6mV4g=;
        b=Fmiby4L1q0MBa22LtMIAvs8yZx+9zeIpOdjkDh1wjfCfptsJaLhtd5IPI2sCXATI8k
         rPqxNrwSpL239rJdK8qnixZpf8bZfot60HBRdCtFm1iQ8J6PjMme3SRhPT17RyF+nna3
         lK75u+5ZC3jRuPcq+/brB4dpEDEpizdARN1W0nr4kLoIVbvG+KIORwxC9S80JW2KFsQ0
         jMc3MNGnxUMvXKt1lzHVVhxpaDEfBdxGVlwPJ6X9POBrQg6NOO33mda6u+50ZXcLvaXH
         aKh+ZGvB62Te6VKOgz2xcHwlngwQTRmZ5eUDA+Mq0h/+DyGLIzLQBeqKHEFsD/EmTu0t
         kxKg==
X-Forwarded-Encrypted: i=1; AL+hErFwMLQ5haoQ1/g+2nQG67/pfk+s/tLifUyV0Qel56EiMjlzg63lH403lx66mMJHB4TRL1kp/REThcNtXIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEimlpY4DT0TxvoJw7WjmWTsBc1Wg3BUgc4fw9sV+LR+BncZVLV
	t5koNBaEifWMmuQAoMhmp4+m3FmuTchtQ4qvFQDJ8DbN9Jn6pEP1ZAI0
X-Gm-Gg: AZFdTZeap6CJTTDkj0fyElB2toZHRETrQovDWj4QmSiZJoxekPWGdMwNSVfMv6zLLxE
	3nnQX+3YaCPLzwTLaJkMbGR3y/v4E9T5GBvCbgPcC3QZej2CDy0dR0/Fw6qo6qBejgeW3xeLKec
	ODYO4Epfe0VM+zizY8d8uD1qJOGaPIFRohPybwn2k+rIluHV16qe0Doe/b972fm+nFdOqfYEuKA
	cusJVztvza9sOHahzRlw1KlKLQlclIDsev8/XO0gxlRmlkvz1dflE7/rpI2eFb+jO3jU4LJsXlp
	0ce6mdZfvjVnUbuDV0zANhlGWnH35izL9/1GoveL7jVJIBe4dGJI0xowCH8mgLZiyV8fxuaF/fM
	spdO8nwFJmIdFDNJrlvLiEzCec7Rn0ni2CVfZown/Twj0uXwQc3DjXi056MRf5Xi4eGq+y6f6lC
	VYZ+kCZ+uxvKLZoJKIU9lxFq4Fh4pYs3itVcf3X/RrALyujrg8vcf0Q7E0U8oUqDy1iQpheefdR
	ol+HcgWDkbhrDtYY/YgievVk8z+pVzdbRFCA1lMllD8ewi/nSlJPt5N28zYaGltEgBGu6btINV1
	6UV3DSSTFMiWgc4IJx6KB+S+h+to4Th6uTvQOu4BJtEpm09AgXvdgUNrpZv8fDHmauehZ/t9JLS
	txbWfSNdprCXGuYWpMyBhSIE=
X-Received: by 2002:a05:7300:50a:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38b27918350mr10438665eec.30.1798082243522;
        Wed, 23 Dec 2026 19:17:23 -0800 (PST)
Received: from [169.254.88.66] (172-235-44-97.ip.linodeusercontent.com. [172.235.44.97])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm14846383eec.29.2026.12.23.19.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:17:23 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, syzbot+ef889e7199356cfa917c@syzkaller.appspotmail.com, linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] perf/core: Cancel swevent hrtimer on PERF_EF_UPDATE stops
Date: Thu, 24 Dec 2026 11:17:00 +0800
Message-ID: <179808222081.19732.17745762154649520677@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit bc4394e5e79c ("perf: Fix the throttle error of some clock events")
skipped hrtimer cancellation in perf_swevent_cancel_hrtimer() whenever
hwc->interrupts == MAX_INTERRUPTS to avoid deadlocking on hrtimer_cancel()
from the hrtimer handler.

However, perf_event_throttle_group() sets hwc->interrupts = MAX_INTERRUPTS
on every event in the group, including siblings whose hrtimers are still
queued, and hwc->interrupts remains MAX_INTERRUPTS through
event_sched_out(). Those sibling timers are never cancelled before the
task migrates to another CPU. On the new CPU, event_sched_in() unthrottles
the event, clears PERF_HES_STOPPED, and calls perf_swevent_start_hrtimer()
while the stale hrtimer fires perf_swevent_hrtimer() on the old CPU.
hrtimer_start() then re-enqueues the timer before perf_swevent_hrtimer()
calls hrtimer_forward_now(), triggering WARN_ON(timer->is_queued) in
hrtimer_forward().

At the same time, overflow-driven stops (perf_event_throttle() and the
event_limit path in __perf_event_overflow(), both passing flags == 0)
cannot safely acquire hrtimer_cpu_base::lock: they can execute inside the
hrtimer handler itself, in NMI context when a hardware sibling throttles a
mixed group, or inside timer:hrtimer_* tracepoints while
hrtimer_cpu_base::lock is already held.

Move perf_swevent_cancel_hrtimer() under PERF_EF_UPDATE in
cpu_clock_event_stop() and task_clock_event_stop() and drop the
hwc->interrupts != MAX_INTERRUPTS check. Overflow stops set
PERF_HES_STOPPED so perf_swevent_hrtimer() stops on its own if it fires on
the same CPU, while PERF_EF_UPDATE callers (event_sched_out() -> del() and
_perf_event_period()) always run outside overflow, NMI, and hrtimer-lock
contexts and cancel any remaining armed timer before CPU migration.

Also check hrtimer_try_to_cancel() before calling hrtimer_get_remaining()
so already-inactive timers take the lockless !hrtimer_active() fast path
without taking hrtimer_cpu_base::lock, reading ktime_get(), or overwriting
hwc->period_left.

Fixes: bc4394e5e79c ("perf: Fix the throttle error of some clock events")
Reported-by: syzbot+ef889e7199356cfa917c@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b287650.17e21be8.380889.01f6.GAE@google.com/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
Changes in v2:
- Move perf_swevent_cancel_hrtimer() under PERF_EF_UPDATE in
  cpu_clock_event_stop() and task_clock_event_stop() instead of gating
  on !in_nmi(), avoiding self-deadlock on hrtimer_cpu_base::lock if a
  timer:hrtimer_* tracepoint throttles a grouped clock sibling.
- Call hrtimer_try_to_cancel() before hrtimer_get_remaining() so
  already-inactive timers take the lockless fast path.

Note: Antigravity/Gemini assisted with root-cause analysis, addressing
the Sashiko review findings, reproducing the warning in QEMU x86_64 SMP,
writing the fix and changelog, and running the verification tests.

 kernel/events/core.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 466f76ba5..ce390759b 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12537,20 +12537,18 @@ static void perf_swevent_cancel_hrtimer(struct perf_event *event)
 	struct hw_perf_event *hwc = &event->hw;
 
 	/*
-	 * Careful: this function can be triggered in the hrtimer handler,
-	 * for cpu-clock events, so hrtimer_cancel() would cause a
-	 * deadlock.
-	 *
-	 * So use hrtimer_try_to_cancel() to try to stop the hrtimer,
-	 * and the cpu-clock handler also sets the PERF_HES_STOPPED flag,
-	 * which guarantees that perf_swevent_hrtimer() will stop the
-	 * hrtimer once it sees the PERF_HES_STOPPED flag.
-	 */
-	if (is_sampling_event(event) && (hwc->interrupts != MAX_INTERRUPTS)) {
+	 * Use hrtimer_try_to_cancel() and only read the remaining time when
+	 * a queued timer was actually removed. Callers only invoke this on
+	 * PERF_EF_UPDATE paths (outside overflow/NMI/hrtimer-lock contexts),
+	 * while overflow stops rely on PERF_HES_STOPPED so the callback
+	 * stops on its own until event_sched_out() cancels any armed timer
+	 * before CPU migration.
+	 */
+	if (is_sampling_event(event) &&
+	    hrtimer_try_to_cancel(&hwc->hrtimer) > 0) {
 		ktime_t remaining = hrtimer_get_remaining(&hwc->hrtimer);
-		local64_set(&hwc->period_left, ktime_to_ns(remaining));
 
-		hrtimer_try_to_cancel(&hwc->hrtimer);
+		local64_set(&hwc->period_left, ktime_to_ns(remaining));
 	}
 }
 
@@ -12608,9 +12606,10 @@ static void cpu_clock_event_start(struct perf_event *event, int flags)
 static void cpu_clock_event_stop(struct perf_event *event, int flags)
 {
 	event->hw.state = PERF_HES_STOPPED;
-	perf_swevent_cancel_hrtimer(event);
-	if (flags & PERF_EF_UPDATE)
+	if (flags & PERF_EF_UPDATE) {
+		perf_swevent_cancel_hrtimer(event);
 		cpu_clock_event_update(event);
+	}
 }
 
 static int cpu_clock_event_add(struct perf_event *event, int flags)
@@ -12689,9 +12688,10 @@ static void task_clock_event_start(struct perf_event *event, int flags)
 static void task_clock_event_stop(struct perf_event *event, int flags)
 {
 	event->hw.state = PERF_HES_STOPPED;
-	perf_swevent_cancel_hrtimer(event);
-	if (flags & PERF_EF_UPDATE)
+	if (flags & PERF_EF_UPDATE) {
+		perf_swevent_cancel_hrtimer(event);
 		task_clock_event_update(event, event->ctx->time.time);
+	}
 }
 
 static int task_clock_event_add(struct perf_event *event, int flags)

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

