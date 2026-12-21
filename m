Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835388;
	b=ASNwoDd0geSGEADRZrgI06MoMHeDwfCQ/7pkpSyGdonydagSls61TT9uuKVVjyk5j6qF
	 4pBOxru36H5JFTnVUZ8cF1qRxM9mjwx/kxL0snucf/aOdTBxtXhoef7Vq3WMhKkcBtWDw
	 YPgSEIjNFJSNPVfzAUG9xKmCNG7wS5jI4FuLU9+MKyQkFaJbnoHo0QFRJl+gXLZ13uyO4
	 GlwFlP6oX23Rx3XnsO0xY20A3RObZv1x3h6hRn/xYFxQ95M9tZCYbOln14lLBMkeMOr7/
	 4nJfIz6fE2K40cIo/JTjnTodT10k6Hvtw28tyV76Xv6pKd32UrnW1Vywa/y22KvE9Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tuTefogznjrnQd2testtSkpn2GBv8upbSoYECFw+zgA=;
	b=owGGzIVG9YgHZCrI/MgjmaHKSLSLf3BC6B5BlLdyLtcB386XAs9QrI5RKxksexhOHQ2d
	 Ui8o584IvCqmRoIsns0IHaAfdIrdAsESKEBMnMbcHi59COUDGuKFspnpY9KPwV3AGOD60
	 dKqIMXfz0yYbfG63nrzxlaXosSYL3ZKJ2sCMjIkRFJElaGn11R83Rz4ks5POoxYaTURtF
	 xKTscWQR61rjTKefv5NSZpCJDxNU9BQvE9IaF953mahXLJZzPj2dfzlFSURp9esJeVU35
	 C90YZouPa25SYD+oy6FsdZxuB6lU3kbxI8Rq9tfQ/RIFH7fOzF1XhIfsQpKMNyymQRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvK8BwXe;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B93606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B93606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvK8BwXe
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso6967165eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835387; x=1798440187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tuTefogznjrnQd2testtSkpn2GBv8upbSoYECFw+zgA=;
        b=gvK8BwXestFlIJtZdVSdvrmsWbayeNkE7KuvtnLBhccPv9RhZBBIwGrfCN/k2+ST5J
         6ZgNnGxISDqlm5wXvyO2AJu9dSGDLRZStSd11JWk8zZGen6xrCsK0upwMmKPonwq2qJw
         OV2VkE5U6gDSx9gKqxk/Y/7ZHs4VuGDA91OPcMOCAYcat1uzKDIBJRMBAHWPYlFKo0G3
         jTMWUpHW4TutpAyZ61m+tX8jU4CTxZxVuBj5Yvp1P2FIkt1d0fqD1AlhzCdNKVHn+V8V
         L6iJCVF2KhL4kb/vgW6KRAHHfsCH+DV8jFjtpl6kwxZxyy+Y69Q4MUciKCRs51l5o0uC
         0etA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835387; x=1798440187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tuTefogznjrnQd2testtSkpn2GBv8upbSoYECFw+zgA=;
        b=jgdOpNCFzp6Yn37MxtkvZdTweWp3LOpWnw077jtgf+vwxIy6T0bzwrVma3Pd6OJob/
         9Yat0lnOmew00QxIUV3R9sbmjoZMVg5qJXb7N741yuy3tMFsB2ehn6AXs/aSnE0AySAo
         YNXuYXeKxN1kyEwHupTUEN2EHXBGObfsqp9Y5p5jnvZB8nJWk/IQhtqRLqOj7TIxwyxn
         qdc7S8wwdnkRbJwcHddI8GTGCRe1qbnw8O1tBZkr4p4nETzq5Te4+TZUhUV8s32RzNCu
         FUTELE1KxVYXGfICSAmqCIeI6CbZWGwe9bNohDLgOF5acvBIXR45lCJvw1mJ44cpatL2
         eNjQ==
X-Forwarded-Encrypted: i=1; AL+hErGuM4gPDL3uClGgHKQAJB0UlDKyfT3ZLaEBqI+GdV9Hyghy76SqBMEEE3Qi9uQXbJX9dgV73lnFvoIv2ag=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOLvd47leCktFmE9O+6oLmrQpGaWnNspfQAepH7/4GU3yRgnHI
	eIzI02RNf0VJXFeS92d/9pV3d76VB+BouZF7pFum7GUJA+MTZ2CHoiwl
X-Gm-Gg: AZFdTZeFsuhQDOChFB7kMrWuUI4la9CEOo39ICfSKlKO9jQ2rTV/PWNT/619ci65Ig7
	0hwLr/Tqft1whW/ymbSgpB2S/tkP7KoumyHhUYP1Q7KYsm4736TfNlIBOtPyILryR5mFDZWfc8e
	4gBWYzn2gRlPhQzsZmeVYWzK/AeZpGegOqqhwS32w1Gm2rjdlMj3ZihyQbg6qX5v3aTMwaBe1Wa
	Fa20dG5EojZxZ1Rz41QIde1ezCJd2Cwi3q+wFjroqv2cYaWysdvfFG1fcdLu+Ucga917rLXbxjG
	x/vrcVy1eZdNZiyoDRBVf1qpkmQEH9h3zixOlMJP+yLR+B9vHqDBsWBOlFuspG2isjF0n66SbKZ
	zSyB8y80M2H+sv3xSKg/Vgvj5/fmk/crC9X7WiONEx4WL3H6max99PH48bnUlTAolUaG3HT3Mpo
	15z5u+SqMbYkzNUCpGSbuAwjULWY4QagA3kXmJ2fYH58lLVNyuXB01xu7JpYB0sXH3i0UjfvemR
	xuB0aKUYBR2KLSvOr0LtaGn38/wvdpyLhTRBzBUgvmh5LOlJ6CpkUmICh0JYYJuQSRtLZ3koiIC
	r/B7yUbB137JvaXqSGcXKi7z6gGXwTayLTzHj15o3d61svmZ+RGSPvucqEaJnJ4=
X-Received: by 2002:a05:7300:6d06:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38ab962e6abmr3413104eec.4.1797835386753;
        Sun, 20 Dec 2026 22:43:06 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:43:06 -0800 (PST)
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
Subject: [PATCH v8 08/10] crypto: acomp - Add trivial segmentation wrapper
Date: Sun, 20 Dec 2026 22:42:36 -0800
Message-Id: <20261221064238.7333-9-kanchanapsridhar2026@gmail.com>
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

This patch provides a wrapper for existing algorithms so that they can
accept a single segment while returning the compressed length or error
through the dst SG list length.

This trivial segmentation wrapper only supports compression with a
segment count of exactly one. The first user zswap will invoke
compression with only one segment at a time.

Having this wrapper means that the same calling convention can
be used for all algorithms, regardless of segmentation support.

To gain latency in the zswap_store() hot path impacted by this patch:

1) The most common code path is invoked first in
   crypto_acomp_compress().

2) The helper functions used in (1) are made __always_inline.

Important notes about req->unit_size / crypto_acomp_compress():

1) When req->unit_size != 0, every destination SG entry covering
   req->slen must back a buffer of at least req->unit_size bytes.

2) crypto_acomp_compress() owns sg->length (initializing it to
   req->unit_size on entry and writing per-unit output lengths or
   negative errnos on completion).

Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 crypto/acompress.c                  | 67 +++++++++++++++++++++++++++--
 include/crypto/acompress.h          |  5 ++-
 include/crypto/internal/acompress.h |  4 +-
 include/linux/crypto.h              |  2 +-
 4 files changed, 70 insertions(+), 8 deletions(-)

diff --git a/crypto/acompress.c b/crypto/acompress.c
index c8b4b8589769..738e7fcdc955 100644
--- a/crypto/acompress.c
+++ b/crypto/acompress.c
@@ -166,14 +166,18 @@ static void acomp_save_req(struct acomp_req *req, crypto_completion_t cplt)
 
 	state->compl = req->base.complete;
 	state->data = req->base.data;
+	state->unit_size = req->unit_size;
+
 	req->base.complete = cplt;
 	req->base.data = req;
+	req->unit_size = 0;
 }
 
 static void acomp_restore_req(struct acomp_req *req)
 {
 	req->base.complete = req->chain.compl;
 	req->base.data = req->chain.data;
+	req->unit_size = req->chain.unit_size;
 }
 
 static void acomp_reqchain_virt(struct acomp_req *req)
@@ -242,6 +246,10 @@ static int acomp_reqchain_finish(struct acomp_req *req, int err)
 {
 	acomp_reqchain_virt(req);
 	acomp_restore_req(req);
+
+	if (req->unit_size && acomp_request_issg(req) && req->dst)
+		req->dst->length = unlikely(err) ? err : req->dlen;
+
 	return err;
 }
 
@@ -269,20 +277,68 @@ static int acomp_do_req_chain(struct acomp_req *req, bool comp)
 	acomp_save_req(req, acomp_reqchain_done);
 
 	err = acomp_do_one_req(req, comp);
-	if (err == -EBUSY || err == -EINPROGRESS)
+	if (unlikely(err == -EBUSY || err == -EINPROGRESS))
 		return err;
 
 	return acomp_reqchain_finish(req, err);
 }
 
+static inline int crypto_acomp_init_dst_lengths(struct acomp_req *req)
+{
+	struct scatterlist *sg = req->dst;
+	unsigned int rem = req->slen;
+
+	while (sg && rem) {
+		sg->length = req->unit_size;
+		rem -= min(rem, req->unit_size);
+		sg = sg_next(sg);
+	}
+
+	return unlikely(rem) ? -EINVAL : 0;
+}
+
 int crypto_acomp_compress(struct acomp_req *req)
 {
 	struct crypto_acomp *tfm = crypto_acomp_reqtfm(req);
 
+	if (likely(req->unit_size && (req->unit_size == req->slen) &&
+		   acomp_request_issg(req) && req->dst &&
+		   !crypto_acomp_req_seg(tfm) && !acomp_is_async(tfm))) {
+		int err;
+
+		req->dst->length = req->unit_size;
+		err = tfm->compress(req);
+		req->dst->length = unlikely(err) ? err : req->dlen;
+		return err;
+	}
+
+	if (unlikely(req->unit_size && (acomp_request_isvirt(req) || !req->dst)))
+		return -EINVAL;
+
 	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
 		return -EAGAIN;
+
+	if (req->unit_size && acomp_request_issg(req)) {
+		int err = crypto_acomp_init_dst_lengths(req);
+
+		if (unlikely(err))
+			return err;
+
+		if (crypto_acomp_req_seg(tfm))
+			return tfm->compress(req);
+
+		if (unlikely(req->slen > req->unit_size))
+			return -ENOSYS;
+
+		return acomp_do_req_chain(req, true);
+	}
+
+	if (unlikely(req->unit_size && (req->slen > req->unit_size)))
+		return -ENOSYS;
+
 	if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
-		return crypto_acomp_reqtfm(req)->compress(req);
+		return tfm->compress(req);
+
 	return acomp_do_req_chain(req, true);
 }
 EXPORT_SYMBOL_GPL(crypto_acomp_compress);
@@ -293,8 +349,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
 
 	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
 		return -EAGAIN;
+
 	if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
-		return crypto_acomp_reqtfm(req)->decompress(req);
+		return tfm->decompress(req);
+
+	if (unlikely(req->unit_size))
+		return -ENOSYS;
+
 	return acomp_do_req_chain(req, false);
 }
 EXPORT_SYMBOL_GPL(crypto_acomp_decompress);
diff --git a/include/crypto/acompress.h b/include/crypto/acompress.h
index 6462fc46f4ec..93fa02ce818b 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -67,6 +67,7 @@ struct acomp_req_chain {
 		struct folio *dfolio;
 	};
 	u32 flags;
+	u32 unit_size;
 };
 
 /**
@@ -199,7 +200,7 @@ static inline void acomp_request_set_tfm(struct acomp_req *req,
 	crypto_request_set_tfm(&req->base, crypto_acomp_tfm(tfm));
 }
 
-static inline bool acomp_is_async(struct crypto_acomp *tfm)
+static __always_inline bool acomp_is_async(struct crypto_acomp *tfm)
 {
 	return crypto_comp_alg_common(tfm)->base.cra_flags &
 	       CRYPTO_ALG_ASYNC;
@@ -294,7 +295,7 @@ static inline void *acomp_request_extra(struct acomp_req *req)
 	return (void *)((char *)req + len);
 }
 
-static inline bool acomp_req_on_stack(struct acomp_req *req)
+static __always_inline bool acomp_req_on_stack(struct acomp_req *req)
 {
 	return crypto_req_on_stack(&req->base);
 }
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index 3020b670ce00..cb1da5e8dc6a 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -146,7 +146,7 @@ void crypto_unregister_acomp(struct acomp_alg *alg);
 int crypto_register_acomps(struct acomp_alg *algs, int count);
 void crypto_unregister_acomps(struct acomp_alg *algs, int count);
 
-static inline bool acomp_request_issg(struct acomp_req *req)
+static __always_inline bool acomp_request_issg(struct acomp_req *req)
 {
 	return !(req->base.flags & (CRYPTO_ACOMP_REQ_SRC_VIRT |
 				    CRYPTO_ACOMP_REQ_DST_VIRT));
@@ -189,7 +189,7 @@ static inline bool crypto_acomp_req_virt(struct crypto_acomp *tfm)
 	return crypto_tfm_req_virt(&tfm->base);
 }
 
-static inline bool crypto_acomp_req_seg(struct crypto_acomp *tfm)
+static __always_inline bool crypto_acomp_req_seg(struct crypto_acomp *tfm)
 {
 	return crypto_tfm_req_seg(&tfm->base);
 }
diff --git a/include/linux/crypto.h b/include/linux/crypto.h
index 78c699ac3f82..0628b62e4946 100644
--- a/include/linux/crypto.h
+++ b/include/linux/crypto.h
@@ -492,7 +492,7 @@ static inline bool crypto_tfm_is_async(struct crypto_tfm *tfm)
 	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_ASYNC;
 }
 
-static inline bool crypto_req_on_stack(struct crypto_async_request *req)
+static __always_inline bool crypto_req_on_stack(struct crypto_async_request *req)
 {
 	return req->flags & CRYPTO_TFM_REQ_ON_STACK;
 }
-- 
2.39.5

