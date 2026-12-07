Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663037;
	b=Tz3GP+Qp7QlFXSz5ZGqlUhCgI+5AaYJJxUyGa1siyCNJ1ggnzSvJhpDJ+B63ul016VUN
	 yx4uJzeJ4UQeRqmRfz1K4U/zxiS8b/Z6Ynftoidwebzy5/ed8y0fsx9UBsLC43Yf4cjUN
	 +sWeSNvbQ5We7Jm5S15IeMT8IbzsMXCfM30DCW99b9nuEyKzpV8P30XNL99p3AqRGIAS+
	 CAPN+8pIB9iJM8/xV4nAwGDvK1kDsmF9xbfeyT/cRN8AP445qetkRqM7Lu+K54E5nozAN
	 2JnkK8JWU6+swjAeEEJ75iI5I1XyKkThSRRfabhF5RdZsb4GapQtsXVdep2eFeDD42g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iwoDpTyTRcVtKK+K4HN2GZ8/+4cW8o3obUzYzl5782w=;
	b=4XZ1iKX/m0Sf4/V50M3/sSXrBislSD45d01kQo0n9LMy9V1b4tdb3mXb53s2//TtA+Sf
	 IjdgzaU0lEtaUNA/Lf7Pezfhtkh/cpT3o8fX3XF1BQzOEE9XUPurkgHRWrfrJjOOhqjuq
	 EcjNaloQ0ApHjHLNE5dkdXLDnfNKuw3Q6cq3/Ag3mJInoad7cQckLTHNWOL7MAA33RAK7
	 zepW+rP0uRi1QvqN0gwVKUrCGDWuE1qxnHTpPocrnNAT2nhHcyucn+MJF3FWEAK6W6hYF
	 IZsvjT8P3czqoiWBTdBaHXSJMQC5ucpkB9F0jnuzqqGRwFz8lYjko8YpQMgBjHrYM+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pk0QWxs9;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2829A606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2829A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pk0QWxs9
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so3866561eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663036; x=1797267836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iwoDpTyTRcVtKK+K4HN2GZ8/+4cW8o3obUzYzl5782w=;
        b=Pk0QWxs9hJ1i0BUbacI0mp0xKqjkLwA5Jc6WuixWLvq33womtRrymv22VDMscV9zCK
         9wcy7uCGj9WKWNIGt08XZzCBEuH+7coJeOhI9RaPC096+qx2maVoEYlcsKArbKCDY3oG
         2nsNpVuSMybMahMA9Zno42Wqf6wWDZyhsCJ3yeX0YaTWJWoLlNxnf51t7Wg1q2uX/0xr
         Mo/oR5Jr8ETQP8m1sMzUfnXJgI7nunUqmOQejwCqP1GplU4sqfrlMSwln895lxwK8mE7
         +7e9piGBCUR27bNJzMflJlxMcQ3EavjgGlpKOBX5w5GfV0+wL27CEP5BziYlaWPgPBbq
         IwMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663036; x=1797267836;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iwoDpTyTRcVtKK+K4HN2GZ8/+4cW8o3obUzYzl5782w=;
        b=bsm9NzXQaWR7SnyRYORqZULYY3xZHLtSFZdv9vM1adpogivo2c+EWAIXABndva8I0l
         PPMG4S1JJvaqyUqJSl7WbTfK4BGpn29dnZIb2qmEHDwjb/Hp72DB2du0NoBb0b6LLYzG
         +IX1D6TnZLr3Qd/QaLe1jHzIHqxVQcGn9vFLtyQBZVAfUqiubgiBMV6sRSqztP6/SKBq
         7LRNQ2PMBBe+gNWT6NA0WQR6UdtN6iDckwV8qs1c7sbF1Sm6HtxcqC0/DyltPNBUgzlr
         dmIHSlyoZVnTNDz9mAD/v+DEzb8eXtS5dcPUa3Ijo6doztcOBTy34+vEc0/aaT29ZZ9r
         MHeQ==
X-Forwarded-Encrypted: i=1; AL+hErGnxdvka9dBKDus0UwvnxGuSRnUtcrm6pG2sx/EKYQg6GzSEWy7/dfnxWoMZLUjwC3VIVCinE0Zkn6hMKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEgHz5quzims+593ZIq4fy7sClrXmbNF5gLkc6ZBRXlcnLmsDj
	aGPYEJxUGdEdvZ3DDKkILQFOL6NQKUjAbn2gkMPp+MLfv52gUHgTlBLKgGOY+w==
X-Gm-Gg: AZFdTZfh++5BR8xS95AowgNKy2rday4/gbWc7ZNJ5sS7+osGDpClrQC4xsgRaoAmJv3
	jjxXScz/xEL8oRnS1TS9DfRtgk8uyq2m5RNNXYWP2k9X8elU9rxEbfzGoiqbp3Azakm7a8bd4As
	oLsmwoY3LDmfaIe3nI1eXi2pOtgoqFc8LecZV8/o6SdrNHD56cosmYGG+wZt8421V9abM6ZhtPK
	neX/Ggke3hCphYVSiw/XeaJ3JLZh8fFj5Q0x5nDFHHVfg9Y4pevcAn0IjC6aVMtXJOi5PUTTIkm
	R1Ej+IxMpmaFRW1PTR7Rg7dhY6tkX6pV/AQBTedOL1KgYR2GXdevcm07mFEAjM4vMLfXh1Kk/yH
	zah20sQyKvNW2w+8fUoiL9lPEugE21I3Rtw0GKELTBqtmQv/jF0vsF4Byz/l/AGFuqAWuhinDDa
	wS/PdIdoOxCJkCbz3TkSAGmgeXEVtXS+Nyw4XB8hHAQW9BMpdWGNmoaWBYRP9H+lIHQxD2VxJvv
	kqCendV+yg5kOIVwbg+r8iL0mEsiILr5LR3liThrC6r9QDb3hQAAYNyOmdPNK+JEc8U6tm3XGhr
	l4tZjvXsj+gBqdXErlMsXQsqsfPYOVvGi3VtFVTUbNCd9H/u8Pre
X-Received: by 2002:a05:7301:2022:b0:387:307c:faa2 with SMTP id 5a478bee46e88-3875219f397mr11220595eec.38.1796663035773;
        Mon, 07 Dec 2026 09:03:55 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm66347611eec.7.2026.12.07.09.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:03:55 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Harry Yoo <harry@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	Danilo Krummrich <dakr@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	"Jose A . Perez de Azpillaga" <azpijr@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH v2 0/4] mm/slub: two small cleanups and a small fix
Date: Tue,  8 Dec 2026 02:03:01 +0900
Message-ID: <20261207170310.2766044-1-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Hello,

While reading the slab code, I found two small cleanups and a small fix.

Patch 1 removes the always-true check in calculate_sizes().

Patch 2 uses kmem_cache_alloc() in bootstrap() instead of
kmem_cache_zalloc().

Patch 3 copies only the requested size in kvrealloc() instead of
ksize(p) bytes.

Patch 4 adds a test case for patch 3.

These are *really* not urgent, so it is totally okay to respond after
the firefighting is over.

---
Changes from v1 [1]
- factor out realloc_orig_size() from __do_krealloc() and use it in
  kvrealloc() (patch 3)
- add unit test (patch 4) 
- add reviewed-by tag by Jose to patch 1 and 2

[1] https://lore.kernel.org/all/20261201165256.1286791-1-ekffu200098@gmail.com/

Sang-Heon Jeon (4):
  mm/slub: remove always-true check in calculate_sizes()
  mm/slub: use kmem_cache_alloc() in bootstrap()
  mm/slub: copy only the requested size in kvrealloc()
  lib/tests/slub_kunit: add a test case for kvrealloc()

 lib/tests/slub_kunit.c | 27 ++++++++++++++++++
 mm/slub.c              | 64 +++++++++++++++++++++++++-----------------
 2 files changed, 65 insertions(+), 26 deletions(-)


base-commit: 0b0985aeb9979c5fa5c3b872cecdf97ed4ed2b3e
-- 
2.53.0

