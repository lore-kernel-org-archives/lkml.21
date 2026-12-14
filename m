Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260539;
	b=wCfYJukKoLYRVK2/M5bYJy6xed4AV90b7VIgQg4rhyu8Fv/iEFJJFivqfmwf7w9mJXwk
	 zdVwIfNnoIgesI0KL+ScEqfiI7tfaE1C4vyQ1fAna2aptZCDD+Lds7D41tZgmjICs0jTH
	 rBuQADpIz80zkpR0ixQuRqn5tF68fGzJQ2FRBqqQWhwjl3c5OavU8DU5lyUS1Pxe7Myjq
	 Lj77jx2mh7TUsXugKZDJBgY58e/4jXxSMpkgLXglPMFZC/t/2Imiq9cacPYSvx6dVlJ5k
	 vfJSSkvIHcrg1y6/+qxwh0GHPct+fjKUD3RTGgRnMWPKNzjBjpaljuU7XUE+DoQj/rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=df+XjEytOQL8LlzkHPStC7zMlrS5lWc6l1BCEPgyfKY=;
	b=XvVPIaPTZHuWgKS0CWmwx80Iyj2uVcc5YYiVZJsWA1HU/FtW+VUjCydl+7nEwQ4wtCBb
	 oo7Xzr3s2Z9a6MzueLqHZkaNKiypPeNIEdQ5PQkyTrz/jydstxahBhHIll7wEVCWOvMd7
	 DG8U0FevCjlO/GM62n1F6abiQQRZ7ZjHEsy0xWisJb/N1f9iB9Ame7eTuReEyQ9wPSbEK
	 yhqnrPiVp6bj0QE8EJbOIoElSRjfm1y1wocYTMYOWJEGuwRfZmiOGdg9QTy1aJESFQiZn
	 SquC1n0d2uEv9muZ80hwr9ZaaeT7SNGsKrQTqJ7RNCfUe5WQ52jkItqr1xND+JHhRXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H5bcy21M;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36184606A6AF
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36184606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H5bcy21M
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so2052948f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260536; x=1797865336; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=df+XjEytOQL8LlzkHPStC7zMlrS5lWc6l1BCEPgyfKY=;
        b=H5bcy21MbtVfE6R6rqkAviY1qft/auDCGWQ/Nggf7Ijm0mxUsyp5rFVkIYD86weud7
         GCkclRTxrIdSRBDLqDvsPzmqfRzQYyTqJhkAj6vOn7MtLRGIkxedubwKMnBZMq6w8c4i
         mA4AVKESRxXvyjmqWmeWzmKcqVVtDktNktUjZkrcoJ0WHNZnssEAwhv+9YrOQikDzJQf
         FXhqhWNSwN2ieMM/HOUmwsf0VYagrcnQXVcU7oH7UY1cZH1QEZTHSnAD7eDgsmoFaMb1
         I4R1oo5XpZQRjcbIju7talGSkiJLjOaM32nm5p3xvu3hPoWLWO7h69IrdYy0V3v4m0nJ
         Bsbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260536; x=1797865336;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=df+XjEytOQL8LlzkHPStC7zMlrS5lWc6l1BCEPgyfKY=;
        b=jK/H5yvxEnCLERarWyHa3DyrjLcKss8Wx0EOoMW9MlSvc9/o7xWaG/0xdskhVnV45+
         hKgz//3vSK0NTX1n6HZZ8kj/T5FHMSZGSLhaNRQp7pFNiMfwKfp5NAUwfWHPY5Kmvr9S
         APl29ofprcqiXaILfQYLK7pNPIUr0M6tVEcsUUSksH/7EXIVtCytBKnNPAm7bRXIvAix
         Fxszsut9FAPIn4jUPDEAqlSAGDxnMM4MyOFKDOx7QA/Xu2YqJ6HqS/zOC87DGUqRFyog
         wlR0A3/DQZPcnL5FJ9zn9vL7FOPbquUdlJYUVcxAvhFBiE9LUEh1JyZuhLcbIEstcese
         HOjQ==
X-Forwarded-Encrypted: i=1; AL+hErFLKMgqlodrcV90EXfC41KR4nBek8t0ayr9uKYSd06cUudsMCGCOz9TomTCH88ig8xC64ISg1RuUmqAzpk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+JEZ9s9jZ1Uti7YXUY2HhvawxfZXBMKm0QvzbBnh6lBiyjpkI
	VEw/6BNwzpgKHRV6xhgrloPZml0YUNib/1w1IcTnZ5XmrTsUQCa3MLaNLZfoAxoiajA=
X-Gm-Gg: AZFdTZcCQ7/uXDjReBgqdiKE6eQpnlK0s4jLKpqLJTtdWaE5MyBJj8OAXLJMr6GFA9P
	W7Wp8zVksdnvQwaTXZdxa0hwMOiMB6YQd3nrrPK5ZuIXp+KLujmp/n+EKDKHTk9KlHHTuymER/a
	5jl3mOl0B3RFXx95Inn+wV5USF2ZFACL4x3K46rjI+6Q+F0JVgEJSVLpT0iOAZnfzW1szB0gKOw
	XjdXu4GGyuBaanDc1GzIWoIIX6IrDnq0GWFF/1tp0+W8HI9c/WBXtbsyOj33kU8MBpKvFt0SCfv
	mIXt4ook3cwIxOaEUX1x4KU7Y4hjCgGXR/MUy1YkRWzHKzzt9UFO/Rdpo7n4v5TqOG6s3LqH3Tr
	QTOlCzREl8cc9GjL9dOsVOR2PuHwkWJhv/9Jg7mgxYpN1TwWOhq7gk10567ou8juZwEiBO5IQqu
	pVuYLBvjitrSvkaOsBs03f4P0/qly2faJHSaTL71LWFXqw1uq2P5pqIOIEpw9f3A3wOJmMPTHWS
	+KJeLe0rMT0Bdy8vXGIyjfeqF9zo1lyycO2U52t0hbgMHwKOiULr6fkRXCtBVEfF8goqfEmiioL
	WS0CQ9EmDOGhvvTEDr1hQxE8gDDVy5Vn
X-Received: by 2002:a05:600c:3490:b0:4bc:9068:fc43 with SMTP id 5b1f17b1804b1-4bc9068fce8mr82631565e9.20.1797260536320;
        Mon, 14 Dec 2026 07:02:16 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:15 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:17 +0000
Subject: [PATCH v3 12/36] perf cs-etm: Track threads in timeless mode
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
Message-Id: <20261214-james-coresight-jit-v3-12-ded477841da5@linaro.org>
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

Associating TIDs with PIDs is useful with and without timestamps. This
is an old assumption from when timeless == per-thread mode so remove it.

Update the comment to say exactly why this needs to be done and move it
to a single function so it's not repeated.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 53 +++++++++++++++++-------------------------------
 1 file changed, 19 insertions(+), 34 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index a2df3801b280..016629325b3f 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3003,23 +3003,22 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
 	return ret;
 }
 
-static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
-					union perf_event *event)
+static int cs_etm__associate_tid(struct cs_etm_auxtrace *etm, pid_t pid,
+				 pid_t tid)
 {
 	struct thread *th;
 
-	if (etm->timeless_decoding)
-		return 0;
-
 	/*
-	 * Add the tid/pid to the log so that we can get a match when we get a
-	 * contextID from the decoder. Only track for the host: only kernel
-	 * trace is supported for guests which wouldn't need pids so this should
-	 * be fine.
+	 * TIDs share their maps with their PID, but the association between the
+	 * two is only tracked by Perf on COMM, FORK and SAMPLE records.
+	 * Trace doesn't generate normal samples, and COMM and FORK may be
+	 * missed when attaching so pass the relationship using other record
+	 * types.
+	 *
+	 * Only track for the host: only kernel trace is supported for guests
+	 * which wouldn't need pids so this should be fine.
 	 */
-	th = machine__findnew_thread(&etm->session->machines.host,
-				     event->itrace_start.pid,
-				     event->itrace_start.tid);
+	th = machine__findnew_thread(&etm->session->machines.host, pid, tid);
 	if (!th)
 		return -ENOMEM;
 
@@ -3028,19 +3027,18 @@ static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
 	return 0;
 }
 
+static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
+					union perf_event *event)
+{
+	return cs_etm__associate_tid(etm, event->itrace_start.pid,
+				     event->itrace_start.tid);
+}
+
 static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
 					   union perf_event *event)
 {
-	struct thread *th;
 	bool out = event->header.misc & PERF_RECORD_MISC_SWITCH_OUT;
 
-	/*
-	 * Context switch in per-thread mode are irrelevant since perf
-	 * will start/stop tracing as the process is scheduled.
-	 */
-	if (etm->timeless_decoding)
-		return 0;
-
 	/*
 	 * SWITCH_IN events carry the next process to be switched out while
 	 * SWITCH_OUT events carry the process to be switched in.  As such
@@ -3049,21 +3047,8 @@ static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
 	if (!out)
 		return 0;
 
-	/*
-	 * Add the tid/pid to the log so that we can get a match when we get a
-	 * contextID from the decoder. Only track for the host: only kernel
-	 * trace is supported for guests which wouldn't need pids so this should
-	 * be fine.
-	 */
-	th = machine__findnew_thread(&etm->session->machines.host,
-				     event->context_switch.next_prev_pid,
+	return cs_etm__associate_tid(etm, event->context_switch.next_prev_pid,
 				     event->context_switch.next_prev_tid);
-	if (!th)
-		return -ENOMEM;
-
-	thread__put(th);
-
-	return 0;
 }
 
 static int cs_etm__process_event(struct perf_session *session,

-- 
2.43.0

