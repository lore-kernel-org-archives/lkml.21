Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919990;
	b=XYxLsZbzWhay6JBbi+y0UhCdbO8rNw3+cEJ1xwRJ6kStISE9vR9jdPFtbUUfVzCeJHlL
	 HYfcySgPkRONHppfJVOmYlrcbTq+HHsUCnqA4KvwdwTLdVGexnQdWaK8hdECAkVMZ2lGk
	 en5TQmb8O3zY3P7PfI289LMnnwJKowEA51yDoCPJgg4Zi7KB4hMblnkA4NlQj3prx9QqP
	 zDGaSGWGj67rBWQ5Aks10A9eodp/jU23C3p2g2e4a7nldrZkYg3AZ9hJij4+qJtWCWEZp
	 C4bY+21nP8/mbab3588qsFTuYJJT8QWfXUPJx04lcNZgGxj3/7c3Wx3Fzo/mXukyTcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=psoG7bsx6wpkqdpDHxmXnhYkVbWqlkCyXNn5mB1Rsp8=;
	b=TUzveL0lG7CQTkXxIwZsegNH/dwY2BVcN1NLeif6UrDztKpWf+9Yy4DxXYIAdXKDS3k7
	 miL7V3ikm0vgHZ0jl1EYnrdrbOqB5VWHSWmKju5uMo/ZmHytlqGzlxAHE8/vapLHX2wSB
	 zTzKEiM7YZtOOnH3ZvvjafWSJJt5nLBkAKoHFMuWJzKOdU3ox/SNq+nIpySpv8rPqH2bi
	 jjY43F6iUm5yxx1tjOhnWWu3ft850ldWTzLGyFotxnzU5yUcFXjoGV/bbcvRN7vPsoo/I
	 pGQW2DfPgHKoiqyyNVLQ2F1hTEQKNRs6cfill5l1+jmT4iGrESaQJoahF+tgWDzZmwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=csbWRrVA;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857CE60A5BE9
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 857CE60A5BE9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=csbWRrVA
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1473251f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919988; x=1797524788; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=psoG7bsx6wpkqdpDHxmXnhYkVbWqlkCyXNn5mB1Rsp8=;
        b=csbWRrVAPp2MsS3nvGZ0RWtCp4fhB4AQRieVAK7UsBWFxDIbQKTa3ku05Qka9GSzlW
         0GJQHp+L3/K3LS/CCJ2g7nDz69mrqwsbJ9/5r9mU3x959gYHNBRRh6zOuHoq2Cv/ZaJ6
         Crwrhs58dt54cc4jyAmXBYGJ5ddN/e4kVwrRBNk0JWi1V8HpL0MnMI5hgQMxbzxGxXya
         udrmFD88nrqwUz19iO7uSxAXqk860EUiCrybLgLLSL+feNkRn8WNlOUoY86rI/VL0VDO
         +bpNAtW5xi/JdFsWPj8OjxtQMyRy1MDMZ+/mrTpuWIJaNuv6UgErgW8lD09K+akl1RKq
         nIYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919988; x=1797524788;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=psoG7bsx6wpkqdpDHxmXnhYkVbWqlkCyXNn5mB1Rsp8=;
        b=HO1o74Z/PZY1xAAESluLx7HjUwdW2spmHvtKwUVuw3cOIKacP7mLzJ6v016bpT/0Im
         Gm5XxwtZq9LWMi2TWhu+ClYgeuPvkMHKSs3t19PcBuujvtDobshOD8i9hU7ZrX3POBik
         5HOe+IXJZja+kGK8zBT/UxwgqBCiE/pp5TtnuSI8eh2fDY1xGKqRlE9Fddw4Nfqo6op6
         LY+EBcSYa8x7fMoUbbYvE+evyvsWwhar90ghTk0GhtOqYiH/zxnWaFxSs15mUjd4aFWm
         PWAMqtbNyBqwHwDgW/sIxXTKA7V966OaI+3nAj5cnH5s2GZyB6sczlpHO7oVuCddUDkG
         AaUA==
X-Forwarded-Encrypted: i=1; AL+hErEYpu7krHWKtHRi+5RYuJbu67Bnw7W2sgOfDOAlg/rdEnOOJVmFVMFIHZs2JEeXtkDczof9Amfr8RJrnMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE+F0kUEXLgRAxE6+WA7IgGgSqQJndd3k4f3pNypeW2tpIjNls
	EI4ehGqUrLAlXpOuuM/Dpb48WuJGI7+wXIbntXUy6aTxJplzwKHaJIQz7QllsL3HIvU=
X-Gm-Gg: AZFdTZdsurY2c8uq6ZWskJpWvP68UWV4JgHLQyB0G3U+Jgc4K2UT1kHG3Hjpxba/ld5
	2bz3NjECpGL1Bk/O3JChK318JGGemEU1Z7UvonCxQpIGAZF/qTki4Z2ICu8I9CDzsFcv6K72P/K
	m61g7wuHZ3vQ01j321wvCsNnRLwEpmv0g6hJgP/bPVvnBTolTApLxbeOAH25Xs182+t3EHYzJ4A
	46x17KebVwHG8MzV/bsIahjQcTT5ieZ0BgKRPzjx+TAFhUgLpqrbJoe3Izz3xQVQOiISBmzRKmx
	XmrB4nTtN5VX05lCaYzjApqmexFLztE67JntqN4uG/6UObAqbOm/bx6qs3BU0dA6T2dgLEAop0z
	eddU3+IxMeujBZxABDcXfIZN2bON3NOU+RDMVtzAIx8Nu7oYHhgNd7OM4xABFS3Mf6nZ2j7JMP/
	KeD/ASoTBgvClYqPBMJOV6MFI6L7dm0/B4PYELDxNx+86DlOK5rBjWe9PGmdBN6R2PjZUEpdh+e
	/qxAYPj+4PBM+/Ja8LyIzsQtK3LiSOdODJREPoYBjd8RQhVRz6E7f0ANmfQBGOAjoJZeZwTo4Ns
	4HbMa2n59HFWBeadDnRPGDcCjSKSCE50
X-Received: by 2002:a05:6000:38a:b0:48d:ff0d:cfa5 with SMTP id ffacd0b85a97d-4e049317223mr11961488f8f.47.1796919987996;
        Thu, 10 Dec 2026 08:26:27 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:27 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:49 +0000
Subject: [PATCH v2 29/35] perf cs-etm: Invalidate OpenCSD's cache on MMAPs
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
Message-Id: <20261210-james-coresight-jit-v2-29-981dc795deb0@linaro.org>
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
index f7d61f85c853..752fb11e7253 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -74,6 +74,15 @@ int cs_etm_decoder__add_mem_access_cb(struct cs_etm_decoder *decoder,
 	return 0;
 }
 
+int cs_etm_decoder__invalidate_cache(struct cs_etm_decoder *decoder)
+{
+	if (ocsd_dt_set_mem_acc_cacheing(decoder->dcd_tree,
+					 OCSD_MEM_ACC_CACHE_INVALIDATE, 0, 0))
+		return -1;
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
index f8a2b3eaa730..15657d7d8b44 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -2675,6 +2675,25 @@ static int cs_etm__process_switch(struct cs_etm_auxtrace *etm,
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
@@ -2716,8 +2735,21 @@ static int cs_etm__process_event(struct perf_session *session,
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

