Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835385;
	b=GukAW+76cK1Nk+ca0bECmxVjzMc/DgGQ+CxXcWb38YK8IjbBxfSiM3KojPgvX5vAkCJR
	 r1YL0BKD8MSdDoT2oUgbSNJj4Un78/2CIUiDqS7wnUYCRiV1tcAbun3uEhyjJ3iw2nEtg
	 jkxjfvrUmN9P2qj2MWnYHexkWEUMOeNC300qI3AP+q4VOF1AMFG4anp4HhSoKz0ocfldS
	 ldoB4EzLAnHBOv0y7fHbTTIYLaspCbU5YbgI7B92VePC/oYsMrAdNvg9286VPz9H4jht3
	 2nf2YzMkiVFOh0SJoNwMg4kwt2EkfyqlQkZbIRVjybjC0sVMZe+l6vOCgrRU0uba0Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WhpyRWeRFgLJ43L8n0HJc4UyTSiWHY8lWV6B+Vmf6Sc=;
	b=mTOsZ1yNYL+qtA7s8hi5GzUKEJvsJOb8lRLEWhwBQ0WODu47Cq9vPtsYCymzLjAOauQw
	 N4ByhIgXNAUy1+k9V7rK+J9MNU/c3DOEsqQaJa+mQhxSIaiSKcrSzCivPc7yyHVB+ATXD
	 6xlyaBEVWGHSx5qpVnNuxyxr42Isr4kYZ2mHa+04P2BkUYz78KfnZEkPt+kUnYYw8PBEk
	 vGkEhaynJUCwQVANj/gW+AyAqW/PXoqlHDXHV7sPe1AxiEh8dhsyt1hT2+ek+JgshQ69i
	 agun8YHl79iWZCWoFJaPMS3uEAL62ksJYfHYb+xEJrUaFWqjFbH6E7whT6vo5pOgpEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+wI8Wpw;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD943606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD943606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+wI8Wpw
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so8257157eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835384; x=1798440184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhpyRWeRFgLJ43L8n0HJc4UyTSiWHY8lWV6B+Vmf6Sc=;
        b=k+wI8Wpw9M2/I9HqCbjsJnt8I5ZNLsZIwKfAB5XdSbTqOia2hBxLPkuMBcuuN36sXh
         LxAqvHuscKLc94WmFS3fkzvGCaUC5TrBgZSLCX6Znjl8LVXPsVS6Z1UtUY7WMoJYpXqU
         TITbCIcLDddNsy8OqP8WsTIs/Gw+QV7wp+JiuFyyGVEXsEwQWn/MZUIY5Wow76ld+l9f
         8xvzGkZ5xYooKXdnfAcC+MvorATskyaaiYwJv2hR7Si8LpYZwoyMiJvUClduaOcUX8hO
         P9chpsgUiaH5ezrS6ChZ4AceKubZQWnjxeLd83qjyDNUiRle8qiTfMtCJSJzvXMkrCo9
         M24Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835384; x=1798440184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhpyRWeRFgLJ43L8n0HJc4UyTSiWHY8lWV6B+Vmf6Sc=;
        b=amW4oOS1PD5oZwmDLG1nJyH8VxJ3UU0CRikmiJoTGPqOA+cLPJ5IzQ0OPfJ9qRaqwQ
         pEFHH7+I7ERMbJMSCi+SsmBIT0x9zPCP8Ys0ui6pEHC0yMPS2Z+HZDxB4npScRQYtVQu
         05Um7FPVT0w5B6TGZuFaI5UFyHDH7Qs5Ij21RrVJbiPM4ywUdp0SwduIalXEyss6a3rb
         hKQbCzvy3o3A6P7I5dVyXeo1VY+Op+9J547/LzQhlZwpWNLhwvUSo3oRWxSZg8VePoGX
         yNLuQT+O+AhOqgQH04c8kxpIfZZMK6LO51RObI/lAG+pf3AKIx4tUUrmnYKxlFHzpqQg
         q61Q==
X-Forwarded-Encrypted: i=1; AL+hErGJhlZaMuOk1fnmyDUY2zAthUog7z8IVg7yg3h7a4Yi8qMj9pu4//wyTbRZfnXlsehY8e9lbfZNxOp5w7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTQBqZRO3D9UQ752fpnnyodBhOSrGQY98wQRX/HbnrKm58IeG2
	988mgUozIBFVzAIGeUtwYOqGtn7jCSRIVakRHdbuUPuIiaPPYITinFTR
X-Gm-Gg: AZFdTZcqt0NDzuvrdSmt+TYaRyd1fspcOY1fIFlb9rwHsOnw2BA3+rG3RuYb3Ru+RK8
	wxL4g4QnbX1hwDFGWkuzSGDsUqYzjiNfqpAtdLKaZY7/XZpFFWU2zrfx5M7vXmJeXL2ozpzmD5H
	DtztdaEp6oxUo5iJoIJqz05TkPX0Xxp9vJvqRFcxRCI689qvJ6H41M6IfnBL0QszvAsFSlwfAt6
	lpOBsusIPSaOlh9VZQw/WoGCXN6bZNtr/Y2svRxW9cI7jkovu3MxuTqRsFAx03GfDjLmM+Joyhd
	pyoriyDQdGLAEdMr1ggyDDTfh7GQgRu54eBOo/xBuxSE5udkNgJzbpbpOQwx08KyiaLOgztjbqh
	db0kOw+j1FWHBwYj+amNGR34uFGLmcnwrsjJZgacQ0wj/fWR/Q7dsu/papeIti5e6CoC+HfY2in
	zhkQv48u6twqLqbAmPk0fUzOh1Pf5bTqPqVbgf3uEfaPWOqvxS8U+8MLaVFFqyj4jWaFI2WeZ6f
	s2vgOYRztJX5aDn54gbru3UUy1i9+UKIrMsCND4Gm/iMUq/pu6GMCHfWpuYZdMliutRB0EhQkJ9
	Z26NIBpWy3e+NcEwvKsuhSZip0ZWU2UT38CZaYwWS9HsKu4i1wevU+Cqc4Cs2EE=
X-Received: by 2002:a05:7300:a14b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a9a371586mr8665169eec.12.1797835383842;
        Sun, 20 Dec 2026 22:43:03 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:43:03 -0800 (PST)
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
Subject: [PATCH v8 06/10] crypto: acomp - Define a unit_size in struct acomp_req to enable batching mm: zswap: Set the unit size for zswap to PAGE_SIZE
Date: Sun, 20 Dec 2026 22:42:34 -0800
Message-Id: <20261221064238.7333-7-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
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
 include/crypto/acompress.h          | 49 +++++++++++++++++++++++++++++
 include/crypto/internal/acompress.h |  1 +
 mm/zswap.c                          |  6 ++++
 3 files changed, 56 insertions(+)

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
index 69faa4dfa81d..e84ef2739502 100644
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

