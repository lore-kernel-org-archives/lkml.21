Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290409;
	b=pVpw0bilo2XnxyI9UMKjegckXSQ0S60zQluG6B97QLcUH3Nm6uKrhroSbJKBGIHnMHna
	 tfHdl7m8bsk2agI1VlBWlEjs9/uz/RD9bwImLKmNI/RmZPphvaDejTrC1JVD3nosnX2xU
	 cLJVsEDWccJPgc+tHaeFZdzHDkNBsGnrUJ1bebBzTJ4Li8MVW8Q0rYWzLlDh8a87sOUo8
	 GY5PTDzGDxk3NGCsdOTDhPSZMBGhX59J68ORvAO2QUm4yvVAp/UH9kOd65geF9U7iANKK
	 /Vxp2GbJIv4mDtBz/3M1BaELBP0CPMI75uaTPwUSWTCXtl192BpbCW5dKSFCXlz5dEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290409;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=M+GprWI8MpnOgUVKMspIgkhA7z1edp4wU/MpZ9GCenk=;
	b=hOJpwhbcwI0P4SPDhD7tN89LpLosA/rkDFJ9BHZWV5T1wDsF8hr0vRs2GKJFuzDHg21g
	 vWHjoWVgQXWZExE3BxrSMEcr8gWcPK8TmdTDyYQABQZKnH47/FeMPUQtMiWxUWc9lCTFG
	 nbEewt5Lku7vu7N3A25CUKocfK+bq0QDMWU0MvLSvserKIeM1X4b+p2Q0aoT2mSIJrQUP
	 hVllwu+EXvqKdp2Fs+mdoQv6/eYQUsf6cqZybmoOS6u+t7d4zcCv5IG1IEhdUtEVGpiJk
	 fHKLRMqHJsOIyrNCA8xU2pMEBDf9cCpOpP/LG2Ww+tt3grt/773/6eEcx6lkDQK+FCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fbSL7LI4;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E021606A687
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E021606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fbSL7LI4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796290409;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=M+GprWI8MpnOgUVKMspIgkhA7z1edp4wU/MpZ9GCenk=;
	b=fbSL7LI4wsJw87v8OctQ20ifNaFYHLsw+YX+e6jpRgcbH+Pin0Ap9uLS9C755w9B1HE2ST
	7LJs8elhggNuLK6bhqaa674m4IQEx9uDrgqLMC3ZPxOqlvHkvRyztEIYYr8Y72o11gDSh1
	wJzpDCNBa2OgaKSexZ3xtcDFrD333K8=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-515-ghjegNwbOeSBgZdB9OmBUQ-1; Thu,
 3 Dec 2026 09:33:26 +0000
X-MC-Unique: ghjegNwbOeSBgZdB9OmBUQ-1
X-Mimecast-MFC-AGG-ID: ghjegNwbOeSBgZdB9OmBUQ_1796290405
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 174E61955D4F;
	Thu,  3 Dec 2026 09:33:25 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id DB041B89;
	Thu,  3 Dec 2026 09:33:22 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Biggers <ebiggers@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] crypto: fips - Add back the lost key length check to the hmac(sha1) algorithm
Date: Thu,  3 Dec 2026 10:33:14 +0100
Message-ID: <20261203093316.97847-3-thuth@redhat.com>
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
lost when the hmac(sha1) algorithm was implemented via the crypto
library. Let's restore the same behavior from kernel v6.16 and earlier
by adding the key length check to the crypto/sha1.c file, too.

Cc: stable@vger.kernel.org # 6.19+, see https://lore.kernel.org/all/20261201202148.GA501764@google.com/
Fixes: 8bc79ab67d78e ("crypto: sha1 - Wrap library and add HMAC support")
Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 Note: Please don't backport this patch to any kernel before 6.19, see:
 https://lore.kernel.org/linux-crypto/20261201202148.GA501764@google.com/

 crypto/sha1.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/crypto/sha1.c b/crypto/sha1.c
index 4fbf61cf03709..83eb405f011f0 100644
--- a/crypto/sha1.c
+++ b/crypto/sha1.c
@@ -9,6 +9,7 @@
  */
 #include <crypto/internal/hash.h>
 #include <crypto/sha1.h>
+#include <linux/fips.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 
@@ -122,6 +123,9 @@ static int crypto_sha1_import_core(struct shash_desc *desc, const void *in)
 static int crypto_hmac_sha1_setkey(struct crypto_shash *tfm,
 				   const u8 *raw_key, unsigned int keylen)
 {
+	if (fips_hmac_keylen_disallowed(keylen))
+		return -EINVAL;
+
 	hmac_sha1_preparekey(HMAC_SHA1_KEY(tfm), raw_key, keylen);
 	return 0;
 }
-- 
2.56.1

