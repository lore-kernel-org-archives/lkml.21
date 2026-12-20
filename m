Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734204;
	b=AF2LI2SSdRVhKzm172eOKrHSetVn2hFCM0gBxwDMv8k0o6JxdsG0ka4MPn+KyqrArLlB
	 J5UPbVz9eaDpewOvUFOuDmHfZAqQVPK+buOZCtCuR3qjgoWqCTQ37G+OBRoP15cd/1eDY
	 ijHlXLIU7btukuHEr/7q+x131ckbchwOg/XWomU7NIV9b4ZgcV3KjVtwuHF/OQoSpHSAm
	 V/BJZgWOesFt9e+n/yLOTH0F5GWFLEMygL1/nIQAS5WalpmCZDJFOVd3Qz0UYf/udFrCk
	 HPpcG7B3uPeZSkdId+BN93Lt7q+dIrwkmT+nONPyIxelAqG6A2PmG49IHn9cFHc9lxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D8jH3ufKbLHqqjAl4o0u1ajceLBRNqPTNQe25WSMDtU=;
	b=nttNDBm03vPtI0qvOBHwWKMgpR5Z0HjFvo92IoJxqY3us+MQblsF/0ARE7XiLrtqYbKR
	 B87QUj+RUhX/EWmuEHciK0HXqg7qZngz2XfTARJeeu7nuENPecf5LjLSFFh7GyFSCwHJ+
	 HGNX30smU0qebe7PN1ofIDRPMxTUzN5mceeqBDgMcXbrM+thw0QqK/XKBSBvYtkuzYgDd
	 Cx67nAYVFZ6n/XZVkJk5Z5QS9xZwkMHGpRXgrz2EWLI0ZiV7HEvoNP1OQfZ/b21RjACXV
	 ZbqKoAcBswJ4AQOGgOu1Az9dQHbsnB5OiKT53HGTl5H6DG5uv/Uq8j+nR9mDTHXObdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pnchzb5b;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D63B606A33B
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D63B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pnchzb5b
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so8048594eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797734203; x=1798339003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D8jH3ufKbLHqqjAl4o0u1ajceLBRNqPTNQe25WSMDtU=;
        b=Pnchzb5b7Feqzpvd6qH4uAXmrmUZcEG8O2kgEhGLGAQDmxsOYjCuSRd93CP5eKu+3R
         7xp9tY8BFfPSZYE9hf5MBi2ZO0nZKLhR1C2mpQ1EDmxxyLY0VVlXlBy7T3GfFvgfjBXN
         3qHkJvkvk8IeoQs/fmKFZt6eTDBVMV958HKOah8+uc+EuEaDbHXLmSk9MLZ4XGWVM228
         fpvuoaYeDqb9rgTSiy45taWp4ipw5UGMZMKhRWW3/NBxv9UBP8bJSvjF5Su2eqaNM4zH
         bnk2xucXXGawG3nEA+GcN54TSk17KqV4CBN5/iWJhoHldnDYphiafKjA1apuL2AvLS7v
         w3nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797734203; x=1798339003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D8jH3ufKbLHqqjAl4o0u1ajceLBRNqPTNQe25WSMDtU=;
        b=ZtaoCnbIONtmRvFD2jO3ScucXZFpV9g6Bj5AIgxOvuBv5nnN4LUJp2pUo7kpw9hTUk
         KMg8YTRYGkfpuRcWyGPlq9tCWJ1M2nQxT4Qe6d2HhiU9a56/rNlG5sKiUA0rm884Hr45
         Dz9e5wY1QWp/qj/BrQK1U95uwtkO9E0AxHHqNk2J7QJNoMKzt9QnYDAOhzVWYHOjFoC8
         9q8QwuRzAO0JEj8nW8I8fYCHZOWn+AatSxd3etoeXSyd13x9mmwjeAqgIoRlnZETSIgg
         NkL3kLwyauRGYGmeWI9bIrPiK0e73pgvX8VjphhXDx3Nr2OYa/yZ/OKlhpg8hGE9ZrKD
         yrQw==
X-Forwarded-Encrypted: i=1; AL+hErGLDuiYtC2aB4IpHFbJ5nrSEl/lxV6e0ZMd+iBwUXbYe2cBTFR2f3/8s9T42tWvEci6DPWAKY9Nc0ChXAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvN4OAPbMqgl2lAGmUe49jAwDLeLQNKtTtmvCgghyaeX9RTosc
	DUWOR/jwxdJxdY5FsgFNTiuEbSwP89XSolkrE+R6HlBQ960n2EEIEq6f
X-Gm-Gg: AZFdTZdhn5ulVx3hRWL16SY7xUk8yFGpFW21xRpY0EyS2TtsZOwDANTvmDsY+hi9yK6
	xXNLHnPWa5nfltYHwX4+/OSScKGtxObpri3bZoUOtcJpYSKtVhZKP9mGJMeJ5Fbe7rFUvL6br7p
	WlYXHCNLkhmE52mOoFnzSEgFTLU8iNwjlOd2/yM7QfW6RgA5G1AqTpC/mq25WumqzcRL04hL57C
	eCsqcqDYfx4PE8QwOR4J9rz9pCQiwRUtcnRiaw4rXcUcS1kO8zpzPU54eN5FBLOxmON5rtUTlyR
	HXrPdGrjf7+lZ/tLeWqWRTP5esBwWo2pqrlPKYLrAm6QD6qktxGrEPgzfGZPzW9aBVfAgqpHa7z
	KhRM0wk/UJ5GEWMETAi289VLVNoBv4z9SFdsJYapgjO373vEh5K489guj6et+qVLVyWJXkY9Fx5
	RJQ3izC+U7iF068sVCOygh3Vr5jErFWAFSQ5z5EE5UmxAzCaF1q0fCnIckABGxuEuhQxrRAOlQ5
	S9i/bUfTPwz0wJsBpvrwO1dIIhYOhrFX7cTQ+kZyvYVCB8RCqLLwkXTglRCYwLCiAAZELEY5qhW
	WbaLg72WEaAAxY1i0671qErNXnqMLvRZ10UKT8F7Cg==
X-Received: by 2002:a05:7300:1496:b0:387:6822:49c with SMTP id 5a478bee46e88-38a9a4c7798mr5191542eec.31.1797734203245;
        Sat, 19 Dec 2026 18:36:43 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm10927927eec.18.2026.12.19.18.36.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:36:42 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-kernel@vger.kernel.org,
	TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PATCH v34 2/3] perf record: Avoid looping on a weak group that was reset
Date: Sun, 20 Dec 2026 11:36:32 +0900
Message-ID: <20261220023633.4103163-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220023633.4103163-1-takano32@gmail.com>
References: <20261219130337.3527051-1-takano32@gmail.com>
 <20261220023633.4103163-1-takano32@gmail.com>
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

record__open() retries a weak group when a member fails with EINVAL or
EBADF: it calls evlist__reset_weak_group() and goes back to the start
of that group.  A member that cannot be taken out of the group, because
arch_evsel__must_be_in_group() holds it, fails again and is reset
again without end.  Require !pos->reset_group; the reset sets it on
every member of the group it walks, including one that
evsel__remove_from_group() leaves in the group.

Fixes: d98079c05b5a ("perf evlist: Keep topdown counters in weak group")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v34: Address the Sashiko review of v33 and a four-way review of the first v34.

     Skip evsel__fallback() for a group member when its leader failed to open,
     so the propagated leader error does not rewrite the member's name or PMU.

 tools/perf/builtin-record.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/builtin-record.c b/tools/perf/builtin-record.c
index 14ed5097b0da..6b3d71103370 100644
--- a/tools/perf/builtin-record.c
+++ b/tools/perf/builtin-record.c
@@ -1384,7 +1384,7 @@ static int record__open(struct record *rec)
 			}
 			if ((errno == EINVAL || errno == EBADF) &&
 			    pos->core.leader != &pos->core &&
-			    pos->weak_group) {
+			    pos->weak_group && !pos->reset_group) {
 			        pos = evlist__reset_weak_group(evlist, pos, true);
 				goto try_again;
 			}
-- 
2.53.0

