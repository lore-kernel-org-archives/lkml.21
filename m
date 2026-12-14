Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260524;
	b=Yjt1BRiOBRKrmLGTfOFLOGPgApCPDBqTq+nG7ugNuWbYaa3GMjn3VDGslSBmJi/YnrxA
	 kHoWoW3Wd08SSbNBa2PVRFeSffbm9sYZTHuLpVkx6W2CUfV/HxVFY3xpJ/mMej6XgCjlE
	 HiTgFQjATz3dQgZdngmJTcpkQ0Mqn1FUeF5jgO+yFlQ57Q7ceTe5vpmWCK4zQX7HLCUN0
	 CH/Tu0HrQF8+0x4xuP9EZ/6hCXN7RVT7duQuplunFa+MR6DMs8N6jHOrttzSs7S+kiiLL
	 OMTBiQerQasGKuRWElyEkoWXeWdmxA6o/aeMjaqJ6aaRJqLGF/iXpag9rDlGzAWOjFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=WLEg8GibMxNf6BsaFwGdGp6LmcEjiFJaAU9Ja/o8vBY=;
	b=ROBmbk0wFHPnJIjcUfCFU6TiM++J+GXBiFUbUCgRNoiPq9M6VIL7osSVeW0nolrHy4V3
	 DGXYshBeKsoUmKcEcmaMI+zrXHU0Gu1RKOQkfqobTR7iOfGEeFZi/KkIALh3J7iLhQoEb
	 lVo5u/RgvR5QK81NZSTdQ2hKR28B1OOVi5Fav3vNmpxPqT1G/WE70WCz2mg2Q+/yji7Em
	 xO8LcrRKknjJFdagEEGKTdspZll5PANKxoi1iTS3gFcHKAarNTX9FlqRYr/rpUeccGaQA
	 YPHW5IGe6Bul0XP4zgwdaYxpvvf5EenvOxIxnmaYn+zblpWGpnBUwonjp/E2pE0YGBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bx0shWxk;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04659606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04659606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bx0shWxk
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491846221ffso2422917f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260522; x=1797865322; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WLEg8GibMxNf6BsaFwGdGp6LmcEjiFJaAU9Ja/o8vBY=;
        b=bx0shWxkIiTvQCFkhbeNCKgKiFEq5henZ8kgsaL9LEdV/3sruECAjxMNn331CKzzbZ
         VOsjbPV8QMOs2ZP8PWwMR9oncicQAioIWKFVESanBZNVxdMhImYahCOP0Lt4d1EK4tMU
         bEtJt5i6v59IDCynQTM7CECG3YY8lrEQ8mDfeDJEVWGPJL5Q4BPWD0NUS+KgsJeYhzhA
         n0Gi5afroaAPULegW0YqfncjWcJpaC4yG2og8/GQKmIjl9bWV/B1Mf1iN/82ywgAmRRE
         Qwcydr2HA5r+ERi9Mg5ribYMZIiu4LEy4tsJE1wfU8EfeNeAqXA8AoBRiE3WkXD41Umm
         JBtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260522; x=1797865322;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WLEg8GibMxNf6BsaFwGdGp6LmcEjiFJaAU9Ja/o8vBY=;
        b=xxUyk4eBn19RXWyMYMvMhGNgs4T9dGZizbDtwkhVy50v+1jCFkqeB7waAbNOpEg06j
         p+pcQSRrFqbew0dFS46Ps+drCkbj4z2mbWAfBHXqmxitp8AWZEF/ETYVxOhejSTlVDEu
         WbIadQFcetkcOQUPWTj0FHknmSPvAvklF88dP/ZHQoyrasdm1JX0BS958Rrur+6Lh+du
         Xg/9QbDwETay19pILjDYud3qxdPG412sN409Ua6n0+SEdwODxs7HVWvwNLGvy8ZCjgXO
         KP9/FMb8uAnofa0/wESVpn0tdCysK98esJSugQ5uRm3i9e37Fjf0EUgwmh/dUiRcLFpw
         R5mg==
X-Forwarded-Encrypted: i=1; AL+hErGHsW9uDLyuwKty2jIwwYWGyot3rwYdRr9yGljmX4V/AXN3o8o9LUFUF+RLkExxyo/mugsa/YNhsD/VV9U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rlhGh6LyxZagH8IOB2AQSBSATKum+RuwaNOLpBgTdLlaCEMcz
	2KN+AR4TMxPmBMkCBKzjuF6dvZ8qnfU5/5VknPM7wfXLqvsc7EH59JjbvFEVN5V8iz0=
X-Gm-Gg: AZFdTZc/5TqXuNm7UUxY1iD4JYOI53MBjBZcwWqQ3/H+zN3m6alviZOXTnX4Mdaqyhh
	Z0B61pSdCxcf96gG/iIN5G6RjONGp6vHpYwNj/HcXCeEHAKtn/U77XS12S8r6NjjmqntkTSaDZv
	46Z/h1jJ62DoCWLpa0YC/32tvIJCdhuJ2UfsOTjA9SfXtb2ggaIgGuv5HO31+BSUAasBiIs0hOz
	4iLqqCjPYSjJNT4THKVQ7BpJMAmTlBPYeMkEFtbgwEOpSU9ATn6QJj1TjvS9NUdFmc9iTXqCC6J
	JzXKMdPy6CJWp+4uNAO4WkB1TuHxkXV+FV2uXBHyzcQ3SiUqgWZtlggCMU2LTfXTUnAobUlibcy
	mQQmfsjHFaEWzv8E3/P3yur9ZogqXWwddUOO1AOYWVGOMAxLPjj2Wph2JKL3nOyAeUZ5dsavBzN
	x774hgq55MWF1JgosJp/Gekn2q1h3OLidMHk3OBQ5sUV58SOHRdwq7TnBiu3VVrqK9Fi9/gX8s0
	C3o1OJp9hmE3ACqG4dmh//qlkDT1TzBLRU4WtUOflRGKQtAPRv/bKyFQBOoFq34wjrzeihfS9JW
	iC3zccD4ogRc4Xwc4yRz5ArVx6AR31hg
X-Received: by 2002:a05:600d:2388:b0:4bd:812a:57e with SMTP id 5b1f17b1804b1-4bd812a0685mr45560065e9.22.1797260522107;
        Mon, 14 Dec 2026 07:02:02 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:01 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Subject: [PATCH v3 00/36] perf cs-etm: JIT decoding support
Date: Mon, 14 Dec 2026 15:01:05 +0000
Message-Id: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALIEIGsC/23OTQ6CMBAF4KuQrq1py29deQ/jAugAQ5RqWxoN4
 e4WNCEmLN9k5nszEQsGwZJTNBEDHi3qIYT4EJG6K4cWKKqQiWAiY4VIaF/ewdJaG7DYdo726Kh
 IWcNlzCTEKQmXDwMNvlb1cv1mO1Y91G6hfhsGnmOoc9tah9Zp815/8XyZrrWc82K31nPKqCpVo
 iTLk7zJzjccSqOP2rRkAb3YEMHZPiICIguu6lymCir2h8zz/AHtiDg9IwEAAA==
X-Change-ID: 20260824-james-coresight-jit-250f19309e35
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Restructure the Coresight decoder to decode trace in order with the Perf
events. This improves decoding accuracy all workloads, but particularly
with JIT code when instructions at the same addresses are re-written.

The resulting decode loop structure is simplified to
cs_etm__insert_heap() and cs_etm__pop_heap(), which work in the same way
for all of the timeless/per-thread/per-cpu etc modes.

For every Perf event, we pop from the heap while the packet's timestamps
are before the current Perf event. When a packet is popped, the next
packet is decoded and re-inserted.

The same path works for timeless mode because we can just assign the
timestamp of the AUX record to trace from that buffer. This also
improves timeless decoding accuracy because now we don't use the
timestamp from the very last AUX record for all samples.

Assisted by Claude and Codex agents and Sashiko. There are no
regressions in the Perf tests on x86, and all the Coresight tests pass
20/20+ times on N1SDP and Orion O6 boards.

Signed-off-by: James Clark <james.clark@linaro.org>
---
Changes in v3:
- Add "perf auxtrace: Add a time field to auxtrace buffers" to pass the
  AUX record time in when queuing. This copies it to every chunk of a
  buffer that is split on 32-bit. (Sashiko)
- Don't pass a kcore to the session in arm-cs-trace-disasm, and
  disassemble from the file Perf loaded for the kernel DSO. (Sashiko)
- Fix the Fixes: tags on "Use the exception level to tell kernel from
  user" and "Don't read past the end of the map". (Sashiko)
- Only request arch timestamps from the JVMTI agent on arm64, and add a
  missing stdlib.h include in arm-spe.c. (Sashiko)
- Ignore switch records with tid -1. (Sashiko)
- Set PERF_SAMPLE_TIME on all events so they're ordered together.
  (Sashiko)
- Free the heap if priming it fails. (Sashiko)
- Finish renaming queue to tidc in cs-etm-decoder.c. (Sashiko)
- Return -EINVAL from cs_etm_decoder__invalidate_cache(). (Sashiko)
- Say libopencsd >= 1.9.0 in the build error. (Sashiko)
- Explain the heap stall without virtual timestamps in a comment, and
  per-thread thread lookup in a commit message. (Sashiko)
- Tests:
  - per-thread-multi: use sleep as the workload instead of running
    perf in the background. (Sashiko)
  - Java: drop the unused timeout check, also look for libperf-jvmti.so
    in ../lib64 and ../lib, and always remove temp files. (Sashiko)
  - Context switch: make the ordering check strict. (Sashiko)
  - Kernel module: probe etm4_enable instead of etm4_enable_trace_unit.
    (Sashiko)
  - CPU filter: skip without root. (Sashiko)
- Link to v2: https://patch.msgid.link/20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org

Changes in v2:
- Use OpenCSD 1.9.0's ETM4_OPFLG_PKTDEC_CONTEXT_TS option to search
  ahead for timestamps instead of adding separate packet-only decoders.
- Use OpenCSD's new cache invalidation API instead of disabling and
  re-enabling the cache.
- Push all queues onto the heap once at the start instead of on
  ITRACE_START, AUX_OUTPUT_HW_ID and AUX events.
- Fix decoding with -C when a CPU is filtered out and add a test for it.
- Fix decoding when AUX records don't have PERF_SAMPLE_TIME.
- Load the map before clamping in "Don't read past the end of the map".
- Add two kcore fixes in the arm-cs-trace-disasm script.
- Drop "perf build-id: Cache the vDSO in build ID mmap mode" because it
  isn't needed for any of the tests.
- Tests: remove exclusive tags, skip the Java test without libdw,
  remove HHVM's /tmp/perf-<pid>.map files and record kernel module test
  with --kcore.
- Drop per-thread mode fixes dependency now that they're merged.
- Link to v1: https://patch.msgid.link/20261118-james-coresight-jit-v1-0-dad4d90747f6@linaro.org

---
James Clark (36):
      perf jit: Add address ranges to DWARF compilation units
      perf libdw: Don't look up the module by ELF address
      perf cs-etm: Fix kcore argument in disassembly script
      perf cs-etm: Disassemble from the same kcore that Perf decoded with
      perf cs-etm: Use the exception level to tell kernel from user
      perf cs-etm: Don't read past the end of the map
      perf jit: Support JITDUMP_USE_ARCH_TIMESTAMP on arm64
      perf jit: Add name of clock in error message
      perf cs-etm: arm-spe: Use arch timestamp in HW tracers
      perf cs-etm: arm-spe: Report error if default clock isn't used
      perf cs-etm: Remove old pipe mode support
      perf cs-etm: Track threads in timeless mode
      perf cs-etm: Track sched out events
      perf cs-etm: Handle PERF_RECORD_SWITCH events
      perf cs-etm: Always enable Perf event timestamps
      perf auxtrace: Add a time field to auxtrace buffers
      perf cs-etm: Use time from Perf samples
      perf cs-etm: Don't buffer non-timestamped packets
      perf cs-etm: Decode in order of Perf samples
      perf cs-etm: Don't special case per-thread mode
      perf cs-etm: Decode one packet at a time and don't estimate timestamps
      perf cs-etm: Remove the packet ring buffer
      perf cs-etm: Fold packet state into the trace ID queue
      perf cs-etm: Rename trace ID queues to trace ID contexts
      perf cs-etm: Rename tidq variables to tidc
      perf cs-etm: Share the thread ctxt between frontend and backend
      perf cs-etm: Consume each OpenCSD packet immediately
      perf cs-etm: Require OpenCSD 1.9.0
      perf cs-etm: Use OpenCSD's re-ordered timestamps option
      perf cs-etm: Invalidate OpenCSD's cache on MMAPs
      perf test cs-etm: Remove exclusive tag from per-thread-multi test
      perf test cs-etm: Add a Java JIT source-line test
      perf test cs-etm: Test trace is ordered with context switch records
      perf test cs-etm: Test decoding of kernel modules
      perf test cs-etm: Add an HHVM JIT call stack test
      perf test cs-etm: Test decoding with a CPU filter

 tools/build/feature/test-libopencsd.c              |    4 +-
 tools/perf/Makefile.config                         |    2 +-
 tools/perf/Makefile.perf                           |    4 +-
 tools/perf/arch/arm/util/cs-etm.c                  |   23 +-
 tools/perf/arch/arm64/util/arm-spe.c               |   12 +
 tools/perf/jvmti/jvmti_agent.c                     |    5 +
 tools/perf/python/arm-cs-trace-disasm.py           |   14 +-
 tools/perf/tests/genelf.c                          |   70 +-
 .../tests/shell/coresight/context_switch_thread.sh |   19 +-
 tools/perf/tests/shell/coresight/cpu_filter.sh     |   48 +
 tools/perf/tests/shell/coresight/hhvm-jit.sh       |   99 ++
 tools/perf/tests/shell/coresight/java-jit.sh       |   78 +
 tools/perf/tests/shell/coresight/kernel_module.sh  |   59 +
 tools/perf/tests/shell/coresight/lib/PerfJit.java  |   82 ++
 .../perf/tests/shell/coresight/per-thread-multi.sh |   15 +-
 tools/perf/tests/shell/coresight/per-thread.sh     |   45 +-
 .../shell/coresight/test_arm_coresight_disasm.sh   |    2 +-
 tools/perf/tests/workloads/jitdump.c               |    7 +-
 tools/perf/util/arm-spe.c                          |    2 +-
 tools/perf/util/auxtrace.c                         |    5 +-
 tools/perf/util/auxtrace.h                         |    4 +-
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c    |  450 +++---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.h    |    9 +-
 tools/perf/util/cs-etm.c                           | 1513 ++++++++------------
 tools/perf/util/cs-etm.h                           |   57 +-
 tools/perf/util/genelf.c                           |    2 +-
 tools/perf/util/genelf.h                           |    3 +-
 tools/perf/util/genelf_debug.c                     |   22 +-
 tools/perf/util/intel-bts.c                        |    2 +-
 tools/perf/util/intel-pt.c                         |    4 +-
 tools/perf/util/jitdump.c                          |    2 +-
 tools/perf/util/libdw.c                            |   16 +-
 tools/perf/util/powerpc-vpadtl.c                   |    2 +-
 tools/perf/util/s390-cpumsf.c                      |    2 +-
 34 files changed, 1382 insertions(+), 1301 deletions(-)
---
base-commit: fa2e9e0dc1aa2df3815889cea0307bf73abc50a7
change-id: 20260824-james-coresight-jit-250f19309e35

Best regards,
--  
James Clark <james.clark@linaro.org>

