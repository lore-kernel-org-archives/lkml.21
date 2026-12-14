Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260547;
	b=JqIldtNI/8DKmaSCVIIY/JmP+RV74ievkaXlVHNV1SqtUqCfyL29V+9HUbbjB66sKMFy
	 KZjVQ34dsGI5nn6fps3JVAOyGxRi2xbhNFyRbZ97Ob6adz0PiePsWCyWD82TvZDyrL2iv
	 gWuFlWlUf1eZUyCubFGTO2O56843vIE2f4s831l0LzQvdbTFZsyiE1SRhFaCRpveGhXCe
	 d1/wTH7+GONumpF17whJo0lIcEi0ahebm0hB7ULCdhUFCJqp9GNiRVnad9miG7ku11S0x
	 iGYlD6k5yvqyFT4CGbSEOvo0h7srFGLslIfF51MNlaD6QLQTMspQBwES9kF26tqgJkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=avJO+SLPsZNXHf6Ck/83q5HsUOUIVcgRdYitgA+Mev8=;
	b=wttz90NnU8S+zDbdHFTht0T7O1K+3oFHgxP2Wa6iaU+zuS9PzRcZcKMBD6HMwqSeAF0o
	 HmxyRcjXkeF035JK9HgR0hCJcF+RUJfXKF5BkrLH8zxq++Yd24lYIhssVuif9DqKm53dd
	 y5NaLB7XbAtMQJTLJFXilrifmU8nmjx+guMNWuhOE51q0MQfA/Ar5fZZ77JiAneJtp5Uc
	 i9hOdcdkYr1t3ZbhU2jEqgBVsBsIe1V6vNsmVMuNxhyrcgM5jYnjozzIsHFOgsqba6zQt
	 cTZvuKpC5BwHkzvS8SP5/8D9lfO7qrxBC5Ei000WBBW+Q7YVT4Fdf95WZ/RkDW9vKYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="YwjUb/IO";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5F5606B442
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF5F5606B442
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YwjUb/IO
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so19059405e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260545; x=1797865345; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avJO+SLPsZNXHf6Ck/83q5HsUOUIVcgRdYitgA+Mev8=;
        b=YwjUb/IOxmGUcflECagjQat4J92E+FPfo4XV4X+/lDqcihKx1i5JJbc70kKR8Ajpfk
         8sRtuLE3YbFCf7tj+AYFY4LGwhC2tJ3Wfyz6vI/5qhYd6V0NN9TF8wviMI2qCHhG6z5t
         n4xOl6QTLm2gQxgsJVzukLGLa2GVZFYk772eBHJogu/o12UyDF4+8ND3An6NJ1w7+DWL
         dpOk3qtiGuc1iAiqWw5poejS9BPdha2Aa3E1cKtxHqaRmFNbegiKM9EibkABrcWyAu14
         0hIiqMobF7jpWHDOWy+xuM5rSAXkwXfqxeO6tkp8tJWE5qyeHNhx5sI52syek/DSL6gl
         zyOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260545; x=1797865345;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=avJO+SLPsZNXHf6Ck/83q5HsUOUIVcgRdYitgA+Mev8=;
        b=wdSfQU2C4/e3eyqqTh+iNGEr75Nvlw9b+Iy3AXrPJ3M1HO1ihyyoyzV8h+vdeLFiNS
         Ot0ivDXV1lbh7cQc4bbGpPuGdbp+bCx+pZYEPnmxAaOCevO8rdhx21pkIfSm5YSN5Ed8
         YU2sDtqSmAQxu60e+p+ZuLPauJN0eCZNzACxJdU8CdYyh5lOxuTljggPuVJGtNggkVsD
         RkYbf2XhJ0iztPhh/EZthXMWd9nm4UkYmO5W/QsA+M7/qD6UChjVJsBOpU/cDwcyi6a7
         Kai7BqCOfJ08jdE4kFgdosV/96o2I2hPHmYAusm+RxuQaX23jUd0Cwuj72S+xLWN46+w
         cSKQ==
X-Forwarded-Encrypted: i=1; AL+hErF7LQgp7cPwLSsD5a1RvAPv8S/KkUFDhTnqWQtQQs7Hj/qSoqt0yCNjFsQLqPu19yHX20RHKwwBEZ+1heE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Tif019iBGFrYOt0ho3eM68tMst3G3Jv6NaVmkfaAdaU6F1h8L
	5p86f3yIwKl5241lmLuNDeorIfHMpjA31H95hqhxybOgH7BXqx220BfvrNAs3YF0g+w=
X-Gm-Gg: AZFdTZdBPlggN+WBJcgbW1jWbLFzfd7hkNI6GarBDePXPgHkm7HZImXKvQQB1BoIP5O
	eZGsZzI4l5XLJnU/a64CpijUB6Labv2ybgeeo7TRyL9xlH/FGulqjlJB/jXuuQPf5aeeZDO7i7Z
	NgUQYawufOrkFEQMOA5dqsTsweZFsZqrJ4oIQ+D75rg6q9Bn5bU2T5HByKaXniFVvFIdmXyeGLn
	NQuRuIAF+5Hmi/BCtoO1c9KTg9D5JFwghYvx9nEHOF141Gf0S+Q099tABWkxP5AD6+f0mgCp1pt
	RNhhoV7pRwa5/d0HQQdqsf5kjngKYszCYMwAZQ+F9wCbGIgqlPthG3jv2mpifXqZX9SZ0iktasQ
	PAKuZdbzQ6OMAxDidn8AG4PN7UNyQ9p8Ir7/Q1Zm4CrRz5QkD3vAIuYuFslnaZqVM1CnnlYXoaO
	jOAAqaDabBQQ7w2qPw9q7Lo9xq3oPyoW+7yZcsUxEHqvfZV9hTIYD7cqbQpovE4GuTQuQdGrWNk
	Yf7RqsGW/5k6sevTFtaqpAMtdyYjzIe8MmU58Qyyu9A9qidv4UFf88SvXt+SCbaSnFnwHvMjtIA
	UyM6VuaSoBirefu+wIUB0TOM7z5ZMSFY+A==
X-Received: by 2002:a05:600c:310f:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bc3689add8mr116353205e9.13.1797260545112;
        Mon, 14 Dec 2026 07:02:25 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:24 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:25 +0000
Subject: [PATCH v3 20/36] perf cs-etm: Don't special case per-thread mode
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
Message-Id: <20261214-james-coresight-jit-v3-20-ded477841da5@linaro.org>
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

This was always an extra edge case to have to understand, and keeping it
would require another new special case in the following change to add a
timestamp decoder tree per trace ID. Removing it makes both cases
simpler and nothing is really lost anyway. The only change needed is to
seed every trace ID context with the TID from the AUX record, rather
than only updating the single special context.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 41 +++++++++++++++++++----------------------
 tools/perf/util/cs-etm.h | 10 ----------
 2 files changed, 19 insertions(+), 32 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 9c0dcf29bcda..debc23bf8b28 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -51,13 +51,6 @@ struct cs_etm_auxtrace {
 
 	/* Trace timestamps are available and not disabled by --itrace=Z. */
 	bool has_timestamps;
-
-	/*
-	 * Per-thread ignores the trace channel ID and instead assumes that
-	 * everything in a buffer comes from the same process regardless of
-	 * which CPU it ran on. It also implies no context IDs so the TID is
-	 * taken from the auxtrace buffer.
-	 */
 	bool per_thread_decoding;
 	bool snapshot_mode;
 	bool has_virtual_ts; /* Trace timestamps can be used as kernel time. */
@@ -715,14 +708,8 @@ static struct cs_etm_traceid_queue
 {
 	int idx;
 	struct int_node *inode;
-	struct intlist *traceid_queues_list;
+	struct intlist *traceid_queues_list = etmq->traceid_queues_list;
 	struct cs_etm_traceid_queue *tidq, **traceid_queues;
-	struct cs_etm_auxtrace *etm = etmq->etm;
-
-	if (etm->per_thread_decoding)
-		trace_chan_id = CS_ETM_PER_THREAD_TRACEID;
-
-	traceid_queues_list = etmq->traceid_queues_list;
 
 	/*
 	 * Check if the traceid_queue exist for this traceID by looking
@@ -2198,17 +2185,27 @@ static int cs_etm__get_data_block(struct cs_etm_queue *etmq)
 	cs_etm__flush_all_stack(etmq);
 
 	/*
-	 * Per-thread mode still uses a queue for each CPU, but that CPU can run
-	 * different threads. When the TID from the AUX record on a CPU changes,
-	 * re-initialize the thread using the AUX record/buffer fragment TID so
-	 * we can start decoding even if the context ID packet was cropped or
-	 * they're disabled.
+	 * When the TID on the trace buffer changes in per-thread mode, use it
+	 * to re-initialise the thread on the context associated with that CPU.
+	 * This allows us to decode accurately even if the context ID packet was
+	 * cropped or they're disabled.
 	 */
 	if (etm->per_thread_decoding) {
-		struct cs_etm_traceid_queue *tidq = cs_etm__etmq_get_traceid_queue(etmq,
-							CS_ETM_PER_THREAD_TRACEID);
+		struct int_node *inode;
+
+		intlist__for_each_entry(inode, etmq->traceid_list) {
+			struct cs_etm_traceid_queue *tidq;
+			u64 *cpu_metadata = inode->priv;
+
+			if (cpu_metadata[CS_ETM_CPU] != etmq->queue_nr)
+				continue;
+
+			tidq = cs_etm__etmq_get_traceid_queue(etmq, inode->i);
+			if (!tidq)
+				return -ENOMEM;
+			if (thread__tid(tidq->decode_thread) == etmq->buffer->tid)
+				continue;
 
-		if (thread__tid(tidq->decode_thread) != etmq->buffer->tid) {
 			thread__zput(tidq->frontend_thread);
 			thread__zput(tidq->decode_thread);
 			tidq->frontend_thread = machine__findnew_thread(
diff --git a/tools/perf/util/cs-etm.h b/tools/perf/util/cs-etm.h
index 71b1ef321625..ffe3a33885a7 100644
--- a/tools/perf/util/cs-etm.h
+++ b/tools/perf/util/cs-etm.h
@@ -195,16 +195,6 @@ struct cs_etm_packet {
 
 #define CS_ETM_PACKET_MAX_BUFFER 1024
 
-/*
- * When working with per-thread scenarios the process under trace can
- * be scheduled on any CPU and as such, more than one traceID may be
- * associated with the same process.  Since a traceID of '0' is illegal
- * as per the CoreSight architecture, use that specific value to
- * identify the queue where all packets (with any traceID) are
- * aggregated.
- */
-#define CS_ETM_PER_THREAD_TRACEID 0
-
 struct cs_etm_packet_queue {
 	u32 packet_count;
 	u32 head;

-- 
2.43.0

