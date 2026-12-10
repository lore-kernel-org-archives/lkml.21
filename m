Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919985;
	b=gBXEejrXCJBMVsOW/SqN7uTC+Ep+E8gJHwxzP3hmR0QpSs2cmItFNM9OGR7BCMzTfXmW
	 uY8o+JIwOk+F5N78tEMUUMgPYOrav3tOd9zjevc/mXg3BCRe+2muQsce69R9+jm8aiqz9
	 an5/Nd6V975p8oNi2zzBkUvQhtMs10NioPtbHLoo5LQmwPyeHdy+5AXUcc9vjSA5lfiC9
	 ebQfoT8GD6h1l7yYx5FtoOqvgyZ1mzJJa/Coa1omYNzCvzBqp/GOKTs0sS0nQ/sLFw5fk
	 rhW5/2y5/cfYdWS0PyI2IvXhmQCgd0UjSK9vrgeQbduMHkYlFvGEmnXzrsWvQfycWcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xTCP3qqz1hxA4a+P+H7gY8pq2ppg/785kDX7iITqLtk=;
	b=UXz5eNXJnp51W+0mKkrz6IZLN8xLLDfSHDN+NFsFatvX1De/JaWZnYOikTEGd44lf1Ns
	 W3p0IOWAneiJHgHjuUZnkIZqUp2SWpr4WwemrMpoIGwQXO6791wICUUhzP+ge3+rNwNk8
	 WQWD9iQkilrE296xnbJk68S88DFcrOb+s4RTiqLGSHYdm6awwh94OshjHmA2/S5gA9mZk
	 l2kYLxUfTFp+qoW2RdEa/D1nV+5f+K/xyR/OH8epBTdLdGQU/jwc52EYTeZVw/ySkpuVv
	 QSX+aIj2+C3ZRCes4nhxPgpsiijDJqmaQSXKgc++OSeYulb30DPn1UmCjRTwpgAygJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H9tBE8Xz;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E5360A5BCB
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E5360A5BCB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H9tBE8Xz
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e09aa5264so498554f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919984; x=1797524784; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xTCP3qqz1hxA4a+P+H7gY8pq2ppg/785kDX7iITqLtk=;
        b=H9tBE8Xz3BINEjQcQUPY0YtX43K5EXJ61Ep0e30ileEZKLnYwT9I3s5Da+TIDlgjSS
         jaieKotphd7rCwhIxVDp8y0pipvHGzleGoKKpScSSyEWLJXyYFfmJoa9RN/hkAI3i8G8
         OyabYte40kHiqEVcGnMF+UsQZUmZDnv2vjzgSW+qozuvD1AVOsuNbdlq6bCkHeVyyMrC
         WE9cvVa0oQUtZQwDTnmbcnBjbE9q3DGI0CMpKry+VrSTuCTdfJtTgn8PJ9hipgAwvDLh
         k3TcB92ekIy5fyYp1+GznEqJQ7BQ0zUQyJKhwAM+vXxY8leN7GI7EUPImUKba8B9yaL8
         1TXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919984; x=1797524784;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xTCP3qqz1hxA4a+P+H7gY8pq2ppg/785kDX7iITqLtk=;
        b=mkjZ88lW2fMInZ9JEJRO0eJV6FUotp8i7VYIPObeYP/HbtSUSvFl2qMn0ErVn5oUzJ
         lLGpexfoQRnOWANhGh+Mm/G2l1gCiA6vOt+MJ+F0Z9C9z4Y5nT3wzoqXyBWt9tYf+I/b
         NbaGQlgppWvgvsaqKf5d8Zqge6yoUQE16Wjty9zLIsL4l3gnm+jKa109gR1LU9Qj1vnU
         w1QaS9PYC9euDc6mnc1eAfo83NNkfFN5cz7+PpdZFIaZ3G7oWEHPzc6poZ+HBxC8m2Rl
         5wguceTehA4vBG+z54HUN1T58y6YYg0rDABDSFWE8eQEs3Vtj5rv/Li69+CZ7/1X64qX
         0chg==
X-Forwarded-Encrypted: i=1; AL+hErGwr7vbV6SWg4merttq4KYww4/r00abhX0hTO/VyJDQxAVy+Wg2dFdnxHy82ReZobHuFHwNUcsXgKA97XI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqoo1OhZedqv5xYMRuusHSeEoNmNjkqd4jwX4CHozJqG26I3G5
	ms73Nd1E50o/0Wypvv2Q3sWWPEH1zCtNMgMMw8kZDiStolAfepmjS/J/v9ZLe/CzTZs=
X-Gm-Gg: AZFdTZevesoFIt2RY5hD89PRYvYbuItZPOf7m14CY0AIdkZjmKvyhVW2dnWH9/gnO2D
	R1bFI0JaRKat0x/HtJpl9bhi+mvFJmV/jr33cCEy3g3ff92qAG0l/o2uYjMcM1Wn2lwlEwCpK1Y
	VB5vnxQDw8Wyijp6EsoRcYebl2X3vUKJxlr11360zPMrenbRu/JPnzcPI+MCAHZqPDi91hYt3HC
	NnAEdHAP2coI3hf0yrLfzKJges2OjkaiBt8L0L7kHMkE5S2P15F/6DrdppLtOQA8o3mzDv2aCQi
	5CvnIy901ICoM2z+ZWlvRXZ/F0LW0SAAJQtEzr/27bmoY094kpjeTzKJIenlG2swoeiIiXyDCbY
	7JvbQJCHzUYvfwE1oUJA4GQUP4ZncNiM2h11St14BHnmyp805laZqZnOnuh6H3yI7EEjT7UyxgF
	Rb1Aq3GKi90R2KnmvHYS39p+p77t+vO2RwIeBcWp5tpCQYnNsMTgNee0dDjjw3egz1FuUVu+DuM
	rZkMYDEGmTMqfIwoXS0t627kbA2Wruw2WNi8GIncbJNSMjqbiEPMYmexZu9GiQ8Jnrt+4iak8Y7
	81i4yXR150Hu3uSTl20YjQYnpi2w46Af
X-Received: by 2002:a05:6000:2789:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4e045b74f3dmr7265866f8f.17.1796919983757;
        Thu, 10 Dec 2026 08:26:23 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:23 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:45 +0000
Subject: [PATCH v2 25/35] perf cs-etm: Share the thread ctxt between
 frontend and backend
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
Message-Id: <20261210-james-coresight-jit-v2-25-981dc795deb0@linaro.org>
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

The decoder stops at every context packet and resumes only after the
frontend has processed it, so now we only need to keep track of a single
thread context.

The thread gets updated when the frontend processes a context packet.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c |  4 --
 tools/perf/util/cs-etm.c                        | 73 +++++++------------------
 tools/perf/util/cs-etm.h                        | 10 +---
 3 files changed, 22 insertions(+), 65 deletions(-)

diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
index fba45795b63a..6697380f1d8d 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -466,10 +466,6 @@ cs_etm_decoder__set_tid(struct cs_etm_queue *etmq,
 		break;
 	}
 
-	if (cs_etm__etmq_update_decode_context(etmq, trace_chan_id,
-				elem->context.exception_level, tid))
-		return OCSD_RESP_FATAL_SYS_ERR;
-
 	ret = cs_etm_decoder__buffer_packet(etmq, tidc, elem,
 					    trace_chan_id, CS_ETM_CONTEXT);
 	if (ret != OCSD_RESP_CONT && ret != OCSD_RESP_WAIT)
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 10802d7885c0..deea4c032e69 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -602,11 +602,9 @@ static int cs_etm__init_traceid_ctxt(struct cs_etm_queue *etmq,
 	queue = &etmq->etm->queues.queue_array[etmq->queue_nr];
 	tidc->trace_chan_id = trace_chan_id;
 	tidc->decode_el = ocsd_EL_unknown;
-	tidc->frontend_thread = machine__findnew_thread(&etm->session->machines.host, -1,
+	tidc->thread = machine__findnew_thread(&etm->session->machines.host, -1,
 					       queue->tid);
-	tidc->decode_thread = machine__findnew_thread(&etm->session->machines.host, -1,
-					       queue->tid);
-	if (!tidc->frontend_thread || !tidc->decode_thread)
+	if (!tidc->thread)
 		goto out;
 
 	tidc->packet = zalloc(sizeof(struct cs_etm_packet));
@@ -650,8 +648,7 @@ static int cs_etm__init_traceid_ctxt(struct cs_etm_queue *etmq,
 	zfree(&tidc->prev_packet);
 	zfree(&tidc->packet);
 out:
-	thread__zput(tidc->frontend_thread);
-	thread__zput(tidc->decode_thread);
+	thread__zput(tidc->thread);
 	return rc;
 }
 
@@ -906,8 +903,7 @@ static void cs_etm__free_traceid_ctxts(struct cs_etm_queue *etmq)
 
 		/* Free this decode context from the array */
 		tidc = etmq->traceid_ctxts[idx];
-		thread__zput(tidc->frontend_thread);
-		thread__zput(tidc->decode_thread);
+		thread__zput(tidc->thread);
 		zfree(&tidc->event_buf);
 		zfree(&tidc->callchain);
 		zfree(&tidc->last_branch);
@@ -1166,7 +1162,7 @@ static int cs_etm__frontend_mem_access(struct cs_etm_queue *etmq,
 				       u64 address, size_t size, u8 *buffer)
 {
 	if (__cs_etm__mem_access(etmq, address, size, buffer, 0, packet->el,
-				 tidc->frontend_thread) != size)
+				 tidc->thread) != size)
 		return -EIO;
 
 	return 0;
@@ -1184,7 +1180,7 @@ static u32 cs_etm__decoder_mem_access(struct cs_etm_queue *etmq, u8 trace_chan_i
 
 	return __cs_etm__mem_access(etmq, address, size, buffer,
 				    mem_space, tidc->decode_el,
-				    tidc->decode_thread);
+				    tidc->thread);
 }
 
 static struct cs_etm_queue *cs_etm__alloc_queue(void)
@@ -1443,30 +1439,6 @@ static int cs_etm__etmq_update_thread(struct cs_etm_queue *etmq,
 	return 0;
 }
 
-/*
- * Set the thread and EL of the decode context which is ahead in time of the
- * frontend context.
- */
-int cs_etm__etmq_update_decode_context(struct cs_etm_queue *etmq,
-				       u8 trace_chan_id,
-				       ocsd_ex_level el, pid_t tid)
-{
-	struct cs_etm_traceid_ctxt *tidc;
-	int ret;
-
-	tidc = cs_etm__etmq_get_traceid_ctxt(etmq, trace_chan_id);
-	if (!tidc)
-		return -EINVAL;
-
-	ret = cs_etm__etmq_update_thread(etmq, el, tid,
-					 &tidc->decode_thread);
-	if (ret)
-		return ret;
-
-	tidc->decode_el = el;
-	return 0;
-}
-
 bool cs_etm__has_timestamps(struct cs_etm_queue *etmq)
 {
 	return etmq->etm->has_timestamps;
@@ -1562,14 +1534,14 @@ static void cs_etm__add_stack_event(struct cs_etm_queue *etmq,
 		to = cs_etm__first_executed_instr(tidc->packet);
 
 		/* Enable callchain so thread stack entry can be allocated */
-		thread_stack__event(tidc->frontend_thread, tidc->prev_packet->cpu,
+		thread_stack__event(tidc->thread, tidc->prev_packet->cpu,
 				    tidc->prev_packet->flags, from, to,
 				    tidc->prev_packet->last_instr_size,
 				    etmq->buffer->buffer_nr + 1,
 				    etmq->etm->use_callchain,
 				    tidc->br_stack_sz, 0);
 	} else {
-		thread_stack__set_trace_nr(tidc->frontend_thread,
+		thread_stack__set_trace_nr(tidc->thread,
 					   tidc->prev_packet->cpu,
 					   etmq->buffer->buffer_nr + 1);
 	}
@@ -1580,14 +1552,14 @@ static void cs_etm__sample_branch_stack(struct cs_etm_auxtrace *etm,
 					struct perf_sample *sample)
 {
 	if (etm->synth_opts.last_branch) {
-		thread_stack__br_sample(tidc->frontend_thread, tidc->packet->cpu,
+		thread_stack__br_sample(tidc->thread, tidc->packet->cpu,
 					tidc->last_branch, tidc->br_stack_sz);
 		sample->branch_stack = tidc->last_branch;
 	}
 
 	if (etm->synth_opts.callchain) {
 		if (tidc->kernel_start)
-			thread_stack__sample(tidc->frontend_thread,
+			thread_stack__sample(tidc->thread,
 					     tidc->packet->cpu,
 					     tidc->callchain,
 					     etm->synth_opts.callchain_sz + 1,
@@ -1625,8 +1597,8 @@ static int cs_etm__synth_instruction_sample(struct cs_etm_queue *etmq,
 	sample.time = cs_etm__resolve_sample_time(etmq, tidc);
 
 	sample.ip = addr;
-	sample.pid = thread__pid(tidc->frontend_thread);
-	sample.tid = thread__tid(tidc->frontend_thread);
+	sample.pid = thread__pid(tidc->thread);
+	sample.tid = thread__tid(tidc->thread);
 	sample.id = etmq->etm->instructions_id;
 	sample.stream_id = etmq->etm->instructions_id;
 	sample.period = period;
@@ -1721,8 +1693,8 @@ static int cs_etm__synth_branch_sample(struct cs_etm_queue *etmq,
 	sample.time = cs_etm__resolve_sample_time(etmq, tidc);
 
 	sample.ip = ip;
-	sample.pid = thread__pid(tidc->frontend_thread);
-	sample.tid = thread__tid(tidc->frontend_thread);
+	sample.pid = thread__pid(tidc->thread);
+	sample.tid = thread__tid(tidc->thread);
 	sample.addr = cs_etm__first_executed_instr(tidc->packet);
 	sample.id = etmq->etm->branches_id;
 	sample.stream_id = etmq->etm->branches_id;
@@ -1969,16 +1941,17 @@ static int cs_etm__context(struct cs_etm_queue *etmq,
 	}
 
 	tidc->kernel_start = machine__kernel_start(machine);
+	tidc->decode_el = el;
 
 	ret = cs_etm__etmq_update_thread(etmq, el, tidc->packet->tid,
-					 &tidc->frontend_thread);
+					 &tidc->thread);
 	if (ret)
 		goto err;
 
 	return 0;
 
 err:
-	thread__zput(tidc->frontend_thread);
+	thread__zput(tidc->thread);
 	tidc->kernel_start = 0;
 	return ret;
 }
@@ -2027,7 +2000,7 @@ static int cs_etm__flush(struct cs_etm_queue *etmq,
 
 	/* Reset last branches after flush the trace */
 	if (etm->use_thread_stack)
-		thread_stack__flush(tidc->frontend_thread);
+		thread_stack__flush(tidc->thread);
 
 	return err;
 }
@@ -2142,15 +2115,11 @@ static int cs_etm__get_data_block(struct cs_etm_queue *etmq)
 			tidc = cs_etm__etmq_get_traceid_ctxt(etmq, inode->i);
 			if (!tidc)
 				return -ENOMEM;
-			if (thread__tid(tidc->decode_thread) == etmq->buffer->tid)
+			if (thread__tid(tidc->thread) == etmq->buffer->tid)
 				continue;
 
-			thread__zput(tidc->frontend_thread);
-			thread__zput(tidc->decode_thread);
-			tidc->frontend_thread = machine__findnew_thread(
-				&etm->session->machines.host, -1,
-				etmq->buffer->tid);
-			tidc->decode_thread = machine__findnew_thread(
+			thread__zput(tidc->thread);
+			tidc->thread = machine__findnew_thread(
 				&etm->session->machines.host, -1,
 				etmq->buffer->tid);
 		}
diff --git a/tools/perf/util/cs-etm.h b/tools/perf/util/cs-etm.h
index 115def9c6abb..c41a7b5dd62f 100644
--- a/tools/perf/util/cs-etm.h
+++ b/tools/perf/util/cs-etm.h
@@ -260,21 +260,13 @@ struct cs_etm_traceid_ctxt {
 	u32 packet_count;
 	u64 cs_timestamp; /* Timestamp, in ns when has_virtual_ts == true */
 
-	struct thread *decode_thread;
 	ocsd_ex_level decode_el;
 
-	/*
-	 * Samples use the EL saved in their source packet. A branch sample
-	 * cannot change thread, so the thread is kept in the frontend context.
-	 */
-	struct thread *frontend_thread;
+	struct thread *thread;
 };
 
 int cs_etm__get_cpu(struct cs_etm_queue *etmq, u8 trace_chan_id, int *cpu);
 enum cs_etm_pid_fmt cs_etm__get_pid_fmt(struct cs_etm_queue *etmq);
-int cs_etm__etmq_update_decode_context(struct cs_etm_queue *etmq,
-				       u8 trace_chan_id, ocsd_ex_level el,
-				       pid_t tid);
 bool cs_etm__has_timestamps(struct cs_etm_queue *etmq);
 void cs_etm__etmq_set_traceid_ctxt_ready(struct cs_etm_queue *etmq,
 					  u8 trace_chan_id);

-- 
2.43.0

