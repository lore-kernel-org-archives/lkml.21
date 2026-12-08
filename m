Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711847;
	b=eLmAGjizOGAiQXUtu3cIO67VjsRfcUmWUABm15R6KSF/lMeirix/duOAWUqdEf77MvwK
	 YvE3fA/ANLmidN9xK8IZq316P0T9K+3OqmjKxbLGSdvfzNH8zXtbkhYfcNaZ44vdF9+B7
	 ctfyTgdct4D7oNyKf55P33rKlPBtSGnLQiChbedYnYqB8WIifMqqR7tZle10tGQclqtDo
	 NhgnIwAyKaAoHbFG+8DyM4KfSGdwU7nnK7as81xPkcp9o5zWIVhINIeiAaWV58l9ewEjj
	 z87auM1tb6NSJx1GnuTmzxZsbhGjGQh+nD6dwWqJAsj+zlsnErwI7sycVzSBDoP4/xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JS7D5yyA8GbRcRm0h3kxxLBlY1AZJV4WZuiKVe6/ZXA=;
	b=I2Wv9LKcyx5ifetdKc/Vh7IliXsfbItGcXAELd7R9MFg1ghIGyhmLeNmtS7Ze9dCnBxC
	 2AUCx1K17PVFGHofpImoKZ+YEQJeRdkR9QXvmJS4zlyqlhHnyeWaUgf/ZXrOKhsSqfnr3
	 Dps32i9atzMAmO2zefc86y7+XloSIDS1p8gQiScu3IA8owlN1YbEIHW6brlXNCw1HIXcK
	 w/6WHTseaPSueuNrVWvPUaYb4hbeNyLb7qehGH4PlHgWlwFCEeLZM+Zu55rAf5I2n8cO3
	 K9iMlqjWutgYgx7EP8ukSSD1c/RIlDrP81WU4qRXMk4QM/YYQ0+YQ8EpgAswlplexHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6hexbJg;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F641606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F641606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6hexbJg
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386d1859e1cso571069eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711846; x=1797316646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JS7D5yyA8GbRcRm0h3kxxLBlY1AZJV4WZuiKVe6/ZXA=;
        b=B6hexbJg26/6z3J7WA+6XW/Ceu3RATSWnH1hJwZaEurIr+Q4FWil5nU2bgUjK8fzia
         lUYFpz1anVu/g4GIeapBLjMxPy9Z2McsiwKXtyXJjKM9D3xotOiloJGyC1wjgT9/mX0p
         lHqz6oIjyP6yo7Dt+GMzxQRnnCIxRYdFBnx0d7Frz0hTx05UXevtR6VVb3kYOt/QYTZI
         lSKxkZhxyWtQ1ColWaZl6w9N4vpLLBvl11ms/xviqxSczvV1afThiK9SOslcQQ23Ip4u
         NsHBs8iW6cka2iw7rgNJUrgkCmwkIFvNGKKWdCYK74osfCYyMJZ0pMWXtNSOJAc5pLqI
         UgsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711846; x=1797316646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JS7D5yyA8GbRcRm0h3kxxLBlY1AZJV4WZuiKVe6/ZXA=;
        b=YMwoEkZ2JHZuQKNe62d90bCSoe3BMJ6BaUD/d30v7GmJSvVq7GNWpKkBjKghOGlkvL
         ObJvdXv7CfaqeUiSS3WOMQeB5hpNcxOhYnc/473gAePakUG1RIV5kOGsToAc4nUgArdO
         HHJHEaXW74Etla8YfNZ+YE2qDPemN3I4ZtwyP2BnlmAXAkXnoe3+CPF7r4Zh1Umshxys
         iXJTTzOe/8UulfgLbqi68+NOV4Sl/+f94mVA0eDcIxRDC8SI/vg9e1Zk0QGgHuXu8tNJ
         ebOiTFMvgwOufx1INGdBD0iDuBTxrpEJ6+ENsBYHCtj5Zd7ARVkzOIgwVLJnw9x7v78E
         Dssg==
X-Forwarded-Encrypted: i=1; AL+hErG9cft+pCxFsKozN4d173PTMsK+TEulFyQzwlyhqxjxtBW0tnu9QpGcJIvHRepErwbb2GQ1PlyvzLt72bc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHF82rATy6F8xbuCilIWleSTEpC8RLRAKKtZABaUrKOOJsbuHz
	IhzJrlMEuVfWuwjeCM9sCZ4ff3fcwycBIEZ1tiWGRFtpmRtxIxe0SXOl
X-Gm-Gg: AZFdTZca6FMbfbHdEe8KXnI0uFLGisd6RTVmaj+IRI6KRCehkCh4siloQ8SEvZ7a/pI
	Y0P07GL7KH3HEcdsmN35gADHRwX+wf1II6hnrLRYPVnxcDqi+7Hmjzuqqff8P3RVcBlOR3uC0td
	6bGe23J0bLqob3e9H8rfevuPedVjSeJgged/Fd68/RMRO492bNV+RQ/WIFPEYulBxHfpZkuYIx9
	HRlrTuETRZu5//fYDylai1p2dorS1KWAXpDrN/DPx7hklZkzpQnlOofAX68vZX/74f/6g+Q1U7n
	9OK+PF4hrTVsipbBeNel2XDgnxDWlaao6gG5zWUWSbhmZNcE55QTzkj75NIo9aJGYfic4Ja7fkU
	Xjt/DcVbG1wA3XYt0ehq1IhKaJOCSI2LsQ3plps1pozEchPQYn0fuacJ5tPjafTLPYlWrYU9beO
	uQiyuAdLbNm9Ah6Fhb47KZ86DLsDZxTmnvqyxsNPTzFtAXP9yW5ekbFqGddJbX+zR/j8qxK8rfn
	Vdx7U4iDYli8fCE9+4NIbY+9Sk3fYPvQZ55kXWA2LwvIcNGAOspWGiMup+3pdMyJszPaAJp07Xm
	jMa8sHPuf0obO+WTNQNiUj/ChD8ygAcqwje2wUFlacWBFz7v6tVRBDqfJqMTytQ=
X-Received: by 2002:a05:693c:42d1:b0:382:75b5:e77 with SMTP id 5a478bee46e88-389ac08c5c9mr1678949eec.25.1796711845228;
        Mon, 07 Dec 2026 22:37:25 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:24 -0800 (PST)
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
Subject: [PATCH v6 4/8] crypto: acomp - Add API to get a compression algorithm's batch-size
Date: Mon,  7 Dec 2026 22:37:10 -0800
Message-Id: <20261208063714.20814-5-kanchanapsridhar2026@gmail.com>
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

This commit adds a @batch_size data member to struct acomp_alg.

An acomp_alg compression algorithm that supports batching of
compressions and decompressions must register segmentation support and
provide a @batch_size greater than 1, representing the maximum
batch-size that the compressor supports, so that kernel users of
crypto_acomp, such as zswap, can allocate resources for submitting
multiple compress/decompress jobs that can be batched, and invoke
batching of [de]compressions.

The new crypto_acomp_batch_size() API queries the crypto_acomp's
acomp_alg for the batch-size. If the acomp_alg has registered a
@batch_size greater than 1, this is returned. If not, a default of "1"
is returned.

zswap can invoke crypto_acomp_batch_size() to query the maximum number
of requests that can be batch [de]compressed. Based on this, zswap
can use the minimum of any zswap-specific upper limits for batch-size
and the compressor's max @batch_size, to allocate batching resources.

This enables zswap to compress/decompress multiple pages as a batch
to improve swapout/swapin performance and memory savings.

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 crypto/acompress.c                  | 14 ++++++++++++++
 include/crypto/acompress.h          | 12 ++++++++++++
 include/crypto/internal/acompress.h |  3 +++
 3 files changed, 29 insertions(+)

diff --git a/crypto/acompress.c b/crypto/acompress.c
index 3a2bc42b4284..08b7f5361c5a 100644
--- a/crypto/acompress.c
+++ b/crypto/acompress.c
@@ -339,6 +339,20 @@ int crypto_acomp_decompress(struct acomp_req *req)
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
index 0c0d3fc8a9fc..2d4d302d1b3f 100644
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

