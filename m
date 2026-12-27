Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370574;
	b=Kro+Wodce3zLU0VHaxpKC75gj6gxCPIzJdB40FRDYe0r4hfCQWvkwnw0p5acWqKb4t1t
	 WT9yf1KkOLcjxtYswx2PFdxXvHXKCYgg3mpDHRNgs3nqdEWFkc9130/OQOahkpxzedyTF
	 H7SsWkAX0FguwoybslxYEqNAZ9PmEVZ+RxhUCsxF1pGbCsyituOi4rR8aJX2OoeU/zmp8
	 kIXSivnvQEjM8Z321NAXSO3/NKPkh0DYGZUf8DwoD9MvLHiPcP4pGHbel5bpkgG+Pzg04
	 dH1MG/VYAqeSa/gL5HZD+gRY56fF8P534AgyI05tPwncDGp4hIZeZF8WAD+iA3lDDqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hXZL9q87JBeEBWzxpYsR0EQsG1s5Y6YU4HNjLRPE+fE=;
	b=NlvcUx6rE1LG0ObsIZ1KERBTRmovgM2Em/BiGMqAjLD64uipP/OC1EO0qPqeYM6xRD/N
	 dht7TVnW8IsUVlBpXcWgZZJKL1asvxeeTpRIk1id6Zkgl9C+WX+5DVZyStIfaJTzvUxxp
	 DTwcSGB3tENgW6plDqbqHmlz8d923kMahJCchgEmlK+8vBVbzaBJNP5w5plMUEjPV5pgl
	 kpPUTKbI4Xs9cPhXUu2Yqgc2eMFXlNX6q4fo3BtUA6xmkAyxRVzg6RZhvLpW8l7QJJ4T3
	 KsvkqRKwvSNBhwwHQg7aJZZKTcWsZ3SQf0CfwADQLZ34DoEBPevGXKuH0wZcYaVYSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olPMoH8u;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33C7606A680
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33C7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olPMoH8u
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a456f1491so189523eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370573; x=1798975373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hXZL9q87JBeEBWzxpYsR0EQsG1s5Y6YU4HNjLRPE+fE=;
        b=olPMoH8uof02ifaqOI8S0COTjUeJ+Hw9cyv50ugA3p32k93QlEsN9PtnXzVkq3ywmG
         qC3qIchhV0xtCDm7hIuDO3+MW4JdP/kyVOTjBWZe6GENLreYZcKHRwA77b30aDps2XzZ
         4SYN4xBX3jy9UJrI7G0ucHgPRQhRpOSa2C4Cu92fudwXoreq0u82qI8n8i8A45lReFoo
         y10kjddmJDKyGhkZPz5X1lgwrEnWG9aiWwTm5d06ENbWnM7Sh2+U8+p3872Ldyat+NkF
         Hp5TSYtndUdTtjfURqYoctNDl4l7egONHLns4GK/4hqDKXy04KjTk7K1pvi4Rw7nexQp
         vWYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370573; x=1798975373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hXZL9q87JBeEBWzxpYsR0EQsG1s5Y6YU4HNjLRPE+fE=;
        b=TLe6pXP2BARdtdbxogFCqjNoY0woSmI5BqH5sc6BTKydF1tGr2PAOXEIQhYQjr6Gf+
         S+F5ippmxil8KkfbO7yoEuPi2zplect9HP4p2foLzegMD9KsLoNJdo5ZLEdpPIiKrb0/
         Nxd4Iqfe8VSuz12GrHnHloJEB4bbtwCuLYJrVWznPPWdhzWKcr5Kz3DKigha0lVA+/4F
         WtJs7JANZNpePNh3IxChuJK2jbMAig02i4NR/4NA+eOCZf0loGSbC5rlE9KbJykcGWcr
         aLRlyDLMPCQGBISuGVVefvIRZ4VmFqav6+LGa8jRJhbwg77yXpDWrq2PHRCHx7PWtHy5
         PIJg==
X-Forwarded-Encrypted: i=1; AL+hErHoBK+mNZERnyHyKIxx2Hos9tkuIu6x+4WC8I8VMJQzUjcp+WoYmbONXSWlAOzbrrz6Gwd7ErigUcFEvoY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJI0cHqVCPyUZ/CoQcxFSfOax+eveC0mGggN0ETdSTFDg6uCU7
	q0hhBD2yRa9TD7AltJPjsiGgCDW2oN6yQH2sip+S5SzHyWltWQzwYrzTg+nWDg==
X-Gm-Gg: AZFdTZdcPLh5f9bldHdt5VXE7z1qT4VO0Um6IjbaSj1dXzRMj6Za0UldaRHg46GAk76
	htKYZjIG2aPnzE4ZQhtE5JVirmNgM4qSwmoh++dDuRR2MfAYD2/k6N/bv72vp3t4tOfV1n82px4
	xCWNwOl/zQfrk8NGzXCVXNxlWCJQTQilGTA9oESwxEdd1J888L1tWWz8yup+EBDfSSXfRiYe9LH
	R24gF94xg6LqK6JGJQX3X52nLx4/daO1ukti4V9ZunqjDpGXrIpkYPPjMsnp+6PqSejItvRJ7YU
	7ay0uGTsROuONwY8jKoXYEOoqUmpBE4KNjvKUb6I9yb2JxrLHqKRpxKUBya0aIbYat7pRWg1FiB
	+wyZ8kP5qBEv5gRyjXM27JUTNdQZgjEoUYoeyOLJwVEdhppIhZAOQHZiB8CwFxFZ+LhtwPWXXoO
	EN+R3vh7IoUuh8o1ks9uTKQFXAiIqe5+OslodCwSu32yFD62H5AVL0ANJCoCQ1u28+mNBJs/tte
	grGNUyPCXiU4l0uupM0AfxarJitUNatpWO9NRZcVUxsSOHNS4xUivU/QUoLOGk68GAh581qGp2u
	EqbKy0CCQkCcaM4x8wDJ4KtZPdp9ik4emE26pYr1BYUfojQfPWgZeZZtUMZuxo0=
X-Received: by 2002:a05:7300:dc05:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38b18206227mr25358988eec.8.1798370572822;
        Sun, 27 Dec 2026 03:22:52 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:52 -0800 (PST)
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
Subject: [PATCH v9 09/10] crypto: acomp - Add API to get a compression algorithm's batch-size
Date: Sun, 27 Dec 2026 03:22:24 -0800
Message-Id: <20261227112225.32140-10-kanchanapsridhar2026@gmail.com>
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

This commit adds a @batch_size data member to struct acomp_alg.

An acomp_alg compression algorithm that supports batching of
compressions must register segmentation support and provide a
@batch_size greater than 1, representing the maximum batch-size that the
compressor supports, so that kernel users of crypto_acomp, such as
zswap, can allocate resources for submitting multiple compress jobs that
can be batched, and invoke batching of compressions.

The new crypto_acomp_batch_size() API queries the crypto_acomp's
acomp_alg for the batch-size. If the acomp_alg has registered a
@batch_size greater than 1, this is returned. If not, a default of "1"
is returned.

zswap can invoke crypto_acomp_batch_size() to query the maximum number
of requests that can be batch compressed. Based on this, zswap
can use the minimum of any zswap-specific upper limits for batch-size
and the compressor's max @batch_size, to allocate batching resources.

This enables zswap to compress multiple pages as a batch to improve
swapout performance and memory savings.

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 crypto/acompress.c                  | 14 ++++++++++++++
 include/crypto/acompress.h          | 12 ++++++++++++
 include/crypto/internal/acompress.h |  3 +++
 3 files changed, 29 insertions(+)

diff --git a/crypto/acompress.c b/crypto/acompress.c
index 738e7fcdc955..a471ef782507 100644
--- a/crypto/acompress.c
+++ b/crypto/acompress.c
@@ -360,6 +360,20 @@ int crypto_acomp_decompress(struct acomp_req *req)
 }
 EXPORT_SYMBOL_GPL(crypto_acomp_decompress);
 
+unsigned int crypto_acomp_batch_size(struct crypto_acomp *tfm)
+{
+	if (crypto_acomp_req_seg(tfm) &&
+	    crypto_comp_alg_common(tfm)->base.cra_type == &crypto_acomp_type) {
+		struct acomp_alg *alg = crypto_acomp_alg(tfm);
+
+		if (alg->batch_size > 1)
+			return alg->batch_size;
+	}
+
+	return 1;
+}
+EXPORT_SYMBOL_GPL(crypto_acomp_batch_size);
+
 void comp_prepare_alg(struct comp_alg_common *alg)
 {
 	struct crypto_alg *base = &alg->base;
diff --git a/include/crypto/acompress.h b/include/crypto/acompress.h
index 0eaffe6dd066..bfbc38de0ce5 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -606,6 +606,18 @@ int crypto_acomp_compress(struct acomp_req *req);
  */
 int crypto_acomp_decompress(struct acomp_req *req);
 
+/**
+ * crypto_acomp_batch_size() -- Get the algorithm's batch size
+ *
+ * Function returns the algorithm's batch size for batching operations
+ *
+ * @tfm:	ACOMPRESS tfm handle allocated with crypto_alloc_acomp()
+ *
+ * Return:	@tfm's acomp_alg's @batch_size, if it has defined a
+ *		@batch_size greater than 1; else return 1.
+ */
+unsigned int crypto_acomp_batch_size(struct crypto_acomp *tfm);
+
 static inline struct acomp_req *acomp_request_on_stack_init(
 	char *buf, struct crypto_acomp *tfm)
 {
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index cb1da5e8dc6a..b75060ab09df 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -28,6 +28,8 @@
  *
  * @compress:	Function performs a compress operation
  * @decompress:	Function performs a de-compress operation
+ * @batch_size:	Maximum batch-size for batching compress/decompress
+ *		operations.
  * @init:	Initialize the cryptographic transformation object.
  *		This function is used to initialize the cryptographic
  *		transformation object. This function is called only once at
@@ -47,6 +49,7 @@
 struct acomp_alg {
 	int (*compress)(struct acomp_req *req);
 	int (*decompress)(struct acomp_req *req);
+	unsigned int batch_size;
 	int (*init)(struct crypto_acomp *tfm);
 	void (*exit)(struct crypto_acomp *tfm);
 
-- 
2.39.5

