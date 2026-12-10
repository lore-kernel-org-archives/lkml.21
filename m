Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919975;
	b=Ju731NsXlfB3QzeVYYNVy0+l/3BPzp1A3ey6leWGrb5+eHk2tzwRsmd7ho/NF+cQ6z9v
	 pj21w6BksAvkRM6QwppE2IeHe0R5DVRJfU/hpI7YEcWCy7plaputE2+pSuXj+BtwAkoLW
	 QyOb1EIiurv+/9tS5A7tfKIvLE94EynNotCyGAWc3KC9DCA5nM13xh+qUvB9il9dbhw1D
	 UV4YEx6g3tt7UFZMbIjgZTPpw1HN5NTtAfDuzX3Qk+oVR1zx9MaBQNWLZEqQsAJAMpMF5
	 fV8G6MVgA7fPzZJ3PilypdBZbylZQaUSLE5gAIVZhJqP2g5vwRsgtzhTuct5hg+7iiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LgJ8rjvYkBYBkoWffggbcRDgyGHjF5UUVD3pCXNPiIQ=;
	b=bUSIBYlqgtm49e7AC/ISszq3LUuYqKhUxnIzRY67Y4neRxs2D83xZ9NC/03PZMasBglH
	 prRRz8Jitvj9EBT1E38fJZxVLzjr8BvXW40wcE4fGWno4BqVXgKmOu3WEF4WBQ6HdwV2y
	 eiTDHGIM2yO+DsFlQjz/KhVO1TkCQ6DyDekl3yfNDi4qKC80HgenYfO7iXT35wWgy1a3j
	 7sbkDLwjxcAsNabj+SqR754TWQ2ORACsqeNFjjQl48WXIYfWcWW7h8gf1pFDT7vRnoPg9
	 zOjt7ooC41NrJ/GYuqm6zXA4sagW9gVcJ7cXXfEH5827QAd2A+J3P+2CWuPQW1iX62g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=W8Qx99IF;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C77606A6AF
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C77606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=W8Qx99IF
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1cb35093so111815e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919973; x=1797524773; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgJ8rjvYkBYBkoWffggbcRDgyGHjF5UUVD3pCXNPiIQ=;
        b=W8Qx99IFCWG/JWck7Z0bR/cYJffTBe7oxg7KKT6iixEJHnenCFPzsyOcHAMjCqYVmV
         6+xTgAkffWrJ6Av5i8I8u8iX2VtFlS5jzgEqaHWllJa1sI0aA24Nb6+nOX92LODcWLuO
         DGxRA/CItsd/z9Hk1RI8npt23pl6upqzs7msABJF1NdJoG8o3D06dJ1zPrdgKpwHYDA/
         H4md+dSNUb7kZ5mQo2042fw30LvYJqaoGmR9M51oBYcAoNiPsDHJUItHfH7H7d75woDT
         6HwyDnB4DXYS5fKgw8eCds0tZXsH7uQ++jnzLfu/Pgl3X5riYI5fWidWpfWq6ig5ohpz
         lF5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919973; x=1797524773;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LgJ8rjvYkBYBkoWffggbcRDgyGHjF5UUVD3pCXNPiIQ=;
        b=FbreILoGITl01QcsWZO7NlpfmmJumsHLX1ddVQnc9Q+XeYf5SeplCyVmhFBLknkBxy
         yTdVuWDcV0aqC7lKzBbevf6ErHAv8RleWAaJGPmkmZRtFHqoV8iCF3yKjCkULgWfDNgz
         wUyUbh5U0Nyt69BTirySnuDBfNbzM2bdYmKcraOMUPCnitT25SQ95lJ1wW/QaUZYwVic
         /n6MODzOioUPrwuRg1L+/xXfmwb7UpEWaD6aM2xa3ta0XzMcLsfqjqdXGlQv0wmHkxPe
         1dr/Bf5DUQCTnHFpZNkDIyBm5H0pAE3eWWdkwvpJblorZok7FQRgQ0ljvAUuWCbEgxmG
         /7fw==
X-Forwarded-Encrypted: i=1; AL+hErElsyHfsy5vq103EC1+3fABQyzqE/iZmb6Vq9cx98XxGmLkDFBfPXl4ePsXKXitIO+/GrNmI70qeI4NVPI=@vger.kernel.org
X-Gm-Message-State: APuU4Z85TBNnxUbyV3uf0xX9Ep6/O1RWoJW6SrcWZQ6kQycDJkQr0DMg
	J5HUTOhhMntHenY1sxRI478sEEL5GLpYdLTKlYCtRlfwpyORv34zoHBo76MIb6vApfQ=
X-Gm-Gg: AZFdTZcHijaQNnTVdJe53+vGdkV4cjopWmCAKMGF2nOU1RuvUO9DQrs5r3EHMaw0Ofm
	EfwE1tvrvIgQR9u12QxOzDtzFw96JCz5Zoos2jg3bxaGtOqZApnypPnMjpUoJTq7zlq94CLLUND
	G+4mgDgX7JQJAkBhEgKDMokUPzagBNaD7ln3KTRzMlP6GhO0Aex+n6kFiR7xpIirOXBZTNE17JX
	X0B66A3CRDSRNtkYX+XGIVKcngph4OCuFwzFxb3TPVqKK2rDYEWJvKmiZxaG1itmMEV/Yj4Nyln
	y4rxc3XA/3ThRdxvzpVlZpVxzh+3naaWGxEaa30/V9/g8IHphgjkP3iFhzaY5iF7R8wqjpNPGUN
	5qu7Tpl6hYlJzMK9L6Y+0aGWcvkfHus84/BYBcbyy1/gL13iHz3lKoEn+RAFz+8SIJ6OTxTAaWe
	SQOWCvD1/B6qqcYGFKONh3ZX9OAmSipMEh8Zf0N3NagXABPL3j+R+tFz9sJ/ZlURt9e/94WhhHl
	g0W5ZlsZA5B3dW8MBq8VZYTtUV7NuGXa42oVXMamwomfzAZcmIBAfitIifFRR9WxO0y61nqgkAA
	lLAl3VMy2GB102LbYTcdbBp+7oEdkYcF
X-Received: by 2002:a05:600c:c4a7:b0:4bb:b0d8:333c with SMTP id 5b1f17b1804b1-4bc0ed3913bmr124547795e9.31.1796919973212;
        Thu, 10 Dec 2026 08:26:13 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:12 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:35 +0000
Subject: [PATCH v2 15/35] perf cs-etm: Always enable Perf event timestamps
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
Message-Id: <20261210-james-coresight-jit-v2-15-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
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
 tools/perf/arch/arm/util/cs-etm.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 5a64c17cf254..28aaaabf36bc 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -456,6 +456,9 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	 */
 	evsel__set_sample_bit(cs_etm_evsel, CPU);
 
+	/* Need the time of AUX events */
+	evsel__set_sample_bit(cs_etm_evsel, TIME);
+
 	if (!perf_cpu_map__is_any_cpu_or_is_empty(cpus)) {
 		/*
 		 * Timestamps are required to interleave samples from different
@@ -479,9 +482,9 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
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
@@ -495,9 +498,8 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	evsel->core.attr.freq = 0;
 	evsel->core.attr.sample_period = 1;
 
-	/* In per-cpu case, always need the time of mmap events etc */
-	if (!perf_cpu_map__is_any_cpu_or_is_empty(cpus))
-		evsel__set_sample_bit(evsel, TIME);
+	/* Need the time of mmap and sched events etc */
+	evsel__set_sample_bit(evsel, TIME);
 
 	err = cs_etm_validate_config(cs_etm_pmu, cs_etm_evsel);
 out:

-- 
2.43.0

