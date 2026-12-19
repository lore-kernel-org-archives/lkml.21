Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797649377;
	b=0Od7Hn12yw1eXDRBgHOpUApLR9vvdH88IIjnpmssfelPdMeibu1JvYIHv30swgkFDU0b
	 D7aXjwC3FfdXRZvAGbtBYVKq/cHFXQRqWnA+uamuiJ9VQCt6hH34zXORvxSaNtzM7K5/4
	 NFtrvIZcRSN3kQNHpDErOGkYxF415HGAnra4zwdjRFl42x+v3MTm29yFRtCy5EDndnZE9
	 aDEch+HCeXfGVBUBkKo+2vRVAfWvpgmwCi7uHG8u4xgfy4clAAP2vPEtsR7XwrZuMWyPJ
	 JSyxN5NClpJoArFNo3nD3UTpxEjne4HjhUC3b8DcO0HIztZRaQ1StIlofn9kfW2BH9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797649377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rR/e6CNkONhDbTuUW0kS8pGU/KE7xr+IxlZ12ISoKcU=;
	b=2aV5rREF184+0fsILwcR4WCKg97l8/EBTA6X2W7GZSaUuQs7PHmotPe+So4SCzaGA8j4
	 923YFjnCF/LRldw/EgED2cGM8oi9elN+VjD+rcbgAZA5+YP4T+8fsowmDSRdWgdVWXqUV
	 zGAZ6nKkyg3EvV5mPjEFFdIVdiJpzLC1/V41bH61QOTdepP3FTDUmT+eJ6flGEl/73Bom
	 xjdOFJLi7Gen7uqoCGQZY3i18fF86Kp9kVlwfSYMLV+LjFUyJTRwU6vhK5lB0la56ETPK
	 RoC/fDs8LQY34l2FO5aXeoXc6ZLL71bdjba3rtchOKHJhklDduLqf9IN4yCB1S+Nrtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5iLG7mP;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F9B606A33D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F9B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5iLG7mP
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b7c5cd6c67so26055277b3.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797649376; x=1798254176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rR/e6CNkONhDbTuUW0kS8pGU/KE7xr+IxlZ12ISoKcU=;
        b=l5iLG7mPygyQaWRAGkPiQUcQ9dealO+mGVyl+v4mFDjzlbQr06hVUlvhbIYN/FGgk6
         jRRsG5Lrqhd+qhFVYK9bwY2ohbCF7t3gVQ1BQqHsVI4ZgeCSo6SDXVUaAdr9ynZV9pDL
         dRk+4XZG2thcibyedvsFyZFOKwkkYAS9WnX1vNF5zWSzJ/1dSDEAa37yjdTvdDfLJ0t2
         a98eGN6TpCE45jhLaOS3tVJrZYuqGBfNjPkyMNfD9S7Kg84jPuhW8Qupt0dYfL5ZlcvH
         EUxIwT5jHy2XQQKl2XNC/XLGhRBcgsObThqw68h9SfGYyJazYJcmNXxdRQODFi3VT6Lf
         T94A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797649376; x=1798254176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rR/e6CNkONhDbTuUW0kS8pGU/KE7xr+IxlZ12ISoKcU=;
        b=0xKvNVMms6H3Im9DwLe4qoD0uirE6LrxfI0pI9p82epLcMwJ4Sa13ZOaOi8Vl6UGY7
         rrhkxOa4NpHuPQDc6++ZyJJomesuK+i56u+1iB2je9G87ic9E+61DHogkW3PQtsMkCm9
         32b45vnOsoGKrUcVH83vQJQVjnvlrotT3D3KVrDFucFROHW1IfhaB2TJ7wYAEBjVFVKH
         S75Pyi8O95FY6JXsm9L2A9Adi6XDI/31uyKoa3PzioNKPGYRqAC2FdF24nqhvYpDM1yP
         P3RYbUVrI87YZ3NMmwelX8/hP1n0ai52VO/RD8yN3D/VV8m5eq8z11czgGSiAU4NmTMl
         Smlw==
X-Forwarded-Encrypted: i=1; AL+hErHKhvZtFqsJLjjK1BB834NUKiMz3Ed+NSxfH5IlVKYPO77bELw9tzF+WqTfU0h7bNJ6ufdfkgOqmCOtnhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uElXU1TemepPY0d6wb3G/5uZA8Fzq3IGv2YK/HdBWBVaGGl9gye
	IwELL0MLWDkmX15yj23SOcFCHQqAm4ejgYRWCA2I0WqoDFO8xj4obS1G
X-Gm-Gg: AZFdTZeGOq+JyF2fpQcdAQ7t5vZKFZYIZjwV39XrulErmqCarqxE93Z8MS8DLAYU9zr
	hRFExl2C1vz3We1h3wp7w3PDmLpoibOoMYQbrHxSFQYSZoqjiEN3VwuO2RookTu4/KU6f/N7sj/
	9X/EQNje5I/R9HIlFClEgh1hUwUYM9geswNql7wLZWLz4fuWKuOnN4A7TnxwYGnE1UOpOlvKERm
	ablpocU2OB/Nc3KWhDe8nbUH8M5vDDUq6Ae4VXKNAexqIrgkspL4EKw7OH/Plm/FZ0cBgFucJh6
	SzFVHSI7ZEOpqnqm4vR7QTrvrANv43y7VY2HYr7XK6F52acYmrfyRToqGymPEBzHGP1YnYoC3nA
	MJ0L7VAeKI5ZAdf7BuTaAVqnE7WR1WMXQsipF2EB3/TFXZvhjQB4lk6WhmQhNXhT511V7dJBZQq
	J4WE6YaAUwBhU7z2fmqYqlRcEqZtCIlQjcHS2Y+/dfuIiMFo/5pS7wAbrRai5bFDPnmOgfLxqLq
	6+Y5FqOrt9bL32URKawIRiSb72N9DQ31Qu0HP4/BSpYq3PHmHlZeUx+R/8w23tmNilL0JoqcwvF
	k7DyG+b1elAfYdQBv8gWsWE7rlTG9a+TN9KKv1sBnlfrRm7NrJoAIWIJ8r2vv3jeykN4BbC2U+Y
	J/xlqeqhy4sY2OwospBq/Eq0BHHp+LB/DhaFe4Gospy8VNx6pTL9tfZDXTOjv+Dzw
X-Received: by 2002:a05:690c:a614:b0:8b7:d258:b997 with SMTP id 00721157ae682-8b8e2eff35amr1377217b3.2.1797649376315;
        Fri, 18 Dec 2026 19:02:56 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecb6f3sm3559587b3.29.2026.12.18.19.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:02:56 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Samuel Wu <wusamuel@google.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v4 1/4] perf python: Add is_kernel attribute to callchain_node
Date: Sat, 19 Dec 2026 03:02:47 +0000
Message-ID: <20261219030250.741496-2-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219030250.741496-1-lalitmaganti@gmail.com>
References: <20261219030250.741496-1-lalitmaganti@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Scripts that convert callchains to other formats often need to know
whether a frame is in the kernel. A callchain_node only has the DSO
name, so gecko.py guesses from names like "kallsyms", "/vmlinux" and
".ko", which misses kernel DSOs named anything else.

Add an "is_kernel" attribute that is true when the frame's DSO is a
host or guest kernel DSO.

Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>
---
 tools/perf/python/perf.pyi | 1 +
 tools/perf/util/python.c   | 9 +++++++++
 2 files changed, 10 insertions(+)

diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index 525d34ed08dc..a206501c85d2 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -354,6 +354,7 @@ class callchain_node:
     symbol: str
     dso: str
     sym_offset: Optional[int]
+    is_kernel: bool
 
 class callchain:
     """Sequence of callchain frames."""
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index 7adf914da646..b37f10a6d894 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -988,11 +988,20 @@ static PyObject *pyrf_callchain_node__get_sym_offset(struct pyrf_callchain_node
 	return PyLong_FromUnsignedLongLong(addr - pnode->ds.sym->start);
 }
 
+static PyObject *pyrf_callchain_node__get_is_kernel(struct pyrf_callchain_node *pnode,
+						    void *closure __maybe_unused)
+{
+	struct dso *dso = pnode->ds.dso ?: (pnode->map ? map__dso(pnode->map) : NULL);
+
+	return PyBool_FromLong(dso && dso__kernel(dso) != DSO_SPACE__USER);
+}
+
 static PyGetSetDef pyrf_callchain_node__getset[] = {
 	{ .name = "ip",         .get = (getter)pyrf_callchain_node__get_ip, },
 	{ .name = "symbol",     .get = (getter)pyrf_callchain_node__get_symbol, },
 	{ .name = "dso",        .get = (getter)pyrf_callchain_node__get_dso, },
 	{ .name = "sym_offset", .get = (getter)pyrf_callchain_node__get_sym_offset, },
+	{ .name = "is_kernel",  .get = (getter)pyrf_callchain_node__get_is_kernel, },
 	{ .name = NULL, },
 };
 
-- 
2.56.1

