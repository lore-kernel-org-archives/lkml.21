Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656771;
	b=ItcFzGIB48os9qjyOmF4blYDP9CptDdBBlzJb62dx/jEANABo5catirMZ7gIe6MeKxsB
	 3XaEUZf/G6hAX3d5MOrNtzEHO1qD1xanfjxAvUrsCP7gUMEvGxu7xtoqPGog4a6Q+g+3S
	 AKDvKpAQFO+weYYR/ogPF70fIUlFooG7gcaAP/E7CMKBzh+IpgMZyb226aZHq/y8PyaU5
	 d+QvoP4anTxSqjUuIjtXptN/oWGMcaFa/sJ3b/06xOltAvDGHzA8TiaPMCTvv1aT+bPb2
	 ozxxcp42JPYp9Mkb4dxA1NfqlVpU5B1EmU6RN93LS8EXej2hCCUcO1YvsZVWj190h7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o7N0IttR84BCvCP/EjkbL/E4C1ofFN3ZBZKmHfY0Otw=;
	b=Nrk+6vSHiLdHG0nUurU4O96S47J5XAPz28PAO1D0j4K1A6986TmFBWqfHQWhVpdSQqBF
	 zaBipJWXzoLEQdGsDcUahi6QAzuwP48IrxycwvDcZNxkjOSuWgi+A9vEA8lVLnFBciZ/e
	 +fnFaEe9UBhe2R3fEN7lc2L7YvXA256tqKz3Kc2jiAJDUUB3ygFAf2445jX6GJubtBVe/
	 YGmgWmsnq5pTZEsDfLuSBZu0yoDlNZ8iT6YPrhUTnz36AQ77R11iaQuvt+CzAa53qjnKo
	 yilx9DcO1WE4pGN3cNiS59UFBQoJigPG1LIjICb8FZurl5i4QhsN0QFRdMf/eMu3yTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=heapracer.io;
	spf=pass smtp.mailfrom=heapracer.io;
	dkim=pass header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hxbsS5B+;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A57B606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A57B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=heapracer.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heapracer.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hxbsS5B+
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-949935f5542so27994485a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=heapracer-io.20260707.gappssmtp.com; s=20260707; t=1797656770; x=1798261570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o7N0IttR84BCvCP/EjkbL/E4C1ofFN3ZBZKmHfY0Otw=;
        b=hxbsS5B+T1ZqPfx9vlgnmecTL5las+lesmnT6HsIVUKUN1NtQzxaTOQspY5GY77TUP
         tLAzeY308fDgSzlAWWOS2zbzIm3rPaSF4YLcVIuJ1DCasZfxKmbb1FU5x/Oa670c4dCO
         xXKVqwtiVEKHBjUPOaHeTEHFwNdZie9bhUx1/Z4gpHMUj0VLCSaRTfU1eI6gjqlrH0ca
         EktkIa/XW40NUynJNQRnPJQLkss46/WCTnzkq740f0NJBdsAKiWltIRkGpjy61YqQa1+
         QWADL6vdDOPZpowWncNEYrsSvnQe+Ku2xg8YzeRC8SA1yKD1GExQunHWQDSo2mdq7KXZ
         dj/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797656770; x=1798261570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o7N0IttR84BCvCP/EjkbL/E4C1ofFN3ZBZKmHfY0Otw=;
        b=0k9Y0T8vU1DG2C+E3+Cf4vccPPpjndGDk9eD3pcBHS4ypD1sy2SWIJ2oQ/lDsOnfAi
         R8f9aL/BfLFIYkvgkndgwg/IqKdR7VjM24ErT56nQYk88KGV3mfLHE+alagPSeTWlNe/
         i0BmpBiT22ye8ODtwVnh8m9Tpvu+t0m5yY59EYoS4pXurdhkLURxMtNnz4sH6R3I0U9X
         xkM5OA8qhuQhTn3nWdKWMnx5vXQ7ZpCicVUbauBU2HkJ6ysljQTAoQGD51oDpcG/txO3
         0a94jClOvW1zVemfI3f0esSbscRI+Jc6kWt3BGXXsCf1CQ6dY3fsqaO3F6WvVp8xxc6k
         W6wQ==
X-Forwarded-Encrypted: i=1; AL+hErFU2MvnHlz71zNrqqpXpNkTAmctc+b+7NyZndbi++7GIGzxg6bn+Fg4Jb/NPDThQRCewwIpAUcqKNYWTy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVkcfIhb3JDYXahY00h7dZhJH6DpEUEpl6uKEq8GGAFrPdZDgS
	nBTUVjrNl8vQ1yVcH/oIsMRqC7NNFKXG8QVV/k0IV8nHqID4b8GhCt3mpssF4+S9vfGY
X-Gm-Gg: AZFdTZfX9MuQzGLneZDPyM6ItzTTmmlh8R3jgREAI9eiN+H6OMmmYdg9SisFBAd1hbl
	yNTys4bFpQrLaC1sGEH4Q7w/v/xTkOGiZMoUudE9zTZrtKYUX3SiUcE7szUAKEP4eTeg+DdgPcV
	hxit+lAS6KVecHiYM8gqeXviTvxXgj6re8yPFoNdXxVbcVCxZOmjH636QFX1hKGzEACi9mjfDBU
	XhD5hOVWppodb56a/+t/BhrX8SMySMd3O1doKVi9LdbzpiWK6ybu6Nad5ilbPIoq3SmuJ6LMS2p
	LPj5lHAZMr0Yb7pAhM2yyMPESP7GkRBacETwfzSI3TpVyeg9SvoUp8NFK5zIQExw/aXWxcHW4FG
	jqFt5lVsv4t+ix7Dc+GNIX+DgeZGwOfCPFYmE0hEZbe8ZRLeg0k42i8ih9k+1qBS7lWrL1ClHfO
	fXqqGDW1f6VhzS5arAEKTMCzbMQFeIF21fu6A1+ThskOWeKemCeF4rpj9icugQt1PvJCB0ccLBm
	CGECXFDjVO2sXTdceNbteQd5c1/fQW08d7dNDWyD0GgNKkNH4LErmAlgJx2ytLqJTfZgetIaZsk
	g1zTCNyxb/4XUyefXfkOMnWpO6pr+gd3
X-Received: by 2002:a05:620a:230c:20b0:949:6e6a:e85c with SMTP id af79cd13be357-951de57cf90mr120280885a.4.1797656769934;
        Fri, 18 Dec 2026 21:06:09 -0800 (PST)
Received: from heapracer.io ([152.232.133.162])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f6b37sm53613485a.25.2026.12.18.21.06.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:06:09 -0800 (PST)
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
Subject: [PATCH] perf/core: Prevent swevent hrtimer cross-CPU overflow
Date: Sat, 19 Dec 2026 05:06:08 +0000
Message-ID: <20261219050608.88375-1-xy@heapracer.io>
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

Two issues in the software-event hrtimer path allow
perf_swevent_hrtimer() to invoke perf_event_overflow() on a foreign CPU
after a task migrates:

1. perf_swevent_cancel_hrtimer() skips hrtimer_try_to_cancel() whenever
   hwc->interrupts == MAX_INTERRUPTS. When a sibling event throttles the
   perf group (perf_event_throttle() sets hwc->interrupts to
   MAX_INTERRUPTS before calling event->pmu->stop()), the leader's pinned
   hrtimer is never cancelled on stop or sched-out and remains armed on
   the old CPU.

2. perf_swevent_hrtimer() checks event->state and PERF_HES_STOPPED, but
   does not verify that the event is still scheduled on the current CPU
   (READ_ONCE(event->oncpu) != smp_processor_id()). If the single
   embedded hwc->hrtimer callback fires or is already executing on the
   old CPU while the task migrates to another CPU and event_sched_in()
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

Fix both defects in the swevent hrtimer path:

- In perf_swevent_cancel_hrtimer(), always invoke hrtimer_try_to_cancel()
  for sampling events even when throttled (hwc->interrupts ==
  MAX_INTERRUPTS). Commit eb3182ef0405 ("perf/core: Fix system hang
  caused by cpu-clock usage") already replaced hrtimer_cancel() with
  non-deadlocking hrtimer_try_to_cancel(), so skipping cancellation when
  throttled is no longer needed to avoid self-deadlock (keep the
  MAX_INTERRUPTS guard only around saving period_left).

- In perf_swevent_hrtimer(), return HRTIMER_NORESTART if
  READ_ONCE(event->oncpu) != smp_processor_id(), and use READ_ONCE() for
  event->state and event->hw.state. Because migration necessarily runs
  event_sched_out() (setting oncpu = -1) on the old CPU before
  event_sched_in() on the new CPU, a callback executing on the old CPU
  always observes oncpu != smp_processor_id() and aborts before calling
  perf_event_overflow(). Once overflow is restored to same-CPU execution
  with hardirqs disabled, __perf_event_overflow() is serialized with
  perf_pending_task() and event teardown.

This issue was discovered by an AI-assisted code review agent and
validated on an unmodified v7.4-rc7 (c562ba94045a) KASAN kernel in QEMU
without kernel modifications or error injection. A standalone reproducer
is available and shared separately in private with the maintainers. The
fix was verified against the reproducer on a rebuilt v7.4-rc7 KASAN
kernel; kernel selftests were not run.

Fixes: eb3182ef0405 ("perf/core: Fix system hang caused by cpu-clock usage")
Fixes: 34dc983cc162 ("perf: Fix sigtrap vs fast-switch")
Cc: stable@vger.kernel.org
Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
---
 kernel/events/core.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df6..08081907960e 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12482,8 +12482,9 @@
 
 	event = container_of(hrtimer, struct perf_event, hw.hrtimer);
 
-	if (event->state != PERF_EVENT_STATE_ACTIVE ||
-	    event->hw.state & PERF_HES_STOPPED)
+	if (READ_ONCE(event->state) != PERF_EVENT_STATE_ACTIVE ||
+	    READ_ONCE(event->hw.state) & PERF_HES_STOPPED ||
+	    READ_ONCE(event->oncpu) != smp_processor_id())
 		return HRTIMER_NORESTART;
 
 	event->pmu->read(event);
@@ -12538,10 +12539,12 @@
 	 * which guarantees that perf_swevent_hrtimer() will stop the
 	 * hrtimer once it sees the PERF_HES_STOPPED flag.
 	 */
-	if (is_sampling_event(event) && (hwc->interrupts != MAX_INTERRUPTS)) {
-		ktime_t remaining = hrtimer_get_remaining(&hwc->hrtimer);
-		local64_set(&hwc->period_left, ktime_to_ns(remaining));
+	if (is_sampling_event(event)) {
+		if (hwc->interrupts != MAX_INTERRUPTS) {
+			ktime_t remaining = hrtimer_get_remaining(&hwc->hrtimer);
 
+			local64_set(&hwc->period_left, ktime_to_ns(remaining));
+		}
 		hrtimer_try_to_cancel(&hwc->hrtimer);
 	}
 }
