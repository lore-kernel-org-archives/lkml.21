Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043378;
	b=FtQ29SDFPtHg4M64adWqJjOF7z/GsOg6RyztwU4CU83b7MaHGuLrjI1pElVA1++jXCGl
	 RwCqdvGFgi4YoPISggTcT2+C7s2nHsS+KI1kxW69cFiI1H5JF/dL/9S6J1BJyh3VQo9sL
	 6RStXpgzo55BkUBQOLxFmeH0I1fjJ2ApChNxPsYLTZDvFfTx5G5hlIc45YPI/6nUEesKE
	 6hYS5ByBVciVwZtJzRUjGu8aa+9/qHQ2hPlIOEFW/sSNUBXpaeZvmLlnUQkemMpJSw56+
	 GZuk0iYkleg+owxbMpqeTtG0++Vvhx2ytDpNY/GHnQXpC+OKqMKbOkm9YOOlKjespDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LDGW2PzKqylSGzY9gBLLlmAS1Z0CWhTe51DqpZd+N74=;
	b=BAQHBITIk12WaCny0oienD/kodldR+kzhCdVG2HEpIPY6oEC/ZMBvm3FZit34dvDr3X9
	 Gc0vRVG8cdHkvRYG1lm9Lq8q7WesV1VEiiZTJvRXEg1ojIcJup8wX+M/BJQdu3H2Q/KCz
	 HKJPrygx86RCEfRzllpIsMNItRhURGPZV8MH0Ob7erlVdNFw3611YMdx5duoXd7JJ0zTq
	 7CiG3zyYFl5464deUCWv1pRy9aNoxUtKzjcLsVZH+ZZs3gvRsVtUVG4qU74kH4zwTvCcN
	 lLuJYqaPZoCdilc/+zYsDK0infxziq1+0J7PMmASK1hLzfSTD0UAJkC9bs4nh8IQOGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ocH7Gj21;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB9E60A2609
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB9E60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ocH7Gj21
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so51680465e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043376; x=1796648176; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDGW2PzKqylSGzY9gBLLlmAS1Z0CWhTe51DqpZd+N74=;
        b=ocH7Gj21GBU7awmdWSN96SLoM18rDJmrrml1vEuDz6x1eORAYJWhz+bSkzcC+8kfEP
         7fh1YOE12UxOPr6be9wZSCgCsDKBuB15Fvdp43JEiybzyRL74NBL+SmzrKBIlJ+EPOHG
         zOdMHEvqAtNlS/gOb58Xh4jv2r38NZCZIriUQSBon09PDmhKRIcfZn8Tbg3K/HslrQUC
         h80AYV0+ve0LKN/wIRvsI1EntlClKMAUGcQIWgvcl1MtDqQSPCcxo6mWGO5wCbeQpNaK
         fFioq43wAnZ6PkzCZCAmxSZCwyuTid3N9GJAvB3Ri6x7XqL3evSmwTt+d78flwb18mZJ
         /GVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043376; x=1796648176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LDGW2PzKqylSGzY9gBLLlmAS1Z0CWhTe51DqpZd+N74=;
        b=UilyuklpGWBYsexHuViKvvgKG/QOEvVOfvPMFP/7IaP5tzR3+jTTqqVGtyszJgtXmG
         yiUDD0L+YdBekeuPFn3lKjV9c8NHhKkw3RUY3/ljmZO+gnutgZETA6TUydFIdp0+i7Fy
         ERqZHq8+BFAo2EuHc9sGTDHw5tnnPZXrVCZv3qe44HvcxEeFyXHnmc0nmaPw2acaFZ7t
         gKotX8YY+jiyjQlFme7F+IQktg2lxxVGD3eptHhz6ekhSz9EBEke7oZEPDFKVRnSCIiL
         +KBsrhOSnxKCtTFyVvKDx+5BYmDSQC9yqFU1kYFx28qFTxD9NsTl9G1BXXYglKOrnREh
         FDxQ==
X-Forwarded-Encrypted: i=1; AL+hErGfJWZoYXCjWhTIgRCm2aiYN1wzptyBDdQuEFy2nOJKySNudVbCIqryGd7EMkZ3p09TL9bazjmif8QhGDI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/h0Rfzq3jD+WTb/ePu3BCenm/hJOD4SvoPZlz80zxdzI7XSYKy
	0lULthfD9ECfyCXSvmlqm/BrIo9qTFGE1dFzkNlBMV8L7Tho7kTqxZq1xHo0cQHpe0I=
X-Gm-Gg: AZFdTZc3+qZlJScFNtZkpbMbiDWotLbv5JqQV4yv3TDp0ZJOGS2D4kW47YwnZ4XU7D2
	zUIcxt8YSGXnQ4ICv5tbwrHPv5zlMjNY+c0arivPgWRQ7Ldu7ElIT4hIwQfEafAkbGGEJLDbDfr
	Ovjh7+l8nuEFwL3XH0pkX4w3Bz0/UHF5mlDyaLoX/tq4IHnTJmyrCcX/s2WJ/hX4qzYK/BYIr3+
	/7k+nnrgSTvcfajfDPd+YTqhCy7/iraNa3NbWxzAVxnB05NPZS5+zBa43xCn/0yxNWkZemTie8C
	qDLMqbtzl53uxC3F1KIxyzTU89lgM6exMTvAhnsC8cdOfPoDpYKktYYsh//SiDoWhsrI63ChyIi
	F34Tio0FbWpeoxibna96CiuH9Tv9Xd+89V2M2JpLLeTYnaCnIuDmd1ewt59AdpcLlnZFZaZU0EW
	mzBahN5S+qLPmdVKSDPCqAGlknF+DQvy+0kc0Uch0EAtPMZ9Es8+RPgrhyEzWQS0e0k7CmHC1Ol
	Q8VJ8gsC3yk9uRb8OKohL2I3gXuOFh/04osXEwDLLPKwdpybkFLm2/OfwpgZ8E70l5wUZem9B/2
	GAFWZZDOY9HgJ3e0PO4PcnX3I3GDM7C3
X-Received: by 2002:a05:600c:a11:b0:4bb:69f2:87f7 with SMTP id 5b1f17b1804b1-4bb88812c92mr698234405e9.18.1796043376370;
        Mon, 30 Nov 2026 04:56:16 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:16 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:26 +0000
Subject: [PATCH v5 14/19] perf cs-etm: Don't print missing buffers in
 snapshot mode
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-14-f1bcc4d18c9b@linaro.org>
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

The driver produces lots of AUX records for trace data that was never
captured in snapshot mode. Downgrade this to a pr_debug3 message as it's
only an error in normal mode.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 66a2dbc856ac..a75b550f1267 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3380,6 +3380,9 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 	struct perf_sample sample;
 	int ret;
 	struct auxtrace_index_entry *ent;
+	struct cs_etm_auxtrace *etm = container_of(session->auxtrace,
+						   struct cs_etm_auxtrace,
+						   auxtrace);
 	struct auxtrace_index *auxtrace_index;
 	struct evsel *evsel;
 	size_t i;
@@ -3433,8 +3436,10 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 	 * don't exit with an error because it will still be possible to decode other aux records.
 	 */
 	if (!found) {
-		pr_err("CS ETM: Couldn't find auxtrace buffer for aux_offset: %#"PRI_lx64
-		       " tid: %d cpu: %d\n", event->aux.aux_offset, sample.tid, sample.cpu);
+		int level = etm->snapshot_mode ? 3 : 0;
+
+		pr_debugN(level, "CS ETM: Couldn't find auxtrace buffer for aux_offset: %#"PRI_lx64
+			  " tid: %d cpu: %d\n", event->aux.aux_offset, sample.tid, sample.cpu);
 	}
 	ret = 0;
 out:

-- 
2.43.0

