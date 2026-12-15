Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324155;
	b=Qdh5yA+/6xPBx2VIwV/ahBx0bLVWLsGW6COvPeWBn0sEVsDTCdTXwSCp+e81nkaFv0FM
	 V5oYavW5w8HJy2PjMCZ95G+sMeuPHrDMptVsFHXg0STc7Fao1y2SMMnU7r0AiWf7Iw13M
	 mZBqEVQUq8rLltaN3ok93JEeEhcSaQWGBEB4Fh8gaGQfresVV8IpMVWxgyuU6A1+MeS1j
	 aTQcbCvnL487Q1xdNH4a/EdT5d2VDiFn3HALQhFZ1boPfPnuDUFTnhy+NkwAYNCntQ/W6
	 DBB4fvsM/PErmUAWWCi5OTyuu1H3BfYPqdGxwUJbQyqtOtU8zq93EzfBrnLF/0i03qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NlVbkXptPxnaMqy3tUHhX/GFY2A9Wxw0bRW6i21ghg8=;
	b=Iy/N7e98tvhDoi5u3KJuOhQwaarUc9lkuCE9E1rcHptMVa9sfGcRiaKqd742bewMS5Qx
	 Dfjd7qAfBBjoR1RmRE4qbHioeJEnr6STq1cLJzDwAcu2ZacW+2WJ3zH+AncJ+Q/dsqRa9
	 kuhxZpjNh2t6Hj03JDWx7E6SUU4jcUfY/SNtdBffBjSyOzHHNIh7ZdxwxCaP0Y+bd3yJt
	 vt6rDmg4EdSh0n0nVDHuge6YlcQLkWwwQPj76+jYPQt3c3/bXEuy+UuSZPzQgG/bB03eT
	 joTFWN6+W4xnmJ+vZo3cnlap0SwUBTNPoXzZwy/nc198vFvfXlI0LhObUV9EjmDOPzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzhwZrCi;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D37C606A6B3
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D37C606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzhwZrCi
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b7839816d1so576658c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324154; x=1797928954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NlVbkXptPxnaMqy3tUHhX/GFY2A9Wxw0bRW6i21ghg8=;
        b=gzhwZrCiy30X0ZWfG3xFagShmWQ3bzVTGGibPmw2RrdHtAB5h9yP4/5ErJ+00dpgZ1
         7p7tGW+OhbBXe4CQNcO8Npjq9ZZ8RPfXT5Nos7FYziCL9RrPAl1L1aal3yn7PJNPPTFv
         9E3jhJsU1H4YIjJigECcogcaGD1/fzdAz8T9dYqR5liuI5rL8Qd1xRL0F6K4AuXlEPxK
         /VXDxRTusu9DtrxNja59bA4FAuwUcKQ6gjEu/mAYrOpKXSqvC4PO+bwgFWGgNHHUBksi
         Mnr9TG/SbKhlB9ckvNyn8fEcRM3tfAmvmHmcAm5PGWWaLPigW6bB9MP6G145LyxaI8fB
         /33Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324154; x=1797928954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NlVbkXptPxnaMqy3tUHhX/GFY2A9Wxw0bRW6i21ghg8=;
        b=xzzacKU/Tpb8B1bXjNRqnTDwyBEnyO+EE3rCK/7j3GPN8IaK+1oftm5RPLKwS9x7ey
         sCv6VGZOxJGH4tCbQsP+ds1dJIepbVntLxZI5ZjpqT1oTgjx7SW0lBowQu3NR9A/Bylw
         aaa/Yzo968LciHDWcR63YGDLt18mp//TKGUALwQIo2qxqsRy6NJgD8qHoOFeRbU7oBIG
         ZBVq4rfIdmJ2Tnm7bfHIePh+xN/3jGrM/ZImBqVRJq1vh0mAa360lJQJIO4Exxuy7A76
         NrUaSJrprO6h53XUFECop2BzVp3yT3g2MJhL/NB6xU5RObfGUYqnK17F0Tw2zipEKaVs
         FYMw==
X-Forwarded-Encrypted: i=1; AL+hErEUDkVT/L48emxqM+Q/LQHUEoi/1/ZmzDlFPKKxo1hTKGqjkNmIOiG7KnkKU0aWEH5SJDVjKlPPSzi2sn8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tvvpKg8YUXtr6hE4ADKT0AEjZxCBvWAoUthwyVCWaV8O8uetq
	y9gaMok5ZbmUvd4jgpAuQlPBU1WOsPSkLgM0etMwPlOysxgk2XWy5+Xl
X-Gm-Gg: AZFdTZfapHGbpDWqcgy0hsiRUv4d2MYrNtsxZasEyuTEh1A01nGvpsZ+g/+TN7JpsNk
	3EO8LzBC6OPR4P+UgCPJv+UrlGgJiL5MbHgURml7vM8SH63Dju0H7ym+pXgG2nYJJJ+Pp2tyIxo
	hDhTFFZW1svt/HPmCvcsjpypeHVE9eSA7Uw4L59GPTeCh72mRVsJPBzrqbg8AfgmiLOSRmZYoYA
	UfuKXa/5mEkpRVkSX8z8vPGlXxhOJKmgeeAPI9ZPnaELth5YPjK1cl1dWL+JO/pTjHbo2qCf/Db
	QiFzEVdkKSmBfO+HTn7eW+CiuqZOnVyf4Atr3uxeyf4pUT2QLsV5jUFuaVplwolWs+nBCysvIHu
	sA4wXe7UT90hBkboYv5Hl9y4K4FSWBFS3JwBcCOfAnP0x98KAplpTxLIkRMyAhJiAUalindjJ1R
	yr3KebuDFQpMknT+xAoj61RhJmjOlkzdRAIpaV0dWAK/FQodXfu+bbLSMNRGwm5Pa7xg0dVpxaE
	7jIkJ27YNVL+62VAIqBUcrK26DX3k41a2E8dynrPPgsKyTFo4vejqEzQoHxEQCIUGYvLAm+tGH3
	Z5gu0sbXvGWRmssyMseW7NDL71cUOcGjizSPPZ2x5Q==
X-Received: by 2002:a05:7022:28b:10b0:1b3:a927:f17a with SMTP id a92af1059eb24-1b6250e32dcmr6795628c88.5.1797324154060;
        Tue, 15 Dec 2026 00:42:34 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:33 -0800 (PST)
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
Subject: [PATCH v7 08/10] crypto: acomp - Add trivial segmentation wrapper
Date: Tue, 15 Dec 2026 00:42:14 -0800
Message-Id: <20261215084216.426-9-kanchanapsridhar2026@gmail.com>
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

Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 crypto/acompress.c                  | 46 +++++++++++++++++++++++++++--
 include/crypto/acompress.h          |  5 ++--
 include/crypto/internal/acompress.h |  4 +--
 include/linux/crypto.h              |  2 +-
 4 files changed, 49 insertions(+), 8 deletions(-)

diff --git a/crypto/acompress.c b/crypto/acompress.c
index c8b4b8589769..48826c4f7e18 100644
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
@@ -279,10 +287,37 @@ int crypto_acomp_compress(struct acomp_req *req)
 {
 	struct crypto_acomp *tfm = crypto_acomp_reqtfm(req);
 
+	if (likely(req->unit_size && (req->unit_size == req->slen) &&
+		   acomp_request_issg(req) &&
+		   !crypto_acomp_req_seg(tfm) && !acomp_is_async(tfm))) {
+		int err = tfm->compress(req);
+
+		req->dst->length = unlikely(err) ? err : req->dlen;
+		return err;
+	}
+
+	if (unlikely(req->unit_size && acomp_request_isvirt(req)))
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
@@ -293,8 +328,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
 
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

