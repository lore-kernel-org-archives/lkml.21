Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618140;
	b=Rm4Ywdyn2mMZFO0hrgnGxzGltA8BBWwVPYCW0LowuLjiby4nYM6r7pkjsTg9qGqxsxHq
	 yotBmJwn4JdSP9Y6ZBWbHNbqF2+HtSG0mMt7jyQtDl4XRq1elsQOhBPx7INuZzt1nkU9w
	 mHL63+Y8EPkMNuzbIMuJs1hk4dTBPQ2HOVj9sGtxiXyWmZ37ck5vKyA7EE6Yb8eTNFtRd
	 rfSeTcL2Rc41AHhMpVJdVKGiY9KDg/FZ2WhH9f+RmqqQ5DfxMgVfMJmVQ1uSeQaoNIPUa
	 yUEz41vInULo5tDE23UWQm9bFzLReZKNl2mb0gmcOOwjU1B8suZMnRvypA8+EFIopaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=v5ZxI+cOwwbSK3bW84umw6KWv5h4e3pA/Z6WT9xYj5U=;
	b=QYIODzjzhDz/lUzfCanq808hi0TVN5OdP5CCqF9KXHBy2hVUasbVrgOM/W1N00f4UkqF
	 SyAh1CU/stiam/Cf+ztk18JHszGTvs0yAJa6GbWiYRBDDLT/u8Ol7yp7rO+g7q/Ebp3oL
	 6C8mtwpvKKxxhSuMAAR99VDQQx0ti/Dw8tu+bLpCvlO/Q+jO0gfxovPBHdkbD6ovh2ZsA
	 sRFaXWGLIrNxocEf0PgRtX+hzM/1X1NdF5heFgELX3avZ71XsXHj9yBEYDJAC4PC3u4hq
	 ObdJVjbB2ihQ+MiZ+MKJW1yoXfuK48RzmFSZt4cfgjDYXrrD2n0Jw4Xo9lVk/MxYz7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b5kLblBU;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FD7606A33A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87FD7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b5kLblBU
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so5034086eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618139; x=1797222939; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5ZxI+cOwwbSK3bW84umw6KWv5h4e3pA/Z6WT9xYj5U=;
        b=b5kLblBUJycdG7IDJF2O8l04mnI4msLqF47y70QXZG90QHHll6evQFRkZmN6HHllKQ
         L3zskSjE/SYHb+Tzj3T0JfYb+YdUh59/zLCrcFwA7WtDyKa1FvEh3zu7Hz93JUGzxYtk
         oUczjWeeZMjPSx+s/c3Se/IqFA6Atbfo5SO0xYH3KcSSJsxRgseuNb8u8Wq/MIpcSEq3
         3daxIlSRGDBWeUw46A7oGSaP/5FZI98AljH+6IvC7U6RJJ6Hm1P/yQ9LC341s7khODFd
         +DaRbTFFKLvtw/ZeXDy3Z2bFmODZoEvrBPUO2fUgqxakCxI2pKrqtD8/12z3Fbi4Jz12
         4l9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618139; x=1797222939;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v5ZxI+cOwwbSK3bW84umw6KWv5h4e3pA/Z6WT9xYj5U=;
        b=OZu5K1Ybcd5vTG+v4T84qI0Fn7BvZjhTL1NZ6gaCGhhkNFeuUD2a5UHIRwf8kN0DtT
         8l8B1sKu2z8XOuW07aXlRphld8HFCyaSNRxqI1RHR8etoQI1pEx0ff5F1cQoWGmDVvH2
         z7s6jwZifLzRMvOI1x+O6mEgVS8qfNAl472/EwMtI0XWk8oNLvT6t/1LfieoAltQCV7W
         LFvb0LNvCf6FHsZI6rt0cjorgVnWJV5x267OwCEsS/Om9zbtJRjzpqVoKEVLx6oQNN1V
         kQpsDPiAwKn0G2t3Xu1vd2lJgJG+x8hmCPma9RXf27i1GRl3BjN/Gt7Zi9RZuPh7iIqT
         FxZg==
X-Forwarded-Encrypted: i=1; AL+hErHJCdsAIEOjOZy2LPNCgUy004b8zdIuX3YZQT/AqxW4bosXNIL4vF6F2vyLXsoKv6Ucm1AFKv45pralRWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE10K+kLTaHCKoEhmLmAQ8/f2Z6EkwWLCz3bnswEx6rAOdUFGCR
	SvXbe7xqCc23XL+tsglY2gdDwwARG63lRqo6qiRmD5eLenSKpoI7dwJtm3UrIhjHyJOJZvXkATI
	iV7t6GTQnHw==
X-Received: from dyx25.prod.google.com ([2002:a05:693c:8219:b0:387:4a1a:cd69])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:c8c8:b0:386:ea31:7123
 with SMTP id 5a478bee46e88-38752153975mr8925940eec.25.1796618138400; Sun, 06
 Dec 2026 20:35:38 -0800 (PST)
Date: Sun,  6 Dec 2026 20:35:19 -0800
In-Reply-To: <20261207043534.1163844-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043534.1163844-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043534.1163844-2-irogers@google.com>
Subject: [PATCH v4 01/16] perf pmus: Add perf_pmu__num_duplicates() helper
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add perf_pmu__num_duplicates() to count numbered PMU instances sharing a
common prefix (such as uncore_imc_0..uncore_imc_7) so subcommands like
'perf sysinfo' can collapse duplicate uncore PMUs by default and report
their instance count.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/pmus.c | 24 ++++++++++++++++++++++++
 tools/perf/util/pmus.h | 10 ++++++++++
 2 files changed, 34 insertions(+)

diff --git a/tools/perf/util/pmus.c b/tools/perf/util/pmus.c
index 50e9c1c82abf..a4c7e7d926ef 100644
--- a/tools/perf/util/pmus.c
+++ b/tools/perf/util/pmus.c
@@ -561,6 +561,30 @@ perf_pmus__scan_skip_duplicates(struct perf_pmus *pmus, struct perf_pmu *pmu)
 	return NULL;
 }
 
+size_t perf_pmu__num_duplicates(const struct perf_pmu *pmu)
+{
+	const struct list_head *head;
+	const struct perf_pmu *pos = pmu;
+	size_t base_len;
+	size_t count = 1;
+
+	/* Core PMUs are never duplicates, see perf_pmus__scan_skip_duplicates(). */
+	if (!pmu || !pmu->pmus || pmu->is_core)
+		return 1;
+
+	head = &pmu->pmus->other_pmus;
+	base_len = pmu_name_len_no_suffix(pmu->name ?: "");
+	list_for_each_entry_continue(pos, head, list) {
+		size_t pos_len = pmu_name_len_no_suffix(pos->name ?: "");
+
+		if (pos_len != base_len ||
+		    strncmp(pmu->name ?: "", pos->name ?: "", base_len))
+			break;
+		count++;
+	}
+	return count;
+}
+
 struct perf_pmu *perf_pmus__scan_for_uncore_id(struct perf_pmus *pmus,
 					       struct perf_pmu *pmu, const char *compat)
 {
diff --git a/tools/perf/util/pmus.h b/tools/perf/util/pmus.h
index 4e2690633dd6..bbc47f8cabf0 100644
--- a/tools/perf/util/pmus.h
+++ b/tools/perf/util/pmus.h
@@ -162,6 +162,15 @@ struct perf_pmu *perf_pmus__scan_skip_duplicates(struct perf_pmus *pmus, struct
  */
 struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struct perf_pmu *pmu);
 
+/**
+ * perf_pmu__num_duplicates() - Count consecutive PMUs sharing @pmu's prefix.
+ * @pmu: Representative PMU returned by perf_pmus__scan_skip_duplicates().
+ *
+ * Return: Number of PMU instances (including @pmu) sharing its base name,
+ * always 1 for core PMUs.
+ */
+size_t perf_pmu__num_duplicates(const struct perf_pmu *pmu);
+
 /**
  * perf_pmus__scan_for_event() - Iterate over PMUs in @pmus that have @event.
  * @pmus: The PMU collection to scan.
@@ -288,6 +297,7 @@ struct perf_pmu *perf_pmus__add_test_hwmon_pmu(struct perf_pmus *pmus,
  * Return: Pointer to the fake struct perf_pmu.
  */
 struct perf_pmu *perf_pmus__fake_pmu(void);
+
 /**
  * perf_pmus__find_core_pmu() - Return the first core PMU in @pmus.
  * @pmus: The PMU collection to search.
-- 
2.56.1.915.g69d5ec7298-goog

