Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919979;
	b=p0gF/rJDKeWDOws7cAe6WaZnTBaPAjHKE3DxFbjAxkxO0YYZruV443aNY7sh8GtThFzo
	 vCgSGIGa0HFNoWAOoYXZZNvMfFJSQY0mJBX+LdfFdV0J7t29pk5G8hY3MfdkI1RotbeXA
	 U2HFnOTPs4rsVhiAKunPhedkFX9vIo94TeFwcBr+FXIrCc66TESPKnu3U/Po4YWuNpIRk
	 MXiIYR/wZI93mxu4+AS/pZDLHQuY8tULno/Cd0SL/Fe5xXLwaB7xOC0mJhzy2EDhI1VYD
	 8GgNXFwsa+R6pCwgLJ58sxh27vXm+RB+xS2VauletjA+nrWiKSXtnqxrybFuXeT3yXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kX+4bDNoNengzYTVhFzMzCBoRYF1Zer19WnOkzJwv4w=;
	b=AaItutdXoBSXJoUmdNIEcGOfC2envP34khIessz+aK4Pup+AIWTD01zLKF/2U267VfBa
	 0nIByNzHJJri07YJ31SZIAeOom/OysWT52i9H7iMjeILC48Poctz36PHi4fcqu/cjo5v3
	 H5ToYYyzb5wmcbMOCOOLlRC4VfGB7xtr4mbc1zKX3jzamZeNOIbWfcgawxV2SPRKwJWGg
	 KJ0jCQxsvRnHKjDfI5CCSeyX3gTIxvu+53f3bZSQsS9SQ51oUizRLabKaA0OdO45h6rhp
	 2HfyBonLfH0K9aVamviDuh95VFIaY0eq3Zq7mJwqpFXWpniXiziUNEvPbKAH/iq/0eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ucZJ0aLU;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C4A606A336
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C4A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ucZJ0aLU
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-49412eb1474so1650398f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919977; x=1797524777; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kX+4bDNoNengzYTVhFzMzCBoRYF1Zer19WnOkzJwv4w=;
        b=ucZJ0aLUE1tu1DZuQPkvU9A+m4Uc0DXYHyGJSLeDDYUkcclEfIbuHLoOZCG6dUTJUH
         BGZWqB6qcyf88/qbBvZBof6bs5Kfk3YmdOv0e2BObi8hUQzd6E94oST42EJCuvgXmFTo
         Q8hAlMuoFBZEwBgULk38dCrSUPFIljJl+ZIZWQXKOPqSoesFrDx7ulL1EmwuV17xO462
         gvQytS3kRALSWkFtL84ITDdIGmFlgi2QaO5o+nXXeeXtAN8u+Hpcq07JJ8cQCiBw1CVg
         7i6zcD7xZYLGl8QFmGciNfzWcuhbYGTZXjil5xaTyKo+duO88Vsi1tYPyo3a7fys+4es
         KZxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919977; x=1797524777;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kX+4bDNoNengzYTVhFzMzCBoRYF1Zer19WnOkzJwv4w=;
        b=RtxAzCd3xueLKYNCqs+z54+g5J0JJCPstFrpUcFU3aBKEx3gBaIaEqbD2Hf+B3LoTJ
         t+TG7+c4XUCO2EQixv0EQshTlmmC6rGM0BVhKTVKpwxeK1c5k90FvzmtecV/UVRFheaU
         4Z1HDn3YWLxtvPffifQ6GDVkGPoyctZiZp0rmCyqlnvctTkZmifit54MMb+SIsWslwGn
         Q7/v0ZU8enY0UzJPLcMRkOaN+1sIT3RhtMC9vFvoQ+TUxgMMUnchzDn1XKWAE4J6if8t
         NxV3ZSRBXVyephSHRng6Sj5i6COKVHWFzQezlJT/tk35iJckjAvhastWRfejrzhOV6W6
         gY4g==
X-Forwarded-Encrypted: i=1; AL+hErFotAAwCOWsGHM/j/Kf8EKA5V8lIRnexk2UR2ei3pRLNTPdYI054dMQt44Q3/t/a9Ealb48/36a077MdrA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKgwzVFqaVBgIpG+Dp1FcdE4Qk9i3KKS3eaAfkMX1NohqoiH2V
	+jN4mgjplaMtqfl+xFE/19CWansRX7+FsdE5g1rvqVEwtFEFMwUhDBL1vO+QHOlWOgU=
X-Gm-Gg: AZFdTZf84lc4YdTd+AOvyK23a6aqVmx4OgjutQXXgGaUBm65l2Ag0o71kjTJtRj944c
	1bRoQRJtYEiwmiV26E83As5A9tMh8WeAgv6oRsKvs6WAdRnNBPTSG8ID4sPyTFIEg3ZY9H+3Exk
	XDR0aoqm6VZfPJrURXwzTgw/2X+g6io6aTsiZV0x/5SG0qcqk6e/5domECJ3lXHpyeX/tIsgs9B
	Ld3f/0tsBtAj824H+3LroGrUUzSLH3FaxEm8zBu4OBTZTF0yietsFuyA2dQzPANUQy0r8BU2g0z
	u7hEsWU/FVLktVFaX8oRfrlpU9ek7RB+aXz3GyNS3j168q6RKsxqEI8wIMorV9szSmgnK8Kkp8N
	/G297H1VytwtxeCfsvuFhEeTqgQffWt792mu0gJL88LDcPFMMNpprJG82GowFvMNRx74V3vlJTt
	Lzcnaw9xqdtn7BxEl7ifqrnMghzLuHIaHoM0edHLSGeD0ecRgAGUo9vrA28QXLb15zcNf5mqBw3
	C97X0t0rmEZnicYPd+zC+pzwFQDHgn0yiPQTEoD5IBOUFgm1ww4wG/2L4xTVxwAVIMH8c41aHGk
	FXk5RINRFuNzy9apwvXJB97xg1A5M3Bs
X-Received: by 2002:a05:6000:1ac5:b0:4e3:626:d045 with SMTP id ffacd0b85a97d-4e30626d09amr724784f8f.53.1796919976427;
        Thu, 10 Dec 2026 08:26:16 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:15 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:38 +0000
Subject: [PATCH v2 18/35] perf cs-etm: Decode in order of Perf samples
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
Message-Id: <20261210-james-coresight-jit-v2-18-981dc795deb0@linaro.org>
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

Replace all the special case paths for various combinations of
per-thread and timestamped/non-timestamped decode with a single ordered
decode path. By assigning the timestamp from the aux records to trace
without timestamps, the ordered decode produces the same results as if
decoding was done in file order. Non-virtual timestamps can't be
compared to Perf events but they can still order trace between queues.

There are now only two operations on the ordered decode heap, push and
pop. Pushing decodes up to the next timestamp, stops and adds to the
heap. If there are no timestamps, pushing adds the next packet to the
heap. Every queue is pushed once at the start, and then again each time
it's popped.

Update the per-thread test now that the output is correct for platforms
with virtual timestamps and slightly improved for ones without.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/per-thread.sh |  45 ++-
 tools/perf/util/cs-etm.c                       | 387 +++++++------------------
 2 files changed, 127 insertions(+), 305 deletions(-)

diff --git a/tools/perf/tests/shell/coresight/per-thread.sh b/tools/perf/tests/shell/coresight/per-thread.sh
index 8a1ab9d8f1e7..bc17b6046c4c 100755
--- a/tools/perf/tests/shell/coresight/per-thread.sh
+++ b/tools/perf/tests/shell/coresight/per-thread.sh
@@ -27,22 +27,35 @@ perf record -o "$tmpdir/data" -e cs_etm//u --per-thread -- \
 echo "Decoding..."
 perf script -i "$tmpdir/data" --itrace=b -F comm,cpu 2> /dev/null | \
 	grep -Eo '(taskset|true).*(\[[0-9]+\])' | \
-	uniq | tail -n 3 > "$tmpdir/script" 2>/dev/null
-
-# Check that the decode says it ran on CPU 0, 1, 2, in that order. TODO: The
-# correct result should be "taskset [0,1,2], true 2" but we don't decode trace
-# in order of the Perf events yet, so everything is associated with the last
-# exec.
-cat > "$tmpdir/expected" << EOF
-true [000]
-true [001]
-true [002]
-EOF
-
-if ! diff -q "$tmpdir/script" "$tmpdir/expected"; then
-	echo "FAIL: per-thread output doesn't match expected:"
-	cat "$tmpdir/script"
-	exit 1
+	uniq > "$tmpdir/script" 2>/dev/null
+
+
+# Check that the decode says it ran on CPU 0, 1, 2, in that order. With
+# virtual timestamps the process name is also accurate.
+check_line()
+{
+	if ! sed -n "${1}p" "$tmpdir/procs" | grep -Eqx "$2"; then
+		echo "FAIL: per-thread output doesn't match expected on line $1:"
+		cat "$tmpdir/script"
+		exit 1
+	fi
+}
+
+if grep -qx '1' /sys/bus/coresight/devices/et*0/ts_source 2>/dev/null; then
+	tail -n 4 "$tmpdir/script" > "$tmpdir/procs"
+	check_line 1 'taskset \[000\]'
+	check_line 2 'taskset \[001\]'
+	check_line 3 'taskset \[002\]'
+	check_line 4 'true \[002\]'
+else
+	# No virtual timestamps means decoding is in order of AUX records, which
+	# are not guaranteed to be in order of COMM records. The last 'true'
+	# will be correct because tracing is always stopped after the last
+	# process was started.
+	tail -n 3 "$tmpdir/script" > "$tmpdir/procs"
+	check_line 1 '(true|taskset) \[000\]'
+	check_line 2 '(true|taskset) \[001\]'
+	check_line 3 'true \[002\]'
 fi
 
 exit 0
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 63d063668854..a4c340685816 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -128,9 +128,8 @@ struct cs_etm_queue {
 	u32 sink_id;
 };
 
-static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm);
-static int cs_etm__process_timeless_queues(struct cs_etm_auxtrace *etm,
-					   pid_t tid);
+static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp);
+static int cs_etm__flush_queues(struct cs_etm_auxtrace *etm);
 static int cs_etm__get_data_block(struct cs_etm_queue *etmq);
 static int cs_etm__decode_data_block(struct cs_etm_queue *etmq);
 static int cs_etm__metadata_get_trace_id(u8 *trace_chan_id, u64 *cpu_metadata);
@@ -151,6 +150,7 @@ static int cs_etm__metadata_set_trace_id(u8 trace_chan_id, u64 *cpu_metadata);
 #define TO_QUEUE_NR(cs_queue_nr) (cs_queue_nr >> 16)
 #define TO_TRACE_CHAN_ID(cs_queue_nr) (cs_queue_nr & 0x0000ffff)
 #define SINK_UNSET ((u32) -1)
+#define MAX_TIMESTAMP (~0ULL)
 
 static u32 cs_etm__get_v7_protocol_version(u32 etmidr)
 {
@@ -288,6 +288,10 @@ static int cs_etm__map_trace_id(struct cs_etm_queue *etmq, u8 trace_chan_id,
 
 static struct cs_etm_queue *cs_etm__get_queue(struct cs_etm_auxtrace *etm, int cpu)
 {
+	/* Old per-thread files have no CPU on AUX events (before v6.4) */
+	if (cpu == -1)
+		cpu = 0;
+
 	if (cpu < 0 || cpu >= (int)etm->queues.nr_queues)
 		return NULL;
 
@@ -640,20 +644,6 @@ static void cs_etm__clear_packet_queue(struct cs_etm_packet_queue *queue)
 	}
 }
 
-static void cs_etm__clear_all_packet_queues(struct cs_etm_queue *etmq)
-{
-	int idx;
-	struct int_node *inode;
-	struct cs_etm_traceid_queue *tidq;
-	struct intlist *traceid_queues_list = etmq->traceid_queues_list;
-
-	intlist__for_each_entry(inode, traceid_queues_list) {
-		idx = (int)(intptr_t)inode->priv;
-		tidq = etmq->traceid_queues[idx];
-		cs_etm__clear_packet_queue(&tidq->packet_queue);
-	}
-}
-
 static int cs_etm__init_traceid_queue(struct cs_etm_queue *etmq,
 				      struct cs_etm_traceid_queue *tidq,
 				      u8 trace_chan_id)
@@ -960,21 +950,19 @@ static int cs_etm__flush_events(struct perf_session *session,
 	struct cs_etm_auxtrace *etm = container_of(session->auxtrace,
 						   struct cs_etm_auxtrace,
 						   auxtrace);
+	int ret;
+
 	if (dump_trace || auxtrace__dont_decode(session))
 		return 0;
 
 	if (!tool->ordered_events)
 		return -EINVAL;
 
-	if (!etm->has_timestamps) {
-		/*
-		 * Pass tid = -1 to process all queues. But likely they will have
-		 * already been processed on PERF_RECORD_EXIT anyway.
-		 */
-		return cs_etm__process_timeless_queues(etm, -1);
-	}
+	ret = cs_etm__pop_heap(etm, MAX_TIMESTAMP);
+	if (ret)
+		return ret;
 
-	return cs_etm__process_timestamped_queues(etm);
+	return cs_etm__flush_queues(etm);
 }
 
 static void cs_etm__free_traceid_queues(struct cs_etm_queue *etmq)
@@ -1324,75 +1312,40 @@ static int cs_etm__setup_queue(struct cs_etm_auxtrace *etm,
 	return 0;
 }
 
-static int cs_etm__queue_first_cs_timestamp(struct cs_etm_auxtrace *etm,
-					    struct cs_etm_queue *etmq,
-					    unsigned int queue_nr)
+/*
+ * Decode up to the next timestamp or packet and add the queue to the heap. The
+ * queue isn't added when there is no more data.
+ */
+static int cs_etm__add_to_heap(struct cs_etm_queue *etmq)
 {
-	int ret = 0;
+	struct cs_etm_auxtrace *etm = etmq->etm;
+	int ret;
 	unsigned int cs_queue_nr;
 	u8 trace_chan_id;
 	u64 cs_timestamp;
 
-	/*
-	 * We are under a CPU-wide trace scenario.  As such we need to know
-	 * when the code that generated the traces started to execute so that
-	 * it can be correlated with execution on other CPUs.  So we get a
-	 * handle on the beginning of traces and decode until we find a
-	 * timestamp.  The timestamp is then added to the auxtrace min heap
-	 * in order to know what nibble (of all the etmqs) to decode first.
-	 */
-	while (1) {
-		/*
-		 * Fetch an aux_buffer from this etmq.  Bail if no more
-		 * blocks or an error has been encountered.
-		 */
+	do {
 		ret = cs_etm__get_data_block(etmq);
 		if (ret <= 0)
-			goto out;
+			return ret;
 
-		/*
-		 * Run decoder on the trace block.  The decoder will stop when
-		 * encountering a CS timestamp, a full packet queue or the end of
-		 * trace for that block.
-		 */
 		ret = cs_etm__decode_data_block(etmq);
 		if (ret)
-			goto out;
-
-		/*
-		 * Function cs_etm_decoder__do_{hard|soft}_timestamp() does all
-		 * the timestamp calculation for us.
-		 */
-		cs_timestamp = cs_etm__etmq_get_sort_timestamp(etmq, &trace_chan_id);
-
-		/* We found a timestamp, no need to continue. */
-		if (cs_timestamp)
-			break;
+			return ret;
+	} while (!etmq->ready_chan_id);
 
-		/*
-		 * We didn't find a timestamp so empty all the traceid packet
-		 * queues before looking for another timestamp packet, either
-		 * in the current data block or a new one.  Packets that were
-		 * just decoded are useless since no timestamp has been
-		 * associated with them.  As such simply discard them.
-		 */
-		cs_etm__clear_all_packet_queues(etmq);
-	}
+	cs_timestamp = cs_etm__etmq_get_sort_timestamp(etmq, &trace_chan_id);
 
 	/*
 	 * We have a timestamp.  Add it to the min heap to reflect when
 	 * instructions conveyed by the range packets of this traceID queue
-	 * started to execute.  Once the same has been done for all the traceID
-	 * queues of each etmq, redenring and decoding can start in
-	 * chronological order.
+	 * started to execute.
 	 *
-	 * Note that packets decoded above are still in the traceID's packet
-	 * queue and will be processed in cs_etm__process_timestamped_queues().
+	 * Note that any packets decoded above are still in the traceID's packet
+	 * queue and will be processed later.
 	 */
-	cs_queue_nr = TO_CS_QUEUE_NR(queue_nr, trace_chan_id);
-	ret = auxtrace_heap__add(&etm->heap, cs_queue_nr, cs_timestamp);
-out:
-	return ret;
+	cs_queue_nr = TO_CS_QUEUE_NR(etmq->queue_nr, trace_chan_id);
+	return auxtrace_heap__add(&etm->heap, cs_queue_nr, cs_timestamp);
 }
 
 static inline int cs_etm__t32_instr_size(struct cs_etm_queue *etmq,
@@ -2754,159 +2707,15 @@ static int cs_etm__process_traceid_queue(struct cs_etm_queue *etmq,
 	return ret;
 }
 
-static void cs_etm__clear_all_traceid_queues(struct cs_etm_queue *etmq)
-{
-	int idx;
-	struct int_node *inode;
-	struct cs_etm_traceid_queue *tidq;
-	struct intlist *traceid_queues_list = etmq->traceid_queues_list;
-
-	intlist__for_each_entry(inode, traceid_queues_list) {
-		idx = (int)(intptr_t)inode->priv;
-		tidq = etmq->traceid_queues[idx];
-
-		/* Ignore return value */
-		cs_etm__process_traceid_queue(etmq, tidq);
-	}
-}
-
-static int cs_etm__run_per_thread_timeless_decoder(struct cs_etm_queue *etmq)
-{
-	int err = 0;
-	struct cs_etm_traceid_queue *tidq;
-
-	tidq = cs_etm__etmq_get_traceid_queue(etmq, CS_ETM_PER_THREAD_TRACEID);
-	if (!tidq)
-		return -EINVAL;
-
-	/* Go through each buffer in the queue and decode them one by one */
-	while (1) {
-		err = cs_etm__get_data_block(etmq);
-		if (err <= 0)
-			return err;
-
-		/* Run trace decoder until buffer consumed or end of trace */
-		do {
-			err = cs_etm__decode_data_block(etmq);
-			if (err)
-				return err;
-
-			/*
-			 * Process each packet in this chunk, nothing to do if
-			 * an error occurs other than hoping the next one will
-			 * be better.
-			 */
-			err = cs_etm__process_traceid_queue(etmq, tidq);
-
-		} while (etmq->buf_len);
-
-		if (err == 0)
-			/* Flush any remaining branch stack entries */
-			err = cs_etm__end_block(etmq, tidq);
-	}
-
-	return err;
-}
-
-static int cs_etm__run_per_cpu_timeless_decoder(struct cs_etm_queue *etmq)
-{
-	int idx, err = 0;
-	struct cs_etm_traceid_queue *tidq;
-	struct int_node *inode;
-
-	/* Go through each buffer in the queue and decode them one by one */
-	while (1) {
-		err = cs_etm__get_data_block(etmq);
-		if (err <= 0)
-			return err;
-
-		/* Run trace decoder until buffer consumed or end of trace */
-		do {
-			err = cs_etm__decode_data_block(etmq);
-			if (err)
-				return err;
-
-			/*
-			 * cs_etm__run_per_thread_timeless_decoder() runs on a
-			 * single traceID queue because each TID has a separate
-			 * buffer. But here in per-cpu mode we need to iterate
-			 * over each channel instead.
-			 */
-			intlist__for_each_entry(inode,
-						etmq->traceid_queues_list) {
-				idx = (int)(intptr_t)inode->priv;
-				tidq = etmq->traceid_queues[idx];
-				cs_etm__process_traceid_queue(etmq, tidq);
-			}
-		} while (etmq->buf_len);
-
-		intlist__for_each_entry(inode, etmq->traceid_queues_list) {
-			idx = (int)(intptr_t)inode->priv;
-			tidq = etmq->traceid_queues[idx];
-			/* Flush any remaining branch stack entries */
-			err = cs_etm__end_block(etmq, tidq);
-			if (err)
-				return err;
-		}
-	}
-
-	return err;
-}
-
-static int cs_etm__process_timeless_queues(struct cs_etm_auxtrace *etm,
-					   pid_t tid)
-{
-	unsigned int i;
-	struct auxtrace_queues *queues = &etm->queues;
-
-	for (i = 0; i < queues->nr_queues; i++) {
-		struct auxtrace_queue *queue = &etm->queues.queue_array[i];
-		struct cs_etm_queue *etmq = queue->priv;
-		struct cs_etm_traceid_queue *tidq;
-
-		if (!etmq)
-			continue;
-
-		if (etm->per_thread_decoding) {
-			tidq = cs_etm__etmq_get_traceid_queue(
-				etmq, CS_ETM_PER_THREAD_TRACEID);
-
-			if (!tidq)
-				continue;
-
-			if (tid == -1 || thread__tid(tidq->frontend_thread) == tid)
-				cs_etm__run_per_thread_timeless_decoder(etmq);
-		} else
-			cs_etm__run_per_cpu_timeless_decoder(etmq);
-	}
-
-	return 0;
-}
-
-static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
+static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp)
 {
 	int ret = 0;
-	unsigned int cs_queue_nr, queue_nr, i;
+	unsigned int cs_queue_nr, queue_nr;
 	u8 trace_chan_id;
-	u64 cs_timestamp;
 	struct auxtrace_queue *queue;
 	struct cs_etm_queue *etmq;
 	struct cs_etm_traceid_queue *tidq;
 
-	/*
-	 * Pre-populate the heap with one entry from each queue so that we can
-	 * start processing in time order across all queues.
-	 */
-	for (i = 0; i < etm->queues.nr_queues; i++) {
-		etmq = etm->queues.queue_array[i].priv;
-		if (!etmq)
-			continue;
-
-		ret = cs_etm__queue_first_cs_timestamp(etm, etmq, i);
-		if (ret)
-			return ret;
-	}
-
 	while (1) {
 		if (!etm->heap.heap_cnt)
 			break;
@@ -2918,6 +2727,17 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
 		queue = &etm->queues.queue_array[queue_nr];
 		etmq = queue->priv;
 
+		/* Don't go further than the trace timestamp or collection time */
+		if (etm->has_virtual_ts) {
+			if (etm->heap.heap_array[0].ordinal >= timestamp)
+				break;
+		} else {
+			/* MAX_TIMESTAMP implies no time on AUX samples, don't use it */
+			if (timestamp != MAX_TIMESTAMP &&
+			    etmq->buffer->time >= timestamp)
+				break;
+		}
+
 		/*
 		 * Remove the top entry from the heap since we are about
 		 * to process it.
@@ -2936,7 +2756,7 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
 		}
 
 		/*
-		 * Packets associated with this timestamp are already in
+		 * Packets associated with this timestamp, if any, are already in
 		 * the etmq's traceID queue, so process them.
 		 */
 		ret = cs_etm__process_traceid_queue(etmq, tidq);
@@ -2944,53 +2764,25 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
 			goto out;
 
 		/*
-		 * Packets for this timestamp have been processed, time to
-		 * move on to the next timestamp, fetching a new auxtrace_buffer
-		 * if need be.
-		 */
-refetch:
-		ret = cs_etm__get_data_block(etmq);
-		if (ret < 0)
-			goto out;
-
-		/*
-		 * No more auxtrace_buffers to process in this etmq, simply
-		 * move on to another entry in the auxtrace_heap.
+		 * Add the next timestamp or decoded packets to the min heap.
+		 * Packets will be processed and synthesized during the next call
+		 * to cs_etm__process_traceid_queue() for this queue/traceID.
 		 */
-		if (!ret)
-			continue;
-
-		ret = cs_etm__decode_data_block(etmq);
+		ret = cs_etm__add_to_heap(etmq);
 		if (ret)
 			goto out;
-
-		cs_timestamp = cs_etm__etmq_get_sort_timestamp(etmq, &trace_chan_id);
-
-		if (!cs_timestamp) {
-			/*
-			 * Function cs_etm__decode_data_block() returns when
-			 * there is no more traces to decode in the current
-			 * auxtrace_buffer OR when a timestamp has been
-			 * encountered on any of the traceID queues.  Since we
-			 * did not get a timestamp, there is no more traces to
-			 * process in this auxtrace_buffer.  As such empty and
-			 * flush all traceID queues.
-			 */
-			cs_etm__clear_all_traceid_queues(etmq);
-
-			/* Fetch another auxtrace_buffer for this etmq */
-			goto refetch;
-		}
-
-		/*
-		 * Add to the min heap the timestamp for packets that have
-		 * just been decoded.  They will be processed and synthesized
-		 * during the next call to cs_etm__process_traceid_queue() for
-		 * this queue/traceID.
-		 */
-		cs_queue_nr = TO_CS_QUEUE_NR(queue_nr, trace_chan_id);
-		ret = auxtrace_heap__add(&etm->heap, cs_queue_nr, cs_timestamp);
 	}
+out:
+	return ret;
+}
+
+/* Flush any branch stack entries left over once all trace is decoded */
+static int cs_etm__flush_queues(struct cs_etm_auxtrace *etm)
+{
+	int ret = 0;
+	unsigned int i;
+	struct cs_etm_queue *etmq;
+	struct cs_etm_traceid_queue *tidq;
 
 	for (i = 0; i < etm->queues.nr_queues; i++) {
 		struct int_node *inode;
@@ -3009,7 +2801,7 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
 				return ret;
 		}
 	}
-out:
+
 	return ret;
 }
 
@@ -3072,6 +2864,7 @@ static int cs_etm__process_event(struct perf_session *session,
 	struct cs_etm_auxtrace *etm = container_of(session->auxtrace,
 						   struct cs_etm_auxtrace,
 						   auxtrace);
+	int ret = 0;
 
 	if (dump_trace || auxtrace__dont_decode(session))
 		return 0;
@@ -3082,34 +2875,31 @@ static int cs_etm__process_event(struct perf_session *session,
 	}
 
 	switch (event->header.type) {
-	case PERF_RECORD_EXIT:
-		/*
-		 * Don't need to wait for cs_etm__flush_events() in per-thread mode to
-		 * start the decode because we know there will be no more trace from
-		 * this thread. All this does is emit samples earlier than waiting for
-		 * the flush in other modes, but with timestamps it makes sense to wait
-		 * for flush so that events from different threads are interleaved
-		 * properly.
-		 */
-		if (etm->per_thread_decoding && !etm->has_timestamps)
-			return cs_etm__process_timeless_queues(etm,
-							       event->fork.tid);
-		break;
-
 	case PERF_RECORD_ITRACE_START:
-		return cs_etm__process_itrace_start(etm, event);
+		ret = cs_etm__process_itrace_start(etm, event);
+		if (ret)
+			return ret;
+		break;
 
 	case PERF_RECORD_SWITCH_CPU_WIDE:
-		return cs_etm__process_switch_cpu_wide(etm, event, sample);
+		ret = cs_etm__process_switch_cpu_wide(etm, event, sample);
+		if (ret)
+			return ret;
+		break;
 
 	case PERF_RECORD_SWITCH:
-		return cs_etm__process_switch(etm, sample);
-
+		ret = cs_etm__process_switch(etm, sample);
+		if (ret)
+			return ret;
+		break;
 
 	default:
 		break;
 	}
 
+	if (sample->time && sample->time != (u64)-1)
+		return cs_etm__pop_heap(etm, sample->time);
+
 	return 0;
 }
 
@@ -3287,9 +3077,7 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 	frag_end = min(aux_end, auxtrace_end);
 
 	if (frag_start < frag_end) {
-		/* Old per-thread files have no CPU (before v6.4) */
-		int queue_idx = sample->cpu == (u32)-1 ? 0 : sample->cpu;
-		struct cs_etm_queue *etmq = cs_etm__get_queue(etm, queue_idx);
+		struct cs_etm_queue *etmq = cs_etm__get_queue(etm, sample->cpu);
 		struct auxtrace_buffer *buffer = NULL;
 
 		if (!etmq)
@@ -3623,6 +3411,23 @@ static void cs_etm__timestamp_opts_init(struct cs_etm_auxtrace *etm)
 	}
 }
 
+static int cs_etm__prime_heap(struct cs_etm_auxtrace *etm)
+{
+	unsigned int i;
+	int ret;
+
+	if (dump_trace)
+		return 0;
+
+	for (i = 0; i < etm->queues.nr_queues; i++) {
+		ret = cs_etm__add_to_heap(etm->queues.queue_array[i].priv);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 int cs_etm__process_auxtrace_info_full(union perf_event *event,
 				       struct perf_session *session)
 {
@@ -3861,6 +3666,10 @@ int cs_etm__process_auxtrace_info_full(union perf_event *event,
 	if (err)
 		goto err_free_queues;
 
+	err = cs_etm__prime_heap(etm);
+	if (err)
+		goto err_free_queues;
+
 	return 0;
 
 err_free_queues:

-- 
2.43.0

