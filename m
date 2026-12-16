Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420913;
	b=vVycq5r9DbIMBtQQS+MdUMO2hGj/My7g2EJrnopAYhxuWi1/gMdqlCDJGSu6cer1B2DH
	 fYsmZCtSO8n4FywyDwfewAH6FyL4qSAm2UMwrvYEAI6D2dOXm5CBQVm4A4BKa1YNSCcx8
	 FluSC7nigyq7f9nfjwnjQ6wgmQ1FTKdGxhrrKFz/UJ4Oz5FONewYl08JtSTUBWirl08nr
	 W9RCW5J48gkherltOz+65wzgvDyZJV7V8Z0VOda+Yjy7Cup5yqtVbKQSvnu4P9OK4MJjh
	 Zk84ak1XdQyaYWhERm5VNhTd21lA51yrjrKeoxEgeswFM03mJIGFZ8QntShE1rIbXIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=KvvXv3zqlSnJtcg6ka5Y2plgIswqUVdrc//212pEeU4=;
	b=NBCux1Ukm9IPM2L7505yyoVC/ijUbS8arp09G5dcFZAZWfZ+Iyeh0dCN2J+SMi5kvajN
	 B0iuc0uja8odSHNH0EFyRQhUrnAZC3Z0V1rjhNG2vzz5E88FB8uazAiXCExF0TC6oDCxU
	 bh94GWCBk0zHVgIbu2mj7izrQFJR6Q6l9bQGYbtKw4g3dFbs/O8SlqkJQNAv8Orki8kDn
	 z+7v7PJUJa504lyijKDM4j0aMrC2Fvl5nB0csUvLyrtw0X9IYNPW0wECf5LeqnkuIdrb8
	 ZQ9Z54ajrUFaDbKrAHu4eoFMlssZVIYw6dRJZQ4FDFxwqTFaya7ZRzq+/cAhXirxcvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBhuUpiS;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBD9606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCBD9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBhuUpiS
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0621eec70so16480485ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420912; x=1798025712; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvvXv3zqlSnJtcg6ka5Y2plgIswqUVdrc//212pEeU4=;
        b=TBhuUpiSDb9JgtmS3HHIVfMtdqMW1SXYm7s+CgAolzh/9ygUzolhAGPFDOuXKAMm+8
         thTH1u/bQupM/c56uAnEoshZZZNxqDZXZYtiyYOmyp6PXfgoN61ooCp52xgMAaLSPn9I
         8kePeRqfRREPK1w4/XNvpg9eJbuFWlJqjBawlbCJh552eskhcqDCorbsRY6bjfVZWgMl
         GBdwlWxXvPMf6quAZsitqufHY5fVdpZuGcfaVbED5wKEliQ1mpsf79l0rKhJ62chNAu6
         Pj1N6QY9iy/Hm5QHl+lH+wNJWMKzUMQKxVLLR1OeDvrUtkDqifZ+Ruvcgieswiw9gb9a
         Ml7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420912; x=1798025712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KvvXv3zqlSnJtcg6ka5Y2plgIswqUVdrc//212pEeU4=;
        b=0vapbYTIAmxiTmdrME3KMGtB8mpol8pSqNX9oIPwxmqdfxFq36Ozd8ti2qvjuQpxEO
         Vb5EWzOBBWDfzjCopcnZi1HPcJLMbqvgMY7drIxKse7BAnybkzStS0pmUdhenRFFPbdk
         UoYA2X/DYmfrAkmoAuD7RQW7XGBleNS0107p0eDfSHzy8mSrmsZAYTuXlVCfedmY7Qyt
         yjYnpcdfe+6OJNN9l4PmeXLkSGofbN+MO7AEwcNohw76NYGK1VupbzffJmeotkkauaM4
         evOwfwQoAQHGlaGDQ5eX+hzaFDKA5Q2l2/SoxV7PUmG3/ezIYvNcuOkVtda22ux7Rrve
         1gMA==
X-Forwarded-Encrypted: i=1; AL+hErG7SBBDkE2rCC1lTi65GD8IwIbGarlh+J8aWfDE1E42Pu6srZvxuLVuH0pgwZVq6jhiKISWRnY1unBv988=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeU/ZQneVn6vTiC4hRKicA0oMuw0iPbVahVWZKFJtidROAmmSy
	Xh7c+onwQgd0bL3qB8FQuLL8CiCY/yPTceDUae0pmImie0TB/A1RdzKz
X-Gm-Gg: AZFdTZdRLnwxKV177PLwKEVdESmc3ZehfKYEZ0nklZ9Uq+3US/v4+3jVG+IwJsl37iT
	yR7s/NPyUg/Yig0//7eK9jAErSsIJLa+zydne6P8LjorUUUzVLIyFUkxntuIJuLYE3NOLhF2P78
	lQsmwrixxV/d1Ey9Xa9sYdDMZNZopGnH31O4sloaq4e3o4QxEj07HuJbdi8dJX00iKuforANnyY
	r2VL4bRKGhvrCnvAir7PWp0/9WZIcuvGNz32QLUNsdDYK2lGunsSOyMacPQbyvBu9/1zsLESAo/
	ujY04N/g0bfmQy+pyPszI9VJay8KVcruO1nGRCH0wLcWRFp/Ao8xGqMlC8jJqLFdxD4Fkf7/dLg
	KU6HV7yMgWxo+ECBUyPLNZucjtc8kKWeQpAb9Ilh5ImFKd6xrAT9KAVU9CaecEfKmheOz++oVuc
	Ievydh2kVz8VD5Vxb4AHUbNkPIvaPw3ERQrAhEcM734zxyMT90BJOUGRdn3MP3I5oMiync0qxEb
	pdGSken47w+V6ew0xPnMv4laiZMFR7QnbtdXSTcUyIxXWVObS4ZMqboDz8gRq/6UkeNwrstYbPX
	Ctj9ZygVRvhaSZkbkWljXS2R3MnjL/6ON5JQhWrXluYtYhgze0lKwog=
X-Received: by 2002:a17:902:f78c:b0:2f4:66a0:905e with SMTP id d9443c01a7336-2f51ff5c330mr20788725ad.15.1797420912093;
        Wed, 16 Dec 2026 03:35:12 -0800 (PST)
Received: from [127.0.1.1] ([2001:fb1:d9:ff42:dddf:39c6:d718:98e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm48720735ad.28.2026.12.16.03.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:35:11 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Date: Wed, 16 Dec 2026 18:34:28 +0700
Subject: [PATCH 4/4] crypto: sun8i-ce - enable hmac(sha256) on H6/H616
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-hmac-v1-4-c8228105579b@gmail.com>
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
In-Reply-To: <20261216-hmac-v1-0-c8228105579b@gmail.com>
To: Corentin Labbe <clabbe.montjoie@gmail.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420894; l=6512;
 i=woradorn.laon@gmail.com; s=20261216; h=from:subject:message-id;
 bh=b9+DJTxCbyFkZJcWYoY4PP4c7pmIwffBHQuxT/b+4HQ=;
 b=8MxGBv85PUeQ/Z/5SbvXOHDBcVR9IG+RLEEfuykjsoIP7nT8l5U+fLbF/hv3vHNNkyp7DJCqk
 1uTodA54w1MD2Y1cywejhqXUdwlopTpplR8Tt/n7PZBCkcl4mqhhQ3b
X-Developer-Key: i=woradorn.laon@gmail.com; a=ed25519;
 pk=09CG5tPzKdbxTZ2p/lBj8R4qtV1fkOfvb7kxtXCzPdw=

Add hardware-accelerated hmac(sha256) support for Allwinner H6/H616 Crypto
Engine.

The H6/H616 CE computes HMAC-SHA256 using the same hardware pipeline as
HMAC-SHA256.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c | 47 +++++++++++++++++++----
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 10 ++++-
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h      |  5 ++-
 3 files changed, 53 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
index 41d58982e03f..380a6a2deb34 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
@@ -39,7 +39,7 @@ static const struct ce_variant ce_h3_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -55,7 +55,7 @@ static const struct ce_variant ce_h5_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
+		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -71,7 +71,7 @@ static const struct ce_variant ce_h6_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1, CE_ALG_HMAC_SHA256,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -92,7 +92,7 @@ static const struct ce_variant ce_h616_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1, CE_ALG_HMAC_SHA256,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -115,7 +115,7 @@ static const struct ce_variant ce_a64_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
+		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -131,7 +131,7 @@ static const struct ce_variant ce_d1_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -149,7 +149,7 @@ static const struct ce_variant ce_r40_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
+		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -638,6 +638,39 @@ static struct sun8i_ce_alg_template ce_algs[] = {
 		.do_one_request = sun8i_ce_hash_run,
 	},
 },
+{	.type = CRYPTO_ALG_TYPE_AHASH,
+	.ce_algo_id = CE_ID_HASH_HMAC_SHA256,
+	.alg.hash.base = {
+		.init = sun8i_ce_hash_init,
+		.update = sun8i_ce_hash_update,
+		.final = sun8i_ce_hash_final,
+		.finup = sun8i_ce_hash_finup,
+		.digest = sun8i_ce_hash_digest,
+		.export = sun8i_ce_hash_export,
+		.import = sun8i_ce_hash_import,
+		.init_tfm = sun8i_ce_hash_init_tfm,
+		.exit_tfm = sun8i_ce_hash_exit_tfm,
+		.setkey = sun8i_ce_hmac_setkey,
+		.halg = {
+			.digestsize = SHA256_DIGEST_SIZE,
+			.statesize = sizeof(struct sha256_state),
+			.base = {
+				.cra_name = "hmac(sha256)",
+				.cra_driver_name = "hmac-sha256-sun8i-ce",
+				.cra_priority = 300,
+				.cra_flags = CRYPTO_ALG_TYPE_AHASH |
+					CRYPTO_ALG_ASYNC |
+					CRYPTO_ALG_NEED_FALLBACK,
+				.cra_blocksize = SHA256_BLOCK_SIZE,
+				.cra_ctxsize = sizeof(struct sun8i_ce_hash_tfm_ctx),
+				.cra_module = THIS_MODULE,
+			}
+		}
+	},
+	.alg.hash.op = {
+		.do_one_request = sun8i_ce_hash_run,
+	},
+},
 #endif
 };
 
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
index af1444541088..e9737d7fb9b6 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
@@ -40,11 +40,19 @@ int sun8i_ce_hmac_setkey(struct crypto_ahash *tfm, const u8 *inkey,
 			unsigned int keylen)
 {
 	struct sun8i_ce_hash_tfm_ctx *tfmctx = crypto_ahash_ctx(tfm);
+	struct ahash_alg *alg = __crypto_ahash_alg(tfm->base.__crt_alg);
+	struct sun8i_ce_alg_template *algt;
 	unsigned int bs = crypto_ahash_blocksize(tfm);
 	unsigned int digestsize = crypto_ahash_digestsize(tfm);
 
+	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
+
 	if (keylen > bs) {
-		sha1(inkey, keylen, tfmctx->key);
+		if (algt->ce_algo_id == CE_ID_HASH_HMAC_SHA1)
+			sha1(inkey, keylen, tfmctx->key);
+		else
+			sha256(inkey, keylen, tfmctx->key);
+
 		tfmctx->keylen = digestsize;
 	} else {
 		memcpy(tfmctx->key, inkey, keylen);
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index c438cdb6af71..b8311f24744b 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -58,6 +58,7 @@
 #define CE_ALG_SHA384           20
 #define CE_ALG_SHA512           21
 #define CE_ALG_HMAC_SHA1        22
+#define CE_ALG_HMAC_SHA256      23
 #define CE_ALG_TRNG		48
 #define CE_ALG_TRNG_V2		0x1c
 
@@ -76,7 +77,8 @@
 #define CE_ID_HASH_SHA384	4
 #define CE_ID_HASH_SHA512	5
 #define CE_ID_HASH_HMAC_SHA1	6
-#define CE_ID_HASH_MAX		7
+#define CE_ID_HASH_HMAC_SHA256	7
+#define CE_ID_HASH_MAX		8
 
 #define CE_ID_OP_ECB	0
 #define CE_ID_OP_CBC	1
@@ -384,6 +386,7 @@ static inline bool sun8i_ce_hash_is_hmac(u32 ce_algo_id)
 {
 	switch (ce_algo_id) {
 	case CE_ID_HASH_HMAC_SHA1:
+	case CE_ID_HASH_HMAC_SHA256:
 		return true;
 	default:
 		return false;

-- 
2.53.0

