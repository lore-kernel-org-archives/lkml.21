Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268737;
	b=lGO5KsnanaiV3Bo/cTkWsJbXc+mg31pde+W6gDTiAztNOG8UjCdz8RDpEsXJCj1lk8oo
	 NsSD98gjWJ5Y3DI4Yq9LE0R8Pw0B5X1mQZHnqjjUpXLK97+n8w80B6LshUv0wHcfcnwNF
	 o3bLC+BxyWPd6o+4gtJG0hxCK/P08Pe0/U/+qgxepcoMCBBVzq+uKnHLZTzlmiVmf2lqD
	 7PGAKPK8enyjgmGGmRhY4bPp0U2AO+aoFlC89hVRXwwY4j+AVuNy/NfjaFgm7UEXBGrLh
	 AGzEfRDblagQzMvX3eOYQxz/rmXcoXf4eYAqgD7Uz+7tfuHzhL4x5+y4Kv3Eiz5cqUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=U5UGVDRdJs4XshgsdZ21Cq7xJcL0DWzwKTa330bpoGk=;
	b=PjD6fRyXkHVL3P6cl9+AwhTQtY0wlemeVj5ek/eICr7KCyZXecxJOFbc4/0F/uynOb6B
	 eeP6mHV22HGESXzhqHG1VhA63JDRzOt3xCSlUJsu7LQ/kbSMxaFmLPAYT9WezL3ACQ7pa
	 u+hu416O3KV4pukRivuPtgE1nUtvyXAFWbxS7LzUNmUaqdq/9EhhyLRdepq24SHfPwNew
	 kSF4O3+TvgoPQop4uxQdidxy3h5tQ8/gSL3qn5VzYUqng/i4tXU30XZV0y7T3isOm9hw3
	 aZi1DE38lYJSLpoZYhgAq8cgilzE/HbRvFrKg9t/Xik1Bj5rg0eQRqd4zYollRynLjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cGeuBo3+;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8712606A681
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8712606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cGeuBo3+
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8634b4bb1f7so2474309a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:18:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797268736; x=1797873536; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5UGVDRdJs4XshgsdZ21Cq7xJcL0DWzwKTa330bpoGk=;
        b=cGeuBo3+Vg0HelM2whc0WT4ni+DOSDiW6/RWHKKtEHLPLUETgQ+T6Kto97M2yN5AQi
         WiSvoBsz1pagJtJ0Omj1v4LGVil3jx5Wxbph3aMcAz5tS5KHEuOraQ6+m7kKBWPjTFbi
         +hV4tm38+8HSktTmkoYNLSwVOBCz2PqFi7TbQZxpkjb2tH4F0BwxO204R75Hz2uANl06
         8PBcnpPZmvHGupF2Gm8tniQLkdlz6cGmhoIA1lDbf6/1d4EkpUZQaUV7JrutGOHVKWDW
         HSwevS6iXll3+hwl5XYU0lfJMwvQammqfRftdoXPtw63cWSQzg//AHK5PamKpR+SkoRl
         1P7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268736; x=1797873536;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5UGVDRdJs4XshgsdZ21Cq7xJcL0DWzwKTa330bpoGk=;
        b=codMQAsn00jL8l/A8rCkf7amw004+hXpTWst5MSul+8Pc7PCrzuEnVnSlBK4zNqJra
         EZ5KLzDKrIA6DOTxrZfBDDTxaL7yOVAH/Sd6t9pRrOrp3uYxYR0pzH29UTPuvTdtRqJL
         uzdpk4zEKr9vbvTzSrjbzKP0r8hN8qV1xiJwX9S9IXW9C1remFZAz2B4No6IK6bOZEuJ
         mgmgt4nQLvBLb8a/e+oer2ywpEtMzr+FaFI2461AVmcJV5h9CYkpdX848/C6Y3MDvNcD
         aQfoXWRltLf/HplC7ypPo6BCmePUI3uyXDQ0LgLLMZRpSGkaszgVDXGQVzBHC3dztX5C
         vc4w==
X-Forwarded-Encrypted: i=1; AL+hErELnuMSC0Mj0ytxgzaPFZ1vVIAPiDkLvTWGAbjv9GyE59v/DYwsDVQ2nRcmyMUWslT7lzXTZtcf9M08a2I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eTZWP3xaBpnTnLNUCI41ltqwuE+j2xFldg5idsXRBdSlQFhGC
	wmj2G6qsAL33g0w9LXoBVb7KhgCCO5KxB8c5RbFlH2cKauoOjcikL4DwNd2scER5bDUWM+RcHfV
	5Q9vHsYcuTw==
X-Received: from oobgt6.prod.google.com ([2002:a05:6820:5606:b0:71c:6a0c:944c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:f08:b0:70d:9063:1ff3
 with SMTP id 006d021491bc7-71c5f4ef229mr7044646eaf.0.1797268735486; Mon, 14
 Dec 2026 09:18:55 -0800 (PST)
Date: Mon, 14 Dec 2026 09:18:30 -0800
In-Reply-To: <20261214171845.152676-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214171845.152676-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214171845.152676-2-irogers@google.com>
Subject: [PATCH v3 01/16] perf pmus: Don't skip core PMUs as duplicates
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

