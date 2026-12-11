Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017750;
	b=ylw1eCxi9gicRRvkKQO0MfRQRgYsnjAtUwm7kHkrWTt3Lbt91B8qcfEmjBsWPRcS7ju0
	 0X8uVShPdG59x7WdsjuDgn0HaUMbw9I8DnaoaKcSNgTcBP//d2MS+L66mnyJ8sIL/eve0
	 9e9CvP46aTLroOq1iKnidDlTYmLJdISgfCEqjn70ZdCcxXJeiz9zxMapXkwXcbc6acYIR
	 Uf5YzDkfPxflChUsHI6LLlFqR3X5Wie8f8ee9xk6rw6SKs3cSCSYzO9Duc+OUlgyX+XE3
	 Bvxvi0+ysDSwf4GDgjrtbsS8aYhM0veWqiMMYm2h6JVvNQ6I7mpHJUwI/jfFDgzFE7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017750;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/ZFDSOw9G6sMvw/CJG6trzwJpCQmfBz2C/dCI8yMedo=;
	b=PKPiCiCbJukWlfhh7r8J7Tr8ISYyvVmUv27sRVVjMr39D3npnziAhPkWXD2u5ABeUIC9
	 5KrswsOs/m/8NSoC2Hz2cwni0CUHT1kCE53ry41glNZuRUt1xFqW4+607Gb800AZlXkXL
	 hPSCai8p5lZDQgfkxmCri7VGSz3onGbDg/aoPoOXRFJnMqfevYnaoYwuuD3Yp0V2bgRoc
	 xN32DRZPzAFvqHhYSs5rbjgPfRgaSL+cXMQiSjYbMkVYpfqSEc2Dc34pKaxTHj4lJr15s
	 2YtUxyTxB41+uRU/WJCls9e+6NQeBcbSeM6z3DDRh55mDAJWbxnnJqWEHkEY+GiO02A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=f1NeRuHU;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02606606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02606606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=f1NeRuHU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797017747; x=1797276947;
	bh=/ZFDSOw9G6sMvw/CJG6trzwJpCQmfBz2C/dCI8yMedo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=f1NeRuHUM6vPYSW+UZZ9HP9wXKomXTTtx+bkzwkPcjqzpDej10cuOfM4LDmbHj0PF
	 sXySnI5SquZ8R38PMhxLFYDZoJreVNkmS/Tp++SPaOPZKJGiZOSG16flXvEBmXfObQ
	 Q0vdzNJ4Epz83C6qC2L5cNv3/D8fUJ7P5GdfCC2E49iIuMinu06cDuPZSWoFJYzhrF
	 V4F44K4G44nASizERSNgYUQgqIiCnz8PU0UtYXKGCAt58MW//m/TPCuRIuNqcRJl6a
	 8wMa6hmxx5jMmQ5W3ntgR2bbaRze5LRc2WevCkM1kRv74gTxwqf3m6K/7BOxwYWhZC
	 VnTqxXFjSkBvg==
Date: Fri, 11 Dec 2026 19:35:38 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Giovanni Cabiddu <giovanni.cabiddu@intel.com>, Zhiqi Song <songzhiqi1@huawei.com>, Longfang Liu <liulongfang@huawei.com>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/3] crypto: share and use the DH public key range check
Message-ID: <20261211193512.1450839-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 01ffe5a79fa9cdde9c2a40b653b7b4e5786681e3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

This regroups three previously-independent patches into one series,
per Herbert's request on the QAT thread so Sashiko (and everyone
else) can review them together: patches 2 and 3 both depend on the
helper patch 1 adds.

1/3 adds a shared SP800-56A rev3 5.6.2.3.2 range check,
    crypto_dh_pubkey_in_range(), in crypto/dh_helper.c, instead of
    QAT and HPRE each carrying a byte-for-byte identical private
    copy.

2/3 is the QAT missing-DH-validation fix (previously posted alone as
    v1-v3), now calling the shared helper from 1/3 instead of its own
    copy of the comparison.

3/3 is the HPRE missing-DH/ECDH-validation fix (previously posted
    alone as v1-v4), with its DH half now calling the shared helper
    from 1/3 the same way; the ECDH half (ecc_is_pubkey_valid_partial())
    is unchanged.

v7: each patch's own notes list what changed.

v6: each patch's own notes list what changed, all found by Sashiko's
automated review.

v5: resent with a consistent version number across all three patches,
per Giovanni's request.

Ryan Prinz (3):
  crypto: dh - add shared DH public key range check
  crypto: qat - fix missing DH public key validation
  crypto: hisilicon/hpre - fix missing DH/ECDH public key validation

 crypto/dh_helper.c                                  | 62 ++++++++++++
 drivers/crypto/hisilicon/hpre/hpre_crypto.c         | 110 ++++++++++++++++=
+++
 drivers/crypto/intel/qat/qat_common/qat_asym_algs.c | 8 ++
 include/crypto/dh.h                                 | 15 +++
 4 files changed, 195 insertions(+)

