Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260545;
	b=pF68Dy49z3T4oV8ErPcdB1eMkB4+PL0fPovI/CNHI1t1wZoLuzZtTNwyg955fyJU4JWx
	 RgCED0+fkCpWtSP39OBa4HWCQ8CCdPaPbX2Wde0rZVI8fZqqc3Bsm6LnNMk4LydFrHV9S
	 HTdjKs42MT2LNJmMwW/XQCDsgYlv8qvYQscYJ4GmGUWOLXL4TV4Xa5RfcuMBdlOvYwPJG
	 78z4EAsPamrU+XyuiEqgRh0NolIbRAKdY9MDrYdacyK2QNhetKHuUlT7wqVu5Xg07G1vS
	 9NRDkwT3J3Oo7GTygBI7EW8yv2nb29/PF/nUhyDIF8FvmEg1oVwQei+ZBDl8qO1WFkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vC3gLHKPOfsBFP6Nxq8zHn6LE7mSd72uRcTG3/IHXwM=;
	b=gwgWRQdV3IAZ7598m1aPGL05glFzgP/3+SiyPJLUq368NNdg+hg6xbhSiqYQslTKMylA
	 XIDLu9FF8qkqXnFst7DZMBF7UVEwdx3/IFHmgruQpqe15lDtBEBlnrcLt1VvqRv8yldaF
	 aOvIudaldxgwRM8qgI5F1biuWqqnq8cN3pwOvt8bUIXzlGKUzkLYZU8m5nAfo3mz6d2ph
	 2dXWYyqWRxHPyGfi05qm5yGwPPDG2Cb1wS/UhBk+iYdJpSv1UeNvEyqsCCWaodRm+NrnB
	 D4iDnIqpyzhBhIwawAM1HqXfMGIzHEzv0ZsBrFa5F3F/G3FEAF+jligGU3QPXBQduWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wh3jLLdK;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10C860A6F6D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A10C860A6F6D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wh3jLLdK
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-49412eb1474so1967645f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260543; x=1797865343; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vC3gLHKPOfsBFP6Nxq8zHn6LE7mSd72uRcTG3/IHXwM=;
        b=wh3jLLdKKOBqR7CEp4weAMSgkNNW5hKb9HE45Xmci2c3HkSn3iFEJY4GI1oY55hUiF
         BRMEz35r0mU3T2de0aT6Gr0ir7AIYlohT0XwYJkK/jvGrehDfmaDWkczKUKryqUqG+ig
         1lb/IPRBnosibEhXJTDie3reOTE9d53MKikV032MJG/5zrJ70s3DxjY1kGB+P9/An9Gt
         uwt15Jo2FfDGHVefD0cjqvHOYkno+Lw4LoeM0n76RK6hyNtrroT83xZVnwlxBdybRmvZ
         nMgfcrMW05t8YBsUEm4bab7dVcRUE0rasnsKYFdDNyMxBY5k2Of6DnwY75DmgW/Z+2OP
         zbqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260543; x=1797865343;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vC3gLHKPOfsBFP6Nxq8zHn6LE7mSd72uRcTG3/IHXwM=;
        b=2gmUbLOj4ytDuYe1aoST1RaSy6ZiThEOJqwLzn8wyf+5doanDAZm/reBMzchdfxKcI
         M27NKvJCCwbD50lAhZxeVr1GAO8XgJ694ExR0LaoYj0tZzaTeSKvBDLpXiTuQHG71TGc
         2OyztWGYRaRJgYlIMAwMox+ENzoApZY8S05n3xk8oIex65zUZ7go3waO20dS3lgDz8o+
         s8TtRuWV+/WlyjIyN7//nlFj4KGVTLcbN2wpP0GlGJut+nFsPeBft4j6wxfq9CpMSymS
         hysG3QJpJxQx3s7wMabO0gjJ2nxFsg93asgAwaDIV1K8FS4rA87PoXUyxVG/MkevwEBD
         +/Bg==
X-Forwarded-Encrypted: i=1; AL+hErGeKO0hcIdjTV444Doa8nBCgbN5mEHw+RQ5xSzvTaEB0cH96Vmh3m/EUzJ7RDTrskgt2HSrVKew7CWjqT0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZwNXbQeNkpgxirjgXxuPp06Zs7Tru9RlBBp4xaaBCA+dT6agI
	rf6vooLs1PhFEUlvefnsXlK52GCJG0T0BkAfZe06/0MhZpU2qHSDdtcNfxP3ylRbmPY=
X-Gm-Gg: AZFdTZdJz3z7GCZoxWb5AEClskh52m9MW6wt/9uYb1m8aB51uq4jKM0/GLYAH57ASNW
	gFIrFnsMt6adPayQwMDY7kRWljPS8VxPwsOpnMNjoeWS5dol2LSAcyh3NPHcmyd6LrZUa06GVOK
	l6ledJNRnT6Ie8lbrYecHOrL3FFP3TCkXN4IM4I0n+vt1LrcyYq51sqG+FakBl3o2nBC0wvLrbH
	tcKZTY+KRFZr67p/D0PcLEppvH3Y9OHjr18oNJq7umTdbV3nz4429+Q5DDQReAW3eJB81mJNURb
	56j5v1GfdahAyMx4MZSulIUhHMv/kQtOZ+KflYG3+QfbZ9VHYVRMttvbkbVbGinzYDBPRfz+Uz2
	otAym63YpHLewK+kKuT/b7JWL/qIjm1Y+8/fW1fz4ULxcEAnMoUAVSgXC1yXcTzaNRVXSoksVzn
	q9r9LwKBxaq322qHWFhMb45Z4T8ZK3zANve31o8iqI214kpU+qb90BOgpSXwuWVxyKSfMw34kR7
	hnKhfZwA4LBlhg/PY3SL8/NcMqAACjsDRFG11VCln8WARuXOl/mJKHfYWvxRuRkXcn8XW6mchwu
	au+qCk+5zHefK9Eb8Xp6fh/5AfUBRAye
X-Received: by 2002:a05:600c:4e47:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bc9068fdcbmr91918335e9.17.1797260542918;
        Mon, 14 Dec 2026 07:02:22 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:22 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:23 +0000
Subject: [PATCH v3 18/36] perf cs-etm: Don't buffer non-timestamped packets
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
Message-Id: <20261214-james-coresight-jit-v3-18-ded477841da5@linaro.org>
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

We're going to use the same decode path for timestamped and not
timestamped, but we don't want to buffer non-timestamped trace
unnecessarily. Buffering is only for searching for a timestamp and doing
it when there are no timestamps only results in not generating samples
in trace order.

Let the backend know if timestamps are expected or not so it can decide
to buffer or not.

Rename pending_timestamp_chan_id because now it just means that a packet
is pending, either due to a timestamp being found or the first packet
decoded.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c | 50 +++++++++++--------------
 tools/perf/util/cs-etm.c                        | 23 ++++--------
 tools/perf/util/cs-etm.h                        |  4 +-
 3 files changed, 31 insertions(+), 46 deletions(-)

diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
index d260d89453ef..895e85a1f54b 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -259,27 +259,16 @@ cs_etm_decoder__init_def_logger_printing(struct cs_etm_decoder_params *d_params,
 	return 0;
 }
 
-static ocsd_datapath_resp_t
-cs_etm_decoder__do_soft_timestamp(struct cs_etm_queue *etmq,
-				  struct cs_etm_packet_queue *packet_queue,
-				  const uint8_t trace_chan_id)
+static void
+cs_etm_decoder__do_soft_timestamp(struct cs_etm_packet_queue *packet_queue)
 {
 	u64 estimated_ts;
 
-	/* No timestamp packet has been received, nothing to do */
-	if (!packet_queue->next_cs_timestamp)
-		return OCSD_RESP_CONT;
-
 	estimated_ts = packet_queue->cs_timestamp +
 			cs_etm_decoder__dec_instr_count_to_ns(&packet_queue->instr_count);
 
 	/* Estimated TS can never be higher than the next real one in the trace */
 	packet_queue->cs_timestamp = min(packet_queue->next_cs_timestamp, estimated_ts);
-
-	/* Tell the front end which traceid_queue needs attention */
-	cs_etm__etmq_set_traceid_queue_timestamp(etmq, trace_chan_id);
-
-	return OCSD_RESP_WAIT;
 }
 
 static ocsd_datapath_resp_t
@@ -358,7 +347,7 @@ cs_etm_decoder__do_hard_timestamp(struct cs_etm_queue *etmq,
 	packet_queue->instr_count = 0;
 
 	/* Tell the front end which traceid_queue needs attention */
-	cs_etm__etmq_set_traceid_queue_timestamp(etmq, trace_chan_id);
+	cs_etm__etmq_set_traceid_queue_ready(etmq, trace_chan_id);
 
 	/* Halt processing until we are being told to proceed */
 	return OCSD_RESP_WAIT;
@@ -437,10 +426,13 @@ cs_etm_decoder__buffer_packet(struct cs_etm_queue *etmq,
 	packet_queue->packet_buffer[et].el = ocsd_EL_unknown;
 	packet_queue->packet_buffer[et].tid = -1;
 
-	if (packet_queue->packet_count == CS_ETM_PACKET_MAX_BUFFER - 1)
-		return OCSD_RESP_WAIT;
+	/* Keep decoding until a timestamp is hit or queue fills up */
+	if (cs_etm__has_timestamps(etmq) &&
+	    packet_queue->packet_count < CS_ETM_PACKET_MAX_BUFFER - 1)
+		return OCSD_RESP_CONT;
 
-	return OCSD_RESP_CONT;
+	cs_etm__etmq_set_traceid_queue_ready(etmq, trace_chan_id);
+	return OCSD_RESP_WAIT;
 }
 
 static ocsd_datapath_resp_t
@@ -475,19 +467,19 @@ cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
 
 	packet->last_instr_size = elem->last_instr_sz;
 
-	/*
-	 * The packet queue is full and we haven't seen a timestamp (had we
-	 * seen one the packet queue wouldn't be full).  Let the front end
-	 * deal with it.
-	 */
-	if (ret == OCSD_RESP_WAIT)
-		goto out;
-
 	packet_queue->instr_count += elem->num_instr_range;
-	/* Tell the front end we have a new timestamp to process */
-	ret = cs_etm_decoder__do_soft_timestamp(etmq, packet_queue,
-						trace_chan_id);
-out:
+
+	if (packet_queue->next_cs_timestamp) {
+		/*
+		 * Once a real timestamp has been received, every range can be
+		 * handed to the frontend without queueing using an estimated
+		 * soft timestamp.
+		 */
+		cs_etm_decoder__do_soft_timestamp(packet_queue);
+		cs_etm__etmq_set_traceid_queue_ready(etmq, trace_chan_id);
+		return OCSD_RESP_WAIT;
+	}
+
 	return ret;
 }
 
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 80fcdda324a5..b6cd263be7cc 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -110,7 +110,7 @@ struct cs_etm_queue {
 	struct cs_etm_decoder *decoder;
 	struct auxtrace_buffer *buffer;
 	unsigned int queue_nr;
-	u8 pending_timestamp_chan_id;
+	u8 ready_chan_id;
 	enum cs_etm_format format;
 	u64 offset;
 	const unsigned char *buf;
@@ -568,17 +568,10 @@ static int cs_etm__process_aux_output_hw_id(struct perf_session *session,
 	return err;
 }
 
-void cs_etm__etmq_set_traceid_queue_timestamp(struct cs_etm_queue *etmq,
-					      u8 trace_chan_id)
+void cs_etm__etmq_set_traceid_queue_ready(struct cs_etm_queue *etmq,
+					  u8 trace_chan_id)
 {
-	/*
-	 * When a timestamp packet is encountered the backend code
-	 * is stopped so that the front end has time to process packets
-	 * that were accumulated in the traceID queue.  Since there can
-	 * be more than one channel per cs_etm_queue, we need to specify
-	 * what traceID queue needs servicing.
-	 */
-	etmq->pending_timestamp_chan_id = trace_chan_id;
+	etmq->ready_chan_id = trace_chan_id;
 }
 
 /*
@@ -598,19 +591,19 @@ static u64 cs_etm__etmq_get_sort_timestamp(struct cs_etm_queue *etmq,
 {
 	struct cs_etm_packet_queue *packet_queue;
 
-	if (!etmq->pending_timestamp_chan_id)
+	if (!etmq->ready_chan_id)
 		return 0;
 
 	if (trace_chan_id)
-		*trace_chan_id = etmq->pending_timestamp_chan_id;
+		*trace_chan_id = etmq->ready_chan_id;
 
 	packet_queue = cs_etm__etmq_get_packet_queue(etmq,
-						     etmq->pending_timestamp_chan_id);
+						     etmq->ready_chan_id);
 	if (!packet_queue)
 		return 0;
 
 	/* Acknowledge pending status */
-	etmq->pending_timestamp_chan_id = 0;
+	etmq->ready_chan_id = 0;
 
 	/*
 	 * If there are no timestamps, use the TS from the AUX records to sort
diff --git a/tools/perf/util/cs-etm.h b/tools/perf/util/cs-etm.h
index 9e842f1be9fc..71b1ef321625 100644
--- a/tools/perf/util/cs-etm.h
+++ b/tools/perf/util/cs-etm.h
@@ -270,8 +270,8 @@ int cs_etm__etmq_update_decode_context(struct cs_etm_queue *etmq,
 				       u8 trace_chan_id, ocsd_ex_level el,
 				       pid_t tid);
 bool cs_etm__has_timestamps(struct cs_etm_queue *etmq);
-void cs_etm__etmq_set_traceid_queue_timestamp(struct cs_etm_queue *etmq,
-					      u8 trace_chan_id);
+void cs_etm__etmq_set_traceid_queue_ready(struct cs_etm_queue *etmq,
+					  u8 trace_chan_id);
 struct cs_etm_packet_queue
 *cs_etm__etmq_get_packet_queue(struct cs_etm_queue *etmq, u8 trace_chan_id);
 int cs_etm__process_auxtrace_info_full(union perf_event *event __maybe_unused,

-- 
2.43.0

