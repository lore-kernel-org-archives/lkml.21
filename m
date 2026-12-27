Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370572;
	b=ODMwzn+I0i8500YsxIGICYj0n6Gkjmkcm64DVR0aCitDED9UsxASTpk7nx5jNovBngBd
	 w+ugOrPCjR/A9N4IwDAREwCJ79nWDveWrn02/qsVevLKz5B7cUPSOWuh4ZvBxqwHjUoMK
	 r6LEMQcSMGijo04naX5srhYWN2MpQr4+XD8/rgtqKyy7dAVpwbE2Ux9FqcpU5rt+1HUMS
	 On97tqxpSEBFnD8wl1JwA+x1nkOuW8/bUamodod5uxyM/dWmf26A4E9h2VQ42aOlysau/
	 1RDwWconxvXM3UYoqLxZCMuc7FdRvaC+HPEdrzO15l8vVTYkaz4cwMTS+49flcEIysQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ToGY+TgmRzuEIyAtrK0g9hkZh1SCnMhYd3MGqF0uVLk=;
	b=IWl0czCz818N5VxTFq03sxynvf5NkN92Q10Db5NEdErW14DDwOcjO+ZynqyyzkK5fpOY
	 WqMDh8oMkQ3lI6v5zF/nlE/7OcRhg5xgIHXPA2aRoOb04xys5v5LNok2r+9oFZVe4PoPc
	 DAOnOH8tYL12ZSPhYGead0XKLhLg1gN7lq0ahUHSzKYqTqHUihln6dF55n9AwPNiGa+do
	 kB+K75LJSQKa45YWx3k+0o1xENiqBvOGGkqEYdtXvnC7eKyYidORORP2appeVK1L2bDiY
	 5fE6lGkKrPJApaauN4EXOyen7edwY2TpswTHITDDByxZWioNZHQTa1baFTfmNz56IXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnTCAWvJ;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F37B606A338
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F37B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnTCAWvJ
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf1681so5922138c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370571; x=1798975371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ToGY+TgmRzuEIyAtrK0g9hkZh1SCnMhYd3MGqF0uVLk=;
        b=cnTCAWvJcY8QCLUGXjIUtVU0SYsvg5yISVaWDcw7UTJBtAZshtbt1Y66HuuV2RCiAF
         C7E8PcSknBMLTqn+vrrILVbx/WGigcLFxJ6kAPaY+M/E0q1kXcHFLY6Z6Uq46lTA49OT
         2az1499TeJ30dRYnz+wyt5Cn6bdWwbnRVl4dbEQDCZpJRMVrcmw5PnALJHTrpFgY/sTC
         W6ihHVUqKGZFa1GQwoezsEfVsghGzDi3H0lUanv8CGskD3mIW5wcd6bbfNqUZOR+i1bp
         DwbgMoTNLa5OquJGkCRyb2pLzC7nnhL19A07s33VRYmL2hnj/S5xPHIdmRXnbqhCMYpk
         SZZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370571; x=1798975371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ToGY+TgmRzuEIyAtrK0g9hkZh1SCnMhYd3MGqF0uVLk=;
        b=FW2HsWb8lEmtMGARlsU7gr1YpG9oib46E8qEAIKwp0C3n0QKDD+FnPOMEPTjL0xNED
         swtDc9ihgcwjXlw26HGGNX2fhRaxzA//SM4VBjMSh+tiHE0t19zqUQvjqnu1IC25/wBq
         W7m+cqrrCmEiJbEhsw8B1NciO3Qh6VyFi4aijp8ekP5rd35Hj8LV4OxtacEV+w6/dTos
         evjlsW4uiGNO23ETyQKylwoMoECantyC3keIrvixC3h2c3ZW6jNz8GmfKlvSSVFYsPO1
         ZntZmg8UYK+1qA4/J3KxLnFanDr2gjy+PaeH7XfKuWXO/K7OpeuUBNR7OgAeKA8wG6BN
         J0Gw==
X-Forwarded-Encrypted: i=1; AL+hErGhm85TKlb9I7WVkE4ERoeD6+7ae+5fltx7m7CKBptEVI8KBH2y+Wu8yecEmL2wyR7EEcsjxbDtnbzA+n0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+0QeomrG3vqGVJ+Ly3xEahJgAsiY6S224chgAC5mOlAHYl4nd
	0d7ukzcueKFVqW8A5ZGwAVNEHn6FETLNIw5bRMaVM6G6Ok3z64Fe59uO
X-Gm-Gg: AZFdTZfdV5cbHP4F9Cthj04WWkbSl2vZJ2BuhUYJv5AIQQFBp+e66rarg5pd8P86LYV
	tuASxFgt3fKQ9oYCYv8JgfAn4WDdl9qnZLknR/Z+DHGM5uRyCpd/mHB4utGYtrJHQetmQrdIxoV
	1EQUS4f3959s/mTaEPetQ8SJ+kcbmKN9D04eSgY/vHTSs9AV2fAlNM9NNoamPZ4FyFYdJOOsdTR
	G2II6nPSF8uWdBvw52aBvAwefyVuZozow0mIePNEhA7v3iebV6n3qPLzPPkOnntQuaeFSqKHNqs
	H9/sQNmJFlvfS008YjqBcG405ZeXZcnqk5+PrJnsuQ1fzdAKZ5BcgIP8/I1MAMeMM6mK+beVvzO
	6Cu2cVaLU2QJ09cZMsFNZ5ZEvndgvxt+6bdBOg3ksuUi+8v64X5U3lYzgvqbGme6vhsLrXEF/C6
	8YRhWeYVkRdlZ9MqINDty4CwkIyMoSuFr3y4xZPMYNLKt41FisvhnAmMSHX7kQI5BVEHFNSW5CE
	nbrRdZASBjhJnuHZpoLA3mrL6NZpgVMIn1n0ylx54IEDg905DxPT+VzC8rijHI1jRtsXb7AtfJI
	ZoqeMjr1Du+hewftsJRft0C1/FUTqrO6qG571wW6/d0FjOkqoL+9+ec5W9PxL4A=
X-Received: by 2002:a05:7022:29c:10b0:1b7:721e:ebd0 with SMTP id a92af1059eb24-1c9b8f0d56dmr15607153c88.16.1798370571270;
        Sun, 27 Dec 2026 03:22:51 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:50 -0800 (PST)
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
Subject: [PATCH v9 08/10] crypto: acomp - Add trivial segmentation wrapper
Date: Sun, 27 Dec 2026 03:22:23 -0800
Message-Id: <20261227112225.32140-9-kanchanapsridhar2026@gmail.com>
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
 include/crypto/acompress.h          | 18 +++++++-
 include/crypto/internal/acompress.h |  4 +-
 include/linux/crypto.h              |  2 +-
 4 files changed, 83 insertions(+), 8 deletions(-)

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
index 6462fc46f4ec..0eaffe6dd066 100644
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
@@ -575,6 +576,19 @@ static inline void acomp_request_set_dst_folio(struct acomp_req *req,
  *
  * Function invokes the asynchronous compress operation
  *
+ * Important notes about @req->unit_size and @req->dst contract:
+ *
+ * 1) When @req->unit_size != 0, every destination SG entry covering
+ *    @req->slen must back a buffer of at least @req->unit_size bytes.
+ *
+ * 2) crypto_acomp_compress() owns the sg->length for each SG list "sg" in
+ *    @req->dst:
+ *    - Initializing sg->length to @req->unit_size on entry, and
+ *    - Writing per-unit output lengths or negative errnos to sg->length on
+ *      completion of compression.
+ *    - If crypto_acomp_compress() errors out before calling compression, it
+ *      can leave the sg->length-s unchanged and return a negative errno.
+ *
  * @req:	asynchronous compress request
  *
  * Return:	zero on success; error code in case of error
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
index f06441c8310d..9150c39416f4 100644
--- a/include/linux/crypto.h
+++ b/include/linux/crypto.h
@@ -491,7 +491,7 @@ static inline bool crypto_tfm_is_async(struct crypto_tfm *tfm)
 	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_ASYNC;
 }
 
-static inline bool crypto_req_on_stack(struct crypto_async_request *req)
+static __always_inline bool crypto_req_on_stack(struct crypto_async_request *req)
 {
 	return req->flags & CRYPTO_TFM_REQ_ON_STACK;
 }
-- 
2.39.5

