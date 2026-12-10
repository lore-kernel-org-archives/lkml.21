Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919979;
	b=noNVJR5oCXFVj0zDi06g5ORDJffk5uE+U1g/C+r28qCa+imEYGwofi6WN3CvxwcbcY8A
	 qB9c5lwtP9BBguKzvCW1aJZYIrnlBn4AzCZ++en2KFBQpKoKJDmKor2V7w2s+Aa2md7So
	 5DkQ60HS+SvU2e0VUXWeKEtJCTulnK/gShJEe08nN9aqEK60AbK59re5AuYmcuc0EMQu0
	 5/jepHAP3p9WGsa+X2pZuRaNwHd1TPv+q5v00wEzHHdx6jz/2CGLhNvVz7QRe071d80EF
	 vjZMSvX4SznV57zGHCH28FATK6jY2vBz22KwcC/EJ47vd9dWN3zFLhCutGgA9kYu+zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=W08ky3G+QZkiomMice8QC/cLLO9bFQUExDPiUvfSJAs=;
	b=f3bxooRxY3UpDIDAWgQVFZRQOswqfMSsv2OI8w6shxdx2BhnJ+ZQb8UZv5TyaDWxik8J
	 frgUXOUV7EVZLRnGzFWQr8u6+upmzrVzWa83btfiG+DD5rRf031sn1aVhqxSQdGmbegHg
	 dcK1ZXr5IYC7nfbveOLeJ7j3Gm3K4r/65joFLFdnnhasPxAIhJ3AzmzFvYKEdqybM0iiT
	 eaRLUYYHl3pvpqTqDQlAnLE4ZorxvkOhAZV2roDk9OyP+/jf74TI6/04WXMREYAuWApUd
	 ZAvGs03/+c9lzTRgwo1UECzCiDKnf8V/UkqafHAhhUSOejqt6165zVi67unr/DditWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cm1wthtn;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1662D60A260C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1662D60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cm1wthtn
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so764944f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919977; x=1797524777; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W08ky3G+QZkiomMice8QC/cLLO9bFQUExDPiUvfSJAs=;
        b=cm1wthtnya4JHtiWHv/uoLoIozzcgodHo2RVz/+GQC5hQflnMr9w7rF4mBPHoLXVED
         2kKoH+hS9wZeWMRJE/AtkR2NTTF255gqL+6LBumpSxBTo5QxbgffFNJ0ptUubUh6U1OL
         fJUMWJ1GI57xByuQNZmejMaeaUdOJVlRm1OjvPipP2M0nZn277Qzkhd2gmiImWWMbPvc
         KcX2527aA7xs0fSjy+CZg3+UYpU44U2EfKiMnQyNIr6FChifAjWYW16+IuLuu9UYNOuw
         zLzMZf+twj7wCDmb2DIh0CxOyyTQ+ssEH95Llt5U5CT5jmFcjQjfIfOR4sXyn+fYJ73x
         0LcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919977; x=1797524777;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W08ky3G+QZkiomMice8QC/cLLO9bFQUExDPiUvfSJAs=;
        b=TCOzQYHHOTWBTQspQNDYrbdzEPlC9208OVd4rtZaIN5Dba5cXVNLSlZsI0Y0MNMCRE
         4U1IZDCjUBP3IZtCicrRTLZwD+bdZ5M3QdLc3vEh8tydp2R80mYbvzobxVQ5v/QvKtGH
         /sgKdgyjGaU2xkgD9dRmwx1drhpQ+4bk+i9U9DM83az0XbPK1l5i8o/nMDxspHQrI5dK
         Clrr6HelPFJa3BHqzRolON43iOFsqJGoKZCtVyJ4A+Iiqm0L739+q1/htWRp39jNmQmq
         hmQj5cfct2A2j1AVbmW+boKd3Bywslpjx4s4ROG1nMAKwj991PtcD6q3ZIKcyi9sKSZi
         n7Pw==
X-Forwarded-Encrypted: i=1; AL+hErEhDcO04opApPcbNQrpBCdpu5aDB6OfI3p/qzDAsaUKAtjjRBXvzTr5YkB2PMZ+fgNlcfKv1Y0c1OaN9Vw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8W8DdHUESREFzGqyuFAeJD3IphocfToThO2YFvdpwwnOj9bKJr
	122p8kPNTQdHNKmwnQqR/kVD3vizEuImSCEpgvTCns67Yp1/TeoU5j4hkocPG0vVUa0=
X-Gm-Gg: AZFdTZeypji34/3X0ddyG6wh3v1YCJv61ARIiledbSaHXlt3HWNrJexX10jTgahLV8Q
	UGkh4dpe6ZE6ABGbm702bdchgqaI+E8SCrOuawADn5Y7nRYpfnAdJj5A1f5+0jeEDlenwhrrNlC
	OukuDyMNjas/9FHiTyEyfMqU+2L9Jm+WTbsjo+fjW/yDep5TgwG/P7Li/zAouWmlDbtCBGP2zzb
	LlXlA8SVut9Fmhrcj3PsyfHnVzv3tc3cAahD8NDX+zwCbJFK7Ml/UwdsCwqZrI0ViBXK5yXQEFB
	q2kYXCnubLxy4ywHbc6B0U7fEmro1jomK2gvzB5RCzjLruKeIkC0MJAldZpxTHz1epx49uuEeVg
	bYfFFQWb1OQoZ90KnnS1EaDqAwTEYeNnn6QijZ5O8yXaxWALJ5+TRtIE3e0rUROhA5oGsbhryx7
	l8uppnNLC+55/B/NrbpxC1NzqJJ/WJyoXcN1tYes0pTh+6qAGXJFXwW2AvNriONcZO5gpfug8Rt
	IJzU47B2rkqlQDGTPRfVx60YEnusMYjgCJrYU8qwijMCxLvwsmQekiGAQPMn/TW8PbUwqmK8gcJ
	YiwIrRwCHM4y3kEgqfClq7ioJTDqs+9i
X-Received: by 2002:a05:600c:4f84:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bc24335d44mr24427825e9.0.1796919977469;
        Thu, 10 Dec 2026 08:26:17 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:17 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:39 +0000
Subject: [PATCH v2 19/35] perf cs-etm: Don't special case per-thread mode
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
Message-Id: <20261210-james-coresight-jit-v2-19-981dc795deb0@linaro.org>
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
index a4c340685816..a68ccfcfbbd4 100644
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

