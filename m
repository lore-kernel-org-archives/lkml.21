Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292073;
	b=pGUa0HAWr6YxSuEpH4nNVYn+sq0qeYsmZzBhxJQbeHIiFwFd2cRqAOiagXGQoEz1Vhzj
	 hK7p1d9S6ulx9mGoZNrtPEsmOkBlcey/r59pgdPt+NCwAL+jLUGOYcIgR9VcmNWwH1Udm
	 eG58oJ3xoZPGF0QeoIYbDFotRK1gyO0DTwaQNju7ZD96FCChPurdai6uGwyl81B07X/Z6
	 qqVHyndyctfwHyCvOUZkox4nhf2ic+uOIsxGDv06WPFfl229forT5TnNRDHikZ+EiHQAM
	 K1TBkQD31hjZL41LWoJq6u0frr+F+MZGTWIcRDoLlSkfzg2fYLCZ1E5bBCAquiw/jmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=U5UGVDRdJs4XshgsdZ21Cq7xJcL0DWzwKTa330bpoGk=;
	b=FUh9Tmn5FMPQZjyyDTEQlJuT2UpHG9mmpOJsm+G30vXCnyE4g0u3v8iP4DE6Fto9/ZAo
	 6tP/ui+IMwUjeE+NhlZ4wEMiSPB5p5Ocmd0/IaugezGOJZzWwXB/JVpUAoOQy5RHm9j6N
	 v184/z68sBzjxrYdDU8qjNTm4BNnX2Q6yl8U/jIwwDEi9jdyG+qOZ3NbyT3E1CkcwW90p
	 d8xTuqJmps3gkQFvRBzuWXpU9m+Duc6nb+DkLS+Pw41W3dCrY+57iJ5GWVWeCF5tIDtji
	 +A6f5SiFbOJFcRWSAbv8iyRpy3IPFfrQGWhJU/vXFTT2/1m19y4NmKPSu18cs0/xfCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="PESZ/4j5";
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D03606A337
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28D03606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PESZ/4j5
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4cbf700ddccso161559b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292072; x=1797896872; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5UGVDRdJs4XshgsdZ21Cq7xJcL0DWzwKTa330bpoGk=;
        b=PESZ/4j5YDD19puYdmmqRm5PJEwcUFb9MNPsxj1AEqUUkiFvRZRfoniknF9cDAerQq
         IZ+symXAd5h6N9FjWTj22yCLuKe8yyaRGYVsPV8M0bTlCaLL7l1ULJSNt1LQqkVww+ja
         KZb94pugvKjugPenrZ+pBCt5WuzRuW3BKnFEnuPoTAZcrEkgkRea9SWjI07d7ytLajuT
         CqlHAjqEIv5FUcq7fGI8bMSrwbrt3l2W6Yagp4hv1VTNc/bTW4lKsKw+gdmGoweaLSCh
         pThR4nDwhsSu3MG2VbtQVhmHPpMYmoQhz2Ju2T7sKlPso45i1HqCecrNLz3ISwcAzQOG
         hRSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292072; x=1797896872;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5UGVDRdJs4XshgsdZ21Cq7xJcL0DWzwKTa330bpoGk=;
        b=Fae9vrYiMMewJbkdCQ4HkjQFhBYkGZA6EiXksgEyku+tkjJ2fiKuK3gfXukg6PRirI
         lE4b/ysPmumb8SdPr7wLtJU1LSYPmeLkUN21+uAtlq/+B9ucfZM7+nyJ2YM5ScvKS+Jp
         i4V60yooL5iZeyI+OUZaLW1qcGxfHRGU0d4bgxg4bas4BClSKW5n5LuJ8NlwWhzprQmw
         1/wXldA3TeUtievFo7e7ZbIooUFbWA14NtxeY88NENYBCBHI7IgiTx4yd9yW7Z7fyhkI
         hoeHQgKDn3QXmvBy/wRS1LyTqZn/JKyn5rsm4+VO42mr7OLXO57UQ9PFa/NBwPHhrUVs
         r+ig==
X-Forwarded-Encrypted: i=1; AL+hErHx/FjKS9mbje8lAOnbU9Vn0VhL+TBvTjpjK81PJp9ds7Z7r56FXLMOSe78yZdNXVhcIPr5wb8X+u3mrLc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vNozg0gjQ67MB8ROrJgR9l0ZF7OacATtWUdKeEkypcHezodXI
	fNIKzdDlYN0rJQorCqq2EV/4QkXI8v01vekI6dFFeQVodbiBSXu1edIC8ETnK8k5BBTe4fWQVyF
	56mD4EJyN8w==
X-Received: from oijn3.prod.google.com ([2002:a05:6808:a03:b0:56e:1052:7268])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6712:b0:567:cbf5:bb96
 with SMTP id 5614622812f47-57fedc79041mr7793864b6e.44.1797292071882; Mon, 14
 Dec 2026 15:47:51 -0800 (PST)
Date: Mon, 14 Dec 2026 15:47:32 -0800
In-Reply-To: <20261214234747.2858617-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214234747.2858617-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234747.2858617-2-irogers@google.com>
Subject: [PATCH v4 01/16] perf pmus: Don't skip core PMUs as duplicates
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

Fixes: 3241d46f5f54 ("perf pmus: Sort/merge/aggregate PMUs like mrvl_ddr_pmu")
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

