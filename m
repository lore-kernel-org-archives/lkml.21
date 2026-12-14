Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260555;
	b=m/rfKGgsb1eMRaCg7AO1+OHMOr3HGerBFQ3mfHBXX7aYnBbWrNXxdF+MSb1iZssMyD20
	 il5nPiaYdL1cKfYgikjQNnW46Q4U5BSZhm1HyQpsuu6kuJx29tOK/FALmO4S6FdKrYbsz
	 B6sdE8NF0RKjFjGev43J5O1bvLYyEeWwqJxAyLxothSDEod9/gVsqiqVBskIHd/pIcmlU
	 OdSRr2DJBygEs37K6fA4cRj8V9yVSFjZ+CGU2bKT1rrehHXCP9L6aRQlh7QbGBnWXnkne
	 yoZS7f1HsFSEDG994HVeKQCxjoCgssOWp3Rv+/mJTPcwSkApc36OgOj5zAfXmodhMaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ScE1f+DbGI/goj+0zN77NLZ3/Nyw8XyNRfFPYCcyH0I=;
	b=htuC1ooWNbV1YnzfsQa0zqk+BmFbMkJvGFB6ulFK27mkAbKA7Z9TydlNgofwiKN9wQ5m
	 nnI1tywQ5NnBYiyZkprUiPsSJPyFL0XZsogV+TjHwhPP0dmXFtaQqMVoI2OzHqxNfK0MM
	 3nTFEXc6RUah56cKV0HNv1w8O4ya/+h9HIj2JZTqL0e90VXm4NOwcT2XeUj75IjS8MvLB
	 KtJbp2uzkDVQYDc+rC1f7rCuqr+c0gzZbjD90f5+zt+p5tPBsG0hDexkIhRenwYmEdwwz
	 LHPC9MB9G8oA43rRY+coWxnr61Y+go9VJSJWZnXfwEvf7dSyTkl14qspR+FsWncuMeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UgessSOp;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55936606A69B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55936606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UgessSOp
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2322258f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260553; x=1797865353; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ScE1f+DbGI/goj+0zN77NLZ3/Nyw8XyNRfFPYCcyH0I=;
        b=UgessSOp3hxWmstSNN3IEgMKYhBgvJfjC6AaCTVtyQS6zCgZUkC5lB1fF4hSTjA74Q
         84mh/KCdBZCK3enAxpyck/bmtN39OuR6fHq+de4fw8KHNe1zreiE4EsJgfdn3+/8th/U
         //CMUKJw9ip5ti88Xe8x0Ga8uVSXIpiqVWiba+1yPW9WPKYD0cmj3sYqHzu6MZ8IyZr5
         lCG21H2auHw4sru4IGUr+ksYGj6PJPBiMcaiwIySQQ//xAFILapktdZBlDOIHThdx9MW
         dW8zKrH7WU7mGEwpNfrgholnxtBkbzkwuAAKmTZ6iX62I01j10HUyDfpajXfnajrO/lt
         lJ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260553; x=1797865353;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ScE1f+DbGI/goj+0zN77NLZ3/Nyw8XyNRfFPYCcyH0I=;
        b=SDlOZZMbXWZvwX4ZxfAOgqCTVIuZDy/qsaLa+/JtVkLCdJZyVzkY/IYRpabuVlea7h
         BgiAmjaGM/+HAtb+d0s4AJdTfHNEBKP4yDbEtrj9JYxjCtXpx0k8WljqgwfNWXumdniW
         5KVvhiPYSzUo1hjPINMLyyUrSsgu9ektq4TjwmZ2CY+qhHfPlrzC2/5BVkqvw3bbnTbJ
         S8W6d6UylVccPpFnpo9bz6SgObflK+jvkbnkfbsqyub19tQl3feCyV9e4gIV7po7HRAH
         91JdIZbbzYr+vRGZ1Ju1Y1l5TYG57ZWDvnkyQps3G4wFfGwHCAgLMfZuQB5fb4K7WpPm
         ej0w==
X-Forwarded-Encrypted: i=1; AL+hErEhhEAnjWZrp/sbPElxXafSoPhDT9vu8lkMeik5sKQxcwbtiJHH9JXeb2Oe2IB6bAEIBuQ5bX1DbYcu3rA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8229U4pozEm/ng0BTw22jTNyiZJmm6IuRMGUssdN6I5HVzTIl6
	ce2CmqdqDSFJaGaxCyyGdEjh5/O5U7O5t0ySBjFzQInDjclbwRdx0YQ6ykEsdpJpiUc=
X-Gm-Gg: AZFdTZdnD4JVELCiaIaa8yJVcp79hGUkRm97cuj1+Q0S6UJlLtoprI4nWdZlzSVchB6
	L1sjwYs7LIxQqgVPLNaWOsBz7iiGtX9ExuysNaa7TjHHxlV7hHksBHeGxi5euz6wmbfQ5WhhMIE
	70mBUc6foeC2gYc6MZHpjgDbAI9VknZnWXis0oWX7HfmREFRCvUQAKEFmCXu1jBAfnGiNMlshXm
	mxkotZScjOmTdfGtfphZ0+9POqA2rFhWE2emXEpv2Qej3Co30LU5wE5mzIzUY6MORev2gUAx0q/
	XEtnfljp47JdYR/7V0mThbK64Li45oEm45130ITjfiZVz5RGkKGKHv/svU7DHphjlI8BZ7aRsHy
	R8DBZGlSbjR3m9KNXegHS6QYL63AuxUtSmyEh5bHATr81/VFQobWJS62O+QNji8Ca4xMVzqUaSN
	hKGlEBAfudw5Vo28p5U7RbXXNKuQRX0JZA8BtyJTqbF5q+ntps4LsIkYd45z+mAU4LiUjUvRl6X
	Gj5ymmmiKWc0T0u9UyJRYQIBCaJT3gKcJsU2xv2A+eyJ2IlXC1uhV01qufVp5olqpDzG7YPcRgu
	10S2Iy6l3eR8AjWNFw/ItGc7PPdPARCHqQ==
X-Received: by 2002:a05:600c:6383:b0:4bc:8888:bf01 with SMTP id 5b1f17b1804b1-4bc88d50b40mr79230645e9.20.1797260552660;
        Mon, 14 Dec 2026 07:02:32 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:32 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:31 +0000
Subject: [PATCH v3 26/36] perf cs-etm: Share the thread ctxt between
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
Message-Id: <20261214-james-coresight-jit-v3-26-ded477841da5@linaro.org>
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
index 2cf6ed7b1544..bebde99f740a 100644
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
index 217c59ebf69c..f850e005402d 100644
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

