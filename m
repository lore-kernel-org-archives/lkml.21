Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397083;
	b=PKb/1rzh52u+l+4NMIS4TUSraV053Ucac82gKpsWTVBCmHk18m8BjKjFm11RNc4ix2TO
	 0JpgGh0feNqkS0ZwSjyZw82FVCMRl32m2JOUyVYynmckqWA1TO8BHkOS4vqEVevky8pV+
	 iAawdPDIEdWtrFc/zlbLEL05pQ/8r84MOEzEIwlxWIiA/FkCB/TrzcQDys2T2Usf5ljhN
	 tNWoxyK0Z1u2mfdUYcEciR+8vf/9EM3K8FeXvgN5vyfXeNpQlkr3MBHcpfGZEx3IFb2hg
	 a4GFxkib8xNRf/0cDIUB1s1HI0XLpOg5Hv4rGygysOUXpIdw8c/CJMGgC53Ia2lGK7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ltwPfuHst5AAdBks51+Kq1pEDQyoCcX03dYc0H/Cdbc=;
	b=Ll1602dlYMmD23u4ozkOmumz0uJnIp97jd9IKHkMTOW1nW1zXNFmLQUbyD1esatrYxhb
	 Qpg68hvsj0zI7E5vi4yqEifNHkFAbKA7y1WEyCF2hxhpc6RTcOMWzJnfnVkEq9D9rE2lx
	 vAjoxRtpsbyzm5RdSaNPWjLFXqJX/1SZqpx/2Tf9Mtg0PbvU/hEij1gexaInpgBJq+eTB
	 zKJHFGBnn6l4rexkvA2N8R4k3l8sYdXHFPvSts+Xh8Vwjw+o3Kd+j0vwKnFxLXIwSdI4O
	 67qDfjBJmqQxtAm+WaaMyLuBzSFtR0ohJLzQGFGNvuaI2ucRjYvaSAJWjLuJPMZWMpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A+akc9NL;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01194606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01194606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A+akc9NL
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-45e6091d8a1so1197705fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797397081; x=1798001881; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ltwPfuHst5AAdBks51+Kq1pEDQyoCcX03dYc0H/Cdbc=;
        b=A+akc9NL0vevousXAOzCrtdPpG7xlm7/aR+q9Na2PKzLZdYcbvLo+rac6cxiDQYrrg
         ROBgG1dUysdulA+qM+XHVyej87AgkTcJ2yUEKN476aYdktVxsClFkjtyGWH44bqcCxbM
         cy/DF8Pr9NluGVOyd6/eiSKLW7UaBcNevSECBMtxa8KOQVHHZ5YZWhI19i6SgAXwbKIk
         ZQCMgIIA8E6Xzth0B4iQyaSm0QA+KL5bXc66H7YEZV+yZMh5JcKczh/Uq3cNFyAXT+O4
         hjPAXbVchy16UBQI0Wfa9DyhlKt2FBEH+6tUjHVAIkNa0j0VOBZOPZibzdkJcLGckp99
         oicw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397081; x=1798001881;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ltwPfuHst5AAdBks51+Kq1pEDQyoCcX03dYc0H/Cdbc=;
        b=ee5cr8ovcXIOschFKjXjofixFq7w+19y1uKQFJNWymruYbrKT8utK8uyjRihgefPBd
         FPTPVHl/8tuYPPuLFJnjgxe76PCX9giwnEPpBrgijpil00hKV/D2KyVdrih32Ogr0v34
         r9NIIhnx+87Rk+j2IYAIUGfTk278lQhg1srAPWrfwjEB4kw8p8l+N6LEYCrNph/cLusd
         Yylb+sEt4M0P3P7MXyC1QwrnZl1RCgLF4alGoTKULF6XPe2dy3htX7CZc6IUiMU3Vxcf
         37XTNzWWXOCETqxQTC2yL1+WEwW7aP6qYwocLbIBI2kZAPeSLl0RROh9DAay8FUV9Bb3
         M/Bg==
X-Forwarded-Encrypted: i=1; AL+hErGCAavZIIeZHmLB5imkaNTnhhyn59pHHoQykcDK4ctLZeI1hFR8WRSRsbt24sMv1hjD1m91ziuu2XkIiFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYQ4eIHfp8kdgNZTLCKCL73jEMb7YpXJiGeyBaZDum1riSnrng
	W3VcWSkryPeBLiSJUhXXeXS6Y6mqecwy5DoSGexZDqIp6nmMytH4vBfeH64Ioi+m2KqeDI18KZ/
	PwbHU5T36JQ==
X-Received: from oacql20.prod.google.com ([2002:a05:6871:e914:b0:4f3:8144:a13d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:6712:b0:4a7:1d66:1461
 with SMTP id 586e51a60fabf-508c62545f5mr1919394fac.40.1797397080725; Tue, 15
 Dec 2026 20:58:00 -0800 (PST)
Date: Tue, 15 Dec 2026 20:57:47 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216045751.4034164-1-irogers@google.com>
Subject: [PATCH v4 0/4] perf tool_pmu: Add procfs memory, network and
 schedstat events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Falcon <thomas.falcon@intel.com>, 
	Thomas Richter <tmricht@linux.ibm.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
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
  deduplicates sibling threads sharing a Tgid, and handles vanished
  threads via -ESRCH / ignore_missing_thread.
- Patch 2 adds 16 system-wide net_rx_* and net_tx_* events from
  /proc/net/dev, tracking deltas across enable/disable transitions and
  handling mixed CPU-map event groups safely. Per-process and cgroup
  modes are rejected with -EINVAL since /proc/<pid>/net/dev reports
  statistics for the entire network namespace rather than an individual
  process.
- Patch 3 adds 8 per-CPU schedstat_* events from /proc/schedstat,
  tracking per-CPU deltas across enable/disable transitions.
- Patch 4 extends the 'Tool PMU' unit test suite with tests for memory,
  network and schedstat events, and mixed CPU-map tool groups.

Because these events are exposed on tool_pmu with JSON descriptions,
they can be used in metrics, listed via 'perf list', and inspected in
the Python ilist application.

This series was developed and reviewed with assistance from an AI coding
agent (Gemini 3.1 Pro) and reviewed with Sashiko.

v4: Address the Sashiko v3 review findings and switch from global batch
    caches to counter-group reads:
  - Memory events:
    * Replace the global memory caches and batch begin/end hooks with
      counter-group reads (PERF_FORMAT_GROUP + perf_counts__set_loaded())
      so grouped memory events share a single statm or smaps_rollup pass
      per group read and per group disable snapshot with no global state.
    * Drop the wait4() ru_maxrss fallback for memory_rss, as fork() +
      execve() floors ru_maxrss at perf's own pre-exec RSS.
    * Report the mean, rather than the sum, of instantaneous memory
      gauges in perf stat -I --summary.
    * Suppress /proc reads while memory events are disabled (-D,
      --control), capturing a single snapshot on disable.
    * Move the sample_period check into evsel__tool_pmu_open_one() so the
      incremental open unwind test exercises the error path.
    * Only switch from a thread to /proc/<tgid> when the thread-group
      leader still has a live mm.
    * Drop redundant lseek() calls, check procfs__mountpoint() for NULL,
      open procfs files with O_CLOEXEC, and saturate system-wide sums.
  - Network events:
    * Parse all /proc/net/dev columns in one pass and share the snapshot
      across counter-group reads (PERF_FORMAT_GROUP +
      perf_counts__set_loaded()) and group enable/disable transitions.
    * Fold deltas into the accumulated count on each live read so removing
      an interface (e.g. a container veth) can't underflow interval
      counts.
    * Avoid an O(C^2) CPU-map comparison in
      evsel__group_member_cpu_action().
  - Schedstat events:
    * Document the kernel.sched_schedstats=1 requirement of the yield,
      schedule, schedule_idle, wake and wake_local events and warn once
      at open if the sysctl is 0.
    * Validate the /proc/schedstat version header (v15-v17) at open time
      (including initially disabled opens) and fix a line resync bug that
      could skip the next cpuN line.
    * Replace the global snapshot cache with single-pass per-open,
      enable/disable, and read snapshots that pre-load remaining CPUs and
      compatible counter-group siblings via perf_counts__set_loaded().
    * Fold deltas into the accumulated count on each live read so 32-bit
      counter wraparound stays monotonic in long perf stat -I runs.
    * Tolerate hot-unplugged CPUs without poisoning the counts of online
      CPUs, resuming counting when the CPU returns.
  - Add regression tests for counter-group memory/network/schedstat reads
    and enable/disable, --summary averaging, disabled memory groups,
    duration_time mixed groups, interface removal, multi-interval 32-bit
    wraparound, CPU hot-unplug/re-online, malformed schedstat lines and
    unsupported schedstat versions.

v3: https://lore.kernel.org/r/20261214235702.2992429-1-irogers@google.com
  - Rebase onto perf-tools-next (regenerating empty-pmu-events.c for the
    updated jevents.py format).
  - Guard the wait4 rusage fallback with target__none(&target).
  - Return -ESRCH when a task vanishes during open and prune vanished
    threads via evsel__ignore_missing_thread().
  - Address additional Sashiko v2 review findings across the series and
    add regression tests.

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

 tools/perf/builtin-stat.c                     |    8 +
 .../pmu-events/arch/common/common/tool.json   |  300 +++
 tools/perf/pmu-events/empty-pmu-events.c      |  754 +++---
 tools/perf/tests/tool_pmu.c                   | 1418 ++++++++++++
 tools/perf/util/evlist.c                      |   46 +-
 tools/perf/util/evsel.c                       |  103 +-
 tools/perf/util/evsel.h                       |    9 +
 tools/perf/util/pmu.c                         |    4 +-
 tools/perf/util/stat-display.c                |    8 +-
 tools/perf/util/stat.c                        |   13 +-
 tools/perf/util/tool_pmu.c                    | 2031 ++++++++++++++++-
 tools/perf/util/tool_pmu.h                    |   53 +
 12 files changed, 4373 insertions(+), 374 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

