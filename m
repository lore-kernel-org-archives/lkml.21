Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315314;
	b=o+w/kQYP6Az5GKdIEz+L7ECSaG8/548jtCkgZu4gvsAv5UyxwV0uCBbHk9s/6QURI/EB
	 8mQJZmgrcHhk8uxA6fBCYOP9GOHlaOMidX8EEyEABW3a3SHUHH1wneaDfvYHV+pQ3EppY
	 ZrUURBuvJkprHz7xIZQoS+z1GzFeS5oMTZzhOZso4jxtcz9hPTJ7dvnz+KR3GWK4a2IS3
	 yC2vF4wlxzRoJ5xiNgTu/2FqomJsHtycD02LSEy33fi+yXhdhpBmQnzh/ECS5OzwLnFDV
	 iAWRYA3J+UwGTr4D0nAkb35IStSQUOHkWZQlZ0GlHOM64hGP/QFl8tSwPYc2uoPHudA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+gWgl3WDHWNPmIQYzJ/Bpt5gjeJW3bN3aOYzr8JZnUA=;
	b=CBvLrU1B0G2o9SatzpIJPonqSvw/5RI9KvybYdigdKf9AYEoXmivmtQ4vB9EtvFQ52IE
	 L9tediduU0oqVuOhLA48clZvyYeGiHzahHbPNxE+p+Cm3oMSFLnMTzEaXJf1YTIqq+UsY
	 DfVQs/6l9qpSNhE6NNjhUN7Ri72be9CUt/6Z+qH/Ubvb6nlQBqbLeCT92Ori8AA2kG4Z7
	 h+LF+qi3ieJl7W8jf2fsU31jNYdVs/vSKP00JQDMyFuJF1O5IKJVETngKPRm6hdrFoH5c
	 SRmuc2H4o9TN7B7YxLc4JR9HbZEdKgXGEEVbOlyUPXsY8VLbv9OvTW9T+FY2fhdatTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ApwC7gqU;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987FF606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 987FF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ApwC7gqU
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so476808eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797315313; x=1797920113; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+gWgl3WDHWNPmIQYzJ/Bpt5gjeJW3bN3aOYzr8JZnUA=;
        b=ApwC7gqUvPuXai8CMcMVXtOS3F8SKHyWGrQTCf2U5+B+dCCutyAoBkQ8D/44+LhgSo
         RaGaVLnN8eFIgC7/8UB9lRY26vx4RsQXTOjqxeV50O7MqOhAdJdnbQ0gK63CGpeDZezc
         q3nxJNa2U9FwbUBUHwOouuOSnfYaEJh3leWLpZ5a2z7YYMT3NbxEcIbEsFndT6e8brx+
         m6mQAFR9xpMa6zjbu3wm627P7j3xww9fzNJ72S4E93oqblxQU+7NNmzUZkKUIqWdasxH
         +UMKI8qjcNRvVNUYSI4hgRZDESi8yqNngSS3WmtR/aJhmnts2iNexc5MblxpqOGxUDXN
         s8IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315313; x=1797920113;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+gWgl3WDHWNPmIQYzJ/Bpt5gjeJW3bN3aOYzr8JZnUA=;
        b=GbL5NBvodFO0/usEQNrQ1Egz7IK5hkMFTqzjCfVD6LK0fpJTHdaw+OOi427IWW8Zvl
         NUjmndEbgd7P0MxF1PzGGVowbGPQQJSEIWZyPLXW/8mp8XI29tLP63h00iQzMDfZCws6
         O6o182QMPxC1y+QL908D1TIpth4DNyTlwA9dE1BaV/5kZkwFw1QZgTv8a9Z+gTh5o5GL
         njAjD4ua9jinTL5aIHb+mpIhqO9C0QPZZE/REB0N9ZivukSTIdYUFpZ4JbVQ2Z8x9bdz
         4r73oK8pgAR/+chf24kSZgsWWLRj4g0/hKoMaWXEK9v3OvefzOR0JwBR0C9RjjPXTsG2
         Hzog==
X-Forwarded-Encrypted: i=1; AL+hErF4VZpF+EBp31nMQvPCUR1snZnSZXdglNXwaSTas2BU5i7FbztRtczld1IBeP1s0NNVNRLNDzZ9Zz3fsN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk7wNkmC+ITWCW3JHOtWJs0F2Onadw413Ou9roI5cdTcuHGbB4
	JBEV4hkp1iI38xrg4ORMWMstuHnPANl4P7PuBvI6mO1FP2F4rhDrY2A+YjlWhLbeHzPxayD/DE6
	Gbd6fTQKo5A==
X-Received: from dyki23.prod.google.com ([2002:a05:7300:7c17:b0:387:309b:1f45])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2214:b0:361:167c:2364
 with SMTP id 5a478bee46e88-389fc909febmr11101513eec.8.1797315312238; Mon, 14
 Dec 2026 22:15:12 -0800 (PST)
Date: Mon, 14 Dec 2026 22:14:47 -0800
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
Message-ID: <cover.1797314884.git.irogers@google.com>
Subject: [PATCH 00/10] perf vendor events intel: Event updates and Diamond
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

  https://github.com/captain5050/perfmon/tree/create-perf-json-fixes

which contains the converter fixes from the TMA 5.32 series [1] rebased
on intel/perfmon commit 94d1e01c0261 ("Merge pull request #410 from
edwarddavidbaker/sync-platforms").

Event updates:
- alderlake/alderlaken 1.41 -> 1.42, arrowlake 1.21 -> 1.23,
  clearwaterforest 1.04 -> 1.05, lunarlake 1.27 -> 1.28,
  meteorlake 1.23 -> 1.24, novalake 1.05 -> 1.06,
  pantherlake 1.08 -> 1.13 and sierraforest 1.18 -> 1.20.
- Notable changes include new MEM_BOUND_STALLS_IFETCH.*,
  MEM_TRANS_RETIRED.LOAD_LATENCY{,_GT_2}, VEC_DISPATCHED.V0..V3 and
  BR_INST_RETIRED.{FAR_BRANCH,TAKEN} events, deprecation of
  cpu_core L1D.REPLACEMENT on arrowlake, lunarlake, novalake and
  pantherlake, and an updated SQ_MISC.BUS_LOCK sample period.

Diamond Rapids:
- Update events from 1.00 to 1.03, substantially extending the uncore
  event tables (cbo, sbo, CMS, CNCU, CPC, CRS, DDA, HAMVF, IMC, ITC,
  OTC, PCU, SANTA, SCA, SNCU, UBR, ULA) with unit names matching the
  dmr_uncores[] PMUs in arch/x86/events/intel/uncore_snbep.c.
- Add the v1.0 platform metrics (memory/IO/CXL/UPI bandwidth, LLC miss
  latency using aggr_nr(), TLB and cache MPI metrics).

Tested with `perf test` (all 193 PMU JSON event subtests and the
jevents.py unknown key test pass) and checkpatch.pl.

[1] https://lore.kernel.org/linux-perf-users/cover.1796231664.git.irogers@google.com/

Ian Rogers (10):
  perf vendor events intel: Update alderlake events from 1.41 to 1.42
  perf vendor events intel: Update alderlaken events from 1.41 to 1.42
  perf vendor events intel: Update arrowlake events from 1.21 to 1.23
  perf vendor events intel: Update clearwaterforest events from 1.04 to
    1.05
  perf vendor events intel: Update diamondrapids events to 1.03 and add
    metrics v1.0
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
 .../arch/x86/diamondrapids/pipeline.json      |    4 +-
 .../arch/x86/diamondrapids/uncore-cache.json  | 1340 ++++++++++++++++-
 .../diamondrapids/uncore-interconnect.json    | 1255 ++++++++++++++-
 .../arch/x86/diamondrapids/uncore-io.json     |  305 ++++
 .../arch/x86/diamondrapids/uncore-memory.json | 1197 ++++++++++++++-
 .../arch/x86/diamondrapids/uncore-other.json  |   89 ++
 .../arch/x86/diamondrapids/uncore-power.json  |   11 +
 .../pmu-events/arch/x86/lunarlake/cache.json  |    4 +-
 .../arch/x86/lunarlake/pipeline.json          |    4 +-
 tools/perf/pmu-events/arch/x86/mapfile.csv    |   20 +-
 .../pmu-events/arch/x86/meteorlake/cache.json |   11 +-
 .../arch/x86/meteorlake/memory.json           |   27 +-
 .../pmu-events/arch/x86/novalake/cache.json   |    4 +-
 .../arch/x86/novalake/pipeline.json           |    5 +-
 .../arch/x86/pantherlake/cache.json           |   71 +-
 .../arch/x86/pantherlake/memory.json          |   27 +-
 .../arch/x86/pantherlake/pipeline.json        |   60 +-
 .../arch/x86/sierraforest/cache.json          |   16 +
 29 files changed, 4911 insertions(+), 144 deletions(-)
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/uncore-other.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/uncore-power.json


base-commit: a62bbc1d27d5a2c0a6814307f55ee82a865c416f
-- 
2.56.1.987.g2ec0ab4260-goog

