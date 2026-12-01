Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103448;
	b=LSKu1IUZlHViShseO3pbHBSpkNL/xhdZmSuABpcoZxAhtLCJsjkVGm+MMUFqqj7Kq5Lj
	 eIYWFnrPGVZl8k0q1MT118PcmT3v+NobJIXgIIPnENkfiV1XvE9JUB3GXoJSvQ93eVH1p
	 YN0L9N2DjcOsK9LoOMiysT8BVY5tr/Gpkj6WwyR1px3xRFsWVzQgP7YTiSlLSNqnP6HkY
	 kxOE9bKNhtg1wpzQJJBKj3WAlVw8Uv5XM5cgAKuYNj0bRkxoH15qs/g6KYcfYMA1YPxko
	 p3hR/2oG3h8XQ9X6eAMJQO6Lf1Plf831NvViFqiPDpTsmaCXtPyapr/ZKri4tQrpmqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d4l25LmNgC3lpu1cQnaMK/ynTA3YBW7WCXZCeaGFz5Q=;
	b=iE1kBgm6rwEjmX1FDE1SFmvCLlk10VigHcD5dp2o1FRrKTzovCrKWI/x0+5JfB4IBNad
	 n5yiatDIuwz0lO9SP4OVtEiWAh2cCeJrYSZ1sjVJFSqqwCXT8uX0yyIC4rPMbbyvF38eY
	 +0ACxENFef1Bp/8xhG8PjMUqa2aWaHwl6OoYCoOQ4sVuwZP2uRgKnK9JNhxJ+k8duYQAp
	 7wM33Kd2nv7XsrqnCs/RSppsX31tjc+9t8R3oZ/AFhvYBrs9KLJyTBGm9TdNZpUWgBGLT
	 yiwGL9SdzKcQDvaozMywEeOGRukWgryRCG3MSuNyCFQCEwDpyTNXsUMo7jeKkj+g88g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0YaViTn;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1540606A695
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1540606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0YaViTn
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so18614436c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103447; x=1796708247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d4l25LmNgC3lpu1cQnaMK/ynTA3YBW7WCXZCeaGFz5Q=;
        b=X0YaViTnLhDrXNfWx9c4qFN4Rw7HytYGnEs3VBeZYNjVpy1Lgg0gCctnLLz9W35xoA
         qOQkTEMW/EQvf3m74EjWAAZILh4mxAKvpkQpYnPKBrNtPQHrzxHLONuoJwRGOTxFpiQA
         0VfFYJubCcr7ePa9cXlXflPd+HHC5HKb8g+4pvxCrPfeEtNoaHE/7RqIMWye+YhWTATo
         O6xt4dWZ+RwfuXZEeli7rPDr2opqAH284GX+7xKp6A49nfxDvbG6qnebVWDtPV8jN+vC
         n/bLqSrLzOISfNChKk3xXDWaWQhQQPIwCDW+3cFKSlgoQL/iYk7AoNyPuVRqVARK8O7q
         ZZzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103447; x=1796708247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d4l25LmNgC3lpu1cQnaMK/ynTA3YBW7WCXZCeaGFz5Q=;
        b=ugZIPTH0wsHz2OlOTko++WMhVVLzZBhsw7Zr1slT7FAfoswVRQ+7CT2pCjP02rJ2VE
         uJE8v84FrS+JnJCW9Jm/HvISgLe3QqHwPthAw7r3PwfAlLtkEX1hBVvDlVxEFFtKEvyO
         T6//YMO9QzCtJIBLy3b9mT6RGnunro436rNFSEEwfWQ28G1yBzD1aeOM/O13Q+GTaTpf
         7x3dUzyWi3EjUMWo4dC4uKJrDrn+ayFWzhf2DF8VtY25BEOHoIlFJafhizJPckKSVoGo
         GtBgWXn4tzieJ9YUvZFKtQYd+F+fW3O0EW3K0gF80ZXsJZQq1+sjIeoTeCkATifjTBz/
         r0hQ==
X-Forwarded-Encrypted: i=1; AL+hErHIFHzqiOy3lCTpp0Zc5Gq4FAt2Evv6T3rWcRgXxdd6xie8M7PVz1YyLhlQ8bzaqTiL5cSXy1N8/v4aGfE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EinmaAbbCxWtaTZ64ySb2yEQjBzglQtBNrNT6SWctwXMAR7j5
	dp4DKRRq1Ip2COmtTVvMwOQRlUEFdQ2bIVSQkAZGJrOB5D7Y1H9Hs+TF
X-Gm-Gg: AZFdTZenCZgD1unzHrOxFJf+ojlVKvoSGcH17vcBJnFHv80DT+FNauXApRyyzSZz84E
	xVJeqhkarwDxCRQPyCu5qyy6aVPyLXu7MSu/onNC9gjTL9G6o0XteYjmflGdMdgbvoau7DjNNpt
	f1g+qn32icD/sgzkQKJPlG0L2N9NkPxO3WxogxUO2zKyRBrKuBGI260JAq7qdevz0LEAUTK+h5S
	fLhjjGrtD//vbf44G8r1ld7NV4s3dejqIK4f7Iz5coaSh/8vcvtE4C8Ec4KMkN/lerJfRvsGmw9
	WD9N4otw8N9fr1RvAbBNAMlY5OQ0DgUM0zSF8Qpwr1EI62d87SzysRkNX+R4Ii+fOaZ275+oE94
	CDIqusk7UGA2b7WqWYJYeycQemR5kj5TVlo8v7MvE9ACQVuZsfrbRZPdvhVOsdTu1V4+oyl9/6B
	S9LJjSfXraLOpB8lbvbJ+kCj5KD7zBCVr20ioTB6l7slgVrvGu0FQoXC5nXjzduyNUT74tiEHjQ
	FhmpHqbNRImD0sZ0JfCUUwbeTcUII8psdp6picRPsYNDoHKnrBWYPYONrBrZCh7qq0y8RcJaH8T
	FU54uIJoD5fPKTR1ST5f8BNgKI6K0wNyr0Mr2qY4sw==
X-Received: by 2002:a05:7022:b90a:b0:199:4f68:7710 with SMTP id a92af1059eb24-1b5567b347cmr38173570c88.2.1796103446862;
        Mon, 30 Nov 2026 21:37:26 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm81183292c88.1.2026.11.30.21.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:37:26 -0800 (PST)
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
Subject: [PATCH v5 3/9] crypto: acomp - Add trivial segmentation wrapper.
Date: Mon, 30 Nov 2026 21:37:05 -0800
Message-Id: <20261201053711.8090-4-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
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
segment count of exactly one.

The reason is that the first user zswap will only allocate the
extra memory if the underlying algorithm supports segmentation,
and otherwise only one segment will be given at a time.

Having this wrapper means that the same calling convention can
be used for all algorithms, regardless of segmentation support.

To gain latency in the zswap_store() hot path impacted by this patch:

1) The most common code path is invoked first in
   crypto_acomp_compress().

2) The helper functions used in (1) are made __always_inline.

Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 crypto/acompress.c                  | 45 +++++++++++++++++++++++++++--
 include/crypto/acompress.h          |  5 ++--
 include/crypto/internal/acompress.h |  4 +--
 include/linux/crypto.h              |  2 +-
 4 files changed, 48 insertions(+), 8 deletions(-)

diff --git a/crypto/acompress.c b/crypto/acompress.c
index c8b4b8589769..fb9672ebbe69 100644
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
+	if (req->unit_size)
+		req->dst->length = unlikely(err) ? err : req->dlen;
+
 	return err;
 }
 
@@ -269,7 +277,7 @@ static int acomp_do_req_chain(struct acomp_req *req, bool comp)
 	acomp_save_req(req, acomp_reqchain_done);
 
 	err = acomp_do_one_req(req, comp);
-	if (err == -EBUSY || err == -EINPROGRESS)
+	if (unlikely(err == -EBUSY || err == -EINPROGRESS))
 		return err;
 
 	return acomp_reqchain_finish(req, err);
@@ -279,10 +287,36 @@ int crypto_acomp_compress(struct acomp_req *req)
 {
 	struct crypto_acomp *tfm = crypto_acomp_reqtfm(req);
 
+	if (likely((req->unit_size == req->slen) && acomp_request_issg(req) &&
+		    !crypto_acomp_req_seg(tfm) && !acomp_is_async(tfm))) {
+		int err = tfm->compress(req);
+
+		req->dst->length = unlikely(err) ? err : req->dlen;
+		return err;
+	}
+
+	if (unlikely(req->unit_size && acomp_request_dst_isvirt(req)))
+		return -EINVAL;
+
 	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
 		return -EAGAIN;
+
+	if (req->unit_size && acomp_request_issg(req)) {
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
@@ -293,8 +327,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
 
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
index 93ae59623f13..0c0d3fc8a9fc 100644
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

