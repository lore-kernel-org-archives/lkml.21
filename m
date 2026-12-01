Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150865;
	b=Q9i4WsXJNoLr3AfE4wY5qbswmNMT1pA7DMAmY6WcApFd4SexJxbEKO5tN9Grtta3Ob0Q
	 dHicLqS0mMqxMF9VSjnSJbglLsbEmMihn9jWMNs3eMqMgQP1W1LdyklfzaYeLb6HEW1C9
	 qdb1+npehPTb7PMbK04xPMrxJLpJqr6OXpquJtN0Kymg0YyITzFq0fvej9sizb1qp4JC2
	 yGFzt4BsfJ8HSPu0LLXXaqCuCTeynvIS2QXRRKpJgYNzWbJnzTiDzpAyH/fN8NJvl9vRy
	 RVw3AplR4mVa2cZv+VyA35HII1/15AhXlT/nLp3vndv34DiDhZ2Xp2lxcT5z4VBQ5gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150865;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=rvAJSWZBRIpDnrUn21f9q5R1/mJ1G7psaYPQgc68uqs=;
	b=2WKuQhgSx1cHjoSSMT9X56YHr5Ih3aY2vxnpM22kGO2lZWp+vNQI6VZjkUdhJtSH3Kov
	 1dp4nYfJojvAwcobC0mTBfyPIdkNzgGVEK8NACqX4dY3NxNA/HPA1ejNngUXOobokFFVy
	 vbDe7aAKLWf/ExlS8f6m6SDSMQ4wX5SYsRz1oEBvvUR5Oq7trFj9qf2QuVpWYlshxep2J
	 kxFPElPPN0KQYHVHdX8cf5MVJIpssFKTCdxmFkltWc330d1IRzC5NKL1a6BqUo7nj1zyf
	 jjSCzToKaIHlHqUdeOs+4w30MHfcMXE2jgDUYYrRs9smqKwmPotgpkDwBxoZaOCb/3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EQr70Bt5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD023606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD023606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EQr70Bt5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796150864;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rvAJSWZBRIpDnrUn21f9q5R1/mJ1G7psaYPQgc68uqs=;
	b=EQr70Bt5WYnRIQr47LpS13bgcxiJTSISOjAhMvW3QRNzUVIXydFvC1i7USSO2r81LS9DVq
	fwxxSkkxOu++wZRB1a1Tpq+mDwc+o8KHyayzLpSzmm/GoTzcTEbJRsSJB9u51ZbX+Bcx1B
	WKF+PeI2+nw67fC4i5RHqsbs3KigsvA=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-440-Bv7dV_wxPue6R4yaRlUsUg-1; Tue,
 1 Dec 2026 18:47:36 +0000
X-MC-Unique: Bv7dV_wxPue6R4yaRlUsUg-1
X-Mimecast-MFC-AGG-ID: Bv7dV_wxPue6R4yaRlUsUg_1796150855
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 50B4919775A1;
	Tue,  1 Dec 2026 18:47:35 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9D7801955E72;
	Tue,  1 Dec 2026 18:47:33 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Biggers <ebiggers@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] crypto: Add back the lost FIPS key length check to the hmac(sha512) algorithm
Date: Tue,  1 Dec 2026 19:47:22 +0100
Message-ID: <20261201184722.887139-5-thuth@redhat.com>
In-Reply-To: <20261201184722.887139-1-thuth@redhat.com>
References: <20261201184722.887139-1-thuth@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

The generic code in hmac_setkey() in crypto/hmac.c correctly rejects
keys with less than 112 bits in FIPS-compliance mode. However, this
check got lost when the hmac(sha512) algorithm was implemented via
libcrypto. Thus add the key length check to the crypto/sh512.c file,
too, to be compliant again with the FIPS requirements.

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

