Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150856;
	b=NTOjIvZdBXkkjH2AtJ+IZbBPtrGsUjnnO18AvNMwKE89oQdWffFopjWx56kD82nhZBTr
	 CCtNMD1dX6JMiTc6wOgiq00jyFBzhpb3FGnAqrAo6nvsBIHiohdOhV7xlX4aLSiRjYhVP
	 X+11SDaq2buGLRUZ6PXINQOjAa7UIk/713Lg6ZlwhmvNV5jm1xfEula4tb3dxbb6HykGh
	 6A7xbAqpxCg94mbQX/PBtfq+q1xLwoXelQoHEjJe27l6SBgoj9Hmq7fWbkjpo8Kak44fK
	 U4G1/5rgmSjosk8KQuqvGadLbUMsRyiGpe2DQY3O+BvXLwHT3uQGHRJ14xClLyhlnxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150856;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=PjpECdt38lNU131p2A4wrxk2QyDB9r3kk67rOtWhZRA=;
	b=WRW9VNmQHojWZwFXjzr7dJCE3BzKQ8Oz7dM9iZDUPxeMNeF5/IaD604hEgd3zvY4n2pM
	 h4i6ALV3T8OXdfWOVQpFbUGwA/AbmKLCRnaT+RotBYFDb+T66yORFHBOWzdPCewsEhh+n
	 5Nknry74ZO8pVBjO+cN4owujRhQoq7+XPn5RRNy7x2U8kmarWNOLqzxJ+5W42p/dPuM+0
	 Kv3bRzstNrxrjRHC5a4DQQ1AuYjym1liGTbQTm7HS2Y2MyrjKpW8ZPBJ9AA/aUqDL4rfV
	 PcFALs9CISfgXGT7TwL+tOr6ldlhn29CZOiCq1v9t8WUGe3A9acwvRosnqQo35B3f6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QUTTsiWD;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9504E606A33D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9504E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QUTTsiWD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796150855;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PjpECdt38lNU131p2A4wrxk2QyDB9r3kk67rOtWhZRA=;
	b=QUTTsiWDkqpXnvj5Nj/jZlAAENeuQrqXGzGtXO4PN3T6zRI1CLEENm1bfVvrMqYS99xnmO
	8zXFfX0NDUpt0xZweHQ9GCFAmvLsSpHkU7P5RrKVsNv8OyzlUrsIHH+7yKUBe24HLOfME7
	CmiNLXGSzjnH0ZcDdZQUg4Ttj15fq5I=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-114-cPpcIbNRNTKWyiJehok_BQ-1; Tue,
 1 Dec 2026 18:47:32 +0000
X-MC-Unique: cPpcIbNRNTKWyiJehok_BQ-1
X-Mimecast-MFC-AGG-ID: cPpcIbNRNTKWyiJehok_BQ_1796150851
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B073C1977318;
	Tue,  1 Dec 2026 18:47:30 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D486D1955E72;
	Tue,  1 Dec 2026 18:47:28 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Biggers <ebiggers@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] crypto: Add back the lost FIPS key length check to the hmac(sha1) algorithm
Date: Tue,  1 Dec 2026 19:47:20 +0100
Message-ID: <20261201184722.887139-3-thuth@redhat.com>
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
check got lost when the hmac(sha1) algorithm was implemented via
libcrypto. Thus add the key length check to the crypto/sha1.c file, too,
to be compliant again with the FIPS requirements.

Fixes: 8bc79ab67d78e ("crypto: sha1 - Wrap library and add HMAC support")
Signed-off-by: Thomas Huth <thuth@redhat.com>
---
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

