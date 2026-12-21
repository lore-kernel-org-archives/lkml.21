Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835386;
	b=lXXbedoxB3ouc2zi8zw4R2rZXhTWXxXZmBnu4k4aop0OV9y6+4roB0ABO5e5vvg2nGb4
	 lqU9klHxKrPoDhQV0tEWvC212f+0Pk9//JK7pNDcU8kD9dqoErVaI5gXTHsXHl5O9KB/a
	 hqNPiXGzyZ1DPf6H8zqoWmx+GRbRXutqOrI56ciQ3pFlPtMLAMqeLdBKuOL8qwBXOlZha
	 rvPeAi2X7I9O10tr1bpLCOvAMM+wK0BIDlQSSArWO5raGEukDOSMaKGV7LMsGags9LM6J
	 zGKDoe91WDjwjkZL3fNA5fbclp7yJbQMyoVTHsPFkHhh5GCiZmocZQv9HY5rd8mVk6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YllvwzsPZ2WfY4KsETvWoTpXyFmrTkKbYfGlwhrdpnw=;
	b=hE53kQ8g8oWLE8Keurgm0qjKUdrRpdSRQJ2dA/n8yxNBE0uo2k4ECKhpQf8+U0oNoMkI
	 xAI8bdPtDiStUbUh0IziCJYguhClM+8BQpQjr3K6ZCvtFRdDgtsNYB53fmrIBkLKH82pM
	 +mHLbBqL9HDShPwqQd1eabmua50uvtlXbG4VD4n+DpING339a3KvRBTT3HihBGu751QtR
	 T0FekNXqbb8JOKLG9ZUd/cdt/7baEiza1pUMsjFuDZm2j/4+rWkuhekk8Kx0Nv9UqpwNE
	 uVVkCcsojpjTdqxzhIR3ErBGWi0oDhLoplmynP37g3ANc44qia8tMNrJDeoPzYrDW7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqQfqEUE;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3E8606A680
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A3E8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqQfqEUE
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab5b0184aso2267426eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835385; x=1798440185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YllvwzsPZ2WfY4KsETvWoTpXyFmrTkKbYfGlwhrdpnw=;
        b=ZqQfqEUEVMmINHQZD4mZklMwi0fkQra6TtD4p3sPvL2ln0LDtRjgqdQ4QxXSfRZ7ow
         aCkM7u+9SnAAgjsjgaKZEpRbUhePjwdKxbrBoaUkq/hDJedALxAyIZom6TIym1qhuuUA
         8AV+pMhmuL/HFsSUXv99PxzmNAk9RBnwOnL3Lbssp1Y6bnAv8Gsf2m9yWuvUeK2i7B/f
         vXmcpPRKpDvsucjYiJzK8FtSq/wucOLg0anzV3wMmXjvNBCx40HyyQ6n7vMloIQ7P7qj
         AGMpt+fAvG5ufAcHzJ9OReUy0Bvnzwk85wYqCop3siUCdqwbZQECCfjZw2n1kQvW41Fd
         uvLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835385; x=1798440185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YllvwzsPZ2WfY4KsETvWoTpXyFmrTkKbYfGlwhrdpnw=;
        b=jhLrbhAKZt7Lc3SVjnj61067VzanR2rSZyoOaScc/cE40bEyd7MmckZlYsEEWTzyhb
         zhK4F5XgWtD7pWUgZ9cZ2J1C2ANSDnMq5lBOoLGZuRrtM6Dlpj4xxu8DDgohgVVPanf8
         04pqLHkApFHFX4cAe2ZnGNUv1nXV/ot5AkdEEnSCghlHqpU0P20oauHVbLHZYfhw0zXn
         eCtU8CUg2bvsDMOCyi9ZG9EtjRLeE7oImFya5sQ6AsC/b3RlL35BRP0urLmgrMR/jTzo
         xRqFcCV/vxQ9maGwk+syf8IFyxv9XVv04JSRp/wcjIhJ70RiUlSfbqCvV1O9HpQS4yAz
         r0Sg==
X-Forwarded-Encrypted: i=1; AL+hErFo+QhhwKUX5Mmy2nvsGPb2FQVnEu/HVEuVx4UbBJpD9dW3DMeExJ1gHP9Cc1AniTlju/wVEZkR/9ke+OY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWN9e3cxz8rL++n3j35x5xQ9/1bGp7dVcJTrZwfOEhlXVUZCHw
	5RRIu2N8wzy7sFeCuf76QRuLisPTOdSu4HCam27YYByoMRIRE/mmgrMd
X-Gm-Gg: AZFdTZdIya7RkewkUGPeT6KR08UKluzuyM8kw5teRu06hm6ZKluXqKBPlGMQ0ZnI3g0
	kjDRs1DJt0tLfbWEnYt8ERkhXkwp4oEmV7R+WIlDgP1/bBKWg8K+nn/FDgvSe0ow0Y3M4czgWkP
	3GRIBai/K6a5sPNW07h93J7nfhevSX1m3NXE57kDY1a4Soyo1nwPZimU6t2BHVhMJXBQRMAVKY9
	X6sjy5KM8ehFXhJ0jy0P3P3m0mSBKUyyn9DIVoLnkUkkloQ+XJVtdM+IeeegDv6hKbGL5t5F5Q6
	r9I4TNynby52U98ieHSud5SJ9PLwmmhcErjQymkdX204c33307KcsDUGabDsTSXPz56wVa+EC9p
	bQjB+5flIkDtLyYd7WptXjCCbBA7VF430Jka6EHFTZCQt6DrpF7WOxa7y7/rnPQ4Ikpsqcj+uf0
	IDJptXXJmhF0MmDksAQ+wH/DXdceQSSBJRvCFew9f6YfyJ0Ry04VcgaaVpDRC7zxOKKKaK6fdqI
	p17m+cIDhLB8zopjdlS6gZitj1+/KsMx48mSPd98D//NLC+4aKGbvq8ix7HWDcW5Lgmq8D+0ReC
	XNqYAd07LjtV64voODoA8FoeFgb2yE8B0Rw6bxGvIXmaCos+bbmAc/QZK6ctLJM=
X-Received: by 2002:a05:7300:6da8:b0:38a:cc6b:bba4 with SMTP id 5a478bee46e88-38acc6bbd10mr115621eec.26.1797835385330;
        Sun, 20 Dec 2026 22:43:05 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:43:04 -0800 (PST)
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
Subject: [PATCH v8 07/10] crypto: acomp - Add bit to indicate segmentation support
Date: Sun, 20 Dec 2026 22:42:35 -0800
Message-Id: <20261221064238.7333-8-kanchanapsridhar2026@gmail.com>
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

This patch adds segmentation support for compression.

Add a bit to the crypto_alg flags to indicate support for segmentation.
Also add a helper for acomp to test whether a given tfm supports
segmentation.

Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/crypto/algapi.h             | 5 +++++
 include/crypto/internal/acompress.h | 5 +++++
 include/linux/crypto.h              | 3 +++
 3 files changed, 13 insertions(+)

diff --git a/include/crypto/algapi.h b/include/crypto/algapi.h
index 05deea9dac5e..7d406cfe5751 100644
--- a/include/crypto/algapi.h
+++ b/include/crypto/algapi.h
@@ -280,6 +280,11 @@ static inline bool crypto_tfm_req_virt(struct crypto_tfm *tfm)
 	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_REQ_VIRT;
 }
 
+static inline bool crypto_tfm_req_seg(struct crypto_tfm *tfm)
+{
+	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_REQ_SEG;
+}
+
 static inline u32 crypto_request_flags(struct crypto_async_request *req)
 {
 	return req->flags & ~CRYPTO_TFM_REQ_ON_STACK;
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index c50697b7052f..3020b670ce00 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -189,6 +189,11 @@ static inline bool crypto_acomp_req_virt(struct crypto_acomp *tfm)
 	return crypto_tfm_req_virt(&tfm->base);
 }
 
+static inline bool crypto_acomp_req_seg(struct crypto_acomp *tfm)
+{
+	return crypto_tfm_req_seg(&tfm->base);
+}
+
 void crypto_acomp_free_streams(struct crypto_acomp_streams *s);
 int crypto_acomp_alloc_streams(struct crypto_acomp_streams *s);
 
diff --git a/include/linux/crypto.h b/include/linux/crypto.h
index b7c97f1c47c9..78c699ac3f82 100644
--- a/include/linux/crypto.h
+++ b/include/linux/crypto.h
@@ -139,6 +139,9 @@
 /* Set if the algorithm cannot have a fallback (e.g., phmac). */
 #define CRYPTO_ALG_NO_FALLBACK		0x00080000
 
+/* Set if the algorithm supports segmentation. */
+#define CRYPTO_ALG_REQ_SEG		0x00100000
+
 /* The high bits 0xff000000 are reserved for type-specific flags. */
 
 /*
-- 
2.39.5

