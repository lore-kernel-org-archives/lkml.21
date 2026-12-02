Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206057;
	b=Eg5P6S0GYFqOOU6EJnw0bEPOFzt/zDFuMW25Wp1+hAcbu4BR+HKNx46H2MJ/ntd5sYd2
	 OjmPb/6C9Eeu9cm21YRa+a/y4R+NQ/9T0E9DOct4ngThH0jfG+JML9XfPC4hHY2MQq0nE
	 BYyZV9r0BqQC+cJfT1IoUTMXfxrNmiXqL1vQ332/bppyOrUvdIP/1UqldBSjFiVz8nYuj
	 HWZKGKLYayaGF1rK8gha18GsYjCgoqnXSGi1Ibfc9+NAvnjY2GOQRdJg1f9vWCJsD3l//
	 tVTTtum8O7HUG8sSBZprUUw2p8WemViwGZevp9A5iQ4/qRRLK6O4gnVFTCJyGzAoISQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=;
	b=mB2gJZ8oE5qJy/gjgvKBN28rAdjWRuq1T2+ZjaTyP9I0YqejjAU0DdsFsR4EW5kD5zv5
	 BF2bbQWLZT05ICG6fEjym/8t3udCwLpKycz6UIt7S7BJ/VUJoJ48QDflYPpCVFYASaZ9U
	 sU0xFb73MMXXwzBx0qsaYfMxAdpkamVNo2zVVA1Bv6OHyfHORkoSqzEby42tmSM+kwMWj
	 sCiqzoxAS7KutQfK6wh/U+kda1ZKdxCId/fOdy6UV4aAGTfNtfI3kBtjJSerQnu3Hx52i
	 Mjs/RX5prguSKSamvQbxg1H3erdj5mXkY5EN04DpCwxH60+PCf3vQc48fz2LxfG8D0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/p47dzD";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E620606A6B2
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E620606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/p47dzD
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8175800f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206056; x=1796810856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=;
        b=P/p47dzD+rbrnzeEb0Y7qDtC+Ab1Tmac6JJOa3JDbC86wMMxxoP0YmCAX1YVHq6fmz
         KqqU2SdtvabY7D+b7Ni/eBSuT1sZEIkYPgYnV+qeK3RV4mThewI86KILRiVSjdtOHvSr
         IovJsEz+LfuX2iAsXRhpqChAQzFumJtZf4dDhDEGa1jKuoRcHOAF1qCY+g1EubaBYIGU
         3UC6/O2z8YiLgmHE4p8X7SqwC9YPExlg7Y4uXWXEiKf0Hn2R4aihOPM21MHEidAdo7FO
         /1cRl7x3eYsMsV6UMr4Gmwz1qrNlS8h/sGeEF75+1dFkaxdFvD0THFz0F0hPBlFqtzw/
         jbWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206056; x=1796810856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=;
        b=fIj1nl497GIF5VVgGR2PV8YbrrFbrO0LNFFQk0FqgpN6t4ZKl7OWvqd+qkT/1Ty2D/
         Ot/b47zQ76t92FaXj3MWBD4u7O8UIB6ovaVKvSCDwV0PlcjawVxcQpsi6BUm79GB38QA
         HaQkhc8rFWi4YEmLdrqnyn4QXY9ghrH4LHP09GCSXLuW7zhlbtLcVDUia18qo0a84pmF
         7RXFxHkM4OVHtTj65nijFMdP08HtU3C+XQ7bV8K+sdIl003fke4W/TruN741VUtjmdQ5
         vvQJ7K/hmUQ2t2BV5ZXEcNiYqg8IZ90hQXb+hZkuEt+/nRrTyhdo6snLENTALtTSQHnE
         dfxA==
X-Forwarded-Encrypted: i=1; AL+hErHbRmM4iC864IldxsrQsvddWPlmHI82sI1ZZXk9zJ6WvBRsxQWr48pOHUApsO338uFMLjUPA3H3vfuu72c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SmUo2GCvdshSp7p3oD4OkD0l2ZxKvKzSpt0x1j3YtF4C0fnE1
	L5Metdp6Mw7XZ5k0nfhSJUjaRaz/R1HkmfmB5MdZprgdC3YX+ukm5Ofv
X-Gm-Gg: AZFdTZdeef3Drc3QT3EIOCMFdAqvonk+meWvaPg62HXN3FA6n9ftsttPIBNcqm3DGzJ
	0gJAtfCxMfkfHKVYNH4pqyRu3lAig86o9tsfHaYgkSwMxD/0lo/JiYqPvb8mL7m1HEv533MJv2u
	DZzGrCxS9GmN+o4T9XteyOAIqvcaQE6xO6pJ+jm1vEWQeyVaAue9Zge8GImigggj4BrrQsZ4p1g
	uV0BWLv5JzdUI0nFmwpzyaAJSz+StcOmsOzwxu5gI/v8XacoYCdCzfnG4DoS1iI44vtIKzkkFrB
	RKNahj9FmPLMNNxYcf1ox0AyJHwpZo6WF/W0d6Hc8GC/2a8Lc9GSxELX3Q0ySixlzBNa3os25OD
	8oBHV2Wb8ZLsVKRMnd/9Lljs4RrQO9Mr3ecW8/r5CJA29eGLQl9A2oR18y9tVNYSFuTDgzC5cmW
	UodiZhP6lvYU6o5YKW0X3X4aw0KjSasUFD5rofG/maOftOGA4M8TrtpkzCEEUkkYvs/dEeRdgRq
	MClHIAA0J/nIa/YwiWoPlu78Qzf5xtSKguNoYezdJ5Wg7/pQ7OAerwb62dX8UfZfKuOEWLV9yLw
	RZjxpRs+M3RHuqytDFB1TexCtzQ7tWP+YoH/CSY2n41n9g==
X-Received: by 2002:a05:6000:420b:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4abb2ce47d7mr78270265f8f.28.1796206055812;
        Wed, 02 Dec 2026 02:07:35 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:35 -0800 (PST)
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
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 07/35] crypto: amlogic - Move get_engine_number()
Date: Wed,  2 Dec 2026 11:06:46 +0100
Message-ID: <20261202100714.115460-8-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

Move get_engine_number() function from cipher.c to core.c

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 9 ++-------
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 5 +++++
 drivers/crypto/amlogic/amlogic-gxl.h        | 2 ++
 3 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 62aa82e1cb5d..f6c13d8fcb47 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -17,11 +17,6 @@
 #include <crypto/internal/skcipher.h>
 #include "amlogic-gxl.h"
 
-static int get_engine_number(struct meson_dev *mc)
-{
-	return atomic_inc_return(&mc->flow) % mc->flow_cnt;
-}
-
 static bool meson_cipher_need_fallback(struct skcipher_request *areq)
 {
 	struct scatterlist *src_sg = areq->src;
@@ -297,7 +292,7 @@ int meson_skdecrypt(struct skcipher_request *areq)
 	rctx->op_dir = MESON_DECRYPT;
 	if (meson_cipher_need_fallback(areq))
 		return meson_cipher_do_fallback(areq);
-	e = get_engine_number(op->mc);
+	e = meson_get_engine_number(op->mc);
 	engine = op->mc->chanlist[e].engine;
 	rctx->flow = e;
 
@@ -315,7 +310,7 @@ int meson_skencrypt(struct skcipher_request *areq)
 	rctx->op_dir = MESON_ENCRYPT;
 	if (meson_cipher_need_fallback(areq))
 		return meson_cipher_do_fallback(areq);
-	e = get_engine_number(op->mc);
+	e = meson_get_engine_number(op->mc);
 	engine = op->mc->chanlist[e].engine;
 	rctx->flow = e;
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index b972df44e8b5..58d56f352dd6 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -22,6 +22,11 @@
 
 #include "amlogic-gxl.h"
 
+int meson_get_engine_number(struct meson_dev *mc)
+{
+	return atomic_inc_return(&mc->flow) % mc->flow_cnt;
+}
+
 void meson_dma_start(struct meson_dev *mc, int flow)
 {
 	u32 offset = (mc->pdata->descs_reg + flow) << 2;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 64f2f0e63f12..e14cd5021add 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -159,6 +159,8 @@ struct meson_alg_template {
 #endif
 };
 
+int meson_get_engine_number(struct meson_dev *mc);
+
 void meson_dma_start(struct meson_dev *mc, int flow);
 
 int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
-- 
2.47.3

