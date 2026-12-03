Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337132;
	b=SXXcy6UBB2YXuwyI7MA0PQBQcTt2tdNAoJqNIM1rLjSQ9dfh28dPUku4GbpK0k8B+N/D
	 kuIuKU09ZqyxfUz60/W5mgoIulqnVgW/pt7QdDKl4h76YqyZKP4w1dVyd+HI2CPTT9gv1
	 Vwu6zhZRama1XYd+2XLnO+tSFuqNNca/M8XTFW/o9qIxmcn3Zma983ZXEpIeMsFyGhs0a
	 xvi8GFqexXXafjWHrb0PkvcCmGfZAj4pGMYLPNzTM6cKU9qhG7uer3lFNesZIsnuvya7x
	 IAjrCf468G60x2LsTn4G3UGYnCsxipN4qR1j4RITI/z8tdvLmChX4xk7KaUSKBfixiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337132;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=DXeJh8gmI3xlXg0vTHyGh1qaZInrqs3wjutNkMx7fOY=;
	b=QR4peWqthSe23KXo68EXdHAW/jtrgKllnCpkaKNuc8IEqH3jmZFJL2TQYRaSI7NAfows
	 hdhzthf0Fe03r7O/ASP732Bkijko/DmrtZSZmNJNTsbl0y+/0vT/swDfslpQr9tblQUOp
	 oDjLpS1rlGbqCJblm8GKb7JF/lO0fHV+CFYsFA3c8/Xl7Goomh3aVn6MOqX1eWvqebHDk
	 kzb2ELWnMJcPGz5gVCdc5p0mSi/qZ9TaAiLslk7XHtw3OEsmDjIH9g9SeXBKp0565mmfp
	 ZT4htIr8ntckTq0Sx1A5x1RjHvMSKSB5oI1TdiD5Xu+paTel7h1V5omtZ7AYKwjUOyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DI49ohL+;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EAE606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36EAE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DI49ohL+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796337131;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=DXeJh8gmI3xlXg0vTHyGh1qaZInrqs3wjutNkMx7fOY=;
	b=DI49ohL+ywKxm2HW9Kif3MmCDlsFOuGwSvtrBsvpUMElrvomy/ucyIzuiQlWGJr8sfvNFd
	/YcQ7CizdV27JEzzpty2WM7lu//jxh/vDrlQVhZcdDzAD2nHnfLsRzju8X2TR8fq03ERFx
	QIPOHZ2giq7new76/nVxi3Kz46MyRiQ=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-224-MB2L59aeN42Cn_gC7zI9rw-1; Thu,
 3 Dec 2026 22:32:08 +0000
X-MC-Unique: MB2L59aeN42Cn_gC7zI9rw-1
X-Mimecast-MFC-AGG-ID: MB2L59aeN42Cn_gC7zI9rw_1796337126
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 3D36E18FDFCF;
	Thu,  3 Dec 2026 22:32:06 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 326583002D13;
	Thu,  3 Dec 2026 22:32:04 +0000 (UTC)
From: Bruno Meneguele <bmeneg@redhat.com>
To: linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	ebiggers@google.com,
	Bruno Meneguele <bmeneg@redhat.com>,
	stable@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH v2] crypto: algapi - add REQ_VIRT to shash/scomp type check
Date: Thu,  3 Dec 2026 19:31:49 -0300
Message-ID: <20261203223149.71733-1-bmeneg@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

Since commit 9d7a0ab1c753 ("crypto: ahash - Handle partial blocks in API"),
crypto_ahash_init_tfm() allocates a fallback for every async driver by setting
the CRYPTO_ALG_REQ_VIRT flag in both type and mask.

However, templates like cmac, xcbc and cbcmac validates the request with:

  crypto_check_attr_type(tb, CRYPTO_ALG_TYPE_SHASH, &mask)

which compares the whole flag word, including the previously set
CRYPTO_ALG_REQ_VIRT flag, and fails with -EINVAL in the current code because
REQ_VIRT flag is missing from 'type' during comparison.

The error propagates to crypto_ahash_init_tfm(), even before a driver's own init
runs, causing the driver to fail on its self-test.  For instance, on NVIDIA
Tegra:

  alg: hash: failed to allocate transform for tegra-se-cmac: -22
  alg: self-tests for cmac(aes) using tegra-se-cmac failed (rc=-22)

Considering shash and scomp algorithms always carry CRYPTO_ALG_REQ_VIRT, add the
flag to the type for those two directly, so the check validates every template.

Fixes: 9d7a0ab1c753 ("crypto: ahash - Handle partial blocks in API")
Cc: stable@vger.kernel.org
Suggested-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>
---
v2: moved fix into crypto_check_attr_type() instead of each shash template
v1: https://lore.kernel.org/all/20261203210119.42352-1-bmeneg@redhat.com/

 crypto/algapi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/crypto/algapi.c b/crypto/algapi.c
index a6839e2a20f3..343e989a5a08 100644
--- a/crypto/algapi.c
+++ b/crypto/algapi.c
@@ -916,6 +916,10 @@ int crypto_check_attr_type(struct rtattr **tb, u32 type, u32 *mask_ret)
 	if (IS_ERR(algt))
 		return PTR_ERR(algt);

+	/* shash and scomp algs always set REQ_VIRT */
+	if (type == CRYPTO_ALG_TYPE_SHASH || type == CRYPTO_ALG_TYPE_SCOMPRESS)
+		type |= CRYPTO_ALG_REQ_VIRT;
+
 	if ((algt->type ^ type) & algt->mask)
 		return -EINVAL;

--
2.55.0

