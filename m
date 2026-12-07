Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618001;
	b=ahUR3uiR6LL3ui/gn5VCZI5hTMYCKVDFhOkSbeqjfNQHs6V8/mExT+PZgtzEX1WRqZh6
	 6VNtFxAwB9IRxjo8b+Ho8C0RgpYKTeLQQu06bGIeioGJuyYiKc8m8PD8MOoKhC/ioMXKf
	 OV5PyWn7LD8cC6/ahYD2EItWA9mADnQf4mmBHaLnn1X4q+bT6B7Ull7ReV9bbtwTwlsE8
	 NbrYoXPvq5cNosOr/S66U+xKrxoQ7UKpks1RivUBaHLZshE8Z+K6HTRyd0rrCfDxro3/3
	 vastP2oYD2NSO/VucVEZcNpsEMdoeW0NtQEfD215XqlxMZV411sY+Gz4JiGXZNx/UtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KXth5nHOUGkCzvmYDHrAkobmLw/C/RwhTXSqtSOi33Q=;
	b=d8Ur8jNx364Iyq3IqRxPyGEr6v34f6hckKtbFoxG8Rc1foeREeWLZXbBoaQHR8Hf0vYa
	 rUrb8OtIsR+C2/KHIT2G3ejQIZsaV3f/jdSP+jOCAQ9W4Y91+w3jXnRRA09Ydsb0zrWPN
	 oXQP236x7MhW7FwlZ5t6Wd6IORGhKNK7MGo1hQAFA4vCL+qe1N17YFs5FBRUBPm3FYxwi
	 30ZZXj+qcOG71nQhoNjDOFZ24gUhh4gvuAbEaRZY8oCPhTCd3aW3l+qMpO+h0uJvkrj/y
	 JvskOVwQ026PXDOSyWdSNDlj1ymPpFdAkqchCEKsLZ25SA4yg8o7KmKALHZtfWeSkZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YzmSP5W7;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A203E606A336
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A203E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YzmSP5W7
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso4748087eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618000; x=1797222800; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KXth5nHOUGkCzvmYDHrAkobmLw/C/RwhTXSqtSOi33Q=;
        b=YzmSP5W7PbvoFFE+YfbV5b47dhVgBlMNv4JsTxjvMJB2aO7H5NEcnADngYvkOzyMhZ
         EaJi5mt9b6OBsDiSOo21YSvsjbRl5fAt1UTeGlWQM7QQSYZGx7bbRkQXWvng/S3/ffli
         w7dMGrsbU9ZyRNUB7y0ULGfUvGkP/OUrgkcnnib/BV8P/XVZhegRC9SI3vEqAW+1RSzz
         OYB3U7ziRp56SZo2YuCdKLXPn9GM2zPzL81ItmafKat7KX1OLsDL++8qnUTTsayYtzB2
         HVELv5UaopllWp68PTA0YkaBVV+3k3PYsEx0Qd7bquyQyhm4jJLib1o9kADuvG+rs9jm
         PQdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618000; x=1797222800;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KXth5nHOUGkCzvmYDHrAkobmLw/C/RwhTXSqtSOi33Q=;
        b=yxHyXe19yQQWlMIXHmsKr1CgZYPxE4qe4fm8QXVZP2hSXVqNZBtFELVL5tsI7D+Kko
         r+N+634L3X+2wuSwonTNumOgerCejb1mvh5lOT70LwRfFMaVnEPV7oVSpAiPSWerIXrM
         4S/0BzQ+laZJRs6yRV0h4pmLOahqSqfAAdWbwXobv0zwHv37JX+DfQNakeEzIL9o5gBJ
         i16apYtEalLeLhNrIAMFp3um8ZcTZ1DQ4dpGHsjmRe9cVqg6bg6qLwg52Ggk2WDuvF8s
         2sX0myZ5sa//pcM1lBpHAe+ohqgo/cX+ABRRMgyjrSDa88t45wmDH4HRUWIutwvDDBiz
         kIdw==
X-Forwarded-Encrypted: i=1; AL+hErEk0u50TNtyE2y7YVzxle9B0ZwLRn4rsOArcy6ZaU58yDV2N1LnWnylpGofHCwGGgNuMaAn6gJSVeoSr9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTfI4GN6pq9AWujv1vTjCpsHIsVRYcC9kTt7ixDwFNFSN2X0Yc
	L+9NK4JaguXOdZlxffeScgIdZi6bUOJxcWJ4rCoaL2nfO8OK7dpuB+GaHvfGdH3U5sQR9tCdjXj
	wrQ6z9NgmpA==
X-Received: from dycqz9.prod.google.com ([2002:a05:7301:df49:b0:381:935d:2548])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:65cf:b0:36d:4560:dd38
 with SMTP id 5a478bee46e88-3875220da8fmr9082070eec.37.1796617999449; Sun, 06
 Dec 2026 20:33:19 -0800 (PST)
Date: Sun,  6 Dec 2026 20:32:44 -0800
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
Message-ID: <20261207043316.1158103-2-irogers@google.com>
Subject: [PATCH v4 01/32] perf pmus: Don't skip core PMUs as duplicates
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

perf_pmus__scan_skip_duplicates() skips a PMU whose name, without a
numeric suffix, matches the previous PMU's. This is intended for uncore
PMUs, such as uncore_cha_0 and uncore_cha_1, that have the same events.
The check was also applied to core PMUs, but core PMUs of heterogeneous
systems may differ only by such a suffix while having different events.
For example, ARM ACPI systems with two kinds of core name their PMUs
armv8_pmuv3_0 and armv8_pmuv3_1, and devicetree systems may name them
armv8_cortex_a53 and armv8_cortex_a57 where "a53" and "a57" are hex
suffixes. Only the first core PMU was listed by "perf list" and the
events of the other core PMUs were missing.

Before, on such a system, "perf list" and "perf list --unit=<pmu>" only
showed the events of the first core PMU, the scan having skipped the
others. After, the events of every core PMU are shown, as on Intel
hybrid systems with cpu_core and cpu_atom PMUs. Uncore PMU deduplication
is unchanged and pmu_deduped_name_len() already avoided removing the
suffix of core PMU names when printing events. Similarly avoid removing
the suffix of core PMU names in the raw event encodings that "perf list"
shows for each PMU, so that each core PMU's encoding is shown with its
own name.

Fixes: cd4e1efbbc40 ("perf pmus: Skip duplicate PMUs and don't print list suffix by default")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/pmus.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/tools/perf/util/pmus.c b/tools/perf/util/pmus.c
index 8d3238fd23f1..03d79ec5037f 100644
--- a/tools/perf/util/pmus.c
+++ b/tools/perf/util/pmus.c
@@ -488,15 +488,14 @@ static struct perf_pmu *perf_pmus__scan_skip_duplicates(struct perf_pmu *pmu)
 		last_pmu_name_len = pmu_name_len_no_suffix(pmu->name ?: "");
 
 	if (use_core_pmus) {
-		list_for_each_entry_continue(pmu, &core_pmus, list) {
-			int pmu_name_len = pmu_name_len_no_suffix(pmu->name ?: "");
-
-			if (last_pmu_name_len == pmu_name_len &&
-			    !strncmp(last_pmu_name, pmu->name ?: "", pmu_name_len))
-				continue;
-
+		/*
+		 * Core PMUs, such as armv8_cortex_a53 and armv8_cortex_a57,
+		 * may differ only by a suffix but have different events, so
+		 * they are never duplicates.
+		 */
+		list_for_each_entry_continue(pmu, &core_pmus, list)
 			return pmu;
-		}
+
 		pmu = NULL;
 		pmu = list_prepare_entry(pmu, &other_pmus, list);
 	}
@@ -785,7 +784,9 @@ void perf_pmus__print_raw_pmu_events(const struct print_callbacks *print_cb, voi
 			.long_string = STRBUF_INIT,
 			.num_formats = 0,
 		};
-		int len = pmu_name_len_no_suffix(pmu->name);
+		/* Core PMUs aren't duplicates so keep their suffix. */
+		int len = pmu->is_core ? (int)strlen(pmu->name)
+				       : (int)pmu_name_len_no_suffix(pmu->name);
 		const char *desc = "(see 'man perf-list' or 'man perf-record' on how to encode it)";
 
 		if (!pmu->is_core)
-- 
2.56.1.915.g69d5ec7298-goog

