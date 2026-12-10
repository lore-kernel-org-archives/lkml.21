Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919958;
	b=ejVYJbB4K8J6acP1wwv0Ama7UiVrrk3ufcW/7+2+f4PE+5Lx6nB2LWlGm+/uc9fsMQIo
	 47yuW0pF+bAnfAUbafmus8V8X47ZyDkHWpiak2y8he52p7YzLksCqmNE9VE3v8s0KtVee
	 jbaeoznQ4338kyKK9FWRG0zcMl1v36Ky93RtAEqnePdvnDbVK7TdYWPNsTnXX6bSDxIfe
	 p3pN/iHe5iXM55RgGRRGi4nNezk2EUQAxmB/MUdmHSZ+Y8dXm6g2kWsH8ska2zEabutTS
	 17FCBSAXEj0rYO4XJXRdthnhA+90XWa5hybkLlUsUmOHi/Z9wpI6v0ngIkWjkRi/hCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=dRilEXOjt9kPBO4y1JRGg1WuSiU8hdgYCWAaSFLUIn4=;
	b=A3Zw7q7khiRrCgMQ4NPToSiNtwwSZ/9zVjweR3hA0wxWVHUiNL72fnbsksaSIrFUMYC7
	 oWBYuTu2XhdQVCQhsbVlBxL/CR4Ms+3ywVYeXFTtsPA4DxQ6dM2RBJlgrHvoMWH9pKDs8
	 VQ2ghXULuNFNl4Yrl3WlByzyrDc6HkrmiStUOazqW7lE5m2Xyhk/hnZ6mdwHXrxzIaCDn
	 UMfGVFSsBIOGgSBHV32PAwjxm7oIaBKz6M72CJYWTKCONgI+IA7uv09cOzh8ambBteeWX
	 85zfguf4GCpIP4wiWrmlBqqyP9ayhx0vcE4Q6hOYJ24hSMAyCNPiOZXyv4etiU0VJBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vdzlS8KU;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06AE606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C06AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vdzlS8KU
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1369121f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919956; x=1797524756; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dRilEXOjt9kPBO4y1JRGg1WuSiU8hdgYCWAaSFLUIn4=;
        b=vdzlS8KUB9wYeitbpN2wnzFCebfunyvhkckyz+H2+vJIX+lqV8H9mQ/XKFOmC4XwrH
         gK7St5QEEw7EfPWcetVuN6iBojjZw4HeXRM8YgjI3xFK7l8LtRsdK9M8RQrPUUSJvKTy
         /XG/jjVZM57qRvVNj2Cg/o901xUEw2YOoN8peKZ0V844hiql3Iyx2RoOd9NiHYkJD4fx
         0JhbZ3aVU3PHxjlvBQx0GfixNRU9OFjatJ5EE02bUpS499Qc5xMevC7GZuv3eClChnig
         vyVeH2xZ5qU68SFOycSJS7T5snBWxqSUu/f0rw+ogmorjubvbYzmsDYsxgeEBwrV7KlQ
         euzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919956; x=1797524756;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dRilEXOjt9kPBO4y1JRGg1WuSiU8hdgYCWAaSFLUIn4=;
        b=1QDpKAk+5c7rcFwnVhRgNO/jAUi7aN/LoVbiO5iVKUC6Vlctjdyt09f2cXqV6wZg9O
         3TpalQ4Fta3njCpabeJgLfV7ZfOCRhAmM9PpmN6M2Rf4P3v2jFnceF6123lkdflZQuZr
         +uN3jNuP3sFu5CUgzYqhFKulC41U/I+ApdKXpnFYh4dnR9EpObTnGbL3s6duPeK/QgCM
         wClO3ck4JpcPSQ1F80nfGxU37+PnYU0LfYTu+UYPxa7lMxD5ybrV8GVIQlWcQLU3iOE3
         alvcMI8GousJOkRNVpjZDcrbBzbbAr1Z/VZfUaFEXS6BASFFtFSlNCta2odsOQ4Xnz6K
         coGQ==
X-Forwarded-Encrypted: i=1; AL+hErFmkimw0meXvcQLQ5M2pgZwBKSs/JHuvgbbbYh4BxJSFkKpUcOxpngAkBYRxTg/a0kYxIACIarzTT5Yvo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/KW70S+aZH8Cgn1AjVt50VskoS5tu9i3x4zfm09hFViDHT+xd
	SWxL90tUtAhx30LI7ppSQRkWWKHnKBm7SzC8x9EAGYgM0n2m1OezxDIwviD8fWmhN7Q=
X-Gm-Gg: AZFdTZexaj883hH1C8lDwvfWkauTgBR62aFgPlb6LbSB3IXyqAj9VnEEHT0vs8HMiax
	Gb6nK+3nP55WJKaNiudleD99pv+lX5dKbEN5oww+o0IThUtKPDRSIYFwKul/9DKRfjFRD79E4Kq
	OcroJLd9ldYL3OVWZxSF0MVx5mKHr8CJxLyd5NjyOPsNnA6TK5TTw25sC0DVh4Zrcw3w5OjZcGi
	L/UzP7MJYa2dXphhyDDHD6A3fxg0X1F2cuO1UdaGB/YickrhnIW2vXXrolQOiX2iuJ/8bseFKpo
	zII1/EWfKZTzThGOOnjOrspUtTcvqMH1wUKZGpc/tmxie0h5g15NkJG37Y5QugaPoKlc6d2AUVn
	WCfO5mhQgfVdMyKa7MG9E4YzOiCXVSoPuTxD33jZDbUSd+kCbh4d/HiiAp5od2M1W+A3NpKi1v9
	SYGOjGPzoHY//X9lLXA0/dOZdGf6NH9BFezcAJvNrb0DqYl2GjzcX+dM0pxVM3EvrH5Z7bJpT+P
	qV1VgMf6UMge90/ZMlT4hqsQlu8BN20/jdNkUp+vnDb+NZQolTHMSeRvMCRX8eml1x210tF0ah1
	EREyRFKB85J37X/xHfwFMuL6InqRbxxg8QThuiJmGMRt5w6aIgZmPA==
X-Received: by 2002:a05:6000:24c6:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4e04a82c218mr11838423f8f.39.1796919955975;
        Thu, 10 Dec 2026 08:25:55 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:25:55 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Subject: [PATCH v2 00/35] perf cs-etm: JIT decoding support
Date: Thu, 10 Dec 2026 16:25:20 +0000
Message-Id: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAHDSGmsC/22Oyw6CMBBFf4V0bU1b3qz8D8Oi0gGGKNVpIRrCv
 1vQxI3LM7n3nlmYA0JwrIoWRjCjQzsGUIeINb0eO+BoAjMlVCYKlfBB38DxxhI47HrPB/RcpaK
 VZSxKiFMWmneCFp/76rn+sJsuAzR+m/omCB5T0PlfrEfnLb32X2a5XXetlLL4q50lF9xok5hS5
 EneZqcrjprs0VLH6nVd3yDYQMDeAAAA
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
James Clark (35):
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
 tools/perf/arch/arm/util/cs-etm.c                  |   21 +-
 tools/perf/arch/arm64/util/arm-spe.c               |   11 +
 tools/perf/jvmti/jvmti_agent.c                     |    5 +
 tools/perf/python/arm-cs-trace-disasm.py           |   16 +-
 tools/perf/tests/genelf.c                          |   70 +-
 .../tests/shell/coresight/context_switch_thread.sh |   20 +-
 tools/perf/tests/shell/coresight/cpu_filter.sh     |   42 +
 tools/perf/tests/shell/coresight/hhvm-jit.sh       |   99 ++
 tools/perf/tests/shell/coresight/java-jit.sh       |   65 +
 tools/perf/tests/shell/coresight/kernel_module.sh  |   59 +
 tools/perf/tests/shell/coresight/lib/PerfJit.java  |   82 ++
 .../perf/tests/shell/coresight/per-thread-multi.sh |    2 +-
 tools/perf/tests/shell/coresight/per-thread.sh     |   45 +-
 .../shell/coresight/test_arm_coresight_disasm.sh   |    2 +-
 tools/perf/tests/workloads/jitdump.c               |    7 +-
 tools/perf/util/auxtrace.h                         |    2 +
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c    |  444 +++---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.h    |    9 +-
 tools/perf/util/cs-etm.c                           | 1516 ++++++++------------
 tools/perf/util/cs-etm.h                           |   57 +-
 tools/perf/util/genelf.c                           |    2 +-
 tools/perf/util/genelf.h                           |    3 +-
 tools/perf/util/genelf_debug.c                     |   22 +-
 tools/perf/util/jitdump.c                          |    2 +-
 tools/perf/util/libdw.c                            |   16 +-
 28 files changed, 1347 insertions(+), 1282 deletions(-)
---
base-commit: 3dc5484d7309f69647db289939896fe08248ae00
change-id: 20260824-james-coresight-jit-250f19309e35

Best regards,
--  
James Clark <james.clark@linaro.org>

