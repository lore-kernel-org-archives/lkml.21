Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711845;
	b=mK8J5c73H9L7rUbAKDJdJ+ap5RhEQaO39u4Yac6ROSzX5ddgs0+6/qR/OmGWMKv49+xC
	 9knX8YTXFbEUda/r8PEYfQFMGZKrtqcHq7Cecb5ieKjP4mPp13RIuDf6bl+OUzfiKAk8g
	 m+/Z7/13tU5PdlPCFhqgsvlAFa2HNKQTUI0fd+xWDuQwQgTp0Hv6eTgmg6d6QKUychBJY
	 UkF2C8eDb408JQ83cvD3ZZhH/IO/U/XV08nwzeUWmxaMoRDtF7su5HmX+fMfVDuHUOmns
	 EpqpAAF70nj50EURcG0e/2lHVPJKNQj6TUrlWkuv6QpkoICRCwq0Jtkv0FaLt66KW9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M9OJiTW+TcLmkpHuyJe/IsEUEPLW/RgXmwEOWO+VOqc=;
	b=0elxiv+yp8U2gnKOilDa2Uirmlp1YasmslcxbKAQKKdXFdjLOz/TgH5+5wcTCOxShiOr
	 bxesAS2H/Vk1+N93adkHOnaaRCyo2fsMANsX50JzduI05C5WUk9GeA9YB3xzoNVCJK4oc
	 K3olwHsH/S2xRXFBYL9LbKfn5jANhMVoS8QqVaW1RgE+4Hotjdy0OH391XJncyihaW0BD
	 O/Ewx1Im/WlSwkUt5TZg3eflVxvRrFS9r/h8ESkFH3fxbpPepXN8GyRH5yZHSXI7GYNnP
	 qjx4eVJMWMaX3znjxIWCmPC8oSOpd5Auiu6R378xZ0Qfs0Fagw2s2th5oZZXeJP0Gsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unh2TOlN;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C73606A69B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5C73606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unh2TOlN
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso5323263eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711844; x=1797316644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M9OJiTW+TcLmkpHuyJe/IsEUEPLW/RgXmwEOWO+VOqc=;
        b=unh2TOlNtqpsLOZO+uEyYA5AGN7xOvwVqa32NTcHAMwgxgLozh1fKZS6c0SUKSfEjs
         l4FUd5ay0PSeFmyzMc1+dzNo6fCb/Zl/UGMYcVxt37ZmiMtfaS6BuKeyuIA3pfWtHgRy
         OMQdw49qK61FKkzS3E6KZTnQm0hhJBmDYY0yRibVy2AbTY1un3tgoW6bPXq4AtyIyO4K
         PDf5fp2XqultzRNvh1XRU2vSHCCGUi5CYpd6vc1Ayes8RRov2WNwXfKU1YtOieuZWrwW
         1iHGLjvplTfenPox5sXpPyQxMIH3p/BH+w2W+v78nn+/fn2+iF4OiJt/hloXUIxi2AIM
         ll0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711844; x=1797316644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M9OJiTW+TcLmkpHuyJe/IsEUEPLW/RgXmwEOWO+VOqc=;
        b=URzCTAVX3LeTizsOdcJobUWNVg8bXw+lBoNRmvOCjtbpPptEceZSPODNr4B4DmrfIZ
         r3pB1XejCfxZ12ixwLcDhtmFA08U/1L3ji7Lae9/twFVq4jIUsyQ8PKZp1VKVqFx7Tra
         SY16KeBojbca/MDYdeOH2+okL2wdG0/JTMdhtDCrS88U+eN+1kNe/QBq0npyEYGgBeWT
         eRdKbsHXL0kMiLW1AsRN8FKmbjO9s331Qt6mMa+mU3EpevnTTRHZaiNRiiOhgB3sxcqL
         yrgK+1Bajvoo3Zgnovs6+gHloqvGcD12YRpuN4+JgFvyw/MnbKnRwYwVooWcaQju1ZM8
         QjFg==
X-Forwarded-Encrypted: i=1; AL+hErHiTl5Q8ttKFuE/Ho84OGMB9uia+AAxNp10Lt/iJWhK7f1z3SoNlT+IKagXHjKh7vYyj4pOuXX3y3U2RDE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xOrnky2wDt4ADrtHzjnayjUIcKpQy0PehMZpevWjSS4bDp2Z1
	weRXoKgdRhFtQB1tVhn0Hr1zlnhT7DXTtanMk1je+TVW/YWE6SguoaDz
X-Gm-Gg: AZFdTZevyOAGVqhQ9xeQ+3GAm8nG9vCNY/WyEYbWzaHN0sN/qrQqDRNHcnaUSorL7oN
	amEAzYW9Wjcw5lIEL6zQZO3+6sTaNqtkltY7IdHSDOjpD2efaepsn5dOlj5t/uGqpV4Vvemu5vX
	SFdKKQwRG8hN+L0oP9p1Zqhh9X/YLotMuF7+fuN3TdeQL6j3+A5+akc2/x5lBUh2jY3kZxQ3O0T
	/jxIRn6kBQ9CUCsZAODbOAEM5U1Ho7+UKEwMMuOHxhRbvwOYn4krZir6vpwCzJ2wCLR8GLE5Z57
	vHHuPtbyrqwS6IpyhvD4lfduKngkK/scBjgu9LmoPslsuzJQJ29uRe6TvVFAtG17tEe/YNDX9ED
	sQxEnL7RMTiJodBGUqJPf2DGgHFHbyAAdV5dtzE4H5cijduzZt6kd0SS1kFc/UVdPwzDa7iNR/I
	mEHxBgGKxaaAyTJ8rtLJ1WNhSXluoAoxF5mEL7Jfl43c9FM9Fpiz6/bprSs9fDktmjSrnVD4fTM
	7EZKqshhseyxqkUtKNAtB7ZIG+w9qXLF/hXDSBmuIYUbOeSzMfjmv+2bj/9myMlL0bAZQcCkLD2
	xvixZvLgJuogjsj7M3Z55WFaW9Igpr29IIlK8wESvQ==
X-Received: by 2002:a05:7301:d811:b0:386:9d31:2d18 with SMTP id 5a478bee46e88-38751e4df27mr11791102eec.0.1796711843881;
        Mon, 07 Dec 2026 22:37:23 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:23 -0800 (PST)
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
Subject: [PATCH v6 3/8] crypto: acomp - Add trivial segmentation wrapper
Date: Mon,  7 Dec 2026 22:37:09 -0800
Message-Id: <20261208063714.20814-4-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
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
index c8b4b8589769..3a2bc42b4284 100644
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

