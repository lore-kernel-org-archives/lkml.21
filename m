Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260540;
	b=Y3Z2uH6WgNUiPO9yUtdOFXlQ6Tsz8TFfqhavj7eOxfVOehZDSa9rcfltijSpIrz8VfvB
	 OMCnSB190aNwsI1+9KlcWokQVn32LowGCyupQQ0jcK+CTApAqHEAxxldFJfOce4nwrsYS
	 qZkoNfKjc8GSO/00qZCNZMtFbtUXtp3bifoDjndwzUR0jdEFTobwi3Zy8fcSwTRdOflBr
	 Ohqm0Jc+Y30EnpNShgEMWzth/RDbuXxA9T8fgGGQtE8bOZwc7NAjDUd7OyQkApKdwL651
	 VkSIqdN6xokk9mOQX/jkY3FW1UqLi2jRsd2e14EwCF2663QvKLhcMa+64V+B2i3sFeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FiHO5m4TaEpbj+rMBYDuvpQTMb+7dvm5iOL/ATpphyA=;
	b=eh07KBads1jlg1fPCAl5wx3y7J3EuXtMM9ZTb526ABoZwyUA8qj+iBCifrwChKEJPcKH
	 dKM96U3a1t/zBPIfTRfsTffCet+qhXTgn4H0SxN9fEYeGk5udwa7qJoemqEYyd9X2P8RS
	 PLHQRPLkSjBN0pH+TXdN9S9YS7iMnnZKpErXoRrMheY8fyiaXfGIGH28OrbHKAJ74Xu0U
	 bOITm49lohx+omceKsS13diw8cJwey4LmZAEQ231OykXJeDsAB/4ZhOPXCmuC0d361CC6
	 0CE2RSPh09Lkqyl1xxcbaDw5yqKpSNLZNpQQoE8M2Pv1AQcSb2gY4Lj4LiZ1Q2MbPow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LlgZsxBw;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2385960A3827
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2385960A3827
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LlgZsxBw
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so28625695e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260538; x=1797865338; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FiHO5m4TaEpbj+rMBYDuvpQTMb+7dvm5iOL/ATpphyA=;
        b=LlgZsxBwrvBT42Ah1r8NirwywwaRT2EDk/AMn7NtBM6MsZTKmShI4eyHZpXkfrryBs
         5xDEuo1zqV8o1l6ttsIomoOAHbW8ClXUUgxPGpWFO4dKceq0b86u1DfYDaOuLsHhed/i
         qdxJc8oZKUEvhsjCXd/5+O9Zyfzfd3hyQ3aLF2D02FAldi3r7WNtmiHqzfXE9lxx9oDH
         dxukSgq0eCBEBv+TdSRse+lamSyjKKS8p9j7dajQIUhq8mVImFqPX8twlLAGK4flqvOa
         MVYWVtL1TNF3sFupxFua0LrlTnBP8Ma7n6HuSn31Uw4x23ZrYWoopXsA87PERZdWUqFc
         91hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260538; x=1797865338;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FiHO5m4TaEpbj+rMBYDuvpQTMb+7dvm5iOL/ATpphyA=;
        b=zGWMi9/qWMU9sN8O3m1/p/93NZTcxWf3ldiaS/LSOipeSABnsCYtKVCFzqOFZVrEqe
         tXrczWs6lyb8Z6M2OpAnN8fiCRuglL+NHFXVQWySsg824I882959yAGTZkyLRypDsinl
         nFb5xGdUOEfVI2sADMUPeH3YTJpcSlBhP2oN6hbzQF8kROWXYvQe+ZS7kaWHnLUMzAJh
         j1Awu1KPkc+g9bdtkdEVV/Yj8NxhmAa0NwvsyYh9ChDWTPXRCqZcCFnXNwP6tC+xCHG+
         xHQqPS+NVopuM8VYK9ueA9jlXAmlKs+pfPFek/g3HSfEvnZO0qLi4iwrB63taKV0bH5g
         1zwQ==
X-Forwarded-Encrypted: i=1; AL+hErEAw4ZsegaWzIj1e465pfYyP5mo9r9DYuYJL2wrPaLlOBIuJ9+hKhZKGSAWYMjD4vH53O44HCcJgFbosPU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EIiSpyjg6whKuZOOQt/ZjWM7Pds9MhnIxwzptxcEGE2msk73f
	waWn8OhCCdOeVArBRPIbkRCSvCoXkwlz/Q1NP+8992e8/+4PHYzX5TMr04TirrVM32w=
X-Gm-Gg: AZFdTZd3pXmaqOLg4rXgUcwDajHGETF9BISkxFVZeijUwbCW2hvcurEdS91a4DQKGVY
	O1jFRmBQWebAjf8M9KbelnoqJGZnzwR3AThLBFLupXdSGdTPgccP1NZ6ZH0dODqzjmI5roMEUXu
	/BCoh2nsHo4JfWs17d5liP36kSvcnVzpWFAgoOj3RCNAt8qlAyZP6pMD9kMcfrMrRrPd2pyafpb
	9hZaBZ92eseY8HHIFMLmBWP8+TLv/9zmuD1xrfA4jinIfp3n+1w7mxZWAFeKZyDsDcNkWnQoGX9
	GmVu7dq03Ep6IWLKUR91s6YsId+uFf9fXTU0VTK88nLVB30RuHu2ij131fFxDg4qyGlycyJl+6C
	Y7gavHpTChg9ycPYx4XW+/PCwUaPqfshdZKpO0XXwc/rUrptB9GyyyhkclIV8eh6y7rvsEpgJHL
	IgJnt+9GF98DR0TwqJAZ3YAtGHJYy7Gfrtpa32iG9oohNmWYLxwsAKKDZWqaOhROSvlnr741PJj
	X+WOsoIFgsNlLxZW4u4FFkU22UHPiAEClH3LzWQnM+FUTpeEdgVrSEwA683XWbY4jOa1Bg5NQXz
	DP1aA2esLjdhoADn4ynsU2dbk+xwODHi
X-Received: by 2002:a05:600c:6298:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bc368d8cd1mr115941485e9.35.1797260538384;
        Mon, 14 Dec 2026 07:02:18 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:17 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:19 +0000
Subject: [PATCH v3 14/36] perf cs-etm: Handle PERF_RECORD_SWITCH events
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
Message-Id: <20261214-james-coresight-jit-v3-14-ded477841da5@linaro.org>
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

Task bound events use PERF_RECORD_SWITCH events instead so handle these
too. Furthermore associate the current PID and TID on
PERF_RECORD_SWITCH_CPU_WIDE events as this is just as useful as the next
PID and TID.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index a604b1a5d3ab..32a2f4a32e85 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3038,12 +3038,25 @@ static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
 }
 
 static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
-					   union perf_event *event)
+					   union perf_event *event,
+					   struct perf_sample *sample)
 {
+	int ret;
+
+	ret = cs_etm__associate_tid(etm, sample->pid, sample->tid);
+	if (ret)
+		return ret;
+
 	return cs_etm__associate_tid(etm, event->context_switch.next_prev_pid,
 				     event->context_switch.next_prev_tid);
 }
 
+static int cs_etm__process_switch(struct cs_etm_auxtrace *etm,
+				  struct perf_sample *sample)
+{
+	return cs_etm__associate_tid(etm, sample->pid, sample->tid);
+}
+
 static int cs_etm__process_event(struct perf_session *session,
 				 union perf_event *event,
 				 struct perf_sample *sample,
@@ -3080,7 +3093,10 @@ static int cs_etm__process_event(struct perf_session *session,
 		return cs_etm__process_itrace_start(etm, event);
 
 	case PERF_RECORD_SWITCH_CPU_WIDE:
-		return cs_etm__process_switch_cpu_wide(etm, event);
+		return cs_etm__process_switch_cpu_wide(etm, event, sample);
+
+	case PERF_RECORD_SWITCH:
+		return cs_etm__process_switch(etm, sample);
 
 	case PERF_RECORD_AUX:
 		/*

-- 
2.43.0

