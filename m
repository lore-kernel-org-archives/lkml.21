Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260551;
	b=id4garFpoEOMMkRSnlyY1/rpYevraE5C9xQJPMmpndW+XLa4j7O+fUzFtSUEPVFLOIgW
	 gW+yBAqlv4jAjQBHPeOAMBQfLEfEge2lvaZW1OI/CC1Oh/y6kbuDwW0jf3xfOW2qW/DZ7
	 bj/uhjfkCn0IHK1xRiJpsXoC9dRpHIZS85EOrKcj7FEJrT/hzac+6q2gpoQiyjBxZMBBV
	 U/0+cGlmIsG70+t6LYIvc8jkteTx4OMaWKStu7exB9LJYNfH3dnBVc0YQtwxfBlh3hiA/
	 8ZeaciZdUWsi1KoYDLM3Cq+N8cZn/SV41s6Vg+Qa7gtDGagn7bQSrskeZR+E19OYD2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zbnXwWaRVUvmBC7F+9fxGkMaxVpMeSxkk/fSyKQ1P3I=;
	b=MmKE8q3lXWqbEz+aLN/WytOuo50BtCPML673Ro6Yjx9n10zFuWPD8tfwx2UiwKWS3f8x
	 fawzvSIgVsl/QJjAXxX4sh658tX3WgtutPVuUk5dupX3aVh6hfKEJBSMGe2yPabRqunrD
	 9U2WMNarDwYf9iGnBf8siKuUFAFqETswPfxE/P0H2a0lveQNSzMa9disIfmRY1C/BysIa
	 9oPqic0lMrCdZeQmM35kRYwHi6dcgU8HKR517s/uAH3iFwmVdvLMdlny6sz32x1IUsyZ+
	 vYyjNNzBEM7781z1Lk9nsQrjJYhlhrkKKIdkU9JAy0AlEVaZzFOFqgNBBt7/ZfBGG4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H2qmqxoI;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEEE60A261E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FEEE60A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H2qmqxoI
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so9197185e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260549; x=1797865349; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zbnXwWaRVUvmBC7F+9fxGkMaxVpMeSxkk/fSyKQ1P3I=;
        b=H2qmqxoIPXoBigBdFL39wGi1vzF9fNc+k+o6T6ZG7xkgx4oc3PPjaXt560/fIEhXZm
         eh4Nz2QrJNPFmkULHLQfGFZBiuFpPVyy+/dFYYkq8xWKO0lCg6O+D4xJZTdeX1r3O7Ff
         uLD8s4Tfu2AlVQvseOi8MrqwoRZOK1OmwmruuluWVoxYq16eEnSkZPq55hoJwYTWY/bU
         O2VxAqdc1cP8SXg1AMCRjk9WbJnrZUpzYS/33eXwHkpZPLkpE1t/YfU6b6utRyhm8ZBj
         DVCJvFHLTOkjAa+Hx9u/YSzooMuesLlwwWBzDGyT5b6GPyXRQvRyWqIB7jJJUlMhqdeg
         O5PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260549; x=1797865349;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zbnXwWaRVUvmBC7F+9fxGkMaxVpMeSxkk/fSyKQ1P3I=;
        b=hhbv3kGO6PM+NuPowlLy2RwSxT4HDzTQfE7z5YZCZhIZ7V3xCkprDiA64mMMNMSDHs
         D6nQsj35RfFbe2sxy6kfe/ZzAmc9kOR1RHL1kEwyeaecy44r7yhYhIPZnVP6rQsgcuQT
         v7lHvsoUJNgqH2lpcm4hXql2PguIUJFAG/7sU+FLo+2qEFAcNviEdaRpeDrBcQAmWyTA
         mfPQSxQCPWoMEI06hIOfCrSRvKPi7DOOAZrQzHS4TwQW0chEM3jm1CIV4Li1zkp/FkWR
         voDMOU+fgq0MPzq4M+DfAxRCebXrs9jdiGyFQ1QrZumh9CWpeKq/QuY4NJ3OSsA9aa4N
         QciQ==
X-Forwarded-Encrypted: i=1; AL+hErEqW3NTTOLyIwPhj7GitbtPg45kml7KzWjKElpQfsP18MIazx/vglNmYrmDvJMVYvPXZ9RpQ29/oet3rBM=@vger.kernel.org
X-Gm-Message-State: APuU4Z92HfVLmr1+lkBCUb859ftoQ96hndms138wlVY5jxPWhM8mClLO
	9JaP41Hp7M/g5R1KxSPRYBNgJ0ikmML4A/zdtHGlu+d9wfeGB/MCDjZXcE08qxqUS4M=
X-Gm-Gg: AZFdTZfDi6HmChXxS/mpZ0kXX5xnWtAGHy83OxTF/9xZqjFdAMkKtiX0Q9Oq240Qc8G
	V1JPK8eFMesPiFk5XvOTlJvIKx4GfxX7caBmxtw02tEu27NU21R+zzr9yXWZa7j55eXUJJf+eA3
	bldjd7HjdS9nbkOHIt0Z+Z+9J9/Aw+5VZBiS4/iV9H4ghHTKNryA/ZBxg11BF7NCNwnsX831YtG
	EmMCbrzWVUeA189mQzQQSgrtA7lPhrWW+s+EdOSzbej8U3enhRbCc8GLV7Z4/7auIRAap904Wz2
	REBQmf8SXuqH7ANu+aSGe3CNBsDzm3MVhkR+7ADiPrZnS/1LT8QpICNSVMic/dk7wjOjAgIkdhL
	Om+M2/wJfFTb7anv2MY6VYl8CqIuJ/vCaHU8hAmCYUhIYU4OTKe5XMaEGmRqNPIvvHhJFZNVco3
	CUs4Y7fdiPDHDwlxv8XZVLnukLQR6SZwyub3M1Kf4+vbEo9dV7ZumcNX9KgGe0CN2W5Ax+b/R3+
	EHi0wXuNMt7xsyHlXcRFYTMwrvjfEEwnTIUgh6jGtJMPnG6XUOHOf6NgI3zodWDXeB7KVbUayhx
	smrYEQp/QjBK/wsZKHv6vqLRYFLXe3O1
X-Received: by 2002:a05:600c:a31c:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bc3ac9330cmr76808265e9.33.1797260549136;
        Mon, 14 Dec 2026 07:02:29 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:27 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:28 +0000
Subject: [PATCH v3 23/36] perf cs-etm: Fold packet state into the trace ID
 queue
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
Message-Id: <20261214-james-coresight-jit-v3-23-ded477841da5@linaro.org>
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

The packet queue no longer owns a packet buffer. The remaining timestamp
and packet_count state belongs to the surrounding trace ID queue.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c | 36 +++++-----
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.h |  4 +-
 tools/perf/util/cs-etm.c                        | 89 ++++++-------------------
 tools/perf/util/cs-etm.h                        | 39 ++++++++---
 4 files changed, 68 insertions(+), 100 deletions(-)

diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
index e2eb606f2feb..53a99073fdb3 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -87,7 +87,7 @@ int cs_etm_decoder__reset(struct cs_etm_decoder *decoder)
 	return 0;
 }
 
-int cs_etm_decoder__get_packet(struct cs_etm_packet_queue *packet_queue,
+int cs_etm_decoder__get_packet(struct cs_etm_traceid_queue *packet_queue,
 			       struct cs_etm_packet *packet)
 {
 	if (!packet_queue || !packet)
@@ -228,15 +228,15 @@ cs_etm_decoder__do_hard_timestamp(struct cs_etm_queue *etmq,
 				  const uint8_t trace_chan_id,
 				  const ocsd_trc_index_t indx)
 {
-	struct cs_etm_packet_queue *packet_queue;
+	struct cs_etm_traceid_queue *packet_queue;
 	u64 converted_timestamp;
 
 	/* Ignore trace timestamps when unavailable or disabled by --itrace=Z. */
 	if (!cs_etm__has_timestamps(etmq))
 		return OCSD_RESP_CONT;
 
-	/* First get the packet queue for this traceID */
-	packet_queue = cs_etm__etmq_get_packet_queue(etmq, trace_chan_id);
+	/* First get the decode context for this traceID */
+	packet_queue = cs_etm__etmq_get_traceid_queue(etmq, trace_chan_id);
 	if (!packet_queue)
 		return OCSD_RESP_FATAL_SYS_ERR;
 
@@ -256,7 +256,7 @@ cs_etm_decoder__do_hard_timestamp(struct cs_etm_queue *etmq,
 
 	packet_queue->cs_timestamp = max(packet_queue->cs_timestamp, converted_timestamp);
 
-	/* Tell the front end which traceid_queue needs attention */
+	/* Tell the front end which decode context needs attention */
 	cs_etm__etmq_set_traceid_queue_ready(etmq, trace_chan_id);
 
 	/* Halt processing until we are being told to proceed */
@@ -293,7 +293,7 @@ cs_etm_decoder__get_isa(const ocsd_generic_trace_elem *elem)
 
 static ocsd_datapath_resp_t
 cs_etm_decoder__buffer_packet(struct cs_etm_queue *etmq,
-			      struct cs_etm_packet_queue *packet_queue,
+			      struct cs_etm_traceid_queue *packet_queue,
 			      const ocsd_generic_trace_elem *elem,
 			      const u8 trace_chan_id,
 			      enum cs_etm_sample_type sample_type)
@@ -307,9 +307,7 @@ cs_etm_decoder__buffer_packet(struct cs_etm_queue *etmq,
 	if (cs_etm__get_cpu(etmq, trace_chan_id, &cpu) < 0)
 		return OCSD_RESP_FATAL_SYS_ERR;
 
-	packet = cs_etm__etmq_get_packet(etmq, trace_chan_id);
-	if (!packet)
-		return OCSD_RESP_FATAL_SYS_ERR;
+	packet = packet_queue->packet;
 
 	packet_queue->packet_count++;
 	packet->sample_type = sample_type;
@@ -335,7 +333,7 @@ cs_etm_decoder__buffer_packet(struct cs_etm_queue *etmq,
 
 static ocsd_datapath_resp_t
 cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
-			     struct cs_etm_packet_queue *packet_queue,
+			     struct cs_etm_traceid_queue *packet_queue,
 			     const ocsd_generic_trace_elem *elem,
 			     const uint8_t trace_chan_id)
 {
@@ -347,7 +345,7 @@ cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
 	if (ret != OCSD_RESP_CONT && ret != OCSD_RESP_WAIT)
 		return ret;
 
-	packet = cs_etm__etmq_get_packet(etmq, trace_chan_id);
+	packet = packet_queue->packet;
 
 	packet->start_addr = elem->st_addr;
 	packet->end_addr = elem->en_addr;
@@ -370,7 +368,7 @@ cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
 
 static ocsd_datapath_resp_t
 cs_etm_decoder__buffer_discontinuity(struct cs_etm_queue *etmq,
-				     struct cs_etm_packet_queue *queue,
+				     struct cs_etm_traceid_queue *queue,
 				     const ocsd_generic_trace_elem *elem,
 				     const uint8_t trace_chan_id)
 {
@@ -380,7 +378,7 @@ cs_etm_decoder__buffer_discontinuity(struct cs_etm_queue *etmq,
 
 static ocsd_datapath_resp_t
 cs_etm_decoder__buffer_exception(struct cs_etm_queue *etmq,
-				 struct cs_etm_packet_queue *queue,
+				 struct cs_etm_traceid_queue *queue,
 				 const ocsd_generic_trace_elem *elem,
 				 const uint8_t trace_chan_id)
 {
@@ -393,7 +391,7 @@ cs_etm_decoder__buffer_exception(struct cs_etm_queue *etmq,
 	if (ret != OCSD_RESP_CONT && ret != OCSD_RESP_WAIT)
 		return ret;
 
-	packet = cs_etm__etmq_get_packet(etmq, trace_chan_id);
+	packet = queue->packet;
 	packet->exception_number = elem->exception_number;
 	if (elem->context.el_valid)
 		packet->el = elem->context.exception_level;
@@ -431,7 +429,7 @@ cs_etm_decoder__buffer_exception(struct cs_etm_queue *etmq,
 
 static ocsd_datapath_resp_t
 cs_etm_decoder__buffer_exception_ret(struct cs_etm_queue *etmq,
-				     struct cs_etm_packet_queue *queue,
+				     struct cs_etm_traceid_queue *queue,
 				     const ocsd_generic_trace_elem *elem,
 				     const uint8_t trace_chan_id)
 {
@@ -441,7 +439,7 @@ cs_etm_decoder__buffer_exception_ret(struct cs_etm_queue *etmq,
 
 static ocsd_datapath_resp_t
 cs_etm_decoder__set_tid(struct cs_etm_queue *etmq,
-			struct cs_etm_packet_queue *packet_queue,
+			struct cs_etm_traceid_queue *packet_queue,
 			const ocsd_generic_trace_elem *elem,
 			const uint8_t trace_chan_id)
 {
@@ -477,7 +475,7 @@ cs_etm_decoder__set_tid(struct cs_etm_queue *etmq,
 	if (ret != OCSD_RESP_CONT && ret != OCSD_RESP_WAIT)
 		return ret;
 
-	packet = cs_etm__etmq_get_packet(etmq, trace_chan_id);
+	packet = packet_queue->packet;
 	packet->tid = tid;
 	if (elem->context.el_valid)
 		packet->el = elem->context.exception_level;
@@ -495,10 +493,10 @@ static ocsd_datapath_resp_t cs_etm_decoder__gen_trace_elem_printer(
 	ocsd_gen_trc_elem_t type;
 	struct cs_etm_decoder *decoder = (struct cs_etm_decoder *) context;
 	struct cs_etm_queue *etmq = decoder->data;
-	struct cs_etm_packet_queue *packet_queue;
+	struct cs_etm_traceid_queue *packet_queue;
 
 	/* First get the packet queue for this traceID */
-	packet_queue = cs_etm__etmq_get_packet_queue(etmq, trace_chan_id);
+	packet_queue = cs_etm__etmq_get_traceid_queue(etmq, trace_chan_id);
 	if (!packet_queue)
 		return OCSD_RESP_FATAL_SYS_ERR;
 
diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
index 2a8214f17958..4420daaf159d 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
@@ -16,7 +16,7 @@
 
 struct cs_etm_decoder;
 struct cs_etm_packet;
-struct cs_etm_packet_queue;
+struct cs_etm_traceid_queue;
 
 struct cs_etm_queue;
 
@@ -102,7 +102,7 @@ int cs_etm_decoder__add_mem_access_cb(struct cs_etm_decoder *decoder,
 				      u64 start, u64 end,
 				      cs_etm_mem_cb_type cb_func);
 
-int cs_etm_decoder__get_packet(struct cs_etm_packet_queue *packet_queue,
+int cs_etm_decoder__get_packet(struct cs_etm_traceid_queue *packet_queue,
 			       struct cs_etm_packet *packet);
 
 int cs_etm_decoder__reset(struct cs_etm_decoder *decoder);
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 02daade57840..c4794c525a1e 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -70,28 +70,6 @@ struct cs_etm_auxtrace {
 	enum cs_etm_pid_fmt pid_fmt;
 };
 
-struct cs_etm_traceid_queue {
-	u8 trace_chan_id;
-	u64 period_instructions;
-	u64 kernel_start;
-	union perf_event *event_buf;
-	unsigned int br_stack_sz;
-	struct branch_stack *last_branch;
-	struct ip_callchain *callchain;
-	struct cs_etm_packet *prev_packet;
-	struct cs_etm_packet *packet;
-	struct cs_etm_packet_queue packet_queue;
-
-	struct thread *decode_thread;
-	ocsd_ex_level decode_el;
-
-	/*
-	 * Samples use the EL saved in their source packet. A branch sample
-	 * cannot change thread, so the thread is kept in the frontend context.
-	 */
-	struct thread *frontend_thread;
-};
-
 enum cs_etm_format {
 	UNSET,
 	FORMATTED,
@@ -587,7 +565,7 @@ void cs_etm__etmq_set_traceid_queue_ready(struct cs_etm_queue *etmq,
 static u64 cs_etm__etmq_get_sort_timestamp(struct cs_etm_queue *etmq,
 				      u8 *trace_chan_id)
 {
-	struct cs_etm_packet_queue *packet_queue;
+	struct cs_etm_traceid_queue *tidq;
 
 	if (!etmq->ready_chan_id)
 		return 0;
@@ -595,8 +573,8 @@ static u64 cs_etm__etmq_get_sort_timestamp(struct cs_etm_queue *etmq,
 	if (trace_chan_id)
 		*trace_chan_id = etmq->ready_chan_id;
 
-	packet_queue = cs_etm__etmq_get_packet_queue(etmq, etmq->ready_chan_id);
-	if (!packet_queue)
+	tidq = cs_etm__etmq_get_traceid_queue(etmq, etmq->ready_chan_id);
+	if (!tidq)
 		return 0;
 
 	/* Acknowledge pending status */
@@ -610,7 +588,7 @@ static u64 cs_etm__etmq_get_sort_timestamp(struct cs_etm_queue *etmq,
 		return etmq->buffer->time;
 
 	/* Use the last trace timestamp, or zero if none has been found yet. */
-	return packet_queue->cs_timestamp;
+	return tidq->cs_timestamp;
 }
 
 static int cs_etm__init_traceid_queue(struct cs_etm_queue *etmq,
@@ -677,7 +655,7 @@ static int cs_etm__init_traceid_queue(struct cs_etm_queue *etmq,
 	return rc;
 }
 
-static struct cs_etm_traceid_queue
+struct cs_etm_traceid_queue
 *cs_etm__etmq_get_traceid_queue(struct cs_etm_queue *etmq, u8 trace_chan_id)
 {
 	int idx;
@@ -686,8 +664,8 @@ static struct cs_etm_traceid_queue
 	struct cs_etm_traceid_queue *tidq, **traceid_queues;
 
 	/*
-	 * Check if the traceid_queue exist for this traceID by looking
-	 * in the queue list.
+	 * Check if a decode context exists for this traceID by looking
+	 * in the context list.
 	 */
 	inode = intlist__find(traceid_queues_list, trace_chan_id);
 	if (inode) {
@@ -695,16 +673,16 @@ static struct cs_etm_traceid_queue
 		return etmq->traceid_queues[idx];
 	}
 
-	/* We couldn't find a traceid_queue for this traceID, allocate one */
+	/* We couldn't find a decode context for this traceID, allocate one */
 	tidq = malloc(sizeof(*tidq));
 	if (!tidq)
 		return NULL;
 
 	memset(tidq, 0, sizeof(*tidq));
 
-	/* Get a valid index for the new traceid_queue */
+	/* Get a valid index for the new decode context */
 	idx = intlist__nr_entries(traceid_queues_list);
-	/* Memory for the inode is free'ed in cs_etm_free_traceid_queues () */
+	/* Memory for the inode is freed in cs_etm__free_traceid_queues() */
 	inode = intlist__findnew(traceid_queues_list, trace_chan_id);
 	if (!inode)
 		goto out_free;
@@ -744,27 +722,6 @@ static struct cs_etm_traceid_queue
 	return NULL;
 }
 
-struct cs_etm_packet *cs_etm__etmq_get_packet(struct cs_etm_queue *etmq,
-					      u8 trace_chan_id)
-{
-	struct cs_etm_traceid_queue *tidq;
-
-	tidq = cs_etm__etmq_get_traceid_queue(etmq, trace_chan_id);
-	return tidq ? tidq->packet : NULL;
-}
-
-struct cs_etm_packet_queue
-*cs_etm__etmq_get_packet_queue(struct cs_etm_queue *etmq, u8 trace_chan_id)
-{
-	struct cs_etm_traceid_queue *tidq;
-
-	tidq = cs_etm__etmq_get_traceid_queue(etmq, trace_chan_id);
-	if (tidq)
-		return &tidq->packet_queue;
-
-	return NULL;
-}
-
 static void cs_etm__packet_swap(struct cs_etm_auxtrace *etm,
 				struct cs_etm_traceid_queue *tidq)
 {
@@ -947,7 +904,7 @@ static void cs_etm__free_traceid_queues(struct cs_etm_queue *etmq)
 		priv = (uintptr_t)inode->priv;
 		idx = priv;
 
-		/* Free this traceid_queue from the array */
+		/* Free this decode context from the array */
 		tidq = etmq->traceid_queues[idx];
 		thread__zput(tidq->frontend_thread);
 		thread__zput(tidq->decode_thread);
@@ -1561,10 +1518,9 @@ static inline u64 cs_etm__resolve_sample_time(struct cs_etm_queue *etmq,
 					       struct cs_etm_traceid_queue *tidq)
 {
 	struct cs_etm_auxtrace *etm = etmq->etm;
-	struct cs_etm_packet_queue *packet_queue = &tidq->packet_queue;
 
 	if (etm->has_virtual_ts)
-		return packet_queue->cs_timestamp;
+		return tidq->cs_timestamp;
 
 	/*
 	 * Timestamps were disabled or no virtual TS. All samples are assigned
@@ -2606,14 +2562,10 @@ static int cs_etm__process_traceid_queue(struct cs_etm_queue *etmq,
 					 struct cs_etm_traceid_queue *tidq)
 {
 	int ret;
-	struct cs_etm_packet_queue *packet_queue;
-
-	packet_queue = &tidq->packet_queue;
 
 	/* Process each packet in this chunk */
 	while (1) {
-		ret = cs_etm_decoder__get_packet(packet_queue,
-						 tidq->packet);
+		ret = cs_etm_decoder__get_packet(tidq, tidq->packet);
 		if (ret <= 0)
 			/*
 			 * Stop processing this chunk on
@@ -2693,6 +2645,7 @@ static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp)
 	struct auxtrace_queue *queue;
 	struct cs_etm_queue *etmq;
 	struct cs_etm_traceid_queue *tidq;
+	u64 queue_time;
 
 	while (1) {
 		if (!etm->heap.heap_cnt)
@@ -2706,15 +2659,11 @@ static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp)
 		etmq = queue->priv;
 
 		/* Don't go further than the trace timestamp or collection time */
-		if (etm->has_virtual_ts) {
-			if (etm->heap.heap_array[0].ordinal >= timestamp)
-				break;
-		} else {
-			/* MAX_TIMESTAMP implies no time on AUX samples, don't use it */
-			if (timestamp != MAX_TIMESTAMP &&
-			    etmq->buffer->time >= timestamp)
-				break;
-		}
+		queue_time = etm->has_virtual_ts ? etm->heap.heap_array[0].ordinal :
+						   etmq->buffer->time;
+		/* MAX_TIMESTAMP implies no time on AUX samples, don't use it */
+		if (timestamp != MAX_TIMESTAMP && queue_time >= timestamp)
+			break;
 
 		/*
 		 * Remove the top entry from the heap since we are about
diff --git a/tools/perf/util/cs-etm.h b/tools/perf/util/cs-etm.h
index c757a1fb465d..1cbc8bc0aa06 100644
--- a/tools/perf/util/cs-etm.h
+++ b/tools/perf/util/cs-etm.h
@@ -193,11 +193,6 @@ struct cs_etm_packet {
 	pid_t tid;
 };
 
-struct cs_etm_packet_queue {
-	u32 packet_count;
-	u64 cs_timestamp; /* Timestamp, in ns when has_virtual_ts == true */
-};
-
 #define KiB(x) ((x) * 1024)
 #define MiB(x) ((x) * 1024 * 1024)
 
@@ -247,6 +242,34 @@ enum cs_etm_pid_fmt {
 
 #ifdef HAVE_CSTRACE_SUPPORT
 #include <opencsd/ocsd_if_types.h>
+
+/*
+ * Decode context for a single trace ID stream. In a decode tree there is one
+ * of these for each stream.
+ */
+struct cs_etm_traceid_queue {
+	u8 trace_chan_id;
+	u64 period_instructions;
+	u64 kernel_start;
+	union perf_event *event_buf;
+	unsigned int br_stack_sz;
+	struct branch_stack *last_branch;
+	struct ip_callchain *callchain;
+	struct cs_etm_packet *prev_packet;
+	struct cs_etm_packet *packet;
+	u32 packet_count;
+	u64 cs_timestamp; /* Timestamp, in ns when has_virtual_ts == true */
+
+	struct thread *decode_thread;
+	ocsd_ex_level decode_el;
+
+	/*
+	 * Samples use the EL saved in their source packet. A branch sample
+	 * cannot change thread, so the thread is kept in the frontend context.
+	 */
+	struct thread *frontend_thread;
+};
+
 int cs_etm__get_cpu(struct cs_etm_queue *etmq, u8 trace_chan_id, int *cpu);
 enum cs_etm_pid_fmt cs_etm__get_pid_fmt(struct cs_etm_queue *etmq);
 int cs_etm__etmq_update_decode_context(struct cs_etm_queue *etmq,
@@ -255,10 +278,8 @@ int cs_etm__etmq_update_decode_context(struct cs_etm_queue *etmq,
 bool cs_etm__has_timestamps(struct cs_etm_queue *etmq);
 void cs_etm__etmq_set_traceid_queue_ready(struct cs_etm_queue *etmq,
 					  u8 trace_chan_id);
-struct cs_etm_packet *cs_etm__etmq_get_packet(struct cs_etm_queue *etmq,
-					      u8 trace_chan_id);
-struct cs_etm_packet_queue
-*cs_etm__etmq_get_packet_queue(struct cs_etm_queue *etmq, u8 trace_chan_id);
+struct cs_etm_traceid_queue
+*cs_etm__etmq_get_traceid_queue(struct cs_etm_queue *etmq, u8 trace_chan_id);
 int cs_etm__process_auxtrace_info_full(union perf_event *event __maybe_unused,
 				       struct perf_session *session __maybe_unused);
 u64 cs_etm__convert_sample_time(struct cs_etm_queue *etmq, u64 cs_timestamp);

-- 
2.43.0

