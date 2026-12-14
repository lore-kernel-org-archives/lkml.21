Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260540;
	b=Ehh9sx4EIdTxrgSA6oBjSP5nPg2B0gIqeRdWjQtq3Eye+gMfVnamcAcoMnueqbDvK+nZ
	 W5Gh/v0/zcDqEEbFVeMOrEZxbAqByTa8OrkEMHxG8yRgyPnxLIIve8oRfWDAVcNQe8bcB
	 9Go5+UCZfnFJ370OTGedghVFRSZRoHs7SL4rGbipu0hwlbD7Q9SpF4a+9Egxp3lQPqN5J
	 ho1YV1imhHnhtmOxvEa+Vpvj7Mh0/6XdO+CRADexjho4ibb5m7K5tgpwhJlolN+sXr3gT
	 StmYuLcP1S5yOBarTofporjuJXBnzTO3elC6MKD5rXbgGo6hY6n5LmIo906ZQRzUjyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=hCxmkc3W2h8aLoFkYwpIAGQnwiOyj3wPA8/lLfx35zU=;
	b=jFPZ28RvuJe17P49aCW8d+Sw+YDnvqF+27WpQOpwgMkVRvoA6kj7PbBZJ1DG6htBm6VA
	 MmO1+phZ3xlWZA6Y+1mi0dJ7AgpihbfUuXDRlCFAYAlc4jIuodNWr9nkix8zE2Fbnu/dJ
	 8KsYiE2EyMAEwk+V436cHkbsKHIXkaA0thPXI4W4R1lPmFsX0uhQF8SrSMUdvAb84Fn/U
	 MWQRtLSersI0abBHN00xLTSjERPbADJU2tEBq4a7ZGBJYPmaPeehCoiSOm4JK1saU/zR1
	 ZhptcBXkRGsWcK/3+6Vj241evJuw58pLChbZW9f/AWJdf32nFEcOur821s0EvhYXPiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="My8/RspW";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1999960A2615
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1999960A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=My8/RspW
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so25433135e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260537; x=1797865337; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hCxmkc3W2h8aLoFkYwpIAGQnwiOyj3wPA8/lLfx35zU=;
        b=My8/RspWzHR0Gg/VYdFHmRgg4j0u1eilHAGEIi+eGTSHgRoGyC7Zo1HZnOISksAA/B
         pKi/vkLjKXBzP4Ttz3P70Z87dxGIhaQJqNjHk2jkU3qL3g/PHq1fkzbEGVrxEVIX/W6o
         WywwN/3/ezjaN+La8kzSvidHmm1wi8fhtxR0vpBS//H91tMPDKWTyUWcwypL1H9iaoNS
         5T17Djs1eMS17+3A/3M0OWSF7idR4XZgpb/F5pyyOycJsEvbhO10cW/m/eIlXsQdFqKh
         J7fH+kDwqpN0hhgSn3FBoDlV0pqfGWhd6tv9h5nGL3SsJPR8gbmn2tgw+NSpujatR5Cv
         NTmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260537; x=1797865337;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hCxmkc3W2h8aLoFkYwpIAGQnwiOyj3wPA8/lLfx35zU=;
        b=g5LoE+xrroPCtrani1UF8gvDWVUiJ/i70s62OB4sRHLYgy85hxblrasXnv6YEoLjMM
         TsMk8dC66HMiC2r0s3inKvFoeF8btHiBSXVbvudlZyuWW3TSlS2n65TCG7CdBSMQvkx8
         /Wr5ZQ+re4zCLIys/ACJHuCXHtsfFQKQ4YPqIAUOV3k0R1fRooOXCsFmKlyd1KygnLPe
         Hdq65eetYy5YGoSqE7u89ja+rgNlQhEqVudjIhylCTOClMkN0tBOk8LvlVTpZaAYSOnK
         T92BqQdQd9PfaS/LA4tU7Tq8HIz980EbRl60GIuORQ2D4gaQYcmK/vtSAIrR3+Qj84+d
         2FMg==
X-Forwarded-Encrypted: i=1; AL+hErEd8WHKY8k9NsUONZ5emuFY/JDPwb1iYayxcHpSx/87kDu1KLgJWfqBDH+8zvBmxDBZcJrz6ZWTN0WsFjs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NUVsLb9UQ15O7/uzGreAh5xED/psrDVnKnh+9nczY5luUxk3s
	vjUnhdExPEX+txQ9CnMwTfKOpEupPDvlg70zU4rEZUyXcXii4h/M82EQNkWHvU0kF5w=
X-Gm-Gg: AZFdTZdo0wn8UUco6r6zdJPJ/Yx8myR1E+uSFYCVCvJJPtXdu1UaIfb7E2tST4LkW/z
	hp2AiG2GLPqQZrrIF/qp/t+NqXb/cdiI/yAK4tLGMPhclkIcc9DqosJtrzqJFYAQZqwUu3q+qjH
	PQ1n18ECbebeKpW+uUdrD1hCre0Dm46QXgGkARKeBK3tovrNNP0CLR5XHz5hzTGv2Ca1QieunQn
	dBNpcjTuN+fAxfxKDx2dUjOJo4lQFlupC26PL+HCe5zD8cThhrSJ+sfq3nCmWIxKNi43xRNzZD5
	T9zKcgkkvEJzswm7UK5GCrNHm2b4GejlszKQJz/1KwiM+DaAossKH8PCs1jmRM4xCgNWUFsJL9S
	oFfAQExrcdlFCm3UjEpoTnhHe+XddyDO3ITO+LEP/pjl/Dfn9GHWAWSJBOBtdJgrB+RmfvPLEMt
	qL09i/dvZ826H2/N8DjJDMaoTiyYnLrehRJKUblfyunrqmzRg79jVgvFxfUct8FJ7iC+pO8mKA1
	OKIkdB78nmjdQkf6kiNPPjIhco9KejRZI+LoguLI7eYyfmRJkxNWCJVfK/evgbCsN/zxdC6lGfI
	xVkrOZFop3r/9L2sYdGeopIL6UMuNEgF
X-Received: by 2002:a05:600c:a108:b0:4bc:38f2:7019 with SMTP id 5b1f17b1804b1-4bc38f27146mr85981795e9.3.1797260537363;
        Mon, 14 Dec 2026 07:02:17 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:16 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:18 +0000
Subject: [PATCH v3 13/36] perf cs-etm: Track sched out events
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
Message-Id: <20261214-james-coresight-jit-v3-13-ded477841da5@linaro.org>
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

The sched in event might be dropped due to a full ringbuffer, so the
sched out event is still useful information if that thread is going to
be seen again. Call machine__findnew_thread() unconditionally as it's
harmless to do it twice for the same thread.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 016629325b3f..a604b1a5d3ab 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3008,6 +3008,9 @@ static int cs_etm__associate_tid(struct cs_etm_auxtrace *etm, pid_t pid,
 {
 	struct thread *th;
 
+	if (tid == -1)
+		return 0;
+
 	/*
 	 * TIDs share their maps with their PID, but the association between the
 	 * two is only tracked by Perf on COMM, FORK and SAMPLE records.
@@ -3037,16 +3040,6 @@ static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
 static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
 					   union perf_event *event)
 {
-	bool out = event->header.misc & PERF_RECORD_MISC_SWITCH_OUT;
-
-	/*
-	 * SWITCH_IN events carry the next process to be switched out while
-	 * SWITCH_OUT events carry the process to be switched in.  As such
-	 * we don't care about IN events.
-	 */
-	if (!out)
-		return 0;
-
 	return cs_etm__associate_tid(etm, event->context_switch.next_prev_pid,
 				     event->context_switch.next_prev_tid);
 }

-- 
2.43.0

