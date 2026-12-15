Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324153;
	b=MlYCtwXDgmy/vSau7IcYfsGihBE/gy27JDR9uE7dxpFThQGBLFmXt44J/DT/YJ+RWz7X
	 xPzsWYTZnkcZ57VV1Y84W9zorqyPmt4C/OvfVhwTNpv91BLtSsducqTZoCTiXX7rRIcZ0
	 +9skftr0jquA3q6QZ6dYRvnvRmQcbGqaj/1ngeO2D979VqFEJkdQGpU/hvmJvNFcH+8XN
	 CrQ9H+t9Uyu8U8Vdq+/iSX/IUr3eU9k/YjSrcz5Hf/YMktlBgvGVzJpttzeO7YHEgDLpG
	 8J5NUYBoJzuPxnNOx5y3pla6+nnLroTlYhsCbIAUjvzhZGpn1p76MvMdDanI2X4gqXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zJuVm6PrmMWAhvDYAMvmmviTGO8Ts5SHfNZHQez861E=;
	b=JX5xf5PENEZsrtGzu5QkqsiouiB2P9wABYsHpomXp1PhF+EmM+QIYBRE5UbG9S3EUamd
	 kSrpX+plOY9dmNoGmg3zpPVCGpYbv9Qvso1qAvKNj5ZQm5AdzRbB3DedrBg79bypZsB1T
	 307oNBdqNz9V55qkG4QGyRpJ4KBkWmhDqcPc09xiNmSt/8P9CvqWCRB97uvzadkNFmu4M
	 ex2S9BxdtWY3kw0DH3vZ771rZyJYLwkD9JCHRvYJLAGn3uIgKRAfeoOEv9KdvzSOSqOfx
	 Q41SeXTumauNFhCtK1FQfWIu/scR8r47H+pAU4cbK+iQ5/n08HKbrlZx5r3Kns4yMsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOpOrZfa;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4D660A260B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F4D660A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOpOrZfa
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a18d15c4cso686212eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324151; x=1797928951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJuVm6PrmMWAhvDYAMvmmviTGO8Ts5SHfNZHQez861E=;
        b=TOpOrZfakfRaX7MZqJGCQhHwEbBXVQ6UEIByRUmOP8NH0o7dX391lK81EPzfsCxeF0
         Ppk5lNZ+HCi29CN0jqLozfoSCtdUh9mOGOk9aT5Nx+anmmCptIPW/MtFnD+HlCTEH6wf
         VMy2hz1mQOU/YtKjkIF72p0B+HOX+kcx3KpddQHI388qVUJKPtv6mgeBp2ELOCn8++Ca
         VFvue72dPf0h5FYzSrRDZptydyE50hJzez74/7ICwEE3+BUI1vaun9NtZ9bv4VR8nRTn
         SYDqNqO9t3GOYn/kA2sck5BuakhE/ikxA8oq+lc5zP3Td1u+1VxRLZ4Bsczkg3kiz0M0
         OXtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324151; x=1797928951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zJuVm6PrmMWAhvDYAMvmmviTGO8Ts5SHfNZHQez861E=;
        b=ym/BxGsmN9xhgYFUbaBJOatVEGnh/pxV74tTXrDk+g84Pdb20xmEelWASX1815x7MC
         9k8CzqhNuG+wWWyMhXS+E5q9iPIGV4kJ+mcZ8R/YyPG5x6/bmQFGZ6pkpcWqsSqsECZw
         5fSamLBS/Nz89dAQOi8XZoPFQXpcbBdeE6JRXoY8sSjO2trzXrbOOii6cgMFgGaDFvYN
         /taa+nCwqnLgb2yofGF+1ztXxNJs+5YK/Xes0yh0txl+JP9TpnapGdCrb2hm7DkLP12J
         vK31wCN6ncVPYkljrGGrvTWkPNJbBXhErip3sx61CZOW3iPI3NqV3FvifXGGkEzHCt5Z
         SBJg==
X-Forwarded-Encrypted: i=1; AL+hErHEVYbf0iPTqu24737Ob0K6gbHkrnhEn7XgAwurnVazJ6Dr9cGwYVtr8l0+jUd3jocER/6LSpDhbXkENC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMxRc2fsRVTHGU+CnCVEpKrwLl9aShV9Z6c9ATPvcDfkkmRY33
	Ip2OHXcnwcGvnSn2TB0Et9wOXtt1ZZ3RYytUcOUGSLFXhpWUZkpxSxTf
X-Gm-Gg: AZFdTZeK3IXSPtPN8U5EEGOrrkASZecFWSMSvdRTooVwdUIuU5fnPZl1h98KWwb2Ge1
	vELDGDgYNMcGA2HkWcWRnlL+tKF+ePnDKINzTTC1AWwg7V3e2KVT7mSx5O/6Oc4kE6b9d0wYZgF
	p9Zxm/Te7qn8pZyCIomMuZggVjng/yVqiRICvPGxntlZFpbiIPk+y0S2fXN3L6/S5nuTp6Pn1oW
	DuEvrKYjUlRubTzHvBzuYCMDveT0fkY8BijTdzhCPs0qHBxsdgx7/llSHtlrGb4V9837TxJPDpm
	fvLNfKvzMbHs92Z+0rxGrh25oMs6tLMk6bQ93oWvdo04go+uaz0FufQmHPq+y1CS9S7kwo6atsM
	isQbk65aFy4qs27jsF9thPfhE7vx5H0ov3Wr0UzdtfAm2Z+C90YNmC2hCQ/FfSexxMcMuAZIDdi
	9gdT7UNIgnYitnw99JVUF6X9Lhv8OdkO0hLu/l2fn/8lhsCtXtDC3PScA3rfwx0OeJc87NUL0J6
	qfqmcbiG9GLwfiCaQjYbAbtIZTmdmV8JPz2nnqXcHMn8W+nXoLLF/O/Fdhps0GTziqVlUDfqQsK
	EJWFhlcxZLleAie+XOzqMi140tAvBf7AEFbdytOsog==
X-Received: by 2002:a05:7300:6417:b0:389:a95f:28ed with SMTP id 5a478bee46e88-38a40adea7amr2003671eec.11.1797324151238;
        Tue, 15 Dec 2026 00:42:31 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:30 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: [PATCH v7 06/10] crypto: acomp - Define a unit_size in struct acomp_req to enable batching mm: zswap: Set the unit size for zswap to PAGE_SIZE
Date: Tue, 15 Dec 2026 00:42:12 -0800
Message-Id: <20261215084216.426-7-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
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

We add a new @unit_size data member to struct acomp_req along with a
helper function acomp_request_set_unit_size() for kernel modules to set
the unit size to use while breaking down the request's src/dst
scatterlists.

An acomp_alg can implement compress batching by using the
@req->unit_size to break down the SG lists passed in via @req->dst to
submit individual @req->slen/@req->unit_size compress jobs for batch
compression.

The folio's pages for the compress batch can be retrieved from the
@req->src scatterlist by using a struct sg_page_iter after determining
the number of pages as @req->slen/@req->unit_size.

Please note that acomp_request_set_callback() sets the @req->unit_size
to 0.

In zswap_acomp_req_init(), after the call to
zswap_set_acomp_req_callback(), we set the unit size for zswap to
PAGE_SIZE.

      acomp_request_set_unit_size(areq->req, PAGE_SIZE);

Suggested-by: Herbert Xu <herbert@gondor.apana.org.au>
Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/crypto/acompress.h | 49 ++++++++++++++++++++++++++++++++++++++
 mm/zswap.c                 |  6 +++++
 2 files changed, 55 insertions(+)

diff --git a/include/crypto/acompress.h b/include/crypto/acompress.h
index 5d5358dfab73..6462fc46f4ec 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -79,6 +79,7 @@ struct acomp_req_chain {
  * @dvirt:	Destination virtual address
  * @slen:	Size of the input buffer
  * @dlen:	Size of the output buffer and number of bytes produced
+ * @unit_size:	Unit size for the request for use in batching
  * @chain:	Private API code data, do not use
  * @__ctx:	Start of private context data
  */
@@ -94,6 +95,7 @@ struct acomp_req {
 	};
 	unsigned int slen;
 	unsigned int dlen;
+	unsigned int unit_size;
 
 	struct acomp_req_chain chain;
 
@@ -329,9 +331,56 @@ static inline void acomp_request_set_callback(struct acomp_req *req,
 {
 	flgs &= ~CRYPTO_ACOMP_REQ_PRIVATE;
 	flgs |= req->base.flags & CRYPTO_ACOMP_REQ_PRIVATE;
+	req->unit_size = 0;
 	crypto_request_set_callback(&req->base, flgs, cmpl, data);
 }
 
+/**
+ * acomp_request_set_unit_size() -- Sets the unit size for the request.
+ *
+ * This is a helper function that enables batching for zswap, IPComp, etc.
+ * It allows multiple independent compression (or decompression) operations to
+ * be submitted in a single request's SG lists, where each SG list ("segment")
+ * is processed independently. The unit size helps derive segments from a
+ * single request. crypto_acomp does not expect the segments to be related in
+ * any way.
+ *
+ * Example usage model:
+ *
+ * A module such as zswap that's configured to use a batching compressor, can
+ * accomplish batch compression of "nr_pages" with crypto_acomp by creating an
+ * output SG table for the batch, initialized to contain "nr_pages" SG
+ * lists. Each scatterlist is mapped to the nth destination buffer for the
+ * batch. Depending on whether the @req is used for batch compress/decompress,
+ * zswap must set the @req's source/destination length to be
+ * "nr_pages * @req->unit_size" respectively.
+ *
+ * An acomp_alg can implement batch compression by using the @req->unit_size
+ * to break down the SG lists passed in via @req->dst to submit individual
+ * "@req->slen/@req->unit_size" compress jobs to be processed as a batch.
+ *
+ * Similarly, zswap can implement batch decompression by passing an
+ * SG table with "nr_pages" SG lists via @req->src to process
+ * "@req->dlen/@req->unit_size" decompress jobs as a batch.
+ *
+ * This API must be called after acomp_request_set_callback(),
+ * which sets @req->unit_size to 0. This makes it easy for users of
+ * crypto_acomp to rely on a default of not opting in to batching.
+ * Users such as zswap opt in to batching by defining @req->unit_size
+ * to a non-zero value for use by acomp_algs supporting batching.
+ *
+ * @du would be PAGE_SIZE for zswap, it could be the MTU for IPsec.
+ *
+ * @req:	asynchronous compress/decompress request
+ * @du:		data unit size of the input/output buffer scatterlist.
+ */
+static inline void acomp_request_set_unit_size(struct acomp_req *req,
+					       unsigned int du)
+{
+	req->unit_size = du;
+}
+
+
 /**
  * acomp_request_set_params() -- Sets request parameters
  *
diff --git a/mm/zswap.c b/mm/zswap.c
index e74e7d72c8b6..26f08f143b6a 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -857,6 +857,12 @@ static int zswap_acomp_req_init(struct zswap_acomp_req *areq,
 	crypto_init_wait(&areq->wait);
 	zswap_set_acomp_req_callback(areq->req, &areq->wait);
 
+	/*
+	 * This should be called after acomp_request_set_callback(),
+	 * which initializes req->unit_size to 0.
+	 */
+	acomp_request_set_unit_size(areq->req, PAGE_SIZE);
+
 	mutex_init(&areq->mutex);
 	return 0;
 }
-- 
2.39.5

