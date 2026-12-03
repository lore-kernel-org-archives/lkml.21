Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334751;
	b=jRtZi3EWohu2S3FnBf8HqD+i8O3oylSg1ATtvSP4D7cuk83hG3LGw0zgNuLt9RO50HNq
	 ngsRTH+FVV1j3mktIHLtuh2rPiAzoYeyzXzTviA7aAKLo9GFy3fGgeu3sGrQo+VXUlkZP
	 1wmdCfSGQWeq2xrTm/AMFsPm9A7WrL2W3orNEz1MOIiBUVLm5DHhovcukPGdEioMYztUO
	 b52Dr13v7LgsKEMTv9+dSw+msEqCJFbk38ZixkSltCqQynCv61ZvR6BmYupf2fTosQo7m
	 7THMI9Vr82EaT1W3EeSLzBrqyslk3bdiabPKkiMeFI0btna91EcQWivmUZbJICmdluw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FacDyyYoqzS6p3VmhiY/agauWJ9u/jFQVuQS4LBOCnc=;
	b=DpAue8SjObZH8MBbWj/WDVLBI1Fu5MyxyaHPSkuqIqpKws8WgfY+JOBnAlno0GeHRvNf
	 dkNVrskDgzXlvy0i5Q1GwvAkA+eM0Rplv6BOXYkQZaqLoEREQYei7OMGpYpKHnckfrHza
	 GZxuSWUmj0aWq2Q7CSa+98eq9gLt6Qc9aSUgupyI51ZP5d6tPzqCBABcziSwAkdAqKJY0
	 ZnC9H7q5y4BlBwc61D4CoAPCjkaROm7h6KRlW3L58FacgDVWHp71GR8RSe/3rpuMI8XIC
	 3qhpVamWH1OvQVPsaH7UqHiTQFPASHRyT4R1Fi2Ubv3xFY0jrNZkOQ/mEXiR2PmORLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gksakHfT;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C98E606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C98E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gksakHfT
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso419524eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796334749; x=1796939549; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FacDyyYoqzS6p3VmhiY/agauWJ9u/jFQVuQS4LBOCnc=;
        b=gksakHfTqWiABDtfri2qhmWLSLWqmwcJn6wAON+6AQFMfhI/qU585OKk7UQo3xRSgu
         1VVOMPHPcOVxum6por8Xbsr9LqCDrlXFTogk0oNhybP4YZ+1dIthsC4kcSY/lsG+Fyq3
         aGbf4VidPisuA5qozA644LDRXukoomkRWlqlt5nbgiEgOIopT3JSVMNqD+fywU9y3oKV
         Rn/obwrC07WI/+y8D4PPkGYBrKyKXSmCrtFfkPu3SqgJjKVtpXLq7ejhyHP8nogGqxZU
         Q3oltMvXUwof4OGbK+a6NYgGp/BM7uogbkeaGhw+uxptUaLE4SCgWyMStYqPP6wwuQbs
         HDIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334749; x=1796939549;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FacDyyYoqzS6p3VmhiY/agauWJ9u/jFQVuQS4LBOCnc=;
        b=kPDU+16EbNiX3pBcZylxDROQjoT79Qs9uQzMK7nM4npyLCMteQQJ1jQ2FWaO8af/vX
         Ik37AxDO1CR/u5VhQ243pAVMJKM69OvhJHjMlX4EgOpn2qLHqUmgDrLF4CHMZDdmp7iU
         Y/CfM5ARjyyV8Go8tL7HabWVkqJ9+nElF3sF4Jj/qT42LhFbClynhVtM7OiuM+vbMQ+W
         Z9J/GXNJ6LzeWUYWA1iyneYXoN7ZZxFG0NWobuFR+1iulzxFGTwdoP+4Vx7Vv1EnkPVC
         Go2lvh0oMrgKBjdN56dK5lbtH/ktRL0wEruftE+PHX7I1v11lBn5Uv1X/noL4d+mw8Db
         V6Rg==
X-Forwarded-Encrypted: i=1; AL+hErEkZNLN6eU42PPJrE78hsMFzQ5muR8i05Dc8Exfzs3vSVJCR6deJQMGIop5c2XewB06R91S4fedlxZf0X0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XXjW9Q+38N54ad5vRu350JWoOR5dhqSaWksDP/Tj/qU4FWpar
	H2VSzbMtrtCw2FgXynrK3ZYY3Vywy067m3LzSj6CbcSE4xZRj9ac6HiXaSSs8LQ386K/mJqcPem
	ta8kBfKJ/Bg==
X-Received: from dycjx24.prod.google.com ([2002:a05:7300:fd18:b0:36a:17c6:6824])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:41d3:20b0:387:2e08:8085
 with SMTP id 5a478bee46e88-387521f255bmr106875eec.31.1796334748989; Thu, 03
 Dec 2026 13:52:28 -0800 (PST)
Date: Thu,  3 Dec 2026 13:52:09 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203215222.1392035-1-irogers@google.com>
Subject: [PATCH v2 00/13] perf fixes: off-cpu, stat, tool PMU, bperf, and
 bpf-filter fixes
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: Athira Rajeev <atrajeev@linux.ibm.com>, TAKANO Mitsuhiro <takano32@gmail.com>, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, Howard Chu <howardchu95@gmail.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Song Liu <songliubraving@fb.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This series collects standalone bug fixes across perf off-cpu, libperf
evlist, perf stat, the tool PMU, bperf (--bpf-counters), and perf
bpf-filter, rebased onto perf-tools-next (tmp.perf-tools-next) plus
TAKANO Mitsuhiro's pending patch "perf stat: Refuse a group mixing tool
and kernel events" (v12):

1. 'perf off-cpu' fixes (patches 1-2):
   - Zero the stack trace buffer before lookup and bound callchain
     length by MAX_STACKS in off_cpu_write() so full 32-frame stacks do
     not read and write past off_cpu_raw.
   - Fix swapped PID and TID packing in direct off_cpu_dump() BPF
     samples so multi-threaded direct off-CPU samples match
     off_cpu_write() and __set_offcpu_sample().

2. 'libperf', 'perf stat', 'tool' PMU, and '--bpf-counters' fixes
   (patches 3-9):
   - Drop any existing per-evsel CPU map and re-propagate all evsels in
     perf_evlist__go_system_wide() so evlist->all_cpus is rebuilt
     without retaining the "any CPU" (-1) placeholder.
   - Assign unique synthetic IDs to non-perf_event_open events (tool,
     hwmon, drm, retire_lat) for 'perf stat record' so counts are not
     all attributed to ID 0.
   - Serialize and restore per-evsel 'cpus' (rather than 'pmu_cpus')
     across 'perf stat record' and 'perf stat report', retaining
     backward compatibility for older perf.data files and supporting '-A'
     / CPU aggregation modes on per-CPU counters recorded with a
     workload.
   - Respect group leader attr.disabled in evsel__tool_pmu_open() and
     map reads_only_on_cpu_idx0 / mismatched CPU maps in
     evsel__enable_cpu() and evsel__disable_cpu() for grouped tool
     events (such as '{user_time,system_time}' and
     '{duration_time,user_time}'), and exclude fake PMUs from
     evsel__is_non_perf_event_open_pmu().
   - Move enable_on_exec tool PMU event enablement from builtin-stat's
     enable_counters() into evlist__start_workload() so tool events
     start right when the workload pipe is uncorked (including
     non-leader tool events in groups) across all evlist workload
     callers.
   - Compute enabled time in the wait4 rusage fallback for exited
     user_time and system_time events (e.g. with -D delay).
   - Restrict bperf (--bpf-counters / :b) to compatible counters and fix
     mixed, hybrid, cgroup, and repeat (-r) counter lifecycle bugs.

3. 'perf bpf-filter' and tracepoint filter fixes (patches 10-13):
   - Attach unpinned BPF sample filters via PERF_EVENT_IOC_SET_BPF
     instead of bpf_program__attach_perf_event_opts() to fix the
     bpf_link memory/FD leak reported by LeakSanitizer.
   - Deep-copy evsel->bpf_filters in evsel__clone() (fixing
     --for-each-cgroup) and release runtime BPF filter state in
     evsel__close() (fixing 'perf stat -r' and '--bpf-prog' runs).
   - Add SEC("tracepoint") perf_tp_sample_filter for
     PERF_TYPE_TRACEPOINT events (with !CONFIG_CGROUPS CO-RE guards and
     selective pinning) so context-independent BPF filter terms (uid,
     gid, tid, pid, cpu, time, cgroup) do not fail with -EINVAL.
   - Route tracepoint --filter strings to BPF filters only when
     referencing non-field BPF terms (with tracefs format fallback when
     built with NO_LIBTRACEEVENT=1) and reject ambiguous mixed filters.

Changes in v2:
- Rebased onto perf-tools-next (tmp.perf-tools-next) plus TAKANO
  Mitsuhiro's pending patch "perf stat: Refuse a group mixing tool and
  kernel events" (v12).
- Patch 4: Start synthetic IDs at ~0ULL - 1 (skipping 0 and ~0ULL) so
  the first synthetic ID cannot collide with the -1ULL unset sample.id
  sentinel in __evsel__parse_sample() (Sashiko).
- Patch 5:
  - Fall back from user_requested_cpus to evlist->all_cpus when building
    stat_config.aggr_map (and check all_cpus for pure task data in
    process_stat_config_event()) so 'perf stat report -A' displays
    per-evsel CPU counters recorded alongside a workload (Athira
    Rajeev).
  - Avoid setting evsel->core.pmu_cpus when the recorded CPU map uses
    the "any CPU" (-1) placeholder and document why pmu_cpus is
    populated for concrete recorded CPU maps (Athira Rajeev).
  - Guard NULL counter->counts in perf_event__process_stat_event() and
    check exit status directly in stat.sh (including a 'report -A' test
    case) instead of piping stderr into grep (Sashiko).
- Patch 6: Drop the perf_pmu__is_software() / parse-events regrouping
  changes in favor of TAKANO Mitsuhiro's refusal patch, keeping the
  tool_pmu group leader disabled check, reads_only_on_cpu_idx0 CPU-map
  handling in evsel__enable_cpu()/disable_cpu(), and fake PMU exclusion
  in evsel__is_non_perf_event_open_pmu() (Namhyung Kim, TAKANO
  Mitsuhiro).
- Patch 7: Rebase onto commit 0228a8013de2 ("perf stat: Start tool
  events when enable_on_exec is used") and TAKANO Mitsuhiro's v12,
  moving the enable_on_exec tool PMU enablement from builtin-stat's
  enable_counters() into evlist__start_workload() and dropping the
  overlapping !member->core.fd guards in evsel.c.
- Patch 11: Check !evsel__is_bperf(evsel) in evlist__close() and
  evsel__close(), and only clear evsel->bpf_skel in
  bpf_counter__destroy() for bperf counters so BPF sample filters used
  with '--bpf-prog' (bpf_program_profiler_ops) do not leak their
  sample_filter_bpf skeleton (Sashiko).
- v1: https://lore.kernel.org/linux-perf-users/20261123071913.653315-1-irogers@google.com/

Ian Rogers (13):
  perf off-cpu: Bound callchain length in off_cpu_write()
  perf off-cpu: Fix swapped PID and TID in direct off_cpu_dump() samples
  libperf evlist: Recompute CPU map when an evsel goes system wide
  perf stat: Give non-perf_event_open events unique IDs for stat record
  perf stat: Preserve per-evsel CPU maps across stat record and report
  perf tool_pmu: Respect group leader disabled state and CPU maps
  perf evlist: Enable tool PMU events when starting a workload
  perf stat: Respect the enabled time of exited user_time/system_time
    events
  perf stat: Fix --bpf-counters with non-bperf, hybrid, and mixed events
  perf bpf-filter: Fix bpf_link leak by using PERF_EVENT_IOC_SET_BPF
  perf bpf-filter: Copy bpf_filters in evsel__clone() and close on
    evsel__close()
  perf bpf-filter: Support BPF sample filters on tracepoint events
  perf parse-events: Route non-field tracepoint filter terms to BPF
    filter

 tools/lib/perf/evlist.c                      |  12 +-
 tools/perf/Documentation/perf-record.txt     |  14 +-
 tools/perf/builtin-stat.c                    |  60 +++--
 tools/perf/tests/event_update.c              |  43 +++-
 tools/perf/tests/shell/stat.sh               |  33 ++-
 tools/perf/util/bpf-filter.c                 | 225 ++++++++++++++++---
 tools/perf/util/bpf-filter.h                 |  10 +
 tools/perf/util/bpf_counter.c                | 121 +++++++---
 tools/perf/util/bpf_counter.h                |  14 ++
 tools/perf/util/bpf_counter_cgroup.c         | 145 ++++++++----
 tools/perf/util/bpf_off_cpu.c                |   4 +-
 tools/perf/util/bpf_skel/off_cpu.bpf.c       |   2 +-
 tools/perf/util/bpf_skel/sample_filter.bpf.c | 101 +++++++++
 tools/perf/util/evlist.c                     |  36 ++-
 tools/perf/util/evsel.c                      | 120 ++++++++--
 tools/perf/util/evsel.h                      |   2 +-
 tools/perf/util/header.c                     |  20 +-
 tools/perf/util/parse-events.c               | 155 ++++++++++++-
 tools/perf/util/stat-display.c               |   6 +-
 tools/perf/util/stat.c                       |  22 ++
 tools/perf/util/synthetic-events.c           |   7 +-
 tools/perf/util/tool_pmu.c                   |  30 ++-
 tools/perf/util/tool_pmu.h                   |   2 +
 tools/perf/util/tp_pmu.c                     |  55 +++++
 tools/perf/util/tp_pmu.h                     |   1 +
 25 files changed, 1071 insertions(+), 169 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

