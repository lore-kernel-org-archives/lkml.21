Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835390;
	b=pWOWI8B0lYVHMKXSm9P1V2IyDQyj8geqBuZYiArGPqpraCzjcWOGiGaQCjHpTOSQTtMP
	 Ds/kzyQM0CMZqsQilO9HPP1wzC7V8Gg5eG6QZqbod3wmG1IpUsuDYifbb08FtAUXeTDML
	 QNjCrO4zzqDwEoae6iXKXKd9EpWjmfZtO7du5Bp35BbRuUnkfll1P0dP85JKTSCq4R37w
	 d3TLdrRmByfohBA0R5L94CnR/BH3NeTamjHFfSYwuBGTpqPBQWBnaqSlMn3W9CNvekyCo
	 iczoS/66xClKGFvrV8nU2De7i9Rdtiq71Ryxk0ypAc1cqf0aILm6ZQ30K0eFaPKzSQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SDEoWiTJavwjzhLyZQjp2DXGx3slf1R47Bgq4MfachY=;
	b=hYGRp5Tt7cPVpWoQDSYSlVsv1C1Mns8ngjoqvZom2uL7yvcyqcCRFRfnoGvZHIq3DuJg
	 t7NclxnsVSaBl2Qpo7FtOe2d5ibbQA3PLvhsbKlh9y9FAZu0acHVdg3Mj2z+kQRFCSRhY
	 /6FwZ4ZCfLrEQ7WMBv7kIc8+Ohi04ldXFEzSy1akTnFxGadmuX3NNjp7oUumaFXxlVTVo
	 J+gmeHSWwxX064yNHcNQYaGDqRy989d70lbyI9GIAGYjdcT4G/6jxbzo4vwsL8Pt2AYGA
	 zEADBFnihK+k7Qji0NShj3b57p54IAnIXSGiMcKnhwYgsu6CLsvOGEkpllqezasDqkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBSm0Gow;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E45E606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E45E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBSm0Gow
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso6967195eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835388; x=1798440188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDEoWiTJavwjzhLyZQjp2DXGx3slf1R47Bgq4MfachY=;
        b=vBSm0GowwVZHGFbZl4ugDNpoTqxqWeIqT9GXJIyFLaNKqOS8xqGYzWYEqLIzGC35o3
         XchEqhlXAX+5mDdVWMrGQCZmX7fG1QCrThkBRco+HgDzu0s0baZuel3W+BnbrItUZ+0H
         xw89JjS3IKxOHYWNyL4enzapw6x4wJDw1vKnaLfyjTKcqmqfxr2A+IjMxZl90XDrcktC
         kHIk2bxBJkMC1XFaFJnsbqNaeNNoAOFnm6B4HbSynGgATUd93Uv5+MlUO8NluzKEOtOG
         u+/kum6pIvD3fqf8cyuSpT6ubXAmu38eHu/KHUQzm970aiaPiVJybT55cpT+UpE/th/t
         S4Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835388; x=1798440188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDEoWiTJavwjzhLyZQjp2DXGx3slf1R47Bgq4MfachY=;
        b=ybZFmRyrNsIuUsAnH0zmDKK8HndVwd7WBR/svHJu+hnrTOTHOuUG2oTPaT0FiWhfbZ
         BJZlo8FoyQjGmu2rXhNv3raav45urQyzc/ubIlNrjFJ9Mpq5j3Q5KvyvDCQ+FVVHlsgR
         LIBl176vSkh6eUQ7DXpTQ+enwzcGmU3V0WCxoFKMn1tuX/STPkBMs0twW2MABTUA36ob
         o6KO++6s1lv93RC+5sERUZfzs7O5epyYnt0JTsxSYYDOtgz3DMHCgNGKQ0G4Vdr76E6f
         7mvt8FZEzs4uLIY3fDuoaUYIKse4nZRjabIc1iBvbtd2IMXO9nNOgH5BLJp2IPLFKqXU
         6d+A==
X-Forwarded-Encrypted: i=1; AL+hErHRiI5gUYbq6J2Q/MYUZS9nFCsxKgCNOBBcRVfxf16FisFidVnJ4lIuAUGt0k/2aP2xtxaWKoPo3tY5BK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCXNudf/nm7JWPY+WewsPbpi4CIvn4OSSnlRyyvZ9yKcCcKNbg
	AxFkdfcIPm0ubxJqqt1B2isMD+AanNIEp16w0mf1JMMq/t/HZIrPsmO7
X-Gm-Gg: AZFdTZexWZaeBBRsXOYQO4F+cPkjPHcYDDD8I6/nIXgKWta9ZjhP6x0CE5pd8RYW7ih
	gcRc8QlPrntJe3/hppP0NmRSbL9StJwQSiRazb4qlEsuSb4m56F2CpIIT68rg6S1mdbbFxhhrho
	6frk7RDPaDtHhvlIPOSSUGjxAbztIYA7I3b+zARjD18x/7EFegvK7GRavY89yhRYDQyp19wWjJU
	Bu5J44cX8WvNk6lYW7TT/D8cWBfUdXtCNTm0tHULi2g7Zyv9IqG2gd+bnjaB3zYEIOp/2deyK4H
	PSoEXxkNUnSNuo+IQhmwHsZ8SU4ksfHo1Ca2NT1VJ25C14PRBticdeCuLFx/zjoryqLyC95zvJA
	s/DSYmVvm1ulhEhpBSNaLZH+r49YebvsfhKE9+OOXkbHaRu1Fc452fwjEtrStqr6bI7WW5+pohS
	3JFCVOv1n2RPa119xa19b/ZyD83IQV7e27LMZGro/tlYIimX9TZzdbmXcsVepohK37twtjz0ZOv
	Lm1B9bDeslTOJWRs8QlBkBFFyYP0vTujLssuZnSR9+8t43p4dM0gd+8Z/bP6yP/oz8gtgvh4iAZ
	h0lHSL4qUVs2Jfd1kin9apTHtOBfKdXRDFCNZasLK/OwyuJnB6H8beMSfB1/NEU=
X-Received: by 2002:a05:7300:4307:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38ac0ac7606mr2668163eec.19.1797835388095;
        Sun, 20 Dec 2026 22:43:08 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:43:07 -0800 (PST)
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
Subject: [PATCH v8 09/10] crypto: acomp - Add API to get a compression algorithm's batch-size
Date: Sun, 20 Dec 2026 22:42:37 -0800
Message-Id: <20261221064238.7333-10-kanchanapsridhar2026@gmail.com>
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
index 93fa02ce818b..3ce4704dc879 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -593,6 +593,18 @@ int crypto_acomp_compress(struct acomp_req *req);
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

