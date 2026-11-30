Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043377;
	b=3G21ktyU9I8qpqSHdjw3KXmP03XoQM/9D5dbCwODBB/lRX/GNm4tMJvmyRySeM5fBymx
	 nqC81rnhnWFDxcfK5ZbFBXkNowkK1W7dO6Z60m1pR0Zhg5nIBSa2R9wXfWUAJxwyP1pOi
	 Ldap3x21Wul06m/DTglBKNM9mGL6ki8jNrFiVwSecxJE+Mk1SYskw0f++7qWEv59K0Ca0
	 c4hViYok6EVPI7ORB+RkOP0owQMw4UQcLJee92z6UJNEb5ckKO3zLJHZ5iJQ649aSnBKY
	 NZUIoA7LpeMBU8st8OUEH71jeAkOrUmLUmhhCFWDGIpZlFB1hytY1IxtHKch11wf6fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=a68BKKMglH5TP8+wBNHRgJpynwPwheEsP6Bdfvk9QC8=;
	b=Qskr3W0vXW+VHM9gnyco3egXvLpO+y2g+4Q6ciJG3/GFXomxdphFrYaEF9rXCKrCRHGi
	 Tuce9wfpQ1NL4v7X5Tnjw4xmyBuJTgcP9w5jH4AlUW8/FAhvZt75HbGOUrhzVbBMBVPVp
	 64j/Quw6lnl6Gz7z2hhkQFMdhjXYq58wWkyC0mRJxNOGLDk1A9d0xrzKeJUGDUDMKejAE
	 wpmPcuu+f1DLf2mUVBx9WfrQGKkSrUNFcTpE1RYDQ6sLsLWRQ6PWXyCNhnqhluErPWZgV
	 JHk11V2wjrFDfB95pejYfkFRbLnhqyNmYCi3Rv1b4Se0Ik9ipjZMBcK1zwpx2H1y2vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=if5VcS7w;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6FD606A6BC
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF6FD606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=if5VcS7w
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so98897135e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043375; x=1796648175; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a68BKKMglH5TP8+wBNHRgJpynwPwheEsP6Bdfvk9QC8=;
        b=if5VcS7wWaESXcBtna057/Po7gyN4wC5MwEwcOp/uPPHkO6vlSWg1zf8CMhyqssYlb
         7Rzciq07IAtvi1WRqoC9EF+lzeAPSxMdL89raflwAIFXbb6MWi47C0FGhbAPfXSaZHeZ
         Nrk05XlH0D6wdMtiYRn2180jtP35RYMBVd8DhdltCRQpKYwvfuPZF6JlKPHeGrNvgkfI
         t6sOXgIsKOvVFBzqU1/GAAtXavD4U+QA97GDJSDTQjUVeHcxQDfG/9f/snj1RQwo43bi
         xEDTpyDnSDlb+zcMlmu3adOd1cuqGZJTf5t5PVa2NK3G620AYUWGirlKo929PgRYXjbY
         uKNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043375; x=1796648175;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a68BKKMglH5TP8+wBNHRgJpynwPwheEsP6Bdfvk9QC8=;
        b=YUJ8RxYA0KTF5+xYdNZL/aPRrEEC4VlP9ZGMa0deo05lHx8Y7hws0z+F8kAHzCfemI
         a4ulAG1xNnMs+7Hf+jwi/cPfYRJN9H0UsPNYWZ/imycnPPGqge9qqDsBuc8L3k50B2Vc
         qgzxcnXK/1yIQgEST/wYVgmb8xaZBLxknV1yz7LehdurRRcM9xPHgHDdhPimZT+LkReP
         dLJKxnEKWuOERW+o/39Pwuk5ffZHElVd3UT25WUfa1BbSa6WZ5feJ7nue67ZPzE3feND
         yyFP32ME9BJxWT/Cw1+bQeiwHwKgZvRDOGy7KyT7s/cYTmid5lZEgTI0yXepnwWO6A+B
         unJg==
X-Forwarded-Encrypted: i=1; AL+hErEuH9gfibes+0rw7DwCoX6tivVqJ64m9o+bQcxHaywH7twXskhdrR4IIjr6t/2ZqX9tb3IL9JeK1ebGGME=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hrVDDac1RTdKosh2bDIEYbBlgY6RAYfJrt5zCbGWRKacrkNEB
	KHqsXAGAChwPx3Qx6hLy6gDfuuiOXSkf+qDfFihPv5nicbCYJrpwqn2CfwJ0VkxVIUc=
X-Gm-Gg: AZFdTZebwRG4DT4JwaoBj4sZeqvEvaMfrYRX/iriSeHaNb4G1b52fqDLI76NTRgN4PW
	NhvTsoi2yd3kOluS6KE7I+HjzWOnsg/5bsDcfD21PTZWlRksMxLO0HqvxTqRGtOtnvccGw9z6lt
	VE7MHQloLkagfGSkBOvl5+gDOI8aBkhifRvK18tY0z6ZZnHekw1AWNJbWUbguEWGkuX7RBesxs1
	jnJ69J/D1q29cuJ0CDpR/51NbKgv0D4GiUV4AYG1aLhGpBh+qGmiy4FVF8TIDPyUsdkWmCp1nxZ
	R0pfDkRKS8f0HT0yrG1bvf6RaMNJdb2Vx5ZO7LClQCJ+nPTgNYapP9AtjF8nnpRIGUVvC83lU3r
	73fID3aQFzAGe4CJsI1fjN8z1tCqOTlPCyBZVmichSsRit22g61wM1nnZbqxkbCp2GvS58q9Phu
	LQqFf/KcKe7alUoB+Z9pBYHx1fysREXZkwnpt29LQT3sAU2a7FK8ceqy2SqTM6YwbeVS6kX8/6C
	dlh3hApJYvRPCvk044bKfB2XtZa1fLp1qAYcc9y2akwU9B33ERliYNcqT+6K+Ut1ANrX6dbqu1U
	LoW5lH0wyJdz0kOFK59KNc/T3gDTXMcM
X-Received: by 2002:a05:600c:8b83:b0:4bb:60da:56af with SMTP id 5b1f17b1804b1-4bb8893053dmr603673155e9.25.1796043375096;
        Mon, 30 Nov 2026 04:56:15 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:14 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:25 +0000
Subject: [PATCH v5 13/19] perf cs-etm: Queue partial AUX records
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-13-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

In snapshot mode AUX records may straddle the boundary of multiple trace
buffers. Currently we only queue AUX records whose range is contained
wholly within a single buffer.

Fix it by queuing any partial AUX range that overlaps any buffer.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 54 +++++++++++++++++++++++++++---------------------
 1 file changed, 30 insertions(+), 24 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 1045960cb126..66a2dbc856ac 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3257,7 +3257,8 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 	union perf_event *auxtrace_event_union;
 	struct perf_record_auxtrace *auxtrace_event;
 	union perf_event auxtrace_fragment;
-	__u64 aux_offset, aux_size;
+	__u64 aux_start, aux_end, auxtrace_start, auxtrace_end;
+	__u64 frag_start, frag_end, frag_size;
 	enum cs_etm_format format;
 
 	struct cs_etm_auxtrace *etm = container_of(session->auxtrace,
@@ -3305,25 +3306,23 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 	}
 
 	if (aux_event->flags & PERF_AUX_FLAG_OVERWRITE) {
-		/*
-		 * Clamp size in snapshot mode. The buffer size is clamped in
-		 * __auxtrace_mmap__read() for snapshots, so the aux record size doesn't reflect
-		 * the buffer size.
-		 */
-		aux_size = min(aux_event->aux_size, auxtrace_event->size);
-
 		/*
 		 * In this mode, the head also points to the end of the buffer so aux_offset
 		 * needs to have the size subtracted so it points to the beginning as in normal mode
 		 */
-		aux_offset = aux_event->aux_offset - aux_size;
+		aux_start = aux_event->aux_offset - aux_event->aux_size;
+		aux_end = aux_event->aux_offset;
 	} else {
-		aux_size = aux_event->aux_size;
-		aux_offset = aux_event->aux_offset;
+		aux_start = aux_event->aux_offset;
+		aux_end = aux_event->aux_offset + aux_event->aux_size;
 	}
 
-	if (aux_offset >= auxtrace_event->offset &&
-	    aux_offset + aux_size <= auxtrace_event->offset + auxtrace_event->size) {
+	auxtrace_start = auxtrace_event->offset;
+	auxtrace_end = auxtrace_start + auxtrace_event->size;
+	frag_start = max(aux_start, auxtrace_start);
+	frag_end = min(aux_end, auxtrace_end);
+
+	if (frag_start < frag_end) {
 		/* Old per-thread files have no CPU (before v6.4) */
 		int queue_idx = sample->cpu == (u32)-1 ? 0 : sample->cpu;
 		struct cs_etm_queue *etmq = cs_etm__get_queue(etm, queue_idx);
@@ -3332,18 +3331,19 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 			return -EINVAL;
 
 		/*
-		 * If this AUX event was inside this buffer somewhere, create a new auxtrace event
-		 * based on the sizes of the aux event, and queue that fragment.
+		 * If this AUX event overlaps this buffer, create a new auxtrace event
+		 * for the overlapping range and queue that fragment.
 		 */
+		frag_size = frag_end - frag_start;
 		auxtrace_fragment.auxtrace = *auxtrace_event;
-		auxtrace_fragment.auxtrace.size = aux_size;
-		auxtrace_fragment.auxtrace.offset = aux_offset;
+		auxtrace_fragment.auxtrace.size = frag_size;
+		auxtrace_fragment.auxtrace.offset = frag_start;
 		auxtrace_fragment.auxtrace.idx = etmq->queue_nr;
 		auxtrace_fragment.auxtrace.cpu = etmq->queue_nr;
-		file_offset += aux_offset - auxtrace_event->offset + auxtrace_event->header.size;
+		file_offset += frag_start - auxtrace_start + auxtrace_event->header.size;
 
 		pr_debug3("CS ETM: Queue buffer size: %#"PRI_lx64" offset: %#"PRI_lx64
-			  " tid: %d cpu: %d\n", aux_size, aux_offset, sample->tid, sample->cpu);
+			  " tid: %d cpu: %d\n", frag_size, frag_start, sample->tid, sample->cpu);
 		err = auxtrace_queues__add_event(&etm->queues, session, &auxtrace_fragment,
 						 file_offset, NULL);
 		if (err)
@@ -3383,6 +3383,7 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 	struct auxtrace_index *auxtrace_index;
 	struct evsel *evsel;
 	size_t i;
+	bool found = false;
 
 	/* Don't care about any other events, we're only queuing buffers for AUX events */
 	if (event->header.type != PERF_RECORD_AUX)
@@ -3416,11 +3417,14 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 			ret = cs_etm__queue_aux_fragment(session, ent->file_offset,
 							 ent->sz, &event->aux, &sample);
 			/*
-			 * Stop search on error or successful values. Continue search on
-			 * 1 ('not found')
+			 * Stop search on error values. Continue search on
+			 * 1 ('not found') or 0 ('queued')
 			 */
-			if (ret != 1)
+			if (ret < 0)
 				goto out;
+
+			if (!ret)
+				found = true;
 		}
 	}
 
@@ -3428,8 +3432,10 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 	 * Couldn't find the buffer corresponding to this aux record, something went wrong. Warn but
 	 * don't exit with an error because it will still be possible to decode other aux records.
 	 */
-	pr_err("CS ETM: Couldn't find auxtrace buffer for aux_offset: %#"PRI_lx64
-	       " tid: %d cpu: %d\n", event->aux.aux_offset, sample.tid, sample.cpu);
+	if (!found) {
+		pr_err("CS ETM: Couldn't find auxtrace buffer for aux_offset: %#"PRI_lx64
+		       " tid: %d cpu: %d\n", event->aux.aux_offset, sample.tid, sample.cpu);
+	}
 	ret = 0;
 out:
 	perf_sample__exit(&sample);

-- 
2.43.0

