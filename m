Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260542;
	b=rE5ZihlIVTRbddaJMIQBaSPvDG+rRYutKvvbb2zed4OwKWK1RED+ZZyTSu3zoTNomutj
	 BYwstzNqWKD1fXMFZQAADhvvTGw/VZSULxeZzhm9uvQ8YMRrc8trb73513/OG1ziN4CVw
	 nsLdvpHZjpWafnpEaTESulJW8OsIKOtZIgxcK44MegH+/5DK7nCKpzCK9FCLoeITpNQft
	 z9dmdgsrtMcmMrTI+22v4CWABHmdWN0Nf6Ji4DTXV0HqqqvtZj7D6XnJ2PqKbx3Ov8A8f
	 4E+EqDV7+Gm9oCxiFF+duF0qiEBQjua++IDJ4035GWBDscUM9CzlXO51hcmlYmIiZXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pF9GpYAmoeVzHs9yugZwosuBnlVT4Fi6FgEzGSFHQlI=;
	b=gCpp4jgrAOpmv+4DAPPiNs3RNEzCkeUJgPWnwPagFj40zyrYWedFKh7qFOXvsiT9LRSr
	 ZJaZGz3kaIaMct3mnoWMZmNgc6XHqOirljn5BJJKOSolJ9T/IIPoj23W/zp175I8cJgTQ
	 LKzbbnnbT+nVhIDfRIOVE1L2lOZTborlL2tWP4+OEZ0PejnOOnt++x+PwTUksUOyFD10p
	 tx8xZRzOM86AZraP79+ds0kVesBj+4FVd6gNSUnvFs0aSMBGzw1YLK1y8W3Vfwz9bGdqL
	 inQiWethFDLT/9tW3xX2sRyv+w5oIf6Dwx64CPTfOga0RmH8qcbyk3/BIeEJ3eZulVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OmFB8njk;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14A360A5BE3
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14A360A5BE3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OmFB8njk
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so1044425e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260540; x=1797865340; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pF9GpYAmoeVzHs9yugZwosuBnlVT4Fi6FgEzGSFHQlI=;
        b=OmFB8njkQTOoRQU9zhJ1ICEhqmogyGTXo1uY4GEo6T4uOPYlO3tV/gTH95Cr3ceEWv
         JVSDM5WeG+r3RNtun4Yl+zK0rd1dNZN8VlvPmyahvpug1KaRu8t0bL8dIQ6E/kEBe8N+
         mIubkPShyx9WoH+NVEoBxtD9i8Jonm6szbDTf7uLRLh9q0ntuwNFzSVv8qCK+nBekxkL
         YBT/bsQ67+NWhDTznEko5m8ugue/0ekCLKgunbzOqlPQRdft9p56fgvb2SaJPYzgAo7q
         iEFCbqzCH1mEX9WXD/rMWTZfNddIy4s2rE591kbKr2MBs6GuHCa3yvaEP3AS7bl6KL8b
         gyJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260540; x=1797865340;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pF9GpYAmoeVzHs9yugZwosuBnlVT4Fi6FgEzGSFHQlI=;
        b=uVtTiA1+Uev04ehpHFKIHbQoVV8zkuKmea+Z1e5EOEPdyj44crRUXPwmaS0xSRzBcd
         M4hOcDP+4qIqJooVK9lLGWyxaGmzoHQfHw0dfuZXwbGg5XqEAqae9E7SNmSGw7W8ZS3Y
         EJo2cXDF4znsbQqLwx3jzh9PLQhFaAOkfI+UWZQJInV/hThkpG7Ee293Wm2tQaos8drY
         mU+ZkvSs3g01rhzrBzUa3hGov9XCS33iCsT4OPSuQ2gt1Wq0q7eklX/tgYNTcc4xxWqO
         wzwdeSyX7sK2z763kAOKY1Qnh6fOHgfeoqryrL9rFJKBb474VGvXo9B254rF+7nNCu52
         IiFA==
X-Forwarded-Encrypted: i=1; AL+hErGaJpdwyMHDgET9n5YJAtEefNUqvSwU/CiL3zsGUW0Hy2nWw79be0DEQqB3tb/lyUCwGeK83MFWXC4jll0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wYeIrJm2nKqmwEaVPZJaL3X6s+xqOS9gX5bqXAzRsXdkvPImX
	vdqTa/q0gUImH2NtDe6cEeJCdGE7sO70BHvfEbxKLyndnIc3d67ynRvD77GoBZ9ab0Q=
X-Gm-Gg: AZFdTZf/gh7udIq7xXRSusY7XxFn5T4a3PlugGXaOflJJpDZx6womYGqq9DEbDvVo0b
	oSrkJaw5SUslW7kIpsrkefPsHimuF/wF6itvBL4UfRvgtcwhEHWflkd1kWwtgh8yZWbKdJPUVwR
	bHsPch8NnSkEc/5AvY3JZoJJlfEvSS1P01d5R7Yz65qTVp9AOswQZDmi9dNxgpkn9LiGf/LbvrG
	rsQDEkrRUckdNCPqDRTpBxnVKczQ9ql3OFSZypkrGQRnMnr6EKxPvMLo57cVT5c37PtdUn72/4M
	muZMnF5wHFqDoI56DhWLnbJdltOGgP330wejV1JEcb2vKVPoMZ4wi2j9xIGcGfdYfUWAS4HFkdv
	fXDfjALbY5C88q8pTSfzqbysSy98+AYQXTTgxvGJI+gLAGxeaC+SGwUcFza8MfAnWTzcii3dSQt
	8knW3pk53rqCOFWiHXf0Y5nyp7dTeWsS1B+GkiBXqUp5yDQb3lVBxDNBamEbpq4knlTRGp6+2KD
	RHxR/C6YedF4bHwiiJ/UBVggF0/wprb4ohoHHDNUOXg3JV0tdNaEgyFTDK03eS3RG/+LBetyXcu
	Ay2mEwFoHGMLfnbV4RTXiw84+Q7od0E1+YbGwsMXi/+ERWph/ILvng==
X-Received: by 2002:a05:600c:4fc2:b0:4bc:1aec:987d with SMTP id 5b1f17b1804b1-4bd896af817mr5561385e9.14.1797260539488;
        Mon, 14 Dec 2026 07:02:19 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:18 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:20 +0000
Subject: [PATCH v3 15/36] perf cs-etm: Always enable Perf event timestamps
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-james-coresight-jit-v3-15-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

We still need MMAP timestamps in per-thread mode for overlapping mmaps,
so always enable them. Also update the comment above to reflect the fact
that Coresight timestamps are on by default, -T just gives more frequent
ones.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 498f63b5ee6e..9b853a4651fe 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -479,9 +479,9 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	}
 
 	/*
-	 * When the option '--timestamp' or '-T' is enabled, the PERF_SAMPLE_TIME
-	 * bit is set for all events.  In this case, always enable Arm CoreSight
-	 * timestamp tracing.
+	 * When the Perf option '--timestamp' or '-T' is enabled, expect that
+	 * the user also wants more frequent Coresight timestamps than only
+	 * context packet ones.
 	 */
 	if (opts->sample_time_set)
 		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", DEFAULT_TS);
@@ -495,8 +495,11 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	evsel->core.attr.freq = 0;
 	evsel->core.attr.sample_period = 1;
 
-	/* In per-cpu case, always need the time of mmap events etc */
-	if (!perf_cpu_map__is_any_cpu_or_is_empty(cpus))
+	/*
+	 * Need the time of AUX, mmap and sched events etc. Set it on all events
+	 * so that they're all ordered together.
+	 */
+	evlist__for_each_entry(evlist, evsel)
 		evsel__set_sample_bit(evsel, TIME);
 
 	err = cs_etm_validate_config(cs_etm_pmu, cs_etm_evsel);

-- 
2.43.0

