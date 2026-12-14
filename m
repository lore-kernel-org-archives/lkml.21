Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292632;
	b=Fn3CKUxUb+G9A+lyJZ0A8arOEBTbpIYWGmgzckg/2wPsEJC3wRNM+FzGcmtm7ca+q5zR
	 hatwtbvu0vOQJE0+fGslv5IFs5jglHm/l4mPB0LpBPNi9uCqKA0i4vBBhi5Q/fiK9fwdS
	 iSdGqfk4BHZ2kZ+SjitWIx5kjG1mBq7QwnhbuNADyTvoSRpsjsX+GRgtQ+qY19EShEggR
	 vtrVTN0d4gOX8GrNS3sYfQEEZ4QqtxROJlNSe6oXfmx3r828K09V5NUPP57dMzi1aYvZK
	 4vcWujkhBUKylJ9Bujgk0WxkzCRhXwe6s9I+iORI7FqsHDaNAm8I6cVX/O9FqGsxrPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ZGLAqrnrnngvc62Ya7l3phxZTKobt8gVvBEIB+puKBA=;
	b=VK4bofWvm90x4wrnqa0Ga4NbHuDhkaRyp5EESS0UpvkiQqGwgkmTH59lQYBRrHWwgGqI
	 ljGnnpwrZ41NoDpYfRfL5GAvGJIbImY5tIVbI1tf1s35uRU87fTZUOapydrjJh5bWR7C+
	 FAbRNj5PshuaJ4oYf01NgEUxAvLGQBt4sYKHBlWciMX6YSsi/p5O2y2rsGnnqIcryUW6k
	 JYFjwzI2t8SNud0NAAcPvb2KhG6FxC63L1Tm4XRCUaTg9r35bbYO6SdDqhtPihTf9tk9f
	 1AfLOIqdltSSyfGP+5wuluyeSOvK33OByY7Ma5GsNCQeFk39GPE0PvKZPsr6/aFDNmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U8p0X01O;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91BC606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U8p0X01O
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f3fd180b58so2921255ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292631; x=1797897431; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZGLAqrnrnngvc62Ya7l3phxZTKobt8gVvBEIB+puKBA=;
        b=U8p0X01OPRNgb6gDHQe45+CRM1OLhpnqt8lK5lH2U7EfPDss3dCIzLSsGRsNGvkSfH
         GiPOGMJmeyar7tcPvbM2HKIWTZSAIMR50Msv/9UaA0J+OfjfhphJfnArN2yKOMFL4BaK
         YSAG2A4PrBBMZLslkk8de+5Hiw5gDOhu3y66KrrN6wLf17dxn0GLq/SKDlnelpdfbNdi
         0ejYMYht9/gkL5NoOq1pY8rk/DqyrUlQSbFnGZul1gDR2pRImplWzK0oXf82F6imH4xe
         s0IufoudprGGE6ShAfcnKr20dmj5XB3hgdUkiBU8hl126Bw8BeorP8tbyrPEJdOncfIB
         LUZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292631; x=1797897431;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGLAqrnrnngvc62Ya7l3phxZTKobt8gVvBEIB+puKBA=;
        b=AZtKnRcCOiXM/S7dXVVBMehCVq7QYdiWD27lbJs/CsTBM3P4bePilXYXAJgj/DR6qr
         aXj5Hj0yWyO2dhBGIeZdAIjgIi3GVh8LNm/liWLNm8SmtWXrCzYEZpsHnOPnTv3W2aFK
         8WXwBH0n00wPqIh/F4MiqDk2TAc7wqvFQYH2kLsCgGGXxN+trA+QaIs+yopcDjBG4zF1
         TTXsYmBheVjQ736teymviKkrgKgYGt1CFY5SqVVzi/+g04qS65dP0ZG3RmFbkeacIzCT
         B9IA3T5Yk90Odub2alt3SxUOh8Xxxy+VfJonNTHFkFMWduBa+J2Tz5zRry3IXLBx8SKZ
         a71w==
X-Forwarded-Encrypted: i=1; AL+hErHQmxls2ma/9DTuwF16g6A9w2/AsYKAh6URPnQaAnPorRfExyYi6Z5i5P7PRNP6zQywumsMp/FUUnZAeK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEISxLXwcZ2QMV9JTbIuV8mECcDP1C74Dp4OCLLso6jX9wDdS3d
	mYwyhdfIkMZWmubj2VB3OBU2iPADUBReJMdI8fXLlzXjmRBH0wMUZAS94IKkhJ8LAMLJWVv3QeY
	rXYe1WJuV4g==
X-Received: from plev19.prod.google.com ([2002:a17:903:31d3:b0:2eb:337a:cac])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:ccc8:b0:2ed:1b02:f6f2
 with SMTP id d9443c01a7336-2f4a91f553fmr61702965ad.6.1797292630963; Mon, 14
 Dec 2026 15:57:10 -0800 (PST)
Date: Mon, 14 Dec 2026 15:56:57 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214235702.2992429-1-irogers@google.com>
Subject: [PATCH v3 0/4] perf tool_pmu: Add procfs memory, network and
 schedstat events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Falcon <thomas.falcon@intel.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Andi Kleen <ak@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"

Add tool PMU events for memory usage, network activity, and scheduler
runqueue statistics based on procfs data in /proc/<pid>/statm,
/proc/<pid>/smaps_rollup, /proc/net/dev, and /proc/schedstat:

- Patch 1 adds 26 memory_* events (such as memory_rss, memory_pss,
  memory_uss, memory_size, memory_swap) aggregated across processes in
  system-wide mode or read per-process. Per-process mode holds a
  /proc/<pid> directory descriptor and opens statm/smaps_rollup on each
  read (observing post-exec address spaces without PID-reuse races),
  deduplicates sibling threads sharing a Tgid, handles vanished threads
  via -ESRCH / ignore_missing_thread, and falls back to wait4 rusage
  ru_maxrss for memory_rss when a forked workload has already exited.
- Patch 2 adds 16 system-wide net_rx_* and net_tx_* events from
  /proc/net/dev, tracking deltas across enable/disable transitions and
  handling mixed CPU-map event groups safely. Per-process and cgroup
  modes are rejected with -EINVAL since /proc/<pid>/net/dev reports
  statistics for the entire network namespace rather than an individual
  process.
- Patch 3 adds 8 per-CPU schedstat_* events from /proc/schedstat,
  tracking per-CPU deltas across enable/disable transitions.
- Patch 4 extends the 'Tool PMU' unit test suite with tests for memory
  events (including multi-threaded Tgid deduplication and vanished-thread
  handling), network events, schedstat events, and mixed CPU-map tool
  groups.

Because these events are exposed on tool_pmu with JSON descriptions,
they can be used in metrics, listed via 'perf list', and inspected in
the Python ilist application.

This series was developed and reviewed with assistance from an AI coding
agent (Gemini 3.1 Pro) and reviewed with Sashiko.

v3:
  - Rebase onto perf-tools-next (regenerating empty-pmu-events.c for the
    updated jevents.py format; note commit 0228a8013de2 ("perf stat:
    Start tool events when enable_on_exec is used") also addresses the v2
    Sashiko review comment regarding grouped tool events with
    enable_on_exec).
  - Guard the wait4 rusage fallback in read_single_counter() with
    target__none(&target) so a bounding workload's rusage is never
    substituted for an exited -p/-t target (Sashiko v2 review).
  - Return -ESRCH (instead of -ENOENT/-EINVAL) when a task vanishes
    during open_memory_pid_dir() / read_pid_tgid() and invoke
    evsel__ignore_missing_thread() in evsel__tool_pmu_open() so
    --per-thread and multi-threaded -p runs prune vanished threads
    instead of skipping the memory counter (Sashiko v2 review).
  - Add vanished-thread (-ESRCH and ignore_missing_thread) regression
    tests in tools/perf/tests/tool_pmu.c.
  - Address additional Sashiko review findings across the series:
    * Use WNOHANG in reap_workload() when child_pid == -1 (after
      skip_signal()), bound update_fds() per-evsel by xyarray__max_x(),
      retry -EMFILE with rlimit__increase_nofile() in
      evsel__tool_pmu_open(), open /proc/<tgid> with O(1) hash-set Tgid
      deduplication in open_memory_pid_dir(), route memory_rss through
      O(1) /proc/<pid>/statm, and batch single-pass statm/smaps_rollup
      reads across read_tool_counters() using a dynamically-sized per-PID
      hash cache and race-safe pre-I/O timestamps.
    * Mark group leaders disabled early in create_perf_stat_counter() for
      grouped tool members (avoiding hybrid/high-CPU open-order races),
      toggle orphaned tool members directly in evlist__enable()/disable()
      if their group leader failed to open, enable/disable non-overlapping
      member CPUs in evsel__group_member_cpu_action() for partially
      overlapping groups, and distinguish EOF from 0xff bytes in
      /proc/net/dev parsing.
    * Open a single /proc/schedstat FD per event with lock-serialized
      single-pass per-CPU caching (geometric buffer reuse, offline-CPU
      cache hits, and phase-aware invalidation avoiding duplicate-evsel
      thrashing), and handle 32-bit/unsigned-long wraparound on schedstat
      counters.
    * Harden unit tests (pipe ownership & EINTR retries, smaps_rollup
      availability guard and uss <= pss check) and add regression tests
      for 0xff interface bytes, 32-bit schedstat wraparound, single-FD
      schedstat open, duplicate schedstat evsels, partially overlapping
      tool groups, and orphaned tool group members.

v2: https://lore.kernel.org/lkml/20261113233739.3626499-1-irogers@google.com/
  - Rebase onto perf-tools-next (adapting to reads_only_on_cpu_idx0 and
    tool_pmu enable/disable support).
  - Restrict net_* events to system-wide mode (-EINVAL on per-process or
    cgroup open) and report deltas over the enabled interval rather than
    cumulative boot totals (Namhyung Kim).
  - Fix unpadded /proc/net/dev column parsing after ':' and fix memory
    unit scaling and statm field offsets.
  - Open /proc/<pid> with O_DIRECTORY for per-process memory_* events so
    post-exec mm_struct changes are observed, deduplicate threads sharing
    a Tgid, and refine the wait4 ru_maxrss fallback for memory_rss.
  - Handle non-leader attr.disabled and mismatched CPU maps when single-
    CPU and per-CPU tool events are grouped.
  - Add per-CPU schedstat_* tool PMU events and 'Tool PMU' unit tests.

v1: https://lore.kernel.org/linux-perf-users/20260104011738.475680-1-irogers@google.com/

Ian Rogers (4):
  perf tool_pmu: Add memory events
  perf tool_pmu: Add network events
  perf tool_pmu: Add schedstat events
  perf test tool_pmu: Add memory, network and schedstat tests

 tools/perf/builtin-stat.c                          |   92 +-
 tools/perf/pmu-events/arch/common/common/tool.json |  300 ++++
 tools/perf/pmu-events/empty-pmu-events.c           |  754 ++++++----
 tools/perf/tests/tool_pmu.c                        | 1003 ++++++++++++++
 tools/perf/util/evlist.c                           |   46 +-
 tools/perf/util/evsel.c                            |   93 +-
 tools/perf/util/evsel.h                            |    4 +
 tools/perf/util/pmu.c                              |    4 +-
 tools/perf/util/stat-display.c                     |    8 +-
 tools/perf/util/tool_pmu.c                         | 1441 +++++++++++++++++++-
 tools/perf/util/tool_pmu.h                         |   54 +
 11 files changed, 3400 insertions(+), 399 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

