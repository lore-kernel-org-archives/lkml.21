Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048760;
	b=kM2fWOPi3StwLOcPxqKgMqLxcNNlCJTz3DKIp6JRPByZDnKyDOvTcp9Riiw5oUB7jmFz
	 oa4C3UvOTn26/qN9mvJpb5UJ+/Jz3u7DWTZBgd/CymmahzTvpvSDXYb5sRCPCseBGleRS
	 WzDQ2Ex6Cp3ky2vEqlYFS+ZDeM7MQMTgiTK2ttZf8yw68RVP+McahIWvNCaOFHCFRJzBg
	 mXVdEhEydu3HFD5YQC3qw9eGam7MBTYQA9sv/63sq1h6zEoAGc8H/Pta0IObYeRZI4TLF
	 bKKbWCsoXLdRp1UqdkcepQylsPNAIcT+vyD7pvtEzqsZCi4lEf5tHUVH9p5592p0OVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DcxHyNFVEG900/S/svhh91+6uKInTKJdW5Is0XIWv4M=;
	b=Yczf+Be4ZRoyfhxMAun7YS/2fvdh8KEJQDeWn18HQLJMv6TFVKZvuuGpWlwVOLtV0W5z
	 lAe5UoTWoxnJqtazvn5tKdMBd46EggqfF9L3gvNaR1cbR+dMa60eh4Q1oMEYTFn/WPmpo
	 9GyBf4H2Ns7toO/W4db2NZgNFysQEcF+QnXxI8S7YjVJn95GC+eIV74z2yEn6YA5j5VtF
	 GD+332f0hDHSOcvXyLLNK1FqwXBZiyXqXBnkvIYJQGmpd96AHLicjnhUkGKwfeJ+KutXX
	 2zGqWMGQDJVnc8MaR5igIDB3QfFTqbA7ya+bRlf+mx9RP6qHVYvbtOE780grywFnFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QT16+RS/";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA75E606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA75E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QT16+RS/
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b6202bd026so666481c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048759; x=1798653559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DcxHyNFVEG900/S/svhh91+6uKInTKJdW5Is0XIWv4M=;
        b=QT16+RS/GhmCugHCEBQPe4vyY8WJ/FaJO/qgOK5eI+P/ei9iPXTX7GECkQtKJexZmS
         DQ2n4AKsaGONb7DaT+tCYM9MhfOuhL5kda54Jbol8LZpI3+SX6rv8bqctiku9tQXvX4j
         SBXVI2+fw2QuOrhhSkW9h9HmznXMMIJ8HSLibhe++CaByPgH4PB/nfjXdflYJbwFqsk9
         nBa/MNuEXwgZ0fcyGExECRqQky6PpvbjCPGtsv7ELHP1kIthegF+NqxYwXRAZBiS/uuo
         kApXwUZvB16VJ483ybR1TY50GSbu8kGaWJ54mFQvdjyXuGQQgK0cjVIufn5R4sGnZmJy
         QR/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048759; x=1798653559;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DcxHyNFVEG900/S/svhh91+6uKInTKJdW5Is0XIWv4M=;
        b=YjM16f/D6iug9HjhqWn5tYRH2RIJqGERNoikLcXfFnMHbnWmWloYxlIOLQyrA82iR0
         6NS/n34YAAfu7Xmtbl0cXCnnjQiV7WxCCig4A07nlDI7Oly/nWFNH+kAPCcOz7/Cqtpz
         9xf1MBmkU+43EpXIOMlEOYF8AI3AiW+W/mJpkcNPBjQ0VfGKNLs1i418lDG+qF68O1du
         diDT17Iy5LvdrOhh5sez5muwChyZgU8ekI+idHptHUFckOTomqis83NHy3gGX9MSzZQu
         DL1Eg/2Ux3k8g2ypFQ86qGYkXZUTsMVdLbIl3uHSmcakoHOSRwiE+6rvxpeG5z7h10xW
         gRwQ==
X-Forwarded-Encrypted: i=1; AL+hErFrZZgoTX6FRKKoAIkLdt33Meeeb1izS8BW/uNjJxTdis4npOzlrmXDkuGNMyy24KUJmEj1yHP2r+HLtvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKd29XBSd1+Dacrm2jfk1SrGWiygMyVvszyxp80Qp576lSfHoO
	TmioGy0tBThLGvHeMjHMb7UsuJHOSt0FDKd6P8bNAxDgCUf5XP0hGTSRU22LJbx23QPObnsa
X-Gm-Gg: AZFdTZdPMGeyT5vIhZpjvazal1qpn5FptS8iS5MVxv0B9A0sMu0vW8zewShJXTF+jZM
	NoLHO//4Qre/r+Azr1pZKMUqZckZRkWkJ9E1CEBR0QyY6B7LW4qzNTtQCBd9GqzOQ4qiYOJBeDm
	imOProkavuNPICjkH9LnpsubgZgyVod87O6+er7UT6qIkJFhCPz3Tw6upJnyVBUleoHuNQeHkgO
	4bo2zCLOBLokcQILO1M9yxgzzhoTcGwB3xsCYIoY8DmR0Endf7wa9tebbf/FOiQN7hatTozO+Ka
	mawETf5SF5XWzdScLZ4kN1AnJN9lYkTdDMWSR5ftto2/w7ISSpoDA+V35VBN7EBe4COrBt3qwHc
	jX3czXkQjvLKhGnRgcCsSee5ArNxDfa4h9woHh3KFnMM3PNUTueBTVfg0o29X/YnHc1uiDSvmbt
	hDJv4zMStRL+SOBPybgr2SptgHJXgMPHF2VIXYoVW/91bTMKdQOTy82DE5Z/dY9mFOOeg9FV9pc
	UPGLxQllAKgLqotVvR8ZJNGamY1M4Vk+S7+WMK0MmOKa4f3oCuWrYf6MoNcRRTfBvrAePGl+W04
	HA0hsXVopElTtLdvnnebyqO9A2U8seM4U19MxtM4hwIGkxthRveFz1n4o+Rr/yxvAHAG9toD84/
	kYtHn8k4lFP18/CM=
X-Received: by 2002:a05:701b:450f:20b0:1b7:721e:ec17 with SMTP id a92af1059eb24-1c8b5f023c6mr7230653c88.7.1798048758840;
        Wed, 23 Dec 2026 09:59:18 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm41784609c88.12.2026.12.23.09.59.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:18 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] crypto: aes-xts: honor continuation requests in xts-aes-lib
Date: Thu, 24 Dec 2026 01:59:14 +0800
Message-ID: <20261223175914.94137-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

The AF_ALG skcipher interface marks continuation requests with
CRYPTO_SKCIPHER_REQ_CONT.  The library xts(aes) implementation always
passes cont=false to aes_xts_encrypt() and aes_xts_decrypt(), so a
partial AF_ALG recvmsg() that resumes with the next tweak stored in
req->iv encrypts that tweak again and returns wrong ciphertext for all
blocks after the first chunk.

Honor CRYPTO_SKCIPHER_REQ_CONT in both the linear and nonlinear
AES-XTS paths so incremental requests continue from the saved tweak.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 crypto/aes.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/crypto/aes.c b/crypto/aes.c
index 367bd4f..167c842 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -564,7 +564,7 @@ static noinline int crypto_aes_xts_crypt_nonlinear(struct skcipher_request *req,
 	u8 tmp[2 * AES_BLOCK_SIZE] __aligned(__alignof__(long));
 	unsigned int main_len = req->cryptlen;
 	unsigned int tail_len = main_len % AES_BLOCK_SIZE;
-	bool cont = false;
+	bool cont = !!(req->base.flags & CRYPTO_SKCIPHER_REQ_CONT);
 
 	if (unlikely(tail_len)) {
 		/*
@@ -592,13 +592,14 @@ static __maybe_unused int crypto_aes_xts_encrypt(struct skcipher_request *req)
 {
 	const struct aes_xts_key *key =
 		crypto_skcipher_ctx(crypto_skcipher_reqtfm(req));
+	bool cont = !!(req->base.flags & CRYPTO_SKCIPHER_REQ_CONT);
 
 	if (unlikely(req->cryptlen < AES_BLOCK_SIZE))
 		return -EINVAL;
 	if (likely(skcipher_request_is_linear_lowmem(req))) {
 		/* Fast path */
 		aes_xts_encrypt(sg_virt(req->dst), sg_virt(req->src),
-				req->cryptlen, req->iv, key, /* cont= */ false);
+				req->cryptlen, req->iv, key, cont);
 		sg_flush_dcache(req->dst, 0, req->cryptlen);
 		return 0;
 	}
@@ -609,13 +610,14 @@ static __maybe_unused int crypto_aes_xts_decrypt(struct skcipher_request *req)
 {
 	const struct aes_xts_key *key =
 		crypto_skcipher_ctx(crypto_skcipher_reqtfm(req));
+	bool cont = !!(req->base.flags & CRYPTO_SKCIPHER_REQ_CONT);
 
 	if (unlikely(req->cryptlen < AES_BLOCK_SIZE))
 		return -EINVAL;
 	if (likely(skcipher_request_is_linear_lowmem(req))) {
 		/* Fast path */
 		aes_xts_decrypt(sg_virt(req->dst), sg_virt(req->src),
-				req->cryptlen, req->iv, key, /* cont= */ false);
+				req->cryptlen, req->iv, key, cont);
 		sg_flush_dcache(req->dst, 0, req->cryptlen);
 		return 0;
 	}
-- 
2.50.1 (Apple Git-155)

