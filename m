Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660170;
	b=fQmmzT4oP4O5m7fx25vtbuM/cPqvKUJRckLOm899iAcu03Wk27PHM9sKy3csiGoJfLOB
	 DahNBKzBkFR+6OqcAwfS0P7kl2DodNGFlSC+OcIIlURIpcX36vx2hqY5FpStChliVZGO0
	 fnD50sCGtzuh0zNuH3zShtEkhBF3vn05a1dW3412EkRVz4frbKnAq5OhGx10vYNlXPT85
	 vc18RPBdGpfqblM4GpxcVEvgNS0v8YqQs2qnltCxHhdf+VexDC2f32JAGdzweD4EQ+7eL
	 FAK+tJA0O8ec52OFcDB8jicuy3L+SsZzqspa0D+oJeng7K2/71Y9vUcoT9NPTEMKXIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=58UBh584PpBotdIo4524OBGK5IkaZlajOBmvdFESBxc=;
	b=J1f4lkTg/IzGHqxSz8i9Sgjwx7uO5EaKVhNH0R6v4PlAwCvrFBMLdj2CuMJMkIJJLdEg
	 xjRDNqcnFMQTJ5DAl/fp0MC9oc5I5ao8dSHJDWbw2utY73ab25tHMLYfcE4JBlDRkWine
	 BdYwjJjnTquAaIicVp36upF/D/SNIDNvhCaPl60aoK00g1HGfQ4J1B9iHQIw6SyDbEFFY
	 ToPaMadJZNr5DvFn37+wMt2yQEDgLutU6KwC53qBaCN3lpthO/CTu/zOYrpoiFIh+zDpM
	 bdYLQPTiEoDfLSysfD3b1lT8i8azd0mT2HryNFlvGcqMzkRScgumlyqMLYbHpDm8Nsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFRr43HI;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44B0606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B44B0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFRr43HI
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4e2fcc300so31548027b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:16:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660169; x=1797264969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58UBh584PpBotdIo4524OBGK5IkaZlajOBmvdFESBxc=;
        b=BFRr43HIBUoqA4tFDFvkMv2hmkmf029qb8xO8fHQ78N0bRXs+9Kj+3WxDlNcv8n2tK
         CN62Bgea+vI6nfhBnhdvwv+IKTCDBmQDjkbYwZeGVpZZvUdhVHHdKwPr9mpSBk8Bbgqo
         nd9ZssvUqEo6JMSIqt4K0Ug6OcrI9UBcRgAwoOz9oItGDlpUSMVEp8GXI6g1u8miju85
         0nQaGDpKBaY4q6gN1a0zwARcAo01EULE13Wwj47XxhPYBpFSgsrQ/ZCM5eYHMWrBLvxo
         E4op34Q/ZIE3Jc3eETeoeCSfcnYDep+X40VHjgOX65OzrGCx61U2/TV3IjuHQejkek5M
         nRhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660169; x=1797264969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=58UBh584PpBotdIo4524OBGK5IkaZlajOBmvdFESBxc=;
        b=hRXcOtW7A0W0GOMrVvh5Mvkzlgf7dtJmB1g3XVzK4PdXKf3pIWkZ27z7Eo7w4Nim4M
         MN9pMdEFRO4KrzCDWXKWOOEfEl5X6GSv1ib+M3vFyBf0gAr6VmtTDEuU3uRoX1RgQHox
         CFkwYj8JHl3Kjr91SjhvtO+Sn6FVQmjB0NAJMb8YhuFK4lwtcMRozdSv30olyc05I7//
         ArWUSYMeGKtUuU36lu3B5BfAN1Q3aEahoE5ZL0Cu6DQzqiMUd6rURGB/MG41MX590l4s
         A5YN8ca5y8fbKRLp2S1RodAwcV/s8vnHc3mMmQohFN32zpDgkGfiJm6dFoj+RWFLAJjX
         U09Q==
X-Forwarded-Encrypted: i=1; AL+hErEKc5Zk7VhkqxAdQF44gyqW9Qpa0SukFfKmrgKV9Ka3fzAV2KbP/aAr4VXuOIS1yNAEilAoap3lTHsLvqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYcZiQ3961Wg1WsuYb5ZlLONhtUtT6zUu9dG7HQl4tmXMB+VPm
	rwMFeq0HzBwWmCIvm0ICy5hfhu2AU5vUWQy5uvIFKtUDU85P0sMw3itO
X-Gm-Gg: AZFdTZeZjqOCCQo+uQViCNH6L0QXTCO6tnN9GSF0k/2V975CIyugNzBbeGinz+G+fAs
	UmLqf6SqTPoLbrT8YVK7n2R4p5BD4WIa+2vEUaVbk7guFTNJo3TFyHwQU8cwnxEiBFaELrynYpK
	V5Ag6J0ZbES0rMlgfl7sRsejxi2hX5j9+4M/nITr9WCVbv2NDPu0SHjXGsRveKMaXN4KOCAeoJ0
	+CCRZI1Ksol4O0eDQKv9Huy+zbR1oNSzWVrUwF43zi2rdH5u9jsAap0vksnIgLbbeJcXBAdEpcR
	2CkXmlYG2kdK4uuLTsaWh6hgAb2y8fsIqIoz/6oh8AIc6K+TBrh5W34OlUVk0lY3ZLrSaDE2kAr
	VF3ydHaceu7zGRw+RLYZEI3Va5yVC3yMcEO6O/oSK/NcusBD9/PNVFM+YqaW2mWIMzsEWdhEnjh
	6X7gRFtxAsiyRNm51bicfnj1EWFSi8ayyzgKxtvfOR972tQOTwBUwFGd4VXlAzOwALtUbdeFS/J
	zN1S6huEa5YvI/JrdmlMqvzD6mRRBayvaJCOY5MNWh/+7uMkGf5b1QGU/2ja1a8q1qwox5Ednpo
	Q0NlUah5/GO7wwbWWBqymlntp7z9/+SR7kiTFS4/5aczeZCZz1RVHl1mtw6vE/sQqVSM3T0EWHF
	sC/oagjM4haA7DSLankEo79GHo3/ZrtZ/zRdaWCrFuMc=
X-Received: by 2002:a05:690c:4885:b0:8b4:db2c:dd69 with SMTP id 00721157ae682-8b658c1289bmr41569847b3.0.1796660168634;
        Mon, 07 Dec 2026 08:16:08 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660dc3662sm48509567b3.34.2026.12.07.08.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:16:08 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com
Cc: adrian.hunter@intel.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	peterz@infradead.org,
	mingo@redhat.com,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v2 1/4] perf python: Add is_kernel attribute to callchain_node
Date: Mon,  7 Dec 2026 16:15:58 +0000
Message-ID: <20261207161601.1483420-2-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207161601.1483420-1-lalitmaganti@gmail.com>
References: <20261207161601.1483420-1-lalitmaganti@gmail.com>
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
index abb34776bb83..2a9eb3fccb40 100644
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

