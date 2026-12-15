Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370395;
	b=ruPJJ4qaPb5OTxrYw7MRJe8f4Iq9n3Q0j+rKdzv5mtjxuScUnX1xaNOfMEVrcrx4qsWv
	 en3xiVaXbjHpu1YkiUMNT7P+CYdh9HvVoGbzIdE9Gm8KXyZgtGGGpagjPfAiS6yZsMDkE
	 h3u+iC42E+9gfdRJliaVL6/uRvtE+kpAu2Cp4SKSSUdI6luqM/aOKWq0fg7cxtx0rdpS+
	 lP0r12aChDrhNxuXMfPEg18xcrO1YBnkQp1HfFKs2HVmdXNIqI44UeMiwlIH0CmWu6dlL
	 G0AgD+WT6Sb0y7EY+lB1+ojB1oe01EEHdkocMKaWoT3BA7PbzGwf6/RBnK3z4uqqk+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jF/gouO3XLLIfZQ0Cps1rHNa4M++rD0GmPC1CbrljeU=;
	b=2B7YOiC06ZEMJGIu2LDvR9S8CMh7V1+CEUgtEgb9ZYC9Zulo6LEFn1YvmeuZ/qgDqqkP
	 Xu5MxTtoEbqQCbpuwQcW8IB08nMa/ohJBGHdYa8UUfW8OWKetusJ16XLhuVFObDF490FV
	 MvPMmswYzlEChh7k1a8MFfcNzRY036h+yWEmnzMcdvEPsHox5BSRMccf4BHfNMmWZWztm
	 ffGdKNo6NKss4o9+iJFFvn/QMY7DSkf+6kRbDedvBcntDkzbUU2WF0ahHgMUAey9RbfhV
	 3WSN8F892WtNXx/5/AaUIngi6bnPERDkbOh2K52E1hoLSh0t2trt2MSeDBpoVh6TfrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iALiXn6F;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D98606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iALiXn6F
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0e191so941107c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370394; x=1797975194; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jF/gouO3XLLIfZQ0Cps1rHNa4M++rD0GmPC1CbrljeU=;
        b=iALiXn6FaiyVGqDcS7jyjsTcojf/YKFg9ocxOciR9YeuLgVJJyAyRv04ETYjAe75KN
         tHDKVQQPklrdI3TMC/+oLN17fcyfjvdOhVmcsk6kesiaUTtp2Phl+94ucvZM8J/cpCuz
         1D4kGnVb3RC4BmR1MtEGxA6nOxY6B8ymPdakuwTvTnT3AmQR/zuTgZCuFIZSqj7SVb4a
         4vYr6ij6efVItfZ0b7kMjxErlIhvAgz/nv9laxx1yqIK+N2t8ZY/zx+UpWHlhrCf6Vbf
         9PsnDGNXOUUYci7NFx2zCeMaTysR6aO7NDmucwtfIxAohdd9tQfi+iuhZQKIZ+42X0Vu
         AV6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370394; x=1797975194;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jF/gouO3XLLIfZQ0Cps1rHNa4M++rD0GmPC1CbrljeU=;
        b=QUvzSEnVckhH3lSwL6YqFRn85hvPIvL+ILYuWAE8Z9qJKiZJF4XUAsFL5Uwg3B2n0c
         35rePok0E9Pz8F5TpAxjspqKPaycP0QCzM+g2Kc8xPFW7C2/w5sp24pl4cVyM1tbOTwX
         JOQmbTfK2z7LupM3WeFPfHxAlROUDVA+UAMI1k0yuVuXIkrN62nvOghA2jcKehhoTYZC
         vDPXxgyleRjioHoOXRvsM1GeDEWUkRe/RLPwaa8Debfvb3qPBKuHXLSHF4etAx3jY9wk
         SC7X4vbJc3LzinqK+Xiv93kDTDgcaa3p6MgOj8q+hD/f8jj76b3tfapzRDn2K7mV3oIB
         TkZQ==
X-Forwarded-Encrypted: i=1; AL+hErHuGJf4y5bKVr5UjAFSIe12SIgOfUfjI6FZjr97XwajL7ZQ2OxyM+RhrtjqL4+H8ByT8bcQLTEQVGBSYIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7AoL6T8IFUbUWbPXo9FOrGh/UpmGKAWO2w56s2AWCVPn9WX2i
	FmlX+CBSYs/bEOIMc3YqcRDGKQUKToEfHdgj0lp3k27d9KOJ5eCLFTBDGl9zdKXw6mHspkiLwSn
	nZLM9WjCoHQ==
X-Received: from dlgw30-n1.prod.google.com ([2002:a05:701a:cc9e:10b0:1b6:27e8:4716])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:6981:20b0:1b3:8814:8383
 with SMTP id a92af1059eb24-1b857c08696mr717322c88.9.1797370393912; Tue, 15
 Dec 2026 13:33:13 -0800 (PST)
Date: Tue, 15 Dec 2026 13:32:19 -0800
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
Message-ID: <cover.1797367001.git.irogers@google.com>
Subject: [PATCH v2 00/11] perf vendor events intel: Event updates and Diamond
 Rapids metrics
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Thomas Falcon <thomas.falcon@intel.com>, Perry Taylor <perry.taylor@intel.com>, 
	Ed Baker <edward.baker@intel.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Update Intel vendor events for 10 models to the latest intel/perfmon
releases and add the Diamond Rapids v1.0 metrics. The JSON is
re-generated with create_perf_json.py from:

  https://github.com/captain5050/perfmon/tree/pdist-spelling-fixes

which is intel/perfmon commit fb294c22fb5b ("Merge pull request #406
from captain5050/create-perf-json-fixes"), containing the converter
fixes from the TMA 5.32 series [1], plus the PDIST counter and spelling
fixes pending upstream review in PR #411.

Changes in v2 (v1: [2]), addressing the Sashiko AI review:
- Correct the arrowlake commit message: BR_INST_RETIRED.{FAR_BRANCH,TAKEN}
  weren't added, while cpu_lowpower
  MEM_LOAD_UOPS_MISC_RETIRED.L3_HIT_SNOOP_HITM was.
- List MEM_BOUND_STALLS_LOAD.ALL in the clearwaterforest commit message.
- Only advertise PDIST counters within an event's Counter list. The
  MEM_TRANS_RETIRED.LOAD_LATENCY* events advertised PDIST counters they
  can't be scheduled on, such as counter 0 on meteorlake whose counter
  mask for event 0x01cd is 0xfe in intel_glc_{,pebs_}event_constraints.
  This fixes the diamondrapids, meteorlake, novalake and pantherlake
  updates and adds a graniterapids fix (patch 6), with Fixes tags.
- Keep diamondrapids UNC_SNCU_MSG_RCV.VCR_WR (UMask 0x100): rather than
  dropping the event from the JSON, dmr_uncore_sncu in
  arch/x86/events/intel/uncore_snbep.c needs extended umask support
  (following up separately with Intel on the kernel driver).
- Describe each patch's changes from the per-model event deltas.

Event updates:
- alderlake/alderlaken 1.41 -> 1.42, arrowlake 1.21 -> 1.23,
  clearwaterforest 1.04 -> 1.05, lunarlake 1.27 -> 1.28,
  meteorlake 1.23 -> 1.24, novalake 1.05 -> 1.06,
  pantherlake 1.08 -> 1.13 and sierraforest 1.18 -> 1.20.

Diamond Rapids:
- Update events from 1.00 to 1.03, substantially extending the uncore
  event tables with unit names matching the dmr_uncores[] PMUs in
  arch/x86/events/intel/uncore_snbep.c.
- Add the v1.0 platform metrics (memory/IO/CXL/UPI bandwidth, LLC miss
  latency using aggr_nr(), TLB and cache MPI metrics).

Tested with `perf test` (all 193 PMU JSON event subtests and the
jevents.py unknown key test pass) and checkpatch.pl.

[1] https://lore.kernel.org/linux-perf-users/cover.1796231664.git.irogers@google.com/
[2] https://lore.kernel.org/linux-perf-users/cover.1797314884.git.irogers@google.com/

Ian Rogers (11):
  perf vendor events intel: Update alderlake events from 1.41 to 1.42
  perf vendor events intel: Update alderlaken events from 1.41 to 1.42
  perf vendor events intel: Update arrowlake events from 1.21 to 1.23
  perf vendor events intel: Update clearwaterforest events from 1.04 to
    1.05
  perf vendor events intel: Update diamondrapids events to 1.03 and add
    metrics v1.0
  perf vendor events intel: Fix graniterapids PDIST counter descriptions
  perf vendor events intel: Update lunarlake events from 1.27 to 1.28
  perf vendor events intel: Update meteorlake events from 1.23 to 1.24
  perf vendor events intel: Update novalake events from 1.05 to 1.06
  perf vendor events intel: Update pantherlake events from 1.08 to 1.13
  perf vendor events intel: Update sierraforest events from 1.18 to 1.20

 .../pmu-events/arch/x86/alderlake/cache.json  |    2 +-
 .../pmu-events/arch/x86/alderlake/memory.json |   27 +-
 .../arch/x86/alderlake/pipeline.json          |    8 +
 .../arch/x86/alderlaken/pipeline.json         |    7 +
 .../pmu-events/arch/x86/arrowlake/cache.json  |   69 +-
 .../pmu-events/arch/x86/arrowlake/memory.json |   27 +-
 .../arch/x86/arrowlake/pipeline.json          |   40 +-
 .../arch/x86/clearwaterforest/cache.json      |   78 +-
 .../arch/x86/clearwaterforest/pipeline.json   |   18 +
 .../arch/x86/diamondrapids/counter.json       |   45 +
 .../arch/x86/diamondrapids/dmr-metrics.json   |  284 ++++
 .../arch/x86/diamondrapids/memory.json        |   24 +-
 .../arch/x86/diamondrapids/pipeline.json      |    4 +-
 .../arch/x86/diamondrapids/uncore-cache.json  | 1340 ++++++++++++++++-
 .../diamondrapids/uncore-interconnect.json    | 1255 ++++++++++++++-
 .../arch/x86/diamondrapids/uncore-io.json     |  305 ++++
 .../arch/x86/diamondrapids/uncore-memory.json | 1197 ++++++++++++++-
 .../arch/x86/diamondrapids/uncore-other.json  |   89 ++
 .../arch/x86/diamondrapids/uncore-power.json  |   11 +
 .../arch/x86/graniterapids/memory.json        |   20 +-
 .../pmu-events/arch/x86/lunarlake/cache.json  |    4 +-
 .../arch/x86/lunarlake/pipeline.json          |    4 +-
 tools/perf/pmu-events/arch/x86/mapfile.csv    |   20 +-
 .../pmu-events/arch/x86/meteorlake/cache.json |   11 +-
 .../arch/x86/meteorlake/memory.json           |   47 +-
 .../pmu-events/arch/x86/novalake/cache.json   |    4 +-
 .../pmu-events/arch/x86/novalake/memory.json  |   24 +-
 .../arch/x86/novalake/pipeline.json           |    5 +-
 .../arch/x86/pantherlake/cache.json           |   71 +-
 .../arch/x86/pantherlake/memory.json          |   47 +-
 .../arch/x86/pantherlake/pipeline.json        |   60 +-
 .../arch/x86/sierraforest/cache.json          |   16 +
 32 files changed, 4965 insertions(+), 198 deletions(-)
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/uncore-other.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/uncore-power.json


base-commit: a62bbc1d27d5a2c0a6814307f55ee82a865c416f
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

