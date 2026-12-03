Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290417;
	b=OgV+rp1RaNE0oR3bHixrXRvLHp6mwD/IGqw5NIwGsEdm/xZM36dxt1ajLeaPlPvHgA2J
	 iXWZc2Js4E1j3nUU0j9+ZvmCmDLCrTXtatxB8hgFCtyLIJJMXO7K5LahqpJkMnyUdNU0P
	 Ga5Vq7jOUP14CaoYAbMQSExlP12RGj8F+z2oG/Qj5EMOPVLm59rZjfvwaRmRPSvLVgjv5
	 zAvoAIZ8hXtqvCLN8P+LCfUnm/bXd8S7+q4YBQb3WCbIt6nlWeUbXthaVXGOla9Qu5RQr
	 TQq+xkw6dkUy68cAh7htIq02PBAWebkBLA9Rec9kZ+B20FdaaJcWmYMZkgMc7dLi8Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290417;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=gTPAIUZ4Wil5yICDBeLfQsMIZa2TrKJPIH5ySiffKSE=;
	b=KUE02h5HJkBMcHGsfcYSN+XlGmaMtCVv2gQYLb+r373s3TO8FRRUOnQ8DjEZKn1idgOt
	 NtOQ1NBcb8HNK8s2r54NnBTU1p+pM3jMQX326Ti+8kUCdc8ywKGw1mPTN3eVnnzrVgabQ
	 Pp/G9bIvycKXlecco5c5vQmlzrLtwn0hy7mCFyffTwZtdutNGjINULR0AE0+xljmk/Tp0
	 9VRrhB6J6QBzIYJ9HTK579odjANHai2m0f9sE5LwF1MNiNhhorXuFDo9FnSLV77t6ww7X
	 E4u/gVd9NzkVAZ2/uFlMPRW+ji0h5RsF/h73TCQDFM3StUXu6sq/A7ONM1Wi+XuEXgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="cHv/vUaA";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060CC606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060CC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cHv/vUaA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796290417;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gTPAIUZ4Wil5yICDBeLfQsMIZa2TrKJPIH5ySiffKSE=;
	b=cHv/vUaADHkDvGbJM1vPS5gW8/q44FABQUuaK41nC+wlwnzMnY6KYxIy8BlBxKzp4nxNOK
	x9uG90tS06uDV5ZacIvVvCAVNs9PEbcc7UeLI0MGp3zAYKjBzcGd0YQnCbGZvaqUsaUX2m
	/IF7LRHwUh+JkuAl9iZgy+bKXKzMRZs=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-658-M0ULFcI9MomZJwWQ6h2skQ-1; Thu,
 3 Dec 2026 09:33:32 +0000
X-MC-Unique: M0ULFcI9MomZJwWQ6h2skQ-1
X-Mimecast-MFC-AGG-ID: M0ULFcI9MomZJwWQ6h2skQ_1796290411
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C37B1191DADD;
	Thu,  3 Dec 2026 09:33:30 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C657EB89;
	Thu,  3 Dec 2026 09:33:28 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Biggers <ebiggers@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 4/4] crypto: fips - Add back the lost key length check to the hmac(sha512) algorithm
Date: Thu,  3 Dec 2026 10:33:16 +0100
Message-ID: <20261203093316.97847-5-thuth@redhat.com>
In-Reply-To: <20261203093316.97847-1-thuth@redhat.com>
References: <20261203093316.97847-1-thuth@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

The generic code in hmac_setkey() in crypto/hmac.c rejects keys with
less than 112 bits in FIPS-compliance mode. However, this check got
lost when the hmac(sha384) and hmac(sha512) algorithms were implemented
via the crypto library. Let's restore the same behavior from kernel v6.16
and earlier by adding the key length check to the crypto/sha512.c file,
too.

Cc: stable@vger.kernel.org # 6.19+, see https://lore.kernel.org/all/20261201202148.GA501764@google.com/
Fixes: 469acaa12502e ("crypto: sha512 - Replace sha512_generic with wrapper around SHA-512 library")
Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 crypto/sha512.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/crypto/sha512.c b/crypto/sha512.c
index d320fe53913fa..4551f4bd31830 100644
--- a/crypto/sha512.c
+++ b/crypto/sha512.c
@@ -9,6 +9,7 @@
  */
 #include <crypto/internal/hash.h>
 #include <crypto/sha2.h>
+#include <linux/fips.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 
@@ -193,6 +194,9 @@ static int crypto_sha512_import_core(struct shash_desc *desc, const void *in)
 static int crypto_hmac_sha384_setkey(struct crypto_shash *tfm,
 				     const u8 *raw_key, unsigned int keylen)
 {
+	if (fips_hmac_keylen_disallowed(keylen))
+		return -EINVAL;
+
 	hmac_sha384_preparekey(HMAC_SHA384_KEY(tfm), raw_key, keylen);
 	return 0;
 }
@@ -260,6 +264,9 @@ static int crypto_hmac_sha384_import_core(struct shash_desc *desc,
 static int crypto_hmac_sha512_setkey(struct crypto_shash *tfm,
 				     const u8 *raw_key, unsigned int keylen)
 {
+	if (fips_hmac_keylen_disallowed(keylen))
+		return -EINVAL;
+
 	hmac_sha512_preparekey(HMAC_SHA512_KEY(tfm), raw_key, keylen);
 	return 0;
 }
-- 
2.56.1

