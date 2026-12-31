Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717558;
	b=yGwAykQArdng5VDGGbpvES01WE94RD39PketVgGnLM2p6QUhLLyVlY3ONye8TkIMPypt
	 ExGzfKHYHLyivHlKtyMiWPlLtNQsqCUjb/2sYzO3TZZfbiAFo4Ksm/tT4DazATqhwDOmU
	 NTsaHD+csT4UHjZzfe0OPax85V31KdvuIneTTr5ii2KXKMojdBMe/dkXxHaGZXHRmMq7L
	 hC+F7LiICOtglS/KHqgbg9/g6Ca6FocW0b5rTHmP2dmbzXDmMMzmzEks/riw5/GjdzaBE
	 UAM9AYmffRpXJcDrTH8q9CcU+m36mjjrYoJvsFIorqKQ6rNzFXe6VUox7HmqjAnqg9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JWRVFkVjSsWwBijuDjfa6jGJUP7skQq9WpZ85W1rJD4=;
	b=IcDIS6GQvZGiLEBn6XgLhU21vXNW7iPllWRRUwN7/YA/2wqoeeAqMYrCYCpL7GV1Rr3f
	 ooPJLQ4/JhCLiJuSFZ5WFndnigbVbQNjxhu4FOZEazQRCZkbSF1361sHfSEsF4mlyt5rX
	 MjCo9kn+RXPAnfVJPduaOrISZoppxlGf+yrnZxhf26r7ar1vVmIw3UGU0cioMVJACae9A
	 j2zDlC467WTOCXcWuWPkQKPS1Dm1glqrkHYSieEZwxLFekLapE800u7RCQEgqBzcc84lG
	 rAF9563YQ/WUaUgkgv05AT9+0J1CFD7YIVEpTOY13sTuCqrwncBlWOv3lZALWNSNvlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eKz19QrW;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F01606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eKz19QrW
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso3276265f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798717556; x=1799322356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JWRVFkVjSsWwBijuDjfa6jGJUP7skQq9WpZ85W1rJD4=;
        b=eKz19QrW/BbgtzqXM7X0K5o4mKnJjI4yfd0rAoM7BpRWmt3t3MW2Vz/gtLseZ1BisN
         UEV2UoDRs8rA2FRVK8AR/CjbfLvFK/RW405iZhq6RMVIlVnwv5N25U9ZtIE28dOc1qDh
         NybL/HPm9IByJkx9vmYAUvWQ1vepcu2KSe1lrJaRatjGgWKgxsqK0vXq7DvjS1OeXq8g
         sOiMMOiubKMhEz89j6MX+h4A+9AQwACzlb/+TE+y/nhCczKaipclvxVdpFcVNzPROSOk
         qCsveYDRtEnOtJxd/tOjrJlSjSmRu/zCIr7nDfv46/NDD9SpixyWkRt3yWy+yX3dcAoz
         1KoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717556; x=1799322356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JWRVFkVjSsWwBijuDjfa6jGJUP7skQq9WpZ85W1rJD4=;
        b=uw5y7M2sGUqAVLpp8W9wTlyNMoF+xRG6mTmEQOp7wQa8XXvNyXanRK2iYAiDm3pPOy
         LfQhTn0VKGZt3VVnEifuU87awAA+Zk8ud1HYjMCdabSx0ncv8n0XZjdCTpqFhqwNfOQr
         i3rPRQHm0cVo/8JFCbO92h+TDLc7tyy8cVK7I66lOmrN4m+7pnAnWhJTYWDqN6g+EmmO
         TqZppqxK0w+xWRY+iGhV0G3Z3GBn8oSwYZwA//np6WNED0s34ldCBnGfVflpH24Jdzk7
         NThBOXEHPTErdC0J9P3mfI7aBfekMH55qm2TovP+Uu1pc7FjmGEDeSCDcAyRwisFQYW7
         WiSQ==
X-Forwarded-Encrypted: i=1; AL+hErFfV6kAjbbo+HWVM/wnxR6KsYKuTS6le3UsXQeckmsi+mlGpnbgXYIU88zZBQO1kyW9jpqDXLNd0708LO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHImCVTDEdqLt8VWK7orM38FHfX6KUPdp+X4QlENwOzCIw76Qwk
	0V5rv5y2VxDBRfx6wr1MU5AFGVHROxpkroeQ/lHrCHn6WpSJNnBkFsOz
X-Gm-Gg: AZFdTZfhmqU994dzn/l4okwQEmo7OtzlHpX6n4yq7JRFGtAJUDywg8rqVR4f0AJ3eOH
	0wBbVKA5O2YLXqiJlymhgmSyGISwqtI6ktSx/pH7vZ+SsMAzRAgRvj6V4hOA2PgBqldFGFMBsLl
	EVl8IwydvU8QUpSAgWNXhwfdT6+8cP9kPddJQUvvifTamMDr8uxri/zQYADxc7dQyxN9q7YCqyr
	o678VZV2OBynX6CdpB/7zu3Pjj0amm96tNULTSDVIlQ93+7/Kwq6Z2NQWEyc/hWYmSSnsqtRnwQ
	eXdv06G8WFQ3zyHlYGX09RIoO7OUyrZKvChDah7kETWW4BfGFRelvmxslAhHwcVDK3uCSw9nUXH
	o0G9ctYUC0+tUZeO9dZP3kJw96Lgvq2YDSeoD5p2Se7SQ0Wx3wzRFWjJ6aHdf4dKqDgBx2D2M0u
	h4G5tm8+1DcolItBD6DlbmaNjfp3IkbvBu02R9Md69spwMeumfkpB4T+4ZbQUNQpVTFVwO8gXxW
	zoTWh8lKmAtvbouaUfLkwuNqzgkA7VtYeozWp2tdEsUqdQQp+OVBCcebOGyWbnk267RATJ9OPBP
	Yz9KnqHzryTryOXPcmVv1Argk/sHKXduZzcWlZBKX7k9
X-Received: by 2002:a05:6000:41d1:b0:4ec:3253:79c3 with SMTP id ffacd0b85a97d-4f00e1d868emr45183436f8f.52.1798717556259;
        Thu, 31 Dec 2026 03:45:56 -0800 (PST)
Received: from fedora ([80.66.197.140])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm59297038f8f.33.2026.12.31.03.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:45:55 -0800 (PST)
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
Subject: [PATCH 1/2] perf/stat: Update running statistics after merging counters
Date: Thu, 31 Dec 2026 14:45:30 +0300
Message-ID: <20261231114530.56216-1-paskripkin@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When perf stat is invoked with both --hybrid-merge and -r, the reported
event count includes only the contribution of first PMU.

perf_stat_process_counter() updates the running statistics for each
evsel before perf_stat_merge_counters() merges the counts from different
PMUs. After the last run, evlist__copy_res_stats() overwrites the merged
count with the average computed from the first evsel alone.

For example, on an orangepi5 with a workload retiring about 30M
instructions on Cortex-A55 and 90M on Cortex-A76, perf stat reports:

  $ perf stat --no-scale --hybrid-merge -e instructions:u ./migrate 0 10 4 30

       120,113,673      instructions:u

  $ perf stat --no-scale --hybrid-merge -r 3 -e instructions:u ./migrate 0 10 4 30

        30,112,254      instructions:u

Fix it by moving the update of running statistics to evsel__merge_stats()
after alias merging so that both the mean and standard deviation are computed
from the merged counts of each run.

Fixes: dada1a1f5fbc ("perf stat: Show average value on multiple runs")
Signed-off-by: Pavel Skripkin <paskripkin@gmail.com>
---
 tools/perf/util/stat.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/tools/perf/util/stat.c b/tools/perf/util/stat.c
index 2f3dce698d1f..52b5cffa359f 100644
--- a/tools/perf/util/stat.c
+++ b/tools/perf/util/stat.c
@@ -276,7 +276,7 @@ static void evsel__copy_res_stats(struct evsel *evsel)
 
 	/*
 	 * For GLOBAL aggregation mode, it updates the counts for each run
-	 * in the evsel->stats.res_stats.  See perf_stat_process_counter().
+	 * in the evsel->stats.res_stats.  See evsel__merge_stats().
 	 */
 	*ps->aggr[0].counts.values = avg_stats(&ps->res_stats);
 }
@@ -496,8 +496,11 @@ int perf_stat_process_counter(struct perf_stat_config *config,
 		evsel__zero_per_pkg(counter);
 
 	ret = process_counter_maps(config, counter);
-	if (ret)
+	if (ret) {
+		if (config->aggr_mode == AGGR_GLOBAL && ps->aggr)
+			ps->aggr[0].failed = true;
 		return ret;
+	}
 
 	if (config->aggr_mode != AGGR_GLOBAL)
 		return 0;
@@ -507,7 +510,6 @@ int perf_stat_process_counter(struct perf_stat_config *config,
 	 * so we can use ps->aggr[0] as the actual output.
 	 */
 	count = ps->aggr[0].counts.values;
-	update_stats(&ps->res_stats, *count);
 
 	if (verbose > 0) {
 		fprintf(config->output, "%s: %" PRIu64 " %" PRIu64 " %" PRIu64 "\n",
@@ -567,8 +569,15 @@ static bool evsel__should_merge_hybrid(const struct evsel *evsel,
 
 static void evsel__merge_stats(struct evsel *evsel, struct perf_stat_config *config)
 {
+	struct perf_stat_evsel *ps = evsel->stats;
+
 	if (!evsel->pmu || !evsel->pmu->is_core || evsel__should_merge_hybrid(evsel, config))
 		evsel__merge_aliases(evsel);
+
+	/* For -r, compute the mean and variance of the merged value per run. */
+	if (config->aggr_mode == AGGR_GLOBAL && ps->aggr &&
+	    ps->aggr[0].nr && !ps->aggr[0].failed)
+		update_stats(&ps->res_stats, ps->aggr[0].counts.val);
 }
 
 /* merge the same uncore and hybrid events if requested */
-- 
2.56.1

