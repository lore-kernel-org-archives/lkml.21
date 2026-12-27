Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370569;
	b=nGJp9H4g3Wx1uIXJaiS6gyE47zUIp2MBCnjl3Q/WILC9LjSvFRkwBp+uyI+cuKrgyMg2
	 BUkhXkBqLr4l+eQYoYy9Vi2z9oshfuEL9dgDujTQqQ17EJ8pssKBt1tE5mYGCaqPl8dNO
	 95rL1a4eEEEiZehMsC623sJPbqQMUsMpaE8T7vtGn6e8HIcYFX0Wo+02uzDVuaflBtIF6
	 RtSKXMh9BeWe5KDBbhsnkhLejpi6egCtA4prsHPWXa3PBOQ8TT8z0NrV8ha+rw2/QpTJN
	 t0y1vX09TGg0Nxa8DVvvhmXUKcl+2yIDVNWLDMr1n/4QJdbV66Hmst4b3w/x5xF3ogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DjHmhgXgOjflucHdvFAzlKcyxlNXG1VNAEy1RG8HHCQ=;
	b=lDpJx9LfZJf0b3TDRjt+ZM61zsgaHIpsVjBcBKN6wnB6uG2h5S3xRWHmLZNl3et3yyPu
	 DNBJ/pNsQsJqKPRW84H+A8TOWYyqGy9jB2V/PUFg54FGAJ90PrhKlkmrFp55QVA3WuLph
	 Ru2S+ulcvcyxMg6yQx28XGyw2AshFHez4yl4heByaj48NBc3iG8gIEpIypHSxE15h0s7b
	 2SWWWHe78/Yd5ruDcidXG18ijuhATP8fzK4CZvPGqPRAiph/SNpHpLr2SPxIV3WyI1MIR
	 h6tt3d09t91nK6ZRsVn59NOlet6xLD3u+a4dzJqtTkgmF/ya6Rx+mdy4Yw7F9o3vgng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f4MBDDhn;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FA8606A683
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8FA8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f4MBDDhn
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso198153eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370568; x=1798975368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DjHmhgXgOjflucHdvFAzlKcyxlNXG1VNAEy1RG8HHCQ=;
        b=f4MBDDhnEisxT2Q3Rpgb7zThMYjlTA2cVG5tQVKTSwaWpaODHK1TJQO8iH0mB7NtHi
         BV250y6gpXQ6EvTcWzyvH15zx0WIMWN5URvo8yCtwJE/AOdFB+IBMgVOj0ctUcVtsJIv
         7djAn2OsHVl54G7+ZILx0We7a3nHkoERQHwVwVTUX3/WrAw1gya9FWktp26aIkDnlJfE
         OID5lvQvSeVoqIm3Q2FRZYBMUd3wT9daZ7UsoECHusMqT/+Sqj35jFSV6lwUIFYr4kki
         r0/2fgXc9LeDPiCe+UTDlWHL12YKFYe4AV/zRc+A6stcG/jOovTwljLG2kgJa5NYKFvI
         1TxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370568; x=1798975368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DjHmhgXgOjflucHdvFAzlKcyxlNXG1VNAEy1RG8HHCQ=;
        b=vQf9I69poW9H2/maSywxIx+meEoK4vhTYO5KnqvGwc/An5P6DnuzsRZZdURB8v3fXI
         fuDAKlvcze43Y1hSAzNB4DXu2Xssi5jht5TxAMRaIQ6Z+ZVoY8z89zMwzdleqzWAD5h0
         FahiKoICgG4BlZEy24/cKWAiBKaWmyjC2nU9XtbQM2D5g3XthOoFu1nNnEYqbLkKuDqW
         iVAKTtIsxgNPxRMNo7k+hkuP0Dh1XyF2o+0Ymyw0Q9mn0apPDKgEtfw66aHJtdExMa9t
         8VnU0ibonkn4fSbMO4wLjWC7ZvlJJogX69uLIRecbPKkI3imYRpoOI0wv7DgKa8oBdmy
         CrZA==
X-Forwarded-Encrypted: i=1; AL+hErG433FfmiFcfFp6+CSX9KYWFrTojnbZbjjNw9ye0ZjaLopSXZnBnecIHIiBkAZT7ybFgNqjwXv28xqy/XA=@vger.kernel.org
X-Gm-Message-State: AB4q+uErSVRctKDw1YhhyPp83bYkY1Lxzl3gpIV/5U2esy1CsuWGGf89
	VmE5L1Nm2kLsF6T/OkGtGZ1xJWsIyGA61KhhisUR1vnkNfKrR8wocFx7
X-Gm-Gg: AZFdTZdACc/Zd+VFE/pUSi2dC7Opxh8/KVmKSWtG7DiPnq+A81LHVBviZzwrXf+hxS9
	jw6sccp7Qj1Gv0KFYJaCMuO/epz9Ejm85VQLS+x9p6UcTovzoxPgijdTM1lVo1yIUySQ/Jf9t9Z
	5V1ibtAysesrg6upbZMNf/sa3Jgzd37tCBBJM3YlgaiptCb/p7mSA7InCOadT8Pkjnaa6SLHAiw
	i4pTrJ1SXzP0sQjnl0Jx8eiwzEoPvcEzmm2k7iA/30b6fRxmRvXaH8XNFHlaszcHyyvaCBr9XS7
	Yafaa4nK9buMm12VtsLtmOglLEvNZ67gcfWMkSwMR9qAxfgePOkzAJRZuVd7lNNr0L+8YajeDtr
	vdg3VGlhQJJzs/IvyBe7h1AZ9ArFSaQmyE1ntH/4YAJxbbjylTeN9LkoSfKl7YkSzIqDZrDH2Jz
	ZrsLnhI1fC59d1Vyfv+WSoJYClbR0j+ZfTXarxBoxD60PVqgq3KsjNRwsO0JQdUG16bDiFFQ1ZZ
	cMIIYwK6gCFi/NnPx0Qbao2n792bbkqcPnCK4j2LrSt2sRt8T6nVnGHdfxduEMfugol3ClPqKDQ
	H6oqlg5Nv/aSHhFTaxVUVnFStEfFwWnCZ9sk1mEUgzMa13HaKKnhzArZ7y7F/O8=
X-Received: by 2002:a05:7300:546:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38b27827efemr25537136eec.28.1798370567807;
        Sun, 27 Dec 2026 03:22:47 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:46 -0800 (PST)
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
	senozhatsky@chromium.org,
	baohua@kernel.org
Subject: [PATCH v9 06/10] crypto: acomp - Define a unit_size in struct acomp_req to enable batching mm: zswap: Set the unit size for zswap's compression request to PAGE_SIZE
Date: Sun, 27 Dec 2026 03:22:21 -0800
Message-Id: <20261227112225.32140-7-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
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

As per Sashiko's suggestion, acomp_fbreq_on_stack_init() copies over the
unit_size from @old to @req, so as to match the behavior of
acomp_request_clone().

In zswap_acomp_req_init(), the unit size for zswap's compression request
is set to PAGE_SIZE after the call to zswap_set_acomp_req_callback(),
which initializes the unit size to 0. The req's unit size is left
unchanged at 0 for the zswap async decompression request since
crypto_acomp does not support decompression batching yet.

Suggested-by: Herbert Xu <herbert@gondor.apana.org.au>
Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/crypto/acompress.h          | 49 +++++++++++++++++++++++++++++
 include/crypto/internal/acompress.h |  1 +
 mm/zswap.c                          | 16 ++++++++--
 3 files changed, 63 insertions(+), 3 deletions(-)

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
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index 9cd37df32dc4..c50697b7052f 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -233,6 +233,7 @@ static inline struct acomp_req *acomp_fbreq_on_stack_init(
 	crypto_stack_request_init(&req->base,
 				  crypto_acomp_tfm(crypto_acomp_fb(tfm)));
 	acomp_request_set_callback(req, acomp_request_flags(old), NULL, NULL);
+	req->unit_size = old->unit_size;
 	req->base.flags &= ~CRYPTO_ACOMP_REQ_PRIVATE;
 	req->base.flags |= old->base.flags & CRYPTO_ACOMP_REQ_PRIVATE;
 	req->src = old->src;
diff --git a/mm/zswap.c b/mm/zswap.c
index 98a2a6a52d11..430fb201c46b 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -839,7 +839,8 @@ static void zswap_set_acomp_req_callback(struct acomp_req *req,
 }
 
 static int zswap_acomp_req_init(struct zswap_acomp_req *areq,
-				struct crypto_acomp *acomp)
+				struct crypto_acomp *acomp,
+				bool comp_req)
 {
 	/* acomp_request_alloc() returns NULL in case of an error. */
 	areq->req = acomp_request_alloc(acomp);
@@ -849,6 +850,15 @@ static int zswap_acomp_req_init(struct zswap_acomp_req *areq,
 	crypto_init_wait(&areq->wait);
 	zswap_set_acomp_req_callback(areq->req, &areq->wait);
 
+	/*
+	 * For compression requests, this should be called after
+	 * acomp_request_set_callback(), which initializes req->unit_size to 0.
+	 * Since crypto_acomp doesn't support batch decompression yet, leave the
+	 * req->unit_size as 0 for the async decompression request.
+	 */
+	if (comp_req)
+		acomp_request_set_unit_size(areq->req, PAGE_SIZE);
+
 	mutex_init(&areq->mutex);
 	return 0;
 }
@@ -884,13 +894,13 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 		goto fail;
 	}
 
-	ret = zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->acomp);
+	ret = zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->acomp, true);
 	if (ret)
 		goto req_fail;
 
 	/* Skip the per-CPU request when decompression can use the stack. */
 	if (acomp_is_async(acomp_ctx->acomp)) {
-		ret = zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp);
+		ret = zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp, false);
 		if (ret)
 			goto req_fail;
 	}
-- 
2.39.5

