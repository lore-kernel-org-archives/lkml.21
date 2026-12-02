Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206078;
	b=lnbo21aFYBLkTROOPlwwPn4Rm7imzCrIMRjVWOK+wtn/pd9c2TnZxPuEh7xmydlI71O8
	 wPpx8BFqSfiSwsVdmnFma4YLSCzU5G22Dg9qKKOFqdmWZ45nycrpsuGTCXnkzUENaH0bT
	 iP4qLOcmsHc1kyUfxQqEB3omRVA+YNKKwqRBc9aBavx3cYeKX2OJQHtQbbbJr7KlnZLVG
	 xjm/sIjRgVrZ4CKU5OF1QNANM01c6hKFfZQXGMM91orAXLSGdSzG8GERgmnvzTOij167o
	 g7EVWomMuqEsRWCTSCB3QjdY1nZSsEiU9sANi1903oVnf19Nz+5r+PtyFZmfvMqIHnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6o5PkBcDr5mo9vn6AHRcwo7DgEVc20BXfKxW4pDcM60=;
	b=KQJufpciUs9xX0K+dkMguyyN+UNLBoG/V9XWnPxGh2FTVnHCXkhPKrh/rgwC7A62F7sL
	 EyOWVeHgeDfKHTIEuRMHe4W8NRPRj7h6Unp8WE6FB+HxtDLbkjwo7EFDm+l4AEmY9t8i+
	 guPzFHl9a1Gr4/fzlG78/5Qr/0QD+J7E0kP+XN9DSxwJ68BhXdHoc9qF7Fx9jssJIeTBz
	 6Qc38TG3SggEZ2SxAraUmaMeTjeMa3TOu7Wr+9RAAVIyx0B17kGefp0u3EJX/3iEYqBPb
	 aLTuIqvvbCZG4QJHaxen4E3Ipls+bVC/sesUSxq5YuhcGDfSYR1bkVAEseFy3rT4CBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeDG2qJN;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FE660A5BCD
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75FE660A5BCD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeDG2qJN
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dee593f18so12246436f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206077; x=1796810877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6o5PkBcDr5mo9vn6AHRcwo7DgEVc20BXfKxW4pDcM60=;
        b=GeDG2qJN8M+IjgvJbJzP9K4oJhjPu+pm4P+QmJjr5JqqI8hPtj/67aA+5jhABegiZk
         0gcZs2FGbscIf3EHLm+HM4rBEYYyWz2XRysVHuy3yK2rIYKJcR+BOs1bMt3jUNnSiptW
         iZw0X1VYW1ggjKBdIDwMtTShp9d6sZBcTIlyAi4sSsIb0yxgFSb5au6A9rK1NPIqV/o+
         l9SnfoAJkRDJzcUO+jy/cg96eJi6qEnv0NsMUAlPStROeo2Rx9Ygay0dNRjDgzxX76c1
         Ltjtm73Lg0wjBjpOebdRBQvZawdFSvVc41fc/Rx1HS6JAGjyek76XWZ2/L7830xnUpS7
         Awqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206077; x=1796810877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6o5PkBcDr5mo9vn6AHRcwo7DgEVc20BXfKxW4pDcM60=;
        b=Nv8VfSse/kSOqTh7OCM19AHizDHQvSDduA880gPvMr/V2b88IsdcqAldkIoAYIhExd
         lA0zEHiUhjgJ6i3uWk/2hiXdAiVTyqH3+rDMXYJEVESSUyTLcGksvs0FNgU4qRkrC8wi
         YDOhoMTh1PUpwkSay0x+cqt1DE+PpP08OCcixqgjKehkUgI6xImlLwSGT71eBq0Y5rhm
         NyuYtVTEw5u2r5HOoOX1Z/KjwDKWoUKwAMR3nNZXdwyJWX54MbSwTErBSjzUZZ57DPqq
         ftIXI6veqeyUEmsTZlOBmKt/EZ1/VNut4pKXH0566HIHItYlqApSa7HLrDPSNKxIPKiG
         fajQ==
X-Forwarded-Encrypted: i=1; AL+hErHscjJXC0S0aDNCpygkMu8lailBhgMEdrwbSFysthQ+2gf1bs9lTLYFO8MUF708pkZrV7wCfDLQpbNBMKw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hNSdhJInqIn6jiyevsghzeBvZpRbE+Oe9CQY3BhqLhgDXaotd
	5trq6bfM1+Aprm3Q9fvLVlG88ickiph+x+HpQKi3MMfA/B5ZfPvoAhgH
X-Gm-Gg: AZFdTZdq19GHwoHWa7tgGA8q29dk8RoWhQjUymnVRAyBQlh2bpcDzJw7LEaGi3Di7v6
	KLPsbL5ONv4yU1J2xQ/Rkc6VOTSD58/EMoW43kkyjt9Tqu+KUbxXNnLrirsujCBZmaSI7hc25/g
	/Gddqq0ZH8dA46YyzDz1A9I842OBH/E6Rurxo6a7hLnopSvWqrgIgn1O12C+VYSNmhkH6RO9wz3
	f/t/c+xPX6zj0fM2YEf/8U6joN6eALLv9aF1Pck4Twlbyt4TI5CuWpD1GrSBE1JwiZzHYcCE2fu
	cu/jla7+JoWKFhV1U2Tao8n8b2vi4wSULE95GcamjdYG1oZjwGEypW3QL2a8sPbvM3qXLN1P4Nw
	TNHHPbYqHaQ7x5SinSPxLSe56UDbYjWOqHlfKgXYrBP7icq1eGCdVe3Et5Cwdtpimk2mzZne7eU
	2A2aRCkIzIK39snmQzGIgy7/3+/qGVIrrtAicPfcASp5JVv+67TkNzVnjU+qI/J+GfdH1w2MJfd
	ACa5Cyn7cxHwR6Dn7ubBFkVwvIVrxUhqh30ft/1PJSy8lY0S7YEQNfgxhOz18Md7uRtyIIsTUE8
	cWnNo0rB9s0zqe2BdYMrG4INdSBwQabKS4upE0nDojJRSQ==
X-Received: by 2002:a05:6000:2887:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4b3e5d72317mr63392472f8f.24.1796206076867;
        Wed, 02 Dec 2026 02:07:56 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:55 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 18/35] crypto: amlogic: g12: drop CRYPTO_ALG_ALLOCATES_MEMORY
Date: Wed,  2 Dec 2026 11:06:57 +0100
Message-ID: <20261202100714.115460-19-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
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

The driver queues requests to a crypto_engine kthread and does not
allocate memory per request, so CRYPTO_ALG_ALLOCATES_MEMORY is stale.

dm-crypt allocates its skcipher with a mask that excludes
implementations carrying CRYPTO_ALG_ALLOCATES_MEMORY, which prevented
the hardware cipher from being selected.  Dropping the flag lets
dm-crypt bind to the engine.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 6070ee6b488e..72892fdcd55d 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -498,7 +498,7 @@ static struct meson_alg_template algs[] = {
 			.cra_priority = 400,
 			.cra_blocksize = AES_BLOCK_SIZE,
 			.cra_flags = CRYPTO_ALG_TYPE_SKCIPHER |
-				CRYPTO_ALG_ASYNC | CRYPTO_ALG_ALLOCATES_MEMORY |
+				CRYPTO_ALG_ASYNC |
 				CRYPTO_ALG_NEED_FALLBACK,
 			.cra_module = THIS_MODULE,
 			.cra_alignmask = 0xf,
@@ -526,7 +526,7 @@ static struct meson_alg_template algs[] = {
 			.cra_priority = 400,
 			.cra_blocksize = AES_BLOCK_SIZE,
 			.cra_flags = CRYPTO_ALG_TYPE_SKCIPHER |
-				CRYPTO_ALG_ASYNC | CRYPTO_ALG_ALLOCATES_MEMORY |
+				CRYPTO_ALG_ASYNC |
 				CRYPTO_ALG_NEED_FALLBACK,
 			.cra_module = THIS_MODULE,
 			.cra_alignmask = 0xf,
-- 
2.47.3

