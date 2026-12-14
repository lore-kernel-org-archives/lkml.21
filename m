Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272971;
	b=NwHt/OR+QAjK/fJ9L+Be2B55eIhZ3Hy9y6ou3rdCHJ0IikfdiZZZpr8g3qUUHdGWWuci
	 sljoUYXlDrM8bn/k6Eqj14yThJeQ2Y9FIOaWkyzVX4MBHKGIi+OcNlDubXIKqaxgsm9Si
	 BgAGbgFcWmuPne4jSg7dOSdnuJ6yHWfXq3E+nyXZlpWAxxk3e9oMxskzgkkmNvmEvVD3l
	 n+XrfJlu92X0SAg8tJBCarNL1qmzQdoGfgHCHOKesIX84HbKAQlsrvZQBlytXSSAcxZo9
	 Xn8gHAEVicI2UmHkH9Tsk0tbtJjSnt2XvXx5dZP6Y+BrwSJVgjDxMiM28NdJfZlWGow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CsedYX/hs8lFD1vwyp2MTWKwQexd+E6cKfQBlDa5+7c=;
	b=lvbyuFDqBwxAUmoGVXefMPQFWUyVrURyFhiI7/gPqNH6oY8aKb0U8Xh81wROcFfeP4mX
	 XUE0g4nnpDF8SXGcOTWwa+jWveZVY/Mp40CYpwRWuNiAJhgOJnYfRD4a0mR32vAAM/5xS
	 15Oe8ZgdCZJLgiF4+YAVXcUlvwpBLFOlAHY5CWhTpUEkAixewQdYgIay8t5MY9qPKjVcl
	 K2HxTcXsAvWLk13LWEweg0pOcq7I/XkfNBhiSxQOuT41DL5kaNMDKdi9ZLz4lX3NPNKtc
	 AOQtlOVtriB8SQ5p45srhOtj1PwOdh/L1MGjzrkzHXnEZt7SpVuu7fJStVhajhtj2kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YsFjVQiY;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E167606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E167606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YsFjVQiY
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so5253212eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272970; x=1797877770; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CsedYX/hs8lFD1vwyp2MTWKwQexd+E6cKfQBlDa5+7c=;
        b=YsFjVQiYalAoFoMjd2ersfz3jWcPiRWhpuBpMolKIIsER6hr4V8xHEJ1gcDPxhvmIs
         qwdoz5jetDg78OKSy2WEeI65uvsSN/alZ1y65qyvSTyWr/HffjE6zJ1+rYEOq5+2tmAE
         3p1WLr/+7aMPW5lewg7o9NOVRqg8FNJzimEIv3ulTzXTB+sP/ZJeYRa/c7epHABzTWG6
         tF24nV4gOHl9bNLtkXC+tkTbb+G3z6aj7HJd5lixYJTq37s89cf5ApRszi1cvv+eHvVf
         ZVDZOIwZol+cLuSsz+a127RVkIHSQAWD+uIFgsDprw3EJHesc6y6iKE5/7nIUh/M1qH3
         +KZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272970; x=1797877770;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CsedYX/hs8lFD1vwyp2MTWKwQexd+E6cKfQBlDa5+7c=;
        b=0qW1WPknTKdzTQ6xH6dfGPXcIYTK9z9RkIH1emcWO41iT/Nr8WK7mUz+07Ff0husDg
         9lKBZo8RrfYDEXTHKjHpW+BTngCDu1djDM5m8z8F2Cuk0macxakgVa4h4x8+uXnRsP2E
         Z998jMWG3ca7d7ABcT4CVhFBXBqZ6K/bLzTYdIXrTaTAOIRTrYnJdLdVh3aof0h53I7s
         ISQgIG6kRuNFKSG/XGTNW/X3AEZb6RYUnefbgquuIUs1Ufcs8yHnFj09ANHwMc/HRxYW
         io4rwYd+yqcdBvPc+6LEIy90fswvt+qsyeh9Ks2ZhZZnEotp754f3ebnS3kRdDUwwN2x
         YD3w==
X-Forwarded-Encrypted: i=1; AL+hErHNVGxxaN0Fdg0NTPFZDyftGGlMXFrQwxE04G09+31L4UaHKFOHoboZjV9z5NluaS0Xmyua6ynKg//wu54=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GwqB/I4rstZsnPgOmYW/+hK7yfmOnejTzRM+jTWi4x3AWOnuY
	XHaIhpWHJGaAp3d+CGNTdmWzYL+sZoIgsh2CjxdqOV1inKvK/E4NOBXW4gspIxzFTGsGXDAxqdJ
	BMbxfLlNDFQ==
X-Received: from dlbvv12.prod.google.com ([2002:a05:7022:5f0c:b0:1b5:a9b3:6bcc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4245:20b0:1b5:22d1:1eb5
 with SMTP id a92af1059eb24-1b62538f0dfmr5508281c88.37.1797272970034; Mon, 14
 Dec 2026 10:29:30 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:06 -0800
In-Reply-To: <20261214182919.602130-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182919.602130-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182919.602130-3-irogers@google.com>
Subject: [PATCH v13 02/15] perf callchain: Use deterministic DSO comparison in match_chain_dso_addresses()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

match_chain_dso_addresses() compared map__dso() pointers directly with
left_dso != right_dso and ordered distinct DSOs by raw heap address
(left_dso < right_dso). This has two problems:
1. Under REFCNT_CHECKING=1 (e.g. ASan/LSan builds), map__dso() returns a
   reference-checking wrapper handle rather than the underlying struct
   dso pointer, so two distinct maps referencing the same DSO fail to
   match in callchains.
2. When two sibling branches in a callchain have equal cumulative hits
   and belong to different DSOs, rb_insert_callchain() preserves
   rb_root_in order, making perf report --children output depend on
   allocator heap order (which can differ across runs or between eager
   and lazy symbol loading).

Use RC_CHK_EQUAL() for DSO identity and order distinct DSOs by their
immutable dso__name() (falling back to RC_CHK_ACCESS() only when two
distinct struct dso instances share the same name) so the rb-tree order
remains a strict total order while being deterministic across runs.

Fixes: ee756ef7491e ("perf dso: Add reference count checking and accessor functions")
Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/callchain.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/tools/perf/util/callchain.c b/tools/perf/util/callchain.c
index 4e4696cfa6d4..466bd0e4f4a3 100644
--- a/tools/perf/util/callchain.c
+++ b/tools/perf/util/callchain.c
@@ -772,11 +772,21 @@ static enum match_result match_chain_dso_addresses(struct map *left_map, u64 lef
 	struct dso *left_dso = left_map ? map__dso(left_map) : NULL;
 	struct dso *right_dso = right_map ? map__dso(right_map) : NULL;
 
-	if (left_dso != right_dso)
-		return left_dso < right_dso ? MATCH_LT : MATCH_GT;
+	if (!RC_CHK_EQUAL(left_dso, right_dso)) {
+		int cmp;
+
+		if (!left_dso || !right_dso)
+			return !left_dso ? MATCH_LT : MATCH_GT;
+
+		cmp = strcmp(dso__name(left_dso), dso__name(right_dso));
+		if (cmp != 0)
+			return cmp < 0 ? MATCH_LT : MATCH_GT;
+
+		return RC_CHK_ACCESS(left_dso) < RC_CHK_ACCESS(right_dso) ? MATCH_LT : MATCH_GT;
+	}
 
 	if (left_ip != right_ip)
- 		return left_ip < right_ip ? MATCH_LT : MATCH_GT;
+		return left_ip < right_ip ? MATCH_LT : MATCH_GT;
 
 	return MATCH_EQ;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

