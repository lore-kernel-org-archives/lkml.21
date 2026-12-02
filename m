Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206267;
	b=L66c6UBtVLlDjGwEfRzCGjw9aG38HNdwQS2B66ICFZt4iwqswXtp+3IuOorx0aPeDZlo
	 KR7bqSDmfdj41RyvTAxkTvf6wf2X5hqhX5MYOSZwNtvNRqdaFsyiY3DOmEmP8Gz3Bg4k1
	 frQAXVwzKCvHiX1mmEvvInPYWGPvMAD+vReNF4IdPfD6qNB1NQpJAjslZ0GmR60Jn0UfZ
	 KaqQ0wOXXCUP60MS9pAZIXeVzftCdWextoKjUAEAwCn6jgZy74CubXONH0S0BmC3XsgVb
	 a3yQ0wsKsb5y7maTotAQJYb5S0k0cBtIM8boTeiSFKPdRysPP7X+aqYW5drvOLe1j2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=;
	b=bEJp5Rxzq70NPROKeFAdrPVPpb36S15MKQCPCSwOtcn0XkzYj7LwDDdBYd/5+iJclscy
	 o8t6+V8o3K65C7fHfnJ/9RQMk9jPgKFjAA5EtM55ldPRwDykzoslDlHkiiMxeO3oDiNkq
	 Ui8qJcxt+FBxjwXtjHj0fFmuN6Rl1MLik8AR2+A8ck5Jafv43gzBmGcDDUeGquBtiDNcq
	 4yfuz3uKCxjJ3b6A/NZp47sLp4UiQEVTblNx7dpDWwN1aJ74EgoyUPyePI08JXoFh+RUj
	 SPe6D+Z8NuJtrX+rIPwthdPmavQHMjER0ghC8rJjqXaW2Y8a0fvMqmTpDZLaAOpUyIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JScGFmH/";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556B160A3817
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 556B160A3817
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JScGFmH/
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so118797135e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206265; x=1796811065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=;
        b=JScGFmH/LxkdXcK3szNNSJiK5vDDHofO8wvKsGhyddJaHzGD5KRHyRyNrZrWkkUa2s
         bpyYY1TqwoN8AMtcL4nmJVyQexX5Zlw2wxr3k85m5nS9Hc7GDbUG5/yPpScPpUzln0nu
         ijqLIH4qGz+W4NMtHXJRtvQ8xwOhzlVPK2MA3pkQWTjIhJ/HF7HPV+MGlZY5qiNE1RKK
         35q+fSOI6GsZPoUqth9TfGco8j7cHJHdQta+vdQYpOINn1P4lo8CrHB4LfTxq3EH4lEg
         s6MoLdene3UdR958tdePqd0RGCrGPQh6IdJBxY8ndtsIksrwNPtbZMUQD0tj8D5FFlR4
         NByw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206265; x=1796811065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=;
        b=lIVqZ8mxMrwhEIpKDveDK3M+uNxiG0/hQ6oFXGOpwxjy0fpjmsICpwMzdjuf2wenrA
         O+sIDQLpI461cIhmdvFxS2Llny7EXVBjS+ouMpadxXwU6Jj7FVWOD6LFbeumGWtdclLt
         KP28kNup8zQbYU9McATHswHT+wObc9GiBzeHawMG056JHhR6szEiZ818QCWLMhcdhXl6
         tba8e4qfq+CWPrZkqlqq6vGk34UWUi3Ykt1+OSKWWtcP02QkGSQSCQwa0UetqF7BdUcw
         yTVisCYApHGfIRoLUmHlaQFbR/9Vz/IHjsk5FieWRX06nNauOF5ILysTL8BdKfmETEx/
         hyew==
X-Forwarded-Encrypted: i=1; AL+hErGX1D7qs7uOd1Oo9jc9DXv0UmmrWNtJtp8OfRc07HpUbyHlm4ArW8KvzHEXXiOJL8dGMvE6KDWtUQkB6Wc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+50xjvQ/HhCLTynCIS4xN7N+TjehqoOerHkQe5s1DN93K+80N
	d/qsdklwBGpTEm4GVuKIUW4MyODmlSlE0qBa1bxdTXWqqd/uEmQr66o2
X-Gm-Gg: AZFdTZeULXuYSaahMmET58HciVmMdqRsvax5njQ4f0MJgt+gqbWos6yS2Ys0MTzyvzj
	h7j6AcgPOHLs+iy5gG83Rhn66Ks+n07y79hnpbOZZi5hRv9POLjw+7W8iMcd771aUpcHj3p+DFQ
	nkRfzRKl3T8OtXRvzH8JHRYF/4ZRl15nEL91ly06RPCbjTjEzXl3InVamVt9BMmkxiMgTBG4FCn
	F+XsB1E9+ptCMul167aWydjMxPYNFd3tzwBmBSzqH709LHMGhaqPd02KYXMPs0zO/+vBOdHW8oF
	HICIAOAa/F2YFeM78Wv/W1nZdLCfHIZRTddPzGB51eB5rjKWeXifc8XnlxifLUQSNwsjI+I7APr
	6bnV/Ci7xem+SMfk+ULkeTHmBeMu/BYc9mKwkZIHwKAY+B/4JEkjUCbEsaCmZybVBwpw0psBvBb
	XwWia6/E0iaum82zovX0Nv5j4hE6gKJTpetINWOMP5hNYnejjorci1z8Ta+75HyOUQUuzpCw4jK
	QdUN5f9k5az5T2bw6SqONINJwQdbbBHSJwXLXQZwYJVRx4KZxu34r4WoupohNe6LR6zeAKo4FZG
	vZOobKza7rJsIItJExLpoWZxeP3F22uBwHxikI7KSyMm5A==
X-Received: by 2002:a05:600c:4f42:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bb8881c726mr1006798065e9.5.1796206264797;
        Wed, 02 Dec 2026 02:11:04 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:03 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 32/35] crypto: amlogic: minor cipher cleanups
Date: Wed,  2 Dec 2026 11:10:33 +0100
Message-ID: <20261202101036.116145-12-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

  - Zero the unused tail of the per-tfm key/iv buffer in meson_aes_setkey()
    so re-keying a transform with a shorter key does not leave stale bytes.
  - Make meson_handle_cipher_request() static (it is only referenced from
    the algorithm templates) and drop its declaration from the header.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 3 ++-
 drivers/crypto/amlogic/amlogic-gxl.h        | 1 -
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 53fd339ea7d7..e3a0b75c7daf 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -378,7 +378,7 @@ static int meson_cipher(struct skcipher_request *areq)
 	return err;
 }
 
-int meson_handle_cipher_request(struct crypto_engine *engine, void *areq)
+static int meson_handle_cipher_request(struct crypto_engine *engine, void *areq)
 {
 	int err;
 	struct skcipher_request *breq = container_of(areq, struct skcipher_request, base);
@@ -482,6 +482,7 @@ static int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	}
 
 	memcpy(op->keyiv, key, keylen);
+	memset(op->keyiv + keylen, 0, AES_MAX_KEY_SIZE - keylen);
 	op->keylen = keylen;
 
 	return crypto_skcipher_setkey(op->fallback_tfm, key, keylen);
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 9c3df0d162b9..e76576f05271 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -219,7 +219,6 @@ void meson_unregister_algs(struct meson_dev *mc, struct meson_alg_template *algs
 int meson_cipher_register(struct meson_dev *mc);
 void meson_cipher_unregister(struct meson_dev *mc);
 void meson_cipher_debugfs_show(struct seq_file *seq, void *v);
-int meson_handle_cipher_request(struct crypto_engine *engine, void *areq);
 
 int meson_hasher_register(struct meson_dev *mc);
 void meson_hasher_unregister(struct meson_dev *mc);
-- 
2.47.3

