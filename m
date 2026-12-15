Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315319;
	b=0z5UWDnASVXQA7rLpz/nN8i5IHhBEIuGef7idcwGuLjVLZcR3OZzITUloeQLB8mXEfXX
	 qxspQXsetZFE2Igb/a50BaCw/lXisxQZZSUwQtVo57/d83vEnfYzBYCufuiIpQ0aFeQZR
	 EerFWg+Y4DF0NQzFHzPTkr7GTA2fX90UKdsirYg4CxBsOWLhP0WnswV7LDK0DztccFbDT
	 R5E6EM8PQluLT5JpNOM0R3vqSevop2JsFclbFWM1scBcEdcTKS2n7GI0d6uAyILXnB8pH
	 jYeIhedu0yjC9V9XkQBJ1bphWuyGGrYpipxl9s9UsEQvBDuKrOkYOv4+IATXashbZLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pC3tQ7i9UcPvUTAbjoN+wfc+FB2KeEEf2s6BzA+9vbE=;
	b=t2ijQeY6+Ugs1/klVufYMAP0A1eICvtIt2mUweDu3J66huZg/vdfSuwCStHk9bCchEOH
	 VGXGW/h13g/8BgV6YSZTs6JKrjK9WZHyV5r7CdP/UkBVJ8OSiSI25PJYjUf4gG8/k6I1b
	 33KjyJxCVnhHwmlW4KgITzXp8QS9ez5XNFo9Iryrec0FiSxH9rv/y0J8uLfmxo+aXjzYb
	 6zWdRhr1WXIzso/VzyzLgKFNfSo258YMGg3yos4JW4jCo5i3X3UoWFEAKGPIsgq3VWaT5
	 jHugAjmzAgBVF0WJmEf7FMwz15Li60Uct4YmuLCifzRXExUAOzp1J4ILSoSssspawkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gIj2FEon;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CCC606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2CCC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gIj2FEon
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso533297eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797315318; x=1797920118; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pC3tQ7i9UcPvUTAbjoN+wfc+FB2KeEEf2s6BzA+9vbE=;
        b=gIj2FEon7IWKJ+Yx4kfXtA9/biI2fxL/uWUgHQ14/GNYNXyRbSYGDkZE8kxvS8QbiH
         u624QXpAQ5w+Cq1FFkWtD3ZbkNVgqwh20eJfJ5fAc94afQSNpV7MdRRWKILfxvgDs+4p
         Oqu/XbST9MOtPWQDlDRe9XkBzVefII1nbSag2l8k5o+nkOGnjeWgoGfbl0Zh/oN9V3Uj
         uyu7P3CbKuAmIVlFKKR4N/fEFpCKTka8U2ABSw8yIZeeJP9uqoWtvAN1Irb9abTuZkw9
         i/EyyYkxYz2cQQWbfTjEoXJmGsfDrnKM3lp5yIjyO/4I11M8nVjHRKqxd5ksEBeWte6K
         yZdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315318; x=1797920118;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pC3tQ7i9UcPvUTAbjoN+wfc+FB2KeEEf2s6BzA+9vbE=;
        b=vSNoDXznn91+ZUI3joHKzgZX7rPwqUHyeJxQxJDapc92rAj5Oww1RQ8XW8zbwItkpH
         HvBDBrOjAa4cPSpDpDEgbYSSCG7WVtpSw5LUDgpBqqGwCTBeKmJyQW7K/mYk81o3M75t
         mQgiE/4KutZxo8SL6UH6uERnOoSQPcmvEloAw0PQLWGh8hxTw1qEtfPeJJXBckAcdauS
         a1hbUgt9qFtVwpzz6OLqgDgbxUiDUKxHyCHzUo/nApAM1Mh9B5WYx9z9eSZUrW+4fN+I
         TZv0hPLjodWhwWZvlUyXVbE0pZNB9VC5lBCoByzp4i39hDu2GFmnw6sVRtjOFwOGW47j
         Nv0Q==
X-Forwarded-Encrypted: i=1; AL+hErFcmdwEAcsLTIrui4mLRHRKgN4X7zQCYEUVC8qQU5dbV7Q4N2ZabDBftIFSbDAEnePi/wPpVP/DYi1m840=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+JIMsMvfTziLb+dT75eicxIjaDVHAZ4kkWopf5F4cQahyYb35
	WyurzA2M2cJhDi8wCUjGAZam8P139pKiIIKuNS5AfEdpT/BOE8pmqa/GKEEeMgJXtY0vaPAqTti
	MlTo6vlpwLQ==
X-Received: from dyba20.prod.google.com ([2002:a05:693c:63d4:b0:385:6092:b1e0])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:608:b0:387:58bf:9f57
 with SMTP id 5a478bee46e88-38a40ab5611mr1405266eec.17.1797315317564; Mon, 14
 Dec 2026 22:15:17 -0800 (PST)
Date: Mon, 14 Dec 2026 22:14:49 -0800
In-Reply-To: <cover.1797314884.git.irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797314884.git.irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <19c5cd8bc517e96b17f82ba5831cc0a0249b0403.1797314884.git.irogers@google.com>
Subject: [PATCH 02/10] perf vendor events intel: Update alderlaken events from
 1.41 to 1.42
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

  https://github.com/intel/perfmon/commit/9a84868c0e145d9dca4a1bcac4d0e170f803d61e

Re-generate alderlaken events with create_perf_json.py:

- Add MACHINE_CLEARS.ANY event.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/arch/x86/alderlaken/pipeline.json | 7 +++++++
 tools/perf/pmu-events/arch/x86/mapfile.csv              | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/perf/pmu-events/arch/x86/alderlaken/pipeline.json b/tools/perf/pmu-events/arch/x86/alderlaken/pipeline.json
index ad3acb109bd8..f9c7884e0137 100644
--- a/tools/perf/pmu-events/arch/x86/alderlaken/pipeline.json
+++ b/tools/perf/pmu-events/arch/x86/alderlaken/pipeline.json
@@ -416,6 +416,13 @@
         "SampleAfterValue": "1000003",
         "UMask": "0x1"
     },
+    {
+        "BriefDescription": "Counts the total number of machine clears for any reason including, but not limited to, memory ordering, memory disambiguation, SMC, and FP assist.",
+        "Counter": "0,1,2,3,4,5",
+        "EventCode": "0xc3",
+        "EventName": "MACHINE_CLEARS.ANY",
+        "SampleAfterValue": "20003"
+    },
     {
         "BriefDescription": "Counts the number of machine clears due to memory ordering in which an internal load passes an older store within the same CPU.",
         "Counter": "0,1,2,3,4,5",
diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-events/arch/x86/mapfile.csv
index f58f0d34757d..83d55c0e7d61 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -1,6 +1,6 @@
 Family-model,Version,Filename,EventType
 GenuineIntel-6-(97|9A|B7|BA|BF),v1.42,alderlake,core
-GenuineIntel-6-BE,v1.41,alderlaken,core
+GenuineIntel-6-BE,v1.42,alderlaken,core
 GenuineIntel-6-C[56],v1.21,arrowlake,core
 GenuineIntel-6-(1C|26|27|35|36),v5,bonnell,core
 GenuineIntel-6-(3D|47),v30,broadwell,core
-- 
2.56.1.987.g2ec0ab4260-goog

