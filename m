Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717588;
	b=MQ/5VEpP3mxM2LS8dtDgOri0fx7WHFC4gHQZkKKmKpQZR8zrSZTvqbQ0rzAA+bhE2S+d
	 T6o+YTu5JrapMSlNtJmpoKM1WVvxLOepHc+Pv5kSZ+tlGYr+QzXqkdLlqvcWOmLGysbOc
	 cWPVZHZG444MtEeUhTR0JemGo3VOOgvGwp9dE36JDcLAaTxuItsCqVAeUssIhKhVnNJBi
	 4ySi7Uhy2RwPsD0phWNoEBulKjIUbx2Xx70VoxO23/mbRTNfzvY/g99TqgqwQEeQ14OOE
	 rveDvPhfoEu4Jq9jcAj/AMjJ1+eGrjzCL+GqIWXYtwRhZYIaG6T+e38u99MJ2x2nQqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wBoRwfVPKNWTP6lExqJAivaKOnHxQnVdncW/H4xD5JA=;
	b=AVsgs4rKPNxN06sl+v4YVTSsDlts0SG023wOFOLDP8K29EdcT4+205FL6zMRjsnuGGLc
	 rJPk23WFP7/waob99mQ3heiEbUS1jEYBlPlDCcxGdkKDdv9fy29vPrQyzs2Mgmu6YND12
	 01VklC8GxflAonqXz4LOFmV3dGvKkci6FZ7QRHw4Yc4o33mN1Qg0QkNMTXEEhmhVi0viq
	 5PdSPCi559F3V18pAmJKAGTK5auNic/jOFeGn5KZb/LaGUpovXQSSSMrq83P/FbXTTguz
	 cy/NYGUQ4DjIvemNHyxZaTWJFF2J9p6bYT6PHCvpP790TYimMDjW/ywmzMQc5j+p2Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yq7HBvqg;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FBE606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10FBE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yq7HBvqg
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f16b711e33so2550410f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798717586; x=1799322386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wBoRwfVPKNWTP6lExqJAivaKOnHxQnVdncW/H4xD5JA=;
        b=Yq7HBvqgSMoE5bykafc4zsHOlriHgGNxKv5/E/ankCQjHzvOJRUMh+BS0PugaEasPS
         2MLXTGYKS1HBZKauf/cBzLX48FPEQ+6fke2UhvIsgwtvljBWLs0fL2u4k85OOBMLkq7n
         +24SQzW8+V7j1spNCGkrvIO5au5szGhUMD+SEjb7bPZF6HzZyjatOvbbK4SKtdPdJVUS
         VLh2KwUlBMfSWyhREsIdlAE9pht9oxTDi9bYlEhU0O9HshZsfpWjlHyKlvmPAYIeg/Hv
         +o7O+ek2LZFFy5P60vZmRvoobdd7Kmm2GxC8ebfQ+FFEPIIrMjOXAd5Rdn9wYqcyi+/l
         bkVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717586; x=1799322386;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wBoRwfVPKNWTP6lExqJAivaKOnHxQnVdncW/H4xD5JA=;
        b=lHiOWVTaHtoVl89cMkDfoKtDIZCD9AtdVOcfHrScPBoLGIgTO6sMteEXy2wXm/dnyz
         U4eJJaHQQT4Do8zT2nt0Fh1kTJ75pHwAuvEy7LrUYZcXz55LGShq/4qtzIScE/pwhxfq
         vCChjDMec4ETY3NZbkNseM+AMv4GUrLwfGAp5xf0Hq0IUf9yX3MGSF8mcbKUyUwRKOF7
         hxv67ws7cwhC3CXsum7xM5x0u1MdFAQ8GBX5mZ8kvFAvLaZBlgrUgcP3KpdvpPX3t288
         PRz7Mhq4Q/rS5rttzgxhTf3l1QeM5iGB+A5USWAOlCWzZvObm4lhJMh0kJfrgPbpHOhq
         WPBg==
X-Forwarded-Encrypted: i=1; AL+hErHidaC03OvLsqz+LF1ITwG2Ig3zpX1KGEkgk6s0w7dHzB+FHqTwVMaGn0vH+k2tdxjyoqmfaJ+ugK+J0J8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBCwUlUwB+Ji8TgDYA1L9Z1lXSW9FG+5OrtOBx9EyfjAIHnQqq
	9CkCSvtulawnsI3E8xwAItsnzHvyA6RQ7rxl60sVXpS8qBipDRRwVgo0
X-Gm-Gg: AZFdTZeGEAbkVioTafAZlyOGdkvrMaXovUhJ6l9ppPh4PNuc3Ujud9RseNOBq1lpR8d
	fQZcgaJu2i3MfTZZVeuF/j/e9UjwLanJgQSW3TElrCWQWmFC2Sy9cIgQufgyeXn3mytbVjuovLN
	4MClQeTkcY9iAf0tEuDlANOVpbVOPXC0WdDGILNyDeWMjxOYDRvmbAHZgVfZU4pfIfMG4oHZ9S8
	7vwkO/ODc+ebSJFoVpmWByJSQFsFM/V0g5TYJ7CHu2bOf/wvfIiJrAdL7zieyduFQllLJqkGQDG
	adYEuRjijkizczSsq3KnJGlnGlf4ZoK1AWkpAd/hfGU+gcqwjRQlbG6kTNo6A3UAO9Muqikir4N
	t+5i7YLP7llZUCoy7es9PcK9qI4wdevwG5yM/K+IUIZP20w7Lqss+hYWzhu1LienxCraV/LP212
	Bzv+5j8jWYulcgC94kakftbg5STaUHgFhOyQPmDcOowsMnQkvs6IFD3zQcNdVLPGB3fY9wTJ//I
	MI78IJ3BQyYsLO6ilJkmSNGnbbz0CHU0CzAeiPx0kuu3wzjy6Nhv3jfn1IOYUDhN9lmoruh9/2o
	dXKyNRgCYWpsi41UCMC7GwaHYO07v9KL1PMJ/kAtxXyTzMbs29oqbvpefpGLB356XA==
X-Received: by 2002:a05:6000:2203:b0:4f1:3fa0:f249 with SMTP id ffacd0b85a97d-4f13fa0f2c7mr40473729f8f.55.1798717586382;
        Thu, 31 Dec 2026 03:46:26 -0800 (PST)
Received: from fedora ([80.66.197.140])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm54044392f8f.52.2026.12.31.03.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:46:25 -0800 (PST)
From: Pavel Skripkin <paskripkin@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	=linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Pavel Skripkin <paskripkin@gmail.com>
Subject: [PATCH 2/2] perf tests: Check running statistics for merged counters
Date: Thu, 31 Dec 2026 14:46:14 +0300
Message-ID: <20261231114614.56463-1-paskripkin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231114530.56216-1-paskripkin@gmail.com>
References: <20261231114530.56216-1-paskripkin@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Check that running statistics are updated after merging event counts
across PMUs and that the resulting mean and standard error are correct.

Signed-off-by: Pavel Skripkin <paskripkin@gmail.com>
---
 tools/perf/tests/builtin-test.c |  1 +
 tools/perf/tests/stat.c         | 73 +++++++++++++++++++++++++++++++++
 tools/perf/tests/tests.h        |  1 +
 3 files changed, 75 insertions(+)

diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index d38cdaaeb299..f2298d9e07fc 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -164,6 +164,7 @@ static struct test_suite *generic_tests[] = {
 	&suite__synthesize_stat_config,
 	&suite__synthesize_stat,
 	&suite__synthesize_stat_round,
+	&suite__stat_merge_repeat,
 	&suite__event_update,
 	&suite__event_times,
 	&suite__backward_ring_buffer,
diff --git a/tools/perf/tests/stat.c b/tools/perf/tests/stat.c
index d60983657bad..a996cd0cb4d3 100644
--- a/tools/perf/tests/stat.c
+++ b/tools/perf/tests/stat.c
@@ -1,6 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/compiler.h>
 #include "event.h"
+#include "evlist.h"
+#include "evsel.h"
+#include "target.h"
 #include "tests.h"
 #include "stat.h"
 #include "counts.h"
@@ -119,3 +122,73 @@ static int test__synthesize_stat_round(struct test_suite *test __maybe_unused, i
 DEFINE_SUITE("Synthesize stat config", synthesize_stat_config);
 DEFINE_SUITE("Synthesize stat", synthesize_stat);
 DEFINE_SUITE("Synthesize stat round", synthesize_stat_round);
+
+static struct aggr_cpu_id global_id(struct perf_stat_config *config __maybe_unused,
+				    struct perf_cpu cpu)
+{
+	return aggr_cpu_id__global(cpu, NULL);
+}
+
+static int test__stat_merge_repeat(struct test_suite *test __maybe_unused,
+				   int subtest __maybe_unused)
+{
+	struct perf_stat_config config = {
+		.aggr_mode = AGGR_GLOBAL,
+		.aggr_get_id = global_id,
+		.run_count = 2,
+		.output = stderr,
+	};
+	struct evlist *evlist = evlist__new_dummy();
+	struct target target = {};
+	struct evsel *first, *second;
+	int ret = TEST_FAIL;
+
+	if (!evlist)
+		return ret;
+
+	if (evlist__add_dummy(evlist) || evlist__create_maps(evlist, &target))
+		goto out;
+
+	config.aggr_map = cpu_aggr_map__new(evlist__core(evlist)->user_requested_cpus,
+					    aggr_cpu_id__global, NULL, false);
+	if (!config.aggr_map || evlist__alloc_stats(&config, evlist, false))
+		goto out;
+
+	/* Force merge of two counters. */
+	first = evlist__first(evlist);
+	second = evlist__last(evlist);
+	second->first_wildcard_match = first;
+
+	/* Two runs with total 100 and 120 should give mean of 110 and stddev of 10. */
+	for (int i = 0; i < config.run_count; i++) {
+		evlist__reset_aggr_stats(evlist);
+		perf_counts(first->counts, 0, 0)->val = i ? 70 : 30;
+		perf_counts(second->counts, 0, 0)->val = i ? 50 : 70;
+
+		if (perf_stat_process_counter(&config, first) ||
+		    perf_stat_process_counter(&config, second))
+			goto out_stats;
+
+		perf_stat_merge_counters(&config, evlist);
+	}
+
+	evlist__copy_res_stats(&config, evlist);
+
+	if (first->stats->aggr[0].counts.val != 110 ||
+	    stddev_stats(&first->stats->res_stats) != 10) {
+		pr_debug("Expected mean 110 and standard error 10, got %llu and %g\n",
+			 (unsigned long long)first->stats->aggr[0].counts.val,
+			 stddev_stats(&first->stats->res_stats));
+		goto out_stats;
+	}
+
+	ret = TEST_OK;
+out_stats:
+	evlist__free_stats(evlist);
+out:
+	free(config.aggr_map);
+	evlist__put(evlist);
+	return ret;
+}
+
+DEFINE_SUITE("Repeated stat with merged counters", stat_merge_repeat);
diff --git a/tools/perf/tests/tests.h b/tools/perf/tests/tests.h
index 107f427773a2..3fefdd2da13a 100644
--- a/tools/perf/tests/tests.h
+++ b/tools/perf/tests/tests.h
@@ -176,6 +176,7 @@ DECLARE_SUITE(cpu_map);
 DECLARE_SUITE(synthesize_stat_config);
 DECLARE_SUITE(synthesize_stat);
 DECLARE_SUITE(synthesize_stat_round);
+DECLARE_SUITE(stat_merge_repeat);
 DECLARE_SUITE(event_update);
 DECLARE_SUITE(event_times);
 DECLARE_SUITE(backward_ring_buffer);
-- 
2.56.1

