Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214047;
	b=eNvHEb8Pjg+rnGLaVGcmImzyi0UKlf9HnbJaVP9o337foFs+KTjrJHLU17PwKQJZ6F2f
	 QrjvcRBV/4P2181TXo3bTGccuEdFmbP/cH6Yka+UIA8KfSeycAfUlp5Tye11uGKfTUJ+c
	 47WEP7kC0MHjlCB9e3x9GTM2nwMsY5CNsc5PBrCy0riyNnqal5FvufkW/DkU/86B/RtnD
	 PGLinJ09i2xUUuYUroxk0bIoRgF3UgkSC2hQLNSHwt9fchsdXMc5jigru7a7HRb9lez7s
	 b2LLfsMnIAmppsYp6/dK9c+S9icpZ5t4cauij8H19TMNosahUUg6E8mcFAlS8f6bixA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NeXO8Bu78JgJbjDRaWLTs6HzAI0zdlkbMXHOuxCROXo=;
	b=yNYWZ9KCgK1dJXy0woXtrT4YH/SWk8gED2iZNideFxoimlUTm027BMqhCF/9y9DvGw9b
	 SInruQOdmx1akaB55MWREIgRDMNOykaSI4KXHpYOKjKWsNLwHMNDYPt1uR5zurNStniPR
	 JGrcf7FB0We7mI9rBc4OHTO0aBJrmILz6mUrsczA7GipYsOI6AhMce53xpbAoJs5T4tMb
	 wqFJw9NQ7U3vFMbVU8FXf17haAfUcXMszzCu70uqz8BwRCrUMCVS7y5zb3AdsMX/ayg08
	 45WB5fxjrhjg7UThC0gyczLnT0dfzQ8BlP5q5VC3pDrCxT8XSEBcvb5qUbzEnUnw5eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=KZIkGmfC;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1979606A68B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1979606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=KZIkGmfC
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1559177f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796214045; x=1796818845; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NeXO8Bu78JgJbjDRaWLTs6HzAI0zdlkbMXHOuxCROXo=;
        b=KZIkGmfCYL32xCBto2uYPwkpx9Hq8RXsddgoHblgplh8HcAX1KzuiH2esHUmkBemLN
         wMuRHMadJUUYB6aaX8P1X+XRAp5g9TSTNx9y5zCcjsS9kTd1X16pioQZcwTbJayygHWo
         AG6NCqOP/C4Zsu4I+Cze3q5fa1mUsgddzavD9wxxXE6xbFALgg6MNqcJrFmOpvtxWAXM
         hzocZPusj/CofQ7ReoA7wowSQF98HCuSP+R5IM8HZVrQZIQQrI1pctdTNIb/+teEv8Ve
         gSD6pJGgar3EyMKQBQk44uD5Fim1Yii9ABVON+64xRR1vGXEVFYY49SUu5EaVRprTRjZ
         FJLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214045; x=1796818845;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NeXO8Bu78JgJbjDRaWLTs6HzAI0zdlkbMXHOuxCROXo=;
        b=W74vQc4KRjvJGOB4YTWEO2T+a4Vx9IEchxHDLD3vMFFhJgwllCZp8QHJhc3/6MF90I
         HP9s77dfBvHj3HrBv46rY9S6ogh/DplmaE8blrqUaZ7OurPnifJX2JZXYf1R3YOeo+Zm
         X4kfF7L5LehNyMMjGDziVzItdx26sVzUMQeDi0s9BGudtEa2yyjhGOkF1APDGrHmQ4T8
         yxsy5drhesnWAEtUya6F48K+OkdZ1MyhaFhdeQXT8X9N+6X62VP5C2f5CGG8iH73VWVS
         xM3VqzFDPbLzDtyDwK4UEVsG76diHbUHGiuFH80Uc59x/CMcsdiwcIDKdnPcz7i7lYPN
         dtCA==
X-Forwarded-Encrypted: i=1; AL+hErHOSDW7DkF8P5+LPiMN6NxrOguKHYznS4Glk41feJW46k8BjlsnLFsVTx/ACu9pWeeE7ruY4sA0LWhXc/M=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gB+uzui4ZhaAwq9S9OWNeTOa2NpkKc4D0wigJDCpCr4GWTZ1Y
	IkxWrJI/tKc5ui4pprIYGqjGBBRbGdXvOCrYQQuiWpaMWavfNqkJ3UtrNElDFZv/CrY=
X-Gm-Gg: AZFdTZeeILh3cOmHAONJxJ5jxLpW25CHlkEIiU2c+OV7pkFhnYfRH7hYFeDLb2VYwI4
	ctwkqzHBlFJlYasURNtUyZvc+W7GFXpL9tWJLRPG5mBdbdyfTHEEv1mjwuHHldFIrLMNeKWqgVN
	rE19GzhrX5AMHBgeikNiybJmjEgpmNK16w4AVZkwns5qDefIN1stciXksyPEBM9QXv6otvOr007
	MIucQzo7JChzinoAwwV5vMfp1drusSoORRWTdv9+t6z9jHuei/kxn6KW4dNorhyxddx4F61XUBe
	B0PoHR8Tndw4SV+/FYufM6O1TqI6XCuKX6A55cwuimI1Az0pZImXYgP/J9iE7OLzowwJhhEDzL1
	CW+EnxP7dhSJv+d8a5WIRlVQ44q9Wc9oKpMZfTLMA059Jr3mLyJGO+K0TbGAdXakJWEIvsFzbtb
	fyZWP+ODK8T5f4s7BLTsRwJMeaQ8TrrqfAY/xSMneST/MuG0Kaq2m9sGieHRLHD7RHYc73XcDS0
	nlaY0f30irK4fZVm8r+ryRqqiKSivM0KtzceKNmWy5BaQwQ1PFR6XoBJW1bwleYGAF0o/mnsboI
	hkvFlCdW4rii6w3H/vA=
X-Received: by 2002:a05:6000:3113:b0:4c0:a100:dc7f with SMTP id ffacd0b85a97d-4c0a100dca2mr36001276f8f.43.1796214045120;
        Wed, 02 Dec 2026 04:20:45 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm75586716f8f.49.2026.12.02.04.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:20:44 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 15:20:29 +0300
Subject: [PATCH 2/3] lib/digsig: Reject a signature larger than the modulus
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
Message-Id: <20261202-digsig_send-v1-2-2797f094dac3@pereq.eu>
References: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
In-Reply-To: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 Nicolai Stange <nicstange@gmail.com>, Mimi Zohar <zohar@us.ibm.com>, 
 Dmitry Kasatkin <dmitry.kasatkin@intel.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-kernel@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

This is a correctness fix based on the RFC.  Currently,
digsig_verify_rsa() accepts a legacy IMA or EVM signature even if the
RSA modulus has been added to it.  That's a bug: it means one signature
could have several different encodings that verify.

RSA verification (RSAVP1 in RFC 8017 section 5.2.2) starts by checking
that the signature s is less than the modulus n.  digsig_verify_rsa()
skips that check and computes s^e mod n directly, so s, s + n, s + 2n
and so on all give the same result.  No signature is forged, but a
different value is accepted for the same file.  The kernel's other RSA
code rejects s >= n in rsa_check_payload().

Reject a signature that is greater than or equal to the modulus.

In real life signatures made by evmctl are always less than n because
RSA_private_encrypt() returns m^d mod n.  So it means no one is affected
by this bug in practice but also fixing it has no risk of breaking
anything.

Fixes: 051dbb918c7f ("crypto: digital signature verification support")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 lib/digsig.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/digsig.c b/lib/digsig.c
index 8ca6af0a8fd4..4940ce755750 100644
--- a/lib/digsig.c
+++ b/lib/digsig.c
@@ -135,6 +135,11 @@ static int digsig_verify_rsa(struct key *key,
 		goto err;
 	}
 
+	if (mpi_cmp(in, pkey[0]) >= 0) {
+		err = -EINVAL;
+		goto err;
+	}
+
 	res = mpi_alloc(mpi_get_nlimbs(in) * 2);
 	if (!res)
 		goto err;

-- 
2.53.0

