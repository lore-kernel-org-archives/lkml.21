Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766653;
	b=BWQw4XAdphtTblk0tbwsQk0Ua8AfrQx7OOUwC1BX4aYYYu6HgTRlXfZ2eqO/WMxfhxdq
	 aZkGy4nORZhR4Es1Ia04MaSHUZ5w5jxssEfm1lZ3WUcJRIWAoXE18E1TN4smDDW/rRYrU
	 dGZsir2XxhS0Lvta5qVFAQUZPJ4bH6gcKHOKM6yNxN0+3SOFyEGBuJ3rKftRc5M5J4xug
	 xORU2zk74UIsYsr+sjfdOP8XZmAjWZxKAwOu4fn0gy+/iF5nupo1qB0A8Jxiy4hdzdB+k
	 bWe4/dZfjwdg6adbQWrzJjHspPbCv3+dv7rhI5XrnOUqcfNMkhFbxAg81JjNz7J8TQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1t9E3YRQQdxOUDloLKXDxmO0S9CMRlOw5uoEV/p/+j0=;
	b=HdiYgZJV8FewPoEnXGND4xcZ+W5OeLp1VPpEwLuyK6CuIAlEBE5smmUqi+mLzjpEK68x
	 bJ4gnbGA72hzBk1+PucSp3bO2HDp3hWsEJVy67UJEpvkVzXvwun4Iq0splwFGGChYvwSi
	 aeV2vIcHoYIG0wsQAiCXMKS5blNsRJqhXcZbWsH3DtV/QV6aJ2niXuIvBGAja8SKlDI7D
	 mO778x1JTGvvrKEn3jR2fS+U2ydAFl8xPt3U/AnkQ/ktOWXcWKs5xDjAKtVUzKX9F7Ok1
	 s3N7mk3Wwi+vODOkflDdlhdV6gnx9u6UMUxihT8qaxgL3WBOmKj6zi8nwWX15ZiVHtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c5qHHtl8;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86720606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86720606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c5qHHtl8
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-847e2926d94so695072a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796766652; x=1797371452; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1t9E3YRQQdxOUDloLKXDxmO0S9CMRlOw5uoEV/p/+j0=;
        b=c5qHHtl8MNjdJJy+Jq16aYQYum3ZDT745V3kDFKuAmK019cNFTfMsbVjVZIRIp1vpa
         2YqJ3Wih95J5Yxq5nAOlLEKVICIbf5k7yiHBOaRr/CsPjsXLqeMNaKGK++W1oVHacd00
         4iVqc8Wj5zRpSgs0WqMZ6GeqYXkbPf/cXOUV2quM9KLO3tDtqPY6oaDbf2E9QNjdYHwT
         PUbOcfQby8BsBZu9Yy0fNFVFRQdsYAqDJYb7ybjOJ2FlCH5WhDCvPvyb3F7AFCoarbi6
         vN5ZlETJrU03UApeZKlynFDN/AZOpWssJ1Kr39KOVh71meC9gQZhTVK6Pa0gSPV5RgIu
         F1aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766652; x=1797371452;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1t9E3YRQQdxOUDloLKXDxmO0S9CMRlOw5uoEV/p/+j0=;
        b=0uiNltWvm60fRAB8ePe/MyFq4rAMUiT2LRZpaM+c5FElQS9Qf+Mc0TdXUbLjwxbY+r
         iWyVl4gFeaFmdf3KuZtsnwuyQmyyVYG6XBCUlj31QHi3cH6SzL9VgwC1rIdJrVjVUUoN
         3f3uVyUKISC2LThOjzdzpeGjKNWjQ6zmdDjjXT//Qs/Fuf1pf4nvoQxm1lBBqTgofJkH
         m/jg5xWQHPljNYT9YITnQRdSKCymlAo1PR2ZpMMAP7KVmSPtL+MCmTPVMHmEUc6hAufU
         HmKcXWf+9da8S8StFoK97x0reyH1/6GlIHXRtSnXUrS/cwKSTatk2e0tynSncnGDtaYx
         aCTQ==
X-Forwarded-Encrypted: i=1; AL+hErEDF88ZAkf9BOQvuhU9sC0m9XMBXLON4bQKj1jb4gZWUlBASrI65M9an6jYFP7xIlBSyyw4OpACpozvr20=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hdcmDc6zATtspx5gQHGgPusBeMlHnr2VD0JoR5xUjLr6/yu+d
	p/83XLVZnB/sAT5lb94tD3CHMfzaNu5lYcrunR5yY8QqXWA/J37PPHQ7oKksJxW0L0tSbnnum2g
	FIbtw5q7A8Q==
X-Received: from otox1.prod.google.com ([2002:a05:6830:c1:b0:862:83e6:985e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:b15:b0:862:bb04:b557
 with SMTP id 46e09a7af769-8643c48413dmr499280a34.8.1796766652088; Tue, 08 Dec
 2026 13:50:52 -0800 (PST)
Date: Tue,  8 Dec 2026 13:50:32 -0800
In-Reply-To: <20261208215047.2349040-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208215047.2349040-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208215047.2349040-2-irogers@google.com>
Subject: [PATCH v1 01/16] perf pmus: Don't skip core PMUs as duplicates
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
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
2.56.1.987.g2ec0ab4260-goog

