Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260562;
	b=cTgX8NcLNGvRn3QMagICqmON4LWpIcvl4yYvJaDbtS4l1L1e2i6K6bVNLmfLMmUD7gpW
	 Dk5q0mPPtKkFJjzOd6YhkW6g8ZHKIzLcx/xpHEOskAjMX+FSX0YmrhU1ZtD7qMZLmAxg7
	 h7md7pNJodWu4mcyMnfJQUMWcFt3id2SMa0Cap90I5vHy1Z6uuscXMuaEIVRdOc4J+L86
	 vgJZ2e3aG9KtOuZfao5FZ2GrRndCNOe9N2glEEMcd3XwQK1EzyZOc7xGOSE4sn0azJ9RG
	 xte/cn2Ft3mFv7YomX6Fx0zLNmm4zO43FUNx9/gqNezG69+nu/XzO954WGXU0Ur80bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=l7e7ZLynLobWNwbZDQWwu7Ca33veweIi/IrouW7L9zE=;
	b=saAnU9KGjJtFU1Y4WRJ/7izf1hbD+p1o7n/lm1MG5+S/3r7Onnem27MLrEKv2ztJQBmD
	 YttW7xr79EjEBPcdOiB1cK7tlEyDuSkXuVLprObdxu3E52GEYpJL9nWo3xRsC8iw5J+5k
	 F5jSw+xejgjijolHwbmpk/ZsDMpw/TdAmfju0KUdyvD0fwkDeC7m1HR6+HpNEvKHvXDYA
	 9/wLY37PjQIFepOnLBaOGIx8NlMQkVI79i0qfKrklcVigVrWP98Z7XB7SAf0Jdy1PLvpM
	 yvs6BsVtMTuQESDMNKJ4dk4WglLrCD4RuoTj7PxoN5cBkCjJKcqBqORoxJpqki22qXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="uN/ceX6L";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C453F606A6A5
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C453F606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uN/ceX6L
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so29821345e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260560; x=1797865360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l7e7ZLynLobWNwbZDQWwu7Ca33veweIi/IrouW7L9zE=;
        b=uN/ceX6LtrRwmrO/I/qvckXc94tMg6kKQIvzerk4WTAeJ8vGRbi8YI/FjF4WrjZ/Nj
         zeDARmjWGxAhuWaxSCbjqAYzg44q70LWrSH0Ke2faRN6O62FtofpbiCIDRSiga9jNxfJ
         p0b9Os9dUU1UIEDGxlSDQh7JWCys9LOe6+ekUL4w0anAEOz7SkCKVv9+FVwQKFoeEVmx
         1dtzs3Xy7aHJVwZsjp1+c5F/x8u721Y5TV8bNRanRpZIbWklgl6m2bN+q/FDyclZ6qNY
         rBINUoyK4ulJg+OKF5URveUK3HdrN1lx1YaXEjISLxlCz8WaoBJagtxBCtQWsoQ4y2xU
         F9dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260560; x=1797865360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l7e7ZLynLobWNwbZDQWwu7Ca33veweIi/IrouW7L9zE=;
        b=atyYvi4zT9VMGA4mQkOM0xtbRXxIjck30bPB5eks68ksc4aCENs1mK5s2xVS4oXrAT
         P2Go4zkZ0v9T9svukbPankb+ZyFrrE1/hDFTGHOSDY875fIUvytVMcK9MEBYVeUbZOAt
         kz3FT2oWBkXgAEHbbmCfnTusohLheV0LoLcBrzKUJzxs8wTt/uLhGA3Ld7ZBx1AMsEt8
         lmpgYTjGRC+kc8CXp0/cEKKx06j3sUUid87H3nvuiifu7QU2JGnM6c8NU2ZVhl7mpeWw
         38VtEbSdjstq4P8M5jTLW0wgnkU5kBhhcf7nq7pacLAxf0iKPiAiBX7ByLY2bPZg+gji
         Vkpg==
X-Forwarded-Encrypted: i=1; AL+hErHTyn5YtbDbuy790rZypURuA1DAKXWJWfiuEX9hQANGbXuN5RzjQ5Df3XDekD6Lyo1GhUxjHLFWqcKljm8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lVFxg1Eh+z8OsOshxRS8jR8g9BWCjzX+2NzYRu0U7dGMo7zvE
	T4+yRPvJtTRifSSehkqoepwVE7J5DsRz5l8UFuYX0s5+z+b7Ys9eConGQqoCzzkk3aY=
X-Gm-Gg: AZFdTZerThCGe7dg8btPQRmJzKoUtYsnA/hLdrUsXIMwhTlF9LtVfBgITUCC/AiIKuq
	d1ufqShtGGrVDTvi85FBZ9XM4wCYElaBTeLsfEs8Oo8jzilIvxzRybK3c+gJv64WdXuXoNBoq87
	lZi+GUdWSye9IUyLv9MlK0UrhGVSsnc1jIHi4rogAFYalVpFf6/xXFZ6xUmaiYT2zm7Ei5EsPR0
	nmkWM4ODu8/DvRm3ExsRdD7wyXsM+ULLpyr4m9KzCUHEKYb+hYgR8/1hR+NnGP870JSRs59ZxMO
	u/9yATs4TGOfA/k5X652WFPwhiuyVfTYHvhGVzXLY495reFN9pCji6UqDLmkF0O2nYb4PsNfW4F
	j6o5RIyh8Q8pJGumMviVblKkmiKQ/x+n8oUCPl6Fs27Y+C99ry6NTndzjF1I0tIfIpBv/Gx9B5q
	eu3fyUc+0HjPdipDl4siTh1XcWF8KV0EQoLgSOO7gfuDJAfiKjJsNDiGvCzGt6GBfAnlVwMk6gx
	b9n/3VWCYw+/Qa5ijWDBS1kjR+Udr2iSgcSxkJc6mLsQ0AdRxjLHxsp7Y0pTBmnsUbuKlqJ9hBt
	aFzuYodFczNEbfewGyvTETqf76tIENHG
X-Received: by 2002:a05:600c:310f:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bc3686ed96mr115996655e9.7.1797260560254;
        Mon, 14 Dec 2026 07:02:40 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:39 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:35 +0000
Subject: [PATCH v3 30/36] perf cs-etm: Invalidate OpenCSD's cache on MMAPs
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
Message-Id: <20261214-james-coresight-jit-v3-30-ded477841da5@linaro.org>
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

OpenCSD caches instruction bytes, but with a JIT runtime a new jitdump
mmap can replace code at a cached address without changing the context,
so subsequent decoding can use stale instructions.

Invalidate the decoder's caches on MMAPs when virtual timestamps
are enabled. Without virtual timestamps there's no proper ordering so
this wouldn't increase accuracy. This is unlikely to cause any
significant increase in overhead because MMAPs should be relatively rare
and OpenCSD invalidates the cache on context switches anyway.

Use the cache invalidation operation that was added in OpenCSD 1.9.0.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c |  9 +++++++
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.h |  1 +
 tools/perf/util/cs-etm.c                        | 36 +++++++++++++++++++++++--
 3 files changed, 44 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
index 35a607b4cff3..a3932d86952b 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -74,6 +74,15 @@ int cs_etm_decoder__add_mem_access_cb(struct cs_etm_decoder *decoder,
 	return 0;
 }
 
+int cs_etm_decoder__invalidate_cache(struct cs_etm_decoder *decoder)
+{
+	if (ocsd_dt_set_mem_acc_cacheing(decoder->dcd_tree,
+					 OCSD_MEM_ACC_CACHE_INVALIDATE, 0, 0))
+		return -EINVAL;
+
+	return 0;
+}
+
 static int cs_etm_decoder__reset(struct cs_etm_decoder *decoder)
 {
 	ocsd_datapath_resp_t dp_ret;
diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
index 663e3bbb2e2c..f058bd9b5ef7 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
@@ -103,6 +103,7 @@ int cs_etm_decoder__add_mem_access_cb(struct cs_etm_decoder *decoder,
 				      u64 start, u64 end,
 				      cs_etm_mem_cb_type cb_func);
 
+int cs_etm_decoder__invalidate_cache(struct cs_etm_decoder *decoder);
 
 const char *cs_etm_decoder__get_name(struct cs_etm_decoder *decoder);
 
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index a77a48c22396..3d5d8b1aacc2 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -2682,6 +2682,25 @@ static int cs_etm__process_switch(struct cs_etm_auxtrace *etm,
 	return cs_etm__associate_tid(etm, sample->pid, sample->tid);
 }
 
+static int cs_etm__invalidate_cache(struct cs_etm_auxtrace *etm)
+{
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < etm->queues.nr_queues; i++) {
+		struct cs_etm_queue *etmq = etm->queues.queue_array[i].priv;
+
+		if (!etmq || !etmq->decoder)
+			continue;
+
+		ret = cs_etm_decoder__invalidate_cache(etmq->decoder);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int cs_etm__process_event(struct perf_session *session,
 				 union perf_event *event,
 				 struct perf_sample *sample,
@@ -2723,8 +2742,21 @@ static int cs_etm__process_event(struct perf_session *session,
 		break;
 	}
 
-	if (sample->time && sample->time != (u64)-1)
-		return cs_etm__pop_heap(etm, sample->time);
+	if (sample->time && sample->time != (u64)-1) {
+		ret = cs_etm__pop_heap(etm, sample->time);
+		if (ret)
+			return ret;
+	}
+
+	/*
+	 * Invalidate _after_ popping and decoding. Perf only updates the map
+	 * after returning from this function, so that way decoding doesn't pull
+	 * the old map back into the cache again.
+	 */
+	if (etm->has_virtual_ts &&
+	    (event->header.type == PERF_RECORD_MMAP ||
+	     event->header.type == PERF_RECORD_MMAP2))
+		return cs_etm__invalidate_cache(etm);
 
 	return 0;
 }

-- 
2.43.0

