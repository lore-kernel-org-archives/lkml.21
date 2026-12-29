Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534111;
	b=gJMuZfd27ORgXSBYuJBaJxPLojDbtxTf92YHZt/6s134J4z1LhwPBJ9TxkjM02WI47fs
	 EeFSmu8yaNKz+FiPL3ScGQlyteLWhAjJV+3zBvHkb+XSxNFCniCVhm9OYNLoLQMBRsZjZ
	 Pg1e0RQzrXbBzv+QoBMaYXwCqW2VaM72KuksN+93+gbZcGDUu5KozFc81BDLA2vdvnIB0
	 BY8M7ZcWSbKJCba6iDsu1xExkizMMn3lep8LTtLECCbPIO6iyc6QU0GfXGlihcIcRDyq0
	 yGDYAy9Wj9tyYp88ASYPwUvkTzFtIv4qn5Zg5m+FShypNR/Y07691NdsyurYPX/TTiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jRo8hc5pXUCQIgLG5BC1YRBATTx2/5V9iqi3huUPqps=;
	b=rlu4f03mzIjehU/KKdDlYkBmdfEc9nwRiItCAgVteuJxkg0baPMfPnISrJjNw9TSC9zm
	 06WCJa4pVMO5roQsDz+TXhZKXwqV9l6FUe/QofnIGITGqlUikoiqphCmjJXf4VpnLDYuZ
	 ZXNk6KRrizejo5OPvtRhT7bXS6Y253s3UagBa84GN4+M1nju5jDnI+7dNZjhWDxwZEnRT
	 ndcm9DNrhVTlK6qBgFi9LH1jb8IZ7vi1HAk2JlkkGzf3iSsExT0ydaD0x7bUxNPtHHZJk
	 XJH2u/lxHlmPD1DGGhih4sW5t2qasIJfxIoGj5V0NmnAoV8j+p8fb26UWRNeIePkgyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UQDFhsJG;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A7A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UQDFhsJG
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f775b08c86so33588385ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798534109; x=1799138909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jRo8hc5pXUCQIgLG5BC1YRBATTx2/5V9iqi3huUPqps=;
        b=UQDFhsJG2+r1vFglZEHPL9dzwLvyMtT+4esLHnlGDtLCkymCeHKlLfHn1A0GUzl0Ue
         sVJIwzbxTeGjMJfiPRe/pHPLiUCFmOv2PBOh45TJjvtIFmeXxHmBj6EN8s2tX0dGNMf/
         1iuDdCZqFbprh23+BCOT3vXsyd84X2qxSJNBjWw2/BXDbA6/mJ/e14zwVtUrrLVBCbja
         QsWDCKBG9ohlrgoIWTAvsTQhGYXZ+ZCqx0Iof7YtucbAdrPoH1pmqkPtpSddJmjoFZmN
         fzWntmbeYxS1op18uZDSrVuFp8fA31ZehJAJ0HYlraVzaY/8xUVUIT2syWeF3Of1gZKv
         HY9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798534109; x=1799138909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jRo8hc5pXUCQIgLG5BC1YRBATTx2/5V9iqi3huUPqps=;
        b=WqoeoKz2bvUVo4oLC+Hp+HxX9wSzPMxBAP+zsb2yYiEEPMwQUf7uQOr2GToD1yVXPy
         4L/4J+SVIn02FP+WKDTGpTveF97cJeH/a8KzM2+6h39vo8LI0qntwrdhA5GG6N0CmBrv
         gPx0vQdsjMHR4dM0gxWxKj3JRyqoEAh6vv0tnptziFoL5jiB/2rPBwQq69K7m9BL8F8C
         ykWpbGz9JGoT0e4uuo++rJ+gvpBwI6whjM1qe3i98qTr88MsKyh+MjdniH/7+lj5Vubq
         6RKbaM4fE4fnL/1nH9IFc7j+mCmu+lYV0DulEfjm+Cn6qmMLzHaNhrseM8RveWh0BZrO
         EzCA==
X-Forwarded-Encrypted: i=1; AL+hErGaBBa+9+/8CXPvRTbFUrmOR8F/0laPvNOG448C3mpFyO68/a37aWtveV/sp0WbwuYlnIskeuB0svjb44g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmoXGjMmKQQ9Nn1+6q/zeFxW3nH12Xno41BL+sGsUMOK9spJAf
	G2gzLCHZ9+1zdodSrrtLMBHUIcNvcjFx90LazvzgUhpf3e/Yq/IZXWE9qS8qK2GaAoc=
X-Gm-Gg: AZFdTZdfr54CsiJwWnXtCp2lYujXKyciKtwwCxMZYSjfRGkxuLO8ziK9MFql/tpN8rx
	vs/KYzS9O4cNYkvDbk5r6ohoGYtFxWIvET3mh9S7p973eF+m8IXkW4wIold49Bg3j90WeXqI9vy
	x3qYV0jrg6OJcrDF/x4wg53yiRDs/KXEp/E/uDeyZbOUCWf22xi/7wJhpnXM2xAO60zgH/tyUCt
	vSYB/F43M2tcb4ltNxZL6V8tj61SNkw1qdoBXzhGicOSaHr9jRP0+tLoE1Hw5t87IUShEdsCIov
	6uIK700aRnPdZ4D6ajsuQ/XApC0L2Y+2uDBL4Xabbyz1JsQgM9RSpG/Bi4u03vTM8fidEG1+aGY
	9VqgXGk7eDvTCSDFjYo0btbnFKDuinWy/lCV/pFNiS62a/WYxEa1VjkOq4OatoBN0UeQyA87z7t
	w75JzQ5Qbr3QSAzpY14FdZtKyM4pEhe8k/1aiNv28WB3sr3qzV0H9ZvDZfkWf0liDapULbigf9X
	ZlZFvfP6W1iUppE6g2oBgcHDiZwM56PYuUOTD2KxyzPTZPpTmfYUGj0Q1CV7SOut78qF2ubwHof
	2SXQKrpLQeZj/so52S/FLdRDyl8no3k7dT6KYgGAQ70Am+cNCwAmWd0+9AEIgGwLu4S4
X-Received: by 2002:a17:903:950:b0:2f7:6c4b:d629 with SMTP id d9443c01a7336-2f7723f39camr166136265ad.70.1798534109464;
        Tue, 29 Dec 2026 00:48:29 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c58b880fsm84065465ad.15.2026.12.29.00.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:48:29 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jose Nieto <jnieto.alaber@gmail.com>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: amlogic - Fall back for segments the descriptor cannot hold
Date: Tue, 29 Dec 2026 09:48:19 +0100
Message-ID: <20261229084818.254853-2-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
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

The descriptor length field is 17 bits wide, but meson_cipher() writes
the whole segment length into it. From 128 KiB on, the length spills
into the next bits (DESC_LAST from 256 KiB) and the request succeeds
with a truncated or untouched destination: an in-place request returns
its plaintext. Hand such segments to the fallback.

User space cannot reach it: AF_ALG builds its destination page by page,
and cannot select this driver since commit 7524070f26d8 ("crypto:
af_alg - Drop support for off-CPU cryptography").

Found by checking each request against the CPU implementation. On
S905X, cbc and ecb segments of 128 KiB and more mismatched; with this,
all sizes match and the self-tests pass.

Fixes: 48fe583fe541 ("crypto: amlogic - Add crypto accelerator for amlogic GXL")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
Jose, Alexey: patch 11/35 of the v15 series [1] fixes this as part of
the rework, by capping each descriptor at DESC_MAXLEN. This patch is
the small fix for stable. It conflicts with 10/35 and 11/35, which add
DESC_MAXLEN next to DESC_LEN and remove the loop it touches: keeping
the series' version resolves it.

[1] https://lore.kernel.org/r/20261202100714.115460-1-jnieto.alaber@gmail.com

 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 4 ++++
 drivers/crypto/amlogic/amlogic-gxl.h        | 1 +
 2 files changed, 5 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index d78815b0547d..3e30a6442c6f 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -8,6 +8,7 @@
  * CBC and ECB mode.
  */
 
+#include <linux/bitfield.h>
 #include <linux/crypto.h>
 #include <linux/delay.h>
 #include <linux/io.h>
@@ -44,6 +45,9 @@ static bool meson_cipher_need_fallback(struct skcipher_request *areq)
 			return true;
 		if (src_sg->length != dst_sg->length)
 			return true;
+		/* The descriptor holds the length on 17 bits */
+		if (!FIELD_FIT(DESC_LEN, src_sg->length))
+			return true;
 		if (!IS_ALIGNED(src_sg->offset, sizeof(u32)))
 			return true;
 		if (!IS_ALIGNED(dst_sg->offset, sizeof(u32)))
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index d68094ffb70a..7c403519a43c 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -26,6 +26,7 @@
 
 #define MAXDESC 64
 
+#define DESC_LEN GENMASK(16, 0)
 #define DESC_LAST BIT(18)
 #define DESC_ENCRYPTION BIT(28)
 #define DESC_OWN BIT(31)

base-commit: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
-- 
2.47.3

