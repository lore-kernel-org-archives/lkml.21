Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396399;
	b=DHlNw2QJfJPZvffPQ8UxDEr1N4rzvVTEORNhv6bwOHsrWrFvxGIqDnXZ9qd8CopmPgfu
	 RIbMLjF4vn4FZJf73QFrTWScjjEhnAmPV2Yj/sDM4o+ujIELNtBT12W+VS+Wuzlnqpqn+
	 e++xvTbJmc5df6dGmwrbMhBlBtrBTkEIBX4Lte2fbzIvTMaA7SyUo7or1bN0JY1Tx/Rc0
	 1wr6yH7/chmzshkumSU2OZwrNjT+5L5gM5TYyPNCdyYyse5CT3CW00D3WnwEfVj7OFbXb
	 nKL2YUlM24q4W9FToCDxJNycf23h9uEex6DYLzYRmyvMnTx8smiekf8fDeTf01DaZdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bqG1jdX8dZvX90arnvi1gMydk5mN2gfjhrfPJzq8Mw4=;
	b=B+VfkKip1hUBTeFhWBA83vKh/QfIAEyPLgumV8bAjI9+KZrxOCZf6nB1idRaBs34aNsH
	 zFvIMJNLuwfzCeryoAHjqCKSkO9cEArbm5ROts8Rk1ZIZOkXrtA+i/H8JvXZz2SlaahM0
	 tDvBU7Vd1l2EcOc7HFxDfsnV4tiCDXbxOuX3mEiuR49pY6+ze3yUbt3XjqxW0dwbOxeZt
	 TRauwavLuT5c1iGayG6c9WrkXeK3PZ01dmWKsg56LKdJRYHcFXh8LRu9AV29feAR9CzLF
	 OXU7mOrSzn9uR0VHN85QdYYZRY6nP7+20kK/bVCLmppXDBOJFMXnOOgIu10sk6mHDNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmwtepYo;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABEC606A332
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ABEC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmwtepYo
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-680abc553baso36837d50.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:46:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797396399; x=1798001199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bqG1jdX8dZvX90arnvi1gMydk5mN2gfjhrfPJzq8Mw4=;
        b=PmwtepYoFmYsZ4BFwgswKqjhIG5xeJVUTkMXOeqsNfKr788mgjEk5Y6kBzyz7NLqC+
         bxXLM29ZG37qUqC9K1fMRa7cT5nWeV5dC5t1gVs/tjp5e7sByOg0mZoN8XjMO3fSUMSV
         HkD05le2fnOKKrx83vsOgx+aS+46Ye3K8Fe1ss6WHbL0jfZGAYz43S4NP6Wo/dr3pf3l
         e9A9eq5momKDF5P9IBT8tUvDhOkP1zcu98j0u0GFYbCGaKneDyitoo5nPn+pK4MNKM53
         JjrTOxfc3GispToIiwczed4yCNs6S0dwRW5Uw4eWvrUNxMZoU/HRsX4HOfbERFMNaNw7
         xMHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797396399; x=1798001199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bqG1jdX8dZvX90arnvi1gMydk5mN2gfjhrfPJzq8Mw4=;
        b=JnI6Z1+H5p6zz0X2QCxaaqtd24ds+cVwOEqm+vJA1RnzWNEv2rvOhQ7FcMnIpdJfV5
         QFI7SvvH+HVWJKtg02+fwwNvJ5agOktywaXGBA12oSoILIfWmwGpNK+Car6zMf9stMW8
         8q3TAuidCaSg4KdWoDZuDUiYOR7TzyeTxdBsjNkmtapqXRknv9GRFPZ0ztyXm+IG42+l
         gE2KFe4MCq84ieMpZ+aCpXnPwJ9LIb9/CunOiHfMJUQiD70nfB2d+SwKjvWxIDhZOEW/
         JJFM15sbiqVhRl8PNM16LicyvT3X952V4PzaEqaPjL3Nlj3mS29DUG/05PUzvMjffasJ
         e03w==
X-Forwarded-Encrypted: i=1; AL+hErH3xTx1dK/5rvMlypZP7npnZFAnNqVQl2nRoooYgqG64e0cmOPqSlzphoICe2gzoYjxnlVmGjvH0WUTDOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQkT273Q6Dnm87OZYNe3zALqUeDR48dPgLfqvLN/ax11xHhqSn
	ye90EE3hurLh58muLks31TCQ56Xsrz//dfFBc/O69TdICYh4RWtUD+cy
X-Gm-Gg: AZFdTZfeEhwSqPS9FXWHLlz/Fr4DtpgvwL5QXlzo0ax137tiFUPAtATLu6VQjnIxBcQ
	qJQYgHGGK8dtHGM0113fDn67zifANlbusbq3SPGFFuAH0aoWqvHTnoS0Tvq031j92tiXBtwhIMY
	W36w5wa6J3hqmbJeHHnUrAWRGpVTI5z+uaZqSvocApbRvMCmpGfLTGiLztgIXMBW6knJNVCyPkN
	j3uisyxf1iuPs71do7oaxuDKthhi/h/UtJamBFjWf5j2QUtVD5TSuVoevUJsf6qyNboiCsI6Pcv
	uttwKIqREbjvZsT84larsHL3aF2HHU0NiViLPeCyXkgy5VeiKfHuXZta8ee+BAqoGjNJZbYSYga
	OITSuf3IxRvW6BtFEI7rn3XReSfGWKxV8DjxxWwrVUp0NkjJtvaaZBy6l83xKemwL4fpSuSdiRK
	qUzvS7iD9AJIZ8fFghmwEdMhl0zoua+v93RTMxHLckPav5yPxH9+lQfCQbMyeR9+/9omqO8Tszl
	ZetBC0DmCFRG0lW0dg+0Zn6wFbMYNltA5Kr9egKJDaim+Zv91QjKwE33yHdqoCyz1PapjlAQxuE
	2Q1jTNaqdluwpgpM/BEbEcPZEIDGramNU2Ig6qIufUM5lVTMbmMpTI1NfPqY8g2hVe5ykUU7YZo
	Pyq2MvNNjcUgiIs710+EJWuBlIYjAlieolDMwK4N+tS0ev/n/t+gVdN5T75vLPlGu5Gh09WObCq
	mCnrNE71zXWw==
X-Received: by 2002:a05:690e:4814:b0:67c:6bcd:b914 with SMTP id 956f58d0204a3-680a5d593a2mr268908d50.7.1797396398610;
        Tue, 15 Dec 2026 20:46:38 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680aa6071e2sm157184d50.14.2026.12.15.20.46.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:46:37 -0800 (PST)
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
Subject: [PATCH v3 1/4] perf python: Add is_kernel attribute to callchain_node
Date: Wed, 16 Dec 2026 04:46:29 +0000
Message-ID: <20261216044632.519985-2-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216044632.519985-1-lalitmaganti@gmail.com>
References: <20261216044632.519985-1-lalitmaganti@gmail.com>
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
 

base-commit: 8b2841121e9c8b4a69d4e2c2527a287c95ee7453
-- 
2.56.1

