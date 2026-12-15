Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370418;
	b=WKr974snYSEifz292HKbODITV7GKhzu+biQSFKr/sy9M6LN+Lp0bk1r5HbYBqaXT9GJV
	 /0Sgu4HqWzlwqIwRVWYq+HCfJlkAK6WlCMMmXl7HrnmzmXmb+BpT5iu5ar4m27N8/JLBW
	 5tMoR0wbQir5edx1o7NrzYQZoBpVZAtjQsLhNEGmtAhteJZg66kl2sBXJtaAwcLPlYR/C
	 0HtbnicKqtur+XGfjAKAllZsJxVnuy99ZJxFjgyEGXIk1J0yNxU6PN48GTPIOHC+EE4g8
	 ANd78INCJNksfaGCte3iKL+uX4r37Zl1HRjzEYZ9/Z+93raiGtSjlZHRyUldLJasv8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Ku6nwhYskAfyaB0Om4rinqFgwXQ+C9ztdBt6t5RDLqo=;
	b=IoHE14vOHk4Arb9MpTWsaXmWbJrtpkPIQaJ1wzPWouuGLNHGWZT+8RNmKnvjBDhsLIrC
	 ByPkRAAgNqSMjNkRWuacRLo3vT/0DZ2Zh8gdB44NObkhZN0jIslAZfeGPkHutcFOsqY5N
	 LEkur8t7rfFb95DDpItuPSXVqQDZQmnqJymVeVCPi+7sqgcRKsxPMeX8LUo0BsiOMIXy6
	 XyyW1m2Buj+p4zO/JAdKC8qu3z19hkHJwMceQIVGJlRq1krbnwp5xpWBJCKxadxj9DjGn
	 uvBT38mAcwR1n7YHxD/OAWJAzbVlVk8C3rjFjQWGJeXTA1J0cFV6UnsTA+fR00FNLIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ey1e09PH;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B522606A68E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B522606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ey1e09PH
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-45eb9967696so1299209fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370417; x=1797975217; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ku6nwhYskAfyaB0Om4rinqFgwXQ+C9ztdBt6t5RDLqo=;
        b=Ey1e09PHgFZJvB5jEHKkG/Dqs9D2G5u8fdn/v/yqTf0E7GfwW4w+N4EHS8697IIE2I
         3jTtnS55Ol8Dj4UamKQlFQhlNykv9iNDQXIxT6/E8JMxlSo0a/IDFwC0u+5Q0a0fgoGs
         bMePs3AvoJKJUQykceHwwiLURAtnE31atGEbJ8cNWN05GBCFSCNgOjulVwA4wWsN7FE4
         QtP7NNEP6B9qMNe3aMKQShyJsFGE211WONzGUBEGaiQSyUdczZvgH8jYVyoruiGncpeB
         yjEIrIrk01KyX4Nl7qTqhgMSNcTbhISvDpKdOPXeTxrRueNuP93Vz2H8yCaulro5CbqD
         1hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370417; x=1797975217;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ku6nwhYskAfyaB0Om4rinqFgwXQ+C9ztdBt6t5RDLqo=;
        b=XToPUfl+ZoONzYGg0Sjnp7HnMYjBub90i4FQkx1Us+6QCuroPIU9QMMJ6z/QU7bZW+
         aTt3ZJ7Iva81plC/Ztui85WMBx9+I54PjVKt3XUWxIVWBJii9xVrpcZVs10EMpPwdqLN
         AirsOnz6eyIZYPHuCnMtrGBBxvab7gLXoMkyskxp9+bNn0D6d+djdyPhxr0/xx6KCUBa
         A+FSnHJsjq8A7gEMEX+TzeCC1z5Pd1dZmjx341BTS2YsFy1WbG6ZpDkJyGHSiLwmWeqS
         7aVpadnjd/NAKHvogErInFCY6X3DOnp3o2BNDkeCjnfVSRMekFb3aK4rC3Rx/XhalGDo
         Aljg==
X-Forwarded-Encrypted: i=1; AL+hErG2DTgfJKMCbmw/ufE5/gFerJEf4VxhcACnc73xXKSqWAs9LvB+tx1/96aOTSYt9f3030fwrPnukT1Mg2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGsLgTHfkY9JsfVdLZTFWO7wfHUoUY7Q8ZBgRu/btIPSjFQXZR
	7svhY1VDDLV+I0bBq1I2k27dRJC0ILhrFHfF+rSaJ96uhJjbZC0GPKudzMRzkl+EWro37cLMgws
	teZeyZxi4rA==
X-Received: from oacha11.prod.google.com ([2002:a05:6871:850b:b0:44a:e407:f031])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:eca5:b0:4a7:232c:2b67
 with SMTP id 586e51a60fabf-5092244dfb5mr289542fac.22.1797370417137; Tue, 15
 Dec 2026 13:33:37 -0800 (PST)
Date: Tue, 15 Dec 2026 13:32:26 -0800
In-Reply-To: <cover.1797367001.git.irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797367001.git.irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <095cf9bdfcb92be2116450325bf82a68fb584fcc.1797367001.git.irogers@google.com>
Subject: [PATCH v2 07/11] perf vendor events intel: Update lunarlake events
 from 1.27 to 1.28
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

The updated events were published in:

  https://github.com/intel/perfmon/commit/816178ad0ba51d2d9751208ed60bfe8677993c73

Re-generate lunarlake events with create_perf_json.py:

- Deprecate cpu_core L1D.REPLACEMENT.
- Update the cpu_core ARITH.IDIV_ACTIVE description.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/arch/x86/lunarlake/cache.json    | 4 ++--
 tools/perf/pmu-events/arch/x86/lunarlake/pipeline.json | 4 ++--
 tools/perf/pmu-events/arch/x86/mapfile.csv             | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/lunarlake/cache.json b/tools/perf/pmu-events/arch/x86/lunarlake/cache.json
index e324c7e2a954..b9fcc60fdc41 100644
--- a/tools/perf/pmu-events/arch/x86/lunarlake/cache.json
+++ b/tools/perf/pmu-events/arch/x86/lunarlake/cache.json
@@ -39,11 +39,11 @@
         "Unit": "cpu_core"
     },
     {
-        "BriefDescription": "Cachelines replaced into the L0 and L1 d-cache. Successful replacements only (not blocked) and exclude WB-miss case",
+        "BriefDescription": "This event is deprecated.",
         "Counter": "0,1,2,3,4,5,6,7,8,9",
+        "Deprecated": "1",
         "EventCode": "0x51",
         "EventName": "L1D.REPLACEMENT",
-        "PublicDescription": "Counts cachelines replaced into the L0 and L1 d-cache.",
         "SampleAfterValue": "1000003",
         "UMask": "0x5",
         "Unit": "cpu_core"
diff --git a/tools/perf/pmu-events/arch/x86/lunarlake/pipeline.json b/tools/perf/pmu-events/arch/x86/lunarlake/pipeline.json
index 42c82b68a2f2..38c4d2d8b7e8 100644
--- a/tools/perf/pmu-events/arch/x86/lunarlake/pipeline.json
+++ b/tools/perf/pmu-events/arch/x86/lunarlake/pipeline.json
@@ -51,12 +51,12 @@
         "Unit": "cpu_atom"
     },
     {
-        "BriefDescription": "Cycles when integer divide unit is busy executing divide or square root operations.",
+        "BriefDescription": "Cycles when integer divide unit is busy executing divide operations.",
         "Counter": "0,1,2,3,4,5,6,7,8,9",
         "CounterMask": "1",
         "EventCode": "0xb0",
         "EventName": "ARITH.IDIV_ACTIVE",
-        "PublicDescription": "Counts cycles when divide unit is busy executing divide or square root operations. Accounts for integer operations only.",
+        "PublicDescription": "Counts cycles when divide unit is busy executing divide operations. Accounts for integer operations only.",
         "SampleAfterValue": "1000003",
         "UMask": "0x8",
         "Unit": "cpu_core"
diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-events/arch/x86/mapfile.csv
index 57f879fe23d1..274af5be1b8a 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -23,7 +23,7 @@ GenuineIntel-6-3A,v24,ivybridge,core
 GenuineIntel-6-3E,v24,ivytown,core
 GenuineIntel-6-2D,v24,jaketown,core
 GenuineIntel-6-(57|85),v16,knightslanding,core
-GenuineIntel-6-BD,v1.27,lunarlake,core
+GenuineIntel-6-BD,v1.28,lunarlake,core
 GenuineIntel-6-(AA|AC|B5),v1.23,meteorlake,core
 GenuineIntel-6-1[AEF],v4,nehalemep,core
 GenuineIntel-6-2E,v4,nehalemex,core
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

