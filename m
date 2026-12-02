Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214044;
	b=RA+/vvBG7nMk4vvhgd417/65GtYXaARGApiSRRPnajpaKEl2DI5+uC1W5P9XclFGke0p
	 MvqIDrc9CtN9XjcmQfxXA2IgiHN7wLsUz3ZRl4JmuPqwqpdgeAJFk4472wqVc+Z5qDSn1
	 3kiQ8gei2D4O+uXSzahcbu9ajM19DdwAmD1XurEcPu2BHjuLCSoGMk7b28q44MQT+sWVH
	 Nh9f6V8/rFmAhomVkbcy+/cMbH8hW3PdeOjGKRfwet2O/W5J+QQ6iLwrY4fzVKOoAs2MD
	 4q/V1BjgyImpY4noF0UsaA1FULqT6OMAEmFWiXyYhdUERkwmdsL24vmhBIJ4MOxiR0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9yhMh6eN9PD3SEIxtBSjiXvhZUyDrWWsplbJZjtjTm8=;
	b=jwNFA3mrJYA+E6lEbyURQ01g3PQXQ3eYsJj7lznwCo7iD6tz8tX80hFTuM29BVjb1m6w
	 g/WX1oQF5aRK6gQ0PRKLs9wYfdtFgI1k5OSn6pjIDkWYeqHkuT5EJU/cJLyU6F84zVt2c
	 XHok2I65YwBa1V00GlZjJ78gnet+ZRijGJeR1SD0rmmqHNWz7Fs314ZcDkrOQe4Dc8E2t
	 YLinJx4MD/MFMSBBoCxG19P2ARHwuJqJ7ogP/9Dxr+JHdxHrLARVwLwPB+hW+rq5tWIij
	 CL85gxmGm83svW69ZBF/T90UlOR3YX/kCiDnrE5ylfybFdKBYrdxDow0mHx7pnISwwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=B0AwKyyJ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08348606A683
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08348606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=B0AwKyyJ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so78726215e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796214042; x=1796818842; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9yhMh6eN9PD3SEIxtBSjiXvhZUyDrWWsplbJZjtjTm8=;
        b=B0AwKyyJqbNQMvaYVktaSnwyZW+USLeptipVAzOPC6FQ1162LKj0Xi+PPCHoO2SMwd
         hI26A3z5Exz9rZSTE96t6UtsZ7lHd0QV1HNFDtrFUg+IcVaTIPmLCZZW5X0yKYmsoZsu
         3AobmeJILegUerseZyq//K9JG/xAdN2GIYC6TIz/v4Vv/fqDBjKq409/Qgo+ruDJ2NCf
         Z5I4xf7Ezj3qEz7gsM1ECLF7m4+PKq/chTHYFb3YZoGbdOT690W5dqXjMlsCCmkkwgfh
         sBELCj+IKKKtxz99Zy0kplqrBvRMcESgTiaTU/Ph0DkK7szDKlM8lcVRhP8dxwgDt1HO
         tDJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214042; x=1796818842;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9yhMh6eN9PD3SEIxtBSjiXvhZUyDrWWsplbJZjtjTm8=;
        b=EeC7tmhhIzHglBV5UXhwnXW90chyfyZfVJphAuSy3ZOuyB3tjNUac5ARSA1nvUl3zc
         kqGnX5Rrtrh1r0PmbqSehgCOZuXROW8cQsefYHZWmN296odsyv5i9syMHX31eSmvNrds
         bp14ONk7G/4u+O3NkCet7H9fl9B2jf8QgWx1RtNE7BelFxMR3B+LH9eEY2krXpsEty5J
         ugW5Onb2VUyHexLBFMCsPab9nP7WtyvFmCWfXhzfi/8wUi4jTIJEWszw33uXdzDI45jL
         Ya45Q3j55w8Ks6UaAV5sShBkt1SN/ic013gFNnwqHI+afRAWmKYVYedfie4GYnX6MT6e
         dbKQ==
X-Forwarded-Encrypted: i=1; AL+hErHhAXLSIGP0oFkdKo+LvykSfxxhjW/y7/t5Ikr0g+0IgXBi5t5QtdJFiT6DU2OkNmSd68JztCTi44JhqQ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Mn1mHOFf2chqSmA9MNTiR04LF5Qb5rJzd+8QqE5kRVct4hq50
	QYJCT2XqIQ93S2xj8HSVHcCb/pNkNzXOXHapM0pLmLPba2w4T1k603lu0nEmEf0P+cE=
X-Gm-Gg: AZFdTZd/fVJGlBG//8vha3HAoORzRObsVsXZ+z8NEVgxpaNDWAESYw3Wp011JXGsprq
	9WN0uGu7h+DCtqbLcn0RPPu8pRd94Al5eV8yVCbOa50r/5qMb0cTRBjP2HE2UWKzinb+ct6bPgI
	hbK37FwCwVQvM8twekANqI/KxP0iELLKQQ/LsKHKISizWQEio58G/4ZNLBjUxaNWJcGrwW66vMi
	IE1ZXDK6MFWghCjSyrSO1+ZU9bZm03+S8N2aI6aClJxvAFY9so8PZ7CHVdm//hwSfEsultT9dv5
	ugfCQeBNIxLHOIt67T2RO2VAA2PookZmz5MZjOTcdMb1o4qUkUFXFZpIGrjqRcyB9hLUMBCfibo
	ZyVkcoZrAmp5AUnEq6SCpsy37CN2FXsIViUMSRs9oGii+/i5JnpUhWMtjhIf4x3COVcNGTEuDLo
	TWXKUcxGH/hdhj7iY0s0ICpLWPSPR4r/XG8vffZC99mGFzm3GTlCvpAf2FzvsiLvx/Uwvc+RuW4
	WyJUe+4jF9ozg29UPrGRxTfc/hy8xdFVViqtEBC1VLKLz7zGUdDmI7fTVT3v64lFqzdWCFX2Yzz
	TlCWCGXmNj8l4Ys8aWM=
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr788200685e9.11.1796214042236;
        Wed, 02 Dec 2026 04:20:42 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm889497655e9.9.2026.12.02.04.20.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:20:41 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 15:20:28 +0300
Subject: [PATCH 1/3] lib/digsig: Fix error pointer dereference in
 digsig_verify_rsa()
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
Message-Id: <20261202-digsig_send-v1-1-2797f094dac3@pereq.eu>
References: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
In-Reply-To: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 Nicolai Stange <nicstange@gmail.com>, Mimi Zohar <zohar@us.ibm.com>, 
 Dmitry Kasatkin <dmitry.kasatkin@intel.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-kernel@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

This error path calls mpi_free() with an error pointer which will
crash.  Set the "in" pointer to a NULL instead.

Fixes: 03cdfaad491e ("lib/mpi: mpi_read_from_buffer(): return error code")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 lib/digsig.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/digsig.c b/lib/digsig.c
index 9dd319c12c7d..8ca6af0a8fd4 100644
--- a/lib/digsig.c
+++ b/lib/digsig.c
@@ -131,6 +131,7 @@ static int digsig_verify_rsa(struct key *key,
 	in = mpi_read_from_buffer(sig, &nret);
 	if (IS_ERR(in)) {
 		err = PTR_ERR(in);
+		in = NULL;
 		goto err;
 	}
 

-- 
2.53.0

