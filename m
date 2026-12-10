Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919970;
	b=vDarklXMQZplYVPzclVnrCR1083fuaMKP/IgIXULQmcU3QiT9cBoe3tUM/54bsPdrIls
	 b5s1PhKT8CwVFcjqodnWDocPRdVWW09qXVF6yJcE7zQZUFKj1zIL4XyoB9e3q/FAc1W6i
	 e6JGGdvGXHZhSCwRDiMneLaGLzQfnGgtxdatoIaJVfvmM8LCMTBwoxVMX8IPm1epK464z
	 QCkGBDv9RNAWzMn+2J0y+Ya6apCLajYU3rQeKSFGr5QCV1/Dunu6cdq40euhsKePo5rgI
	 0s/T1KFKw3yUl9+IwTItjqpS5Ab50lBykuf6hDaG71ey+0d5k/YpNsL1o88od5HaiiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mRQFE3aLG2vOYAv/DebZLXBcmMcQfJOm2mDN6CGtfCc=;
	b=47MlSP+A1CLpx2xaBTaLn33zJ53UpodL8ErBhdZDFGGghI4bLJBvwv9Lul2RDDC0HYy/
	 1p4GzF9xPMLF+4pcLmo3gJTaL2XJwxbYF4ETIcAZ/xS91WK3c0iGJ6vYZ8/I0plKQmbwy
	 U42B6mjbIrfD6pvkSxiInURMkl7zizWERBiFGn3jZ1OB1knJIyHqTcIstoQ+2hT7N36PC
	 jHMPYwsV+hVTYCdgafskJTjYAOY5wywmxK6sSP0IgkhpPh8XHF5zynro4NGH1dLCBUcQg
	 mtV6vzYKKrBV1TS01bKWBv0wEdblidynzPhWvzObmr79CFNPmveaXlnyd7Af4/VAWiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fNSznjC8;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB7C60A2612
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AB7C60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fNSznjC8
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-49412eb1474so1650287f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919969; x=1797524769; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mRQFE3aLG2vOYAv/DebZLXBcmMcQfJOm2mDN6CGtfCc=;
        b=fNSznjC83d/ysv4pw2XfZh/myke3hqshEW2jRcHJy9Q39Xd0pJ/hlZMuYHWJcT93Qo
         XhB5HbRHA5hrKZYy6byOpkJ1wefYf0RV1EKzjA5KbxZiHVbZn8prHRgZdZGv9YSxJ2F+
         HW1xonoG3Cie29SjFo2AD35kO7qsb6MbBeG+yl/V9kgcJfHPoyVgQ1g49h2QAI55JtSf
         rF5XdGnh78xBLWkqFL1ZRywexhnLCdal/l2Y8vH2TZ7tAYIi79ma5Hl3V/I6gXn4MjOs
         ECtQ1wBStdEPvg/XZk/BuizjWXysCuC3QOUSZYKfOM/PbaMrOHsvc544ADWvyo0Xb8uI
         byWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919969; x=1797524769;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mRQFE3aLG2vOYAv/DebZLXBcmMcQfJOm2mDN6CGtfCc=;
        b=uUImAeAoyPqhVjM/3U1WYqJrDC/+maPN5MvhCSZ1lWCs3+Z2QIAs43TIUN//e/avl8
         gFJ8nyaBSWdbuM3EVNuMyD2TrXspQjtPI0ZpVt09QQ2S4deXcyr1IZ+mK2xli3OXleIr
         EAu583h3TKsu8KhoPRTPLTP0vQr4agBqgo//fqUdN82nOqeUedZY4UWfL7gE7CcPbNi5
         lfueb4SRp+ustMN3lJcMXuyDEWbTF2oRLyIrA5dvsndhafl8GJdS2h2jTcXXnIJJYmiE
         zzoj8dIVKX9lT2t8voveh5Dfu0em6jEHb27s/1KMrU8JHDjl4QoslluiOaMp8FzGeHTo
         4ySA==
X-Forwarded-Encrypted: i=1; AL+hErHbucUaqCczdKt+KmEQwJlxHXaYMz1zZJt8g4b6cq+9Ah/DcdAjvQYERe8HFPCN7eAxMrp4VBV0CxdpPbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqWUqnYGOmjQ5AUVcRmCYSv6XkwYjvOFqzWg8uFLGYZe+r//TY
	wvoOR9sOaTDiGEeTDeKcXpb4wxGg86/hAyDs2JL++sgtuLxhvV7gOSZGd2U8eKkjnjk=
X-Gm-Gg: AZFdTZevZh+Q2q17dmgahSK5VWM/OfAhrddp6dLllai2Gm2Na6LCl0d9zW59iu9y3SX
	bXuKvuahKeD0i923mtfvIiylzy6IWBvX01SpB3T4WB4enQwZZ4o9fmw/XLjUny2CF0XA2o1ufYS
	0A+pHuusB1n7V6di/WtIHwLbi9pZ0gjVdB/gcxFI5M2TM2RFt/3xKk13tNATBQDdDP7q2ed6po/
	XdFpWlKdKQh+77d+MdrLqAqs4dAZ1VtUdhVathn/jP3u/tCOWIJiWISuCoKlAEQIr6QYcWL33U/
	ITy7yxhbj9ZOAStj2JIzSP4E4FqhzTTJMrMDqizhKkD1S8BkRH42hlyaSO008VjSMJWZGKugxmU
	cjMgksixy9BVEue2Fjp+vQyHbrpczDcdlDFobHzMNgYLRH3H82AnUPoS9XveDk8Pmaujncs9Due
	nVX42lWonT5suL9mWJuL+vYhdGiUeIGM8zd8+LUG0P8UZPv+VdqFgG+q+3om+zq/R4FWV+C/DVN
	NF+f+/JkYXuZLGoTLXC7ak0Rjrdg1V3yKKX3kEyAP5vNLCAYAvFQWKhWIPwVZ5d+d2iojyzJZnI
	eG5UeqMws9VZ7UvVKI2etbJOVayU9JGC8wWrLbCFSPxOJLAs6vFQCQ==
X-Received: by 2002:a5d:5f51:0:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4e04d345d7bmr11444762f8f.45.1796919968660;
        Thu, 10 Dec 2026 08:26:08 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:08 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:31 +0000
Subject: [PATCH v2 11/35] perf cs-etm: Remove old pipe mode support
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
Message-Id: <20261210-james-coresight-jit-v2-11-981dc795deb0@linaro.org>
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

Pipe mode hasn't been supported since we added several peeks to
cs_etm__process_auxtrace_info_full() that require random access. Even if
it was supported, we would have to buffer the whole file anyway to make
fully ordered decoding work. You don't know if one core stopped tracing
for good or whether to wait till very end of the file for its next
buffer. IntelPT has the same issue, see 'perf-intel-pt.txt#Pipe mode'.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 38 +++-----------------------------------
 1 file changed, 3 insertions(+), 35 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 0cc525e88b06..a2df3801b280 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -66,7 +66,6 @@ struct cs_etm_auxtrace {
 	 */
 	bool per_thread_decoding;
 	bool snapshot_mode;
-	bool data_queued;
 	bool has_virtual_ts; /* Virtual/Kernel timestamps in the trace. */
 	bool use_thread_stack;
 	bool use_callchain;
@@ -3145,33 +3144,7 @@ static int cs_etm__process_auxtrace_event(struct perf_session *session,
 	struct cs_etm_auxtrace *etm = container_of(session->auxtrace,
 						   struct cs_etm_auxtrace,
 						   auxtrace);
-	if (!etm->data_queued) {
-		struct auxtrace_buffer *buffer;
-		off_t  data_offset;
-		int fd = perf_data__fd(session->data);
-		bool is_pipe = perf_data__is_pipe(session->data);
-		int err;
-		int idx = event->auxtrace.idx;
-
-		if (is_pipe)
-			data_offset = 0;
-		else {
-			data_offset = lseek(fd, 0, SEEK_CUR);
-			if (data_offset == -1)
-				return -errno;
-		}
-
-		err = auxtrace_queues__add_event(&etm->queues, session,
-						 event, data_offset, &buffer);
-		if (err)
-			return err;
-
-		if (dump_trace)
-			if (auxtrace_buffer__get_data(buffer, fd)) {
-				cs_etm__dump_event(etm->queues.queue_array[idx].priv, buffer);
-				auxtrace_buffer__put_data(buffer);
-			}
-	} else if (dump_trace)
+	if (dump_trace)
 		dump_queued_data(etm, &event->auxtrace);
 
 	return 0;
@@ -3473,12 +3446,8 @@ static int cs_etm__queue_aux_records(struct perf_session *session)
 						 cs_etm__queue_aux_records_cb, NULL);
 
 	/*
-	 * We would get here if there are no entries in the index (either no auxtrace
-	 * buffers or no index at all). Fail silently as there is the possibility of
-	 * queueing them in cs_etm__process_auxtrace_event() if etm->data_queued is still
-	 * false.
-	 *
-	 * In that scenario, buffers will not be split by AUX records.
+	 * No entries in the index (either no auxtrace buffers or no index at
+	 * all).
 	 */
 	return 0;
 }
@@ -3886,7 +3855,6 @@ int cs_etm__process_auxtrace_info_full(union perf_event *event,
 	if (err)
 		goto err_free_queues;
 
-	etm->data_queued = etm->queues.populated;
 	return 0;
 
 err_free_queues:

-- 
2.43.0

