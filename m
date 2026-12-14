Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260537;
	b=mLV/o2ktTedhXdfqEP7UmpG5JOCA4vT6lYiwEd+utLV4RPSN/antjU4YPcpJC1VH/amo
	 6dR4b3XOau+VTM5WGR5i3vNuaqzek3Iw18g3vqNDoGf7xx6UyCQynfbCv0KZA2XVdJ5Mn
	 NeDY2hHg9SMunXNxVVFr3+H7xRwcbSjRJo1MyYSLow77T7oiLACpw54jf9MFa3fQrNbxN
	 gf4O2Auw4lvKI02ZYorU0jGM8dINGNS7xvOM/2C/1BpodloVzJzBKXh9B8yC/mYhO283c
	 /PTt16fwVxTaGJjPFZG0xviMoT99B1/fm27u1ECDXbEcCrgrM0EnjrAJQrrGUJ4p7Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mRQFE3aLG2vOYAv/DebZLXBcmMcQfJOm2mDN6CGtfCc=;
	b=e57+nDfzmskz46OdDGgXn39WKNS3L8JT+0Y6cy5fzVMudJxNU8KeyrZ1g9nadJNDxrGb
	 HZ3aaa7vlXgAxhiGlthWGPW3VazowPAe8zSSqio2gpbQlWHES6KjjjC/rm7I1m7fZrK64
	 wcXd/BANigW7rr8oeK9wKed5fykN9VTy0rVa8/J4uDLqw6iU1ssi/Xo84GJYH5vy0uWv0
	 RwuOeYtHjYLAtN76MaKfwOsNd+DJb/sgWPkyMVLluIrqETKkspfkxl0D7Jkeds6Xplk45
	 iyOSUWyDM6Km6fKdgGpINhP7v77zWOX27kfW+5VVMML/jseYnyQ6fOU87pvJ+Utxqyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DNUp5wM6;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59CE60A3827
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59CE60A3827
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DNUp5wM6
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so27567665e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260535; x=1797865335; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mRQFE3aLG2vOYAv/DebZLXBcmMcQfJOm2mDN6CGtfCc=;
        b=DNUp5wM6IdSyttSWdozXVC+vPaZ6xU0Qhvs4O5eOiZhqn16zot73UCXQgF1qf0tHfB
         k2QPiJwKEntbjW3mdrSfDK6AkwdMyWtZCEWOwit1C/+8yC0NLyg+rbVXxtJZnt4RLUYQ
         elNxuRHhO7V1UhjellT/6r8oW7imreu5X5zqWR6uk5CpjQRg0eHbbYtAhvdLFq3nJrmn
         6+0gswoWe4dYCin4ObsPEpRCI+DEMBTh4Oc5eG34UwvCWKHtdyQkjU/Z+MMFVicHzG3M
         Mk5nc/3Jo5Llzwhvxxlm/65ef87laeModg3ZvUti4KxdK+3ZnrPXc2zLXZOH4n9KDeck
         1XuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260535; x=1797865335;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mRQFE3aLG2vOYAv/DebZLXBcmMcQfJOm2mDN6CGtfCc=;
        b=edyMr+kej3oHd4KiyBv8Vw5KC55OJkH7N91wGE2HO5us/g0Eev1w/fpw9PQzcY0qpw
         3F0gVWtDeQOllNK/63s4RDAs/ohcoV48CQvYSs8oD7OllKe+74AyPYlOvSW9Lj7SyMIu
         kis0zUJ4NsxkzD91Pi9l1hODBZ1RdU2YUm4JVbUTrkCPXhs8WjzBz+b1QPkf+HIsQ9vw
         OuD7Mz2Rt3Nh5UOvEWeLb+H3qiNQMuH9eQJeE/U0Z+UZm78/YBm76fkLi5j/Mfm8OBn7
         CgQBASINeS9STkxWTCYuRWA/9Itghb+LLj2WIavGpCKwuIV1LGnPk39uw18jY769mQr9
         wlVA==
X-Forwarded-Encrypted: i=1; AL+hErEaeG1yIGlzBVmGZolF1mJh9ew9W+Nfj3ml0PwEe2WHcEjDl15EHGcnV9FPpNn6d+5LsQIMpni7Ti8IKFc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SiCJI1jGjtCeWf45CWBvmB7noctfmQtN4G6ejSVd8/9wQI7wl
	alH0NyTq2gS+mECpU30ABXr6VxxUIB9oPSTQb0DJGi3caRUwNlyRt5o+Hfd2zuzeSd4=
X-Gm-Gg: AZFdTZc8Hk5kdj5pCGzVDjAcFYnvTflH4gYVxJOoltRAX6g1+mkkcUWKqtyGo9eE711
	VgXXkKGPKJOXwS3IrG0F7kOk2RYgB8kF8g5Zyj+4IdqwcdsqRlQVLbLQTjB4tz0az5frLHJxzYU
	j8a+MX9dz20avrDr8deJV4OJuWgfXJtKxC5/Zfyi18xnO2k/qbTNdhbOieuK+DJ/5SLAOlor0be
	7nyrFYybPdXMFy05zdQvcVwJCDJNi8UVej89zQyKpV1TChXTlF10odnRD/YM/NsqmZs1FxKDJqX
	lSrweg9WpfnGeXGlpucGbPr+4Nb6l5SuGyudg4CjL5bFe37fGNNKuB31+YrC1eW/cAMSf0rIc4y
	txaQeyuCkKsOuAfW9VyZQTAijnTYwOzKafJPST5+NUEgD7JLbKeCTYHSxO+RmblM/Jfa5n7Ue0c
	3qBISUJq5zXvHMb/r2S/yv1I4qAqrVOS2tg/zBxOmRupljqvJpJtU5XLykIgEXHC/xueMkJoqCA
	aqdfFgYCKwrAnyDiE/2wmpcs9ahdYJ2TmSKSGCfjS5+27pKiQmBMZQxYj4XR3/3TzvVgn2Sw81d
	6ke2R/zaeJiuax/yvF2JbEdRTIKAF/sh
X-Received: by 2002:a05:600c:8012:b0:4bc:3209:9983 with SMTP id 5b1f17b1804b1-4bc36817ed3mr118340315e9.3.1797260535264;
        Mon, 14 Dec 2026 07:02:15 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:14 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:16 +0000
Subject: [PATCH v3 11/36] perf cs-etm: Remove old pipe mode support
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
Message-Id: <20261214-james-coresight-jit-v3-11-ded477841da5@linaro.org>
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

