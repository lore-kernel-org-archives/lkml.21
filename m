Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324156;
	b=dhX7C7dHHgTods2oFjupREYeWbiWA5dsj/QmCO2jd95a9VTXtLwMLrRURrhmsmKjP1ns
	 mtWDiau8sPgJNx+yBH6+5f2L+WS9NYC90SIJIGEwWTrlvVX/qBhj9j6axuQnc8wkI0F/N
	 HMl8QsyX2Wd3tDffDZqw93j3OnouutTsnt/Ojssp0bAhCBaWfU5RKw7qpmiIVd2TRU60B
	 HmegiTG11vLozKaU6TxIN/Ln2y9Lv01png2b4s736NX56+J4+6PmmJD6gwKk9l71LbwJw
	 kz3HYRGyjtva7t72903KstZmpT/nXSI+7//QX6ovDlXxz1lwxA2dKwvBG1CD5uHEwRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GiYDn3sZYTSDSyZ6fno0T03d18bZeGAdlLOj2WaFdYQ=;
	b=XD9tCMuHajoI6oa1gLSTRAjYYQZ2jHEQcE+2BgYg5n9xn5u8JDUibJI4A/yD9b/WKaVT
	 Lj7/1qQPLM2aao06cjTyML8gS1MfacowT2MPyambXwlEyCXChWBPQTgVdngkmSGNTyJep
	 NB5Qr71lCAF6Ocn1Fq2ufVtF6BQu68g3vSnhG7MGEb5n85nCL4xoA0IfWYh7VNei469Vi
	 WM9nDkjc0Iyuq+3fJKbd+gnRVYfOeSVukok8Nx3nyB2lr9uRVqAfnj2xUc0L8wt6GlVoe
	 VjcLbb6uYeMXBLSw94h4OuQfha9sIhjtJJF6dAJ7h75KgrXqEWydSw8Uqq4sRlwXCfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+aUrcJt;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5963C606A68D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5963C606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+aUrcJt
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a43c0b706so551115eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324155; x=1797928955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GiYDn3sZYTSDSyZ6fno0T03d18bZeGAdlLOj2WaFdYQ=;
        b=i+aUrcJtgPxTWgMnnQdECaKOa2VewXvECJeiYk2Ef6c3qTjQlI2d0VIUhkVYP16vxv
         EwfmT4RMpFW85G/cxPlNzWtpiKezehtQzNcPign+ywdI58cA/VSqV04w6dP5Mwh3fNb/
         o8eqJOptBOYzdT7MqlO/gYk1m6jl+mPGJagCgm2N1cbiD9DFxfErXgmbQ0q0CZo7oGD+
         cnLZW5F8TBZmlhl1UnZiHL7SY98w5er88tCVKbwBFLRxfZ3TXSDivzs8wpIPD7yJkHLw
         C60jRqf45z6Y8SeRlrsgRjiUggnuj3k7cFO5VOQmUhXfb4wxBEdnwNrnB0/MZXK567ui
         fJvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324155; x=1797928955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GiYDn3sZYTSDSyZ6fno0T03d18bZeGAdlLOj2WaFdYQ=;
        b=jql6r5abv4deAbbLuqGNfTSTkTnwhDkRFrEi1bjHzy3Hro94NHyowC0x/nMhx45H73
         4BM2YPzL4uVo2LeGFr1YXFh80+2GvEhTPYgPbSFRxQGibsu4ge64z9CSbDeu7RNjNelG
         Dm/TtX4obPv0lKkWwuC6swyY8i6PWeb1mlvRn2K56zgP7+GNN+sGs5EX33mE7vWhWc3d
         YO75vUr4tX3L1JA//b8SNePY1ptiP0m9ZUNa0Mf9MdNRZQnRFVS624jy2MSfI5PUY0/K
         SFupeNyQeSHt0fR6Z2cK8v6+IjOtuPXHdTZceHyBQuNApQh8FQPiZkArBXgRqHfTT1ij
         vq5A==
X-Forwarded-Encrypted: i=1; AL+hErHj9ZQPJjLADwiefZic31ePtWtU4a65hxHJcDo0UqXKJ+XpjxMmiTcsUA5ylbmOrdy5BQy1byjgxDfhlrc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RVRf0Jp+iLFHUts6EjK6Toe3HTw7etz3pe0jASZOmDSUhRS87
	x0n7sWdspv+QrZvyL7DPNDArhG5B4nBEdqE5OxKBZtLQA+BN+ha0oKK0
X-Gm-Gg: AZFdTZcTo/XIxaiHBCAGzU1Snz77G4flI30j/qgu0orSUwaANhLSPgSCrK1H1gT2NsW
	nJep6efJ7p9NgQ+Vm59dHRAH0L3aRUvJ0BZL+nsZsmvFZ6rDXiENwoF8Kfa5d6e69WMZEcY4iU4
	skIKYp7D2NW72xVXNENFU6VOyGX+ifsTxwKHxEV8F9saLWjWtAP3u48TdUNIapQK8aJorJI5LLY
	GNnO8iOKuOw0QdK2m52wmZ7vtIMqMNJQeAXkXyRtQm3LLEUyvqmTgHvjNeNcqgHnGtYCYwu0ewx
	+lPMPhDnwIv8sKoFe05INhHZEXNUY6Zm8OE3dMGPjnYfq7xZZYtyRtzrMw9nIHlrxNLxqwC7nXB
	8luFmwEgFiVvqfrmEsP54rRjZ5v0OPhTdaGcx+RhzMIYvVDcs01EOroYuzVniS03+lQ7V8PaTT6
	Hs4hVVyKgXLQ4eQ4gQNmO6pK6MqyvzhveCpwhfnLLC7Vm8ejMxMp4M7/ozMmznDiRRWips9OYtw
	hCxWH50Rzdrivfw7BhlsX7CvYPWPmWcJkLovu40hC1Z72wI7lTJTRww/nDCiKWdZJBA4jJdumxR
	IX9xE4Fh9iPTfOygPhfCdygI5zQPPrsg0bS1QNp2/g==
X-Received: by 2002:a05:7300:6da8:b0:386:b26b:d67a with SMTP id 5a478bee46e88-389fc90ad5dmr9707516eec.12.1797324155387;
        Tue, 15 Dec 2026 00:42:35 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:34 -0800 (PST)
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
Subject: [PATCH v7 09/10] crypto: acomp - Add API to get a compression algorithm's batch-size
Date: Tue, 15 Dec 2026 00:42:15 -0800
Message-Id: <20261215084216.426-10-kanchanapsridhar2026@gmail.com>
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
index 48826c4f7e18..4dba59098f40 100644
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

