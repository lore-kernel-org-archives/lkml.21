Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618007;
	b=Hwa9vrcvB2JvLWMUci/G69k32r5Dw5YJesX9MLz0zEErcP4luNOyhLPl2zTnzA/DpRI0
	 SYXhKNQbxYNyzNXhCUBKBYsEw0k+JMjnuo4SHiIQzlmD5/VfriqqwLHpuJj5POAQl62lI
	 3SKqlRCq7iGd/O2zMBddyAmY0t16B9zNn8M1WbqDFzeLJhT0f4ESbR0ydc/gEQP3gwCKE
	 2a+9a3mlG2y8m1YkqPJ3jEr/uP2yfewC843I0mLbqFLZct+6DtTkG4BNvCGu79hDyaPFy
	 2v0yOZpxDjxHG9wZbsVxNnU9BoXxoq5Th38lgu9uz37KwU/gLKoNapJ3t79KC4jmT+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/nT2jYcFsBpMY65h03QxkpwqJt/XDmeZqepA3nYeB8o=;
	b=WaS281Qz5uW+Q6IXzaP3jH40b72PRnM3WL7VGbbYr0r0MXIiFJ1JKIkq9s0Hdt20gHPZ
	 8xWf3qzWzR0cfbQ7rg3XlEUe2LWdhkEqNi6F0VmZq4GMEWK0xoC5ebji+YATIkTSl84TU
	 KClCdMF/IYiYqhnUA+TRccc6mJkRpqOwA9LX+69LfffggTcI5OfXIUg8wmZuj/ET+3Hby
	 7oD89N3EVXDITvWG949jlEKCkT9gN1dBkjWnJNNvBZsF2ezBqUIAvZyUOefhhpexNIm68
	 4m/glFjuWBOsNhAfZ0GENHnWn3olcVUDJ0x2D49EyNc0OEwOsU7VtHwwiqbm3MtzIyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqKWYaER;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE51606A33B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE51606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqKWYaER
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so5030426eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618006; x=1797222806; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/nT2jYcFsBpMY65h03QxkpwqJt/XDmeZqepA3nYeB8o=;
        b=jqKWYaERNJEo/51opTM9JrUkchqDOgysygMvbp74ZoME4mkRlbMoOSqgn3uB9q0xvw
         BLpZbP87LO6DOmkxYQ/nIt9wOwxaQoDr0KtZh8f7TSXgOeg6MzjazmBIWrKooR2RZUlM
         5Ul/j9c8X37MCmNFZjCj7evNszV5V/i2wSZ0ND9YTyuZNDd/Lg8UeCjDfmQylLpkDSNe
         TRX0UNl+ef+gBVdXDv1oTbeqqYZCOae2g4e1bvivr96ioYe1AVhyUnmt/fhVkyarsKlt
         qRT2HOpCQOW9nltoSzrvpndbanZ2nLnqoEusraNiXXUwiEc3ZhcJyoJ4sPrd9LvP0SLR
         mYOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618006; x=1797222806;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/nT2jYcFsBpMY65h03QxkpwqJt/XDmeZqepA3nYeB8o=;
        b=fJxzp6/xwINgPj22+YXi1OpI3vkdXrFNFj3PWR4nzr8yUSlWN+O1PbUSCTEAfLlTFu
         JKxv2k6Dx+sGyZsYa4oLcBVNsu+6e/8JGggfPLv+TCueWHgSdwbYKdqiGI9nBRWqs24n
         ll5s2x3QL6wUUNzC45lQZE5+YprnULtBHJQX+QVVAf2FYwd+E+0LifDONUxqpV1b99uL
         Rc6uX+lJ78bT+hu4MKeaIi39gd9CQGCFm828pHWHZJFTlWw0HwksajQVDbTtCrIZ+x8j
         cuUpOhQGvsAd6V3K7fYfNuaNiAbDOECEoJMJewhFtpCAQgOKD1jy2rGrWNOYs9syS/6J
         kT6A==
X-Forwarded-Encrypted: i=1; AL+hErFzsbfpRoMfnoVOCAhGCdwmzWbUi6IM96oiL7/kVtNpI/5leEvKFxXz2Z3eA08IPAPUjYE/72SNTqgdpOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRQTWFZ6SYTjpwFDmJTG8zOZwj9L/9+l/aEInoinXwk8Jlbytj
	tOWC53wcChbue0xAMFJyDJuuRbLMbr41mZcpwQhMf8SX/UEkX2oL7TFcKKk+PrgpHfKSddKeGg3
	edAW6ZtutkA==
X-Received: from dycuf14.prod.google.com ([2002:a05:7300:10e:b0:37b:806f:5de2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:104:b0:384:3123:a0cb
 with SMTP id 5a478bee46e88-3875216a3cbmr9530103eec.27.1796618006246; Sun, 06
 Dec 2026 20:33:26 -0800 (PST)
Date: Sun,  6 Dec 2026 20:32:46 -0800
In-Reply-To: <20261207043316.1158103-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043316.1158103-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043316.1158103-4-irogers@google.com>
Subject: [PATCH v4 03/32] perf script: Don't drop metric samples for CPUs
 missing from the evsel
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

perf script -F metric looks up the index of the sample's CPU in the
evsel's CPU map and, when it isn't present, prints "Missing CPU map
entry for CPU <n>" and ignores the sample. When the perf.data file
doesn't record the CPUs of an event, as is the case for perf record,
__perf_evlist__propagate_maps() sets the evsel's CPUs to the host's
online CPUs. If a CPU is offline when perf script is run, or the
perf.data file was recorded on a machine with more CPUs, then every
sample on such a CPU is dropped from the metrics with a message, for
example thousands of:

  Missing CPU map entry for CPU 1

perf script currently only supports global aggregation of the counts
used for metrics, the counts of all CPUs are summed. So place the counts
of a sample whose CPU isn't in the evsel's CPU map in the first CPU of
the map, as was already done for samples without a CPU. This doesn't
change the metric values computed for samples of the CPUs in the map,
the summed counts just include the previously dropped samples, and so
isn't a regression. Aggregating per CPU, and using the CPUs of the
perf.data file's environment rather than the host's, would be future
improvements.

Fixes: 3622990efaab ("perf script: Change metric format to use json metrics")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/builtin-script.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 81de08fd7eec..c34013432a15 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -2557,15 +2557,14 @@ static void perf_sample__fprint_metric(struct thread *thread,
 	/* Update the evsel's count using the sample's data. */
 	cpu_map_idx = perf_cpu_map__idx(evsel->core.cpus, (struct perf_cpu){sample->cpu});
 	if (cpu_map_idx < 0) {
-		/* Missing CPU, check for any CPU. */
-		if (perf_cpu_map__cpu(evsel->core.cpus, /*idx=*/0).cpu == -1 ||
-		    sample->cpu == (u32)-1) {
-			/* Place the counts in the which ever CPU is first in the map. */
-			cpu_map_idx = 0;
-		} else {
-			pr_info("Missing CPU map entry for CPU %d\n", sample->cpu);
-			return;
-		}
+		/*
+		 * The evsel's CPUs may not contain the sample's CPU, for
+		 * example the sample may have no CPU or, when the perf.data
+		 * file doesn't record the evsel's CPUs, the evsel's CPUs are
+		 * the host's online CPUs. As only global aggregation is
+		 * supported, place the counts in the first CPU of the map.
+		 */
+		cpu_map_idx = 0;
 	}
 	thread_map_idx = perf_thread_map__idx(evsel->core.threads, sample->tid);
 	if (thread_map_idx < 0) {
-- 
2.56.1.915.g69d5ec7298-goog

