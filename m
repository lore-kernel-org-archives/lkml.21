Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206070;
	b=jtf2gPc7dlvwC9p+g/nhmV8uIdV+7kMrwBnlsapBda5d2SnhbXsAFmd6ZA78xj8OqdaA
	 eTx+vEikTmhtbfk4JP7sD47baD7rn3QYRXCBVxpHlK2N0Z2QuSdxOXjsLw3Ae1bczwFnV
	 qRDyjWLfPhw5eBr8KYJQNemIcMH3jqwGf11bqhvfxTjKIvz0LBNrVYtMjtUuaJju9BtPj
	 qHsjACyqHbxXbUP/kQ9oVEC1i3qfw3v1wZHlUtJh+bp8e28Xz3ueBD9tmoCEMRg4HPseU
	 qsFVH0Ij3qCUBL/g90V8swE5qRKAmV1ii+f+L6kzhf0TLSoK2jOTswzT2qMuFBr2FKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=;
	b=P4ElC1Aq2nKW9wC6ASMzcf2mHBZ4M2gAIQvveeImbbw+1OHxu1gLOew0wNwK5NziOniG
	 iVrANAhPOZG5pEUKNCRE1+jUMTvshJu58MzPn7unwcXYEqddEMEVdT9KuRSre8AlPFk0U
	 +aJX6s+UpQvMe1MBjB3Cl+EyIH2uplDF1dFAbbnN0uMb1ju9ZMma/PI5rLfAGXCIkDXVg
	 daUAQd0oDML0k0dihAp8PG+g/QwfDFXmz93NZqKH1gBNgAM+wlr8piDfWeuYEFEpKT06Z
	 +f4/6S0Os3+Wc1MPEscFgG8FvurePwCz0l4fDILmsUNDH9lgqKXEjJDGD2ikMLxp6kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqBjZ7Ug;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EFA0606A69B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EFA0606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqBjZ7Ug
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so122571525e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206067; x=1796810867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=;
        b=GqBjZ7UghHYNqZQLHAkqiPn4eOnl1NzWAm5j+sE5pioh4tS1eTWzu1AwvWENR6lA/o
         /fGX1DK1He8kryLN9ZIKmjS6+y2gTWgnfxJF2oxlgn+7XhRQUaOBsyPolZh1MwymUKwq
         u/uACWKUoJqEbUH4zPXvlRfezH/jTrk19ia7IFua6PQfISIdN0FXC2x12T5z10G4gZnD
         36caQhZ0U3up7AmTh4K7CrxopXSBBkoiUTEbFAnLTfKRVyfuqq5Ks/soS+YVM/kZmCqM
         2LzyQJa/cC5QxB+2wUnCXkAfd88/3rnaskpeaTjprLhGJk/Cpxz9HPvSqAB4L59X7FAa
         4y1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206067; x=1796810867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=;
        b=FYvMzXBsf6LhBDnFSUDriVcLzuHw44Evdj2i7qWtzcxUw9cM/sGX5MqrZVLy42r9zm
         lbyC0OZLnoXfAABmeEtn/NHc18X9cHdpb0LFMxLq2d+r4brQiIcgCdBzg4GSn+wE1GKG
         +i3i0iVTqKCM5WxuAJn3qzzkB+oMfx+/haB1O1JLJ3UzeE1IMNHo7LyqWnMvUvfUl4kO
         CGsgRAMBpHZl0juE2EWJbhtg5joyklucXsWhXjDfjmR53ha466Xs+HWli0O1+OE/yLrT
         V20Il2GNaJ7t1ndACQmj5nyys3flmQgUAVfmDldpwN8EepFCnyKZ99o62UpF4k01H6XL
         NNgA==
X-Forwarded-Encrypted: i=1; AL+hErHA1szBBU/1KUG0mP32tB4xJrubALbj0xddVYDA4hbWqNLLROdfsgBvStsVdH1QbBOzb65dpEpIoO7HuOc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FInBy5mHoc8Cruu/sGSOuqyMsxGaDv+y09dxh9glHcmu4YhQl
	eOYzcsUxe9XKxBFDWc9OO4jP/YhsU9m2hIt0IeHgnHTKqp5M1+hu3syj
X-Gm-Gg: AZFdTZfedi1+5WZ4UPR5CiauatfaqHqJEnfO/LWNuqUd0WYoQC8rZHukHZ7gQHDWK5n
	rN6KBRd57UwqskIzdQoeYZZzCJsXAEYPWkkwZzzAY/goTJ1Rj3N90ZhQOXJE3/KjWQyRXiSmaNV
	sLeXSEPAox0D8Wc4OYfGVdB40AxrGcD3CcvbkMcJZ87tvJpM5kvuPk0gaTg7PUqFr7whFr/JUdl
	m/rLgM/Ygp0Fm8bP8om4xyvUhxEhErL39xXWanOp+Qj14AJ4BxKHtT3Fjqx6DrT1q/W5frxeRzw
	X7zfu7+aesxgUR+fypG+Coe5ItWiH1L/cY8QpgBeQiP1Obaw+CU+OvzrKc4f75J/t/UsRMNLZ85
	YJnuPMIuMzFZ9e/qYVd0TYLCeY7E8ppIyMbX9sk4zbxOU+nvIW/J7dIcTL6wNTtvEJQoGYEdGzE
	rkmMsTB7VzUX4uZ047L35O3+bfFaDnt9nQWKgmnso5eePce3d6kRuXcsseA7DOl+Oybhe/YaND0
	RxdIUOs5KLDvBWOE5eYcfxrvX8GKrevAC5+2vZl27rZzJ7uqyuqXJ3kLR/Ek2Btvy7xp9V4phNj
	EHdkVerIgIRwB5OHbL+wXWvtLXH1qL18K0D1s4lW5PaI2w==
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr809375645e9.34.1796206067471;
        Wed, 02 Dec 2026 02:07:47 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:46 -0800 (PST)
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
Subject: [PATCH v15 14/35] crypto: amlogic - Use fallback for 192-bit keys
Date: Wed,  2 Dec 2026 11:06:53 +0100
Message-ID: <20261202100714.115460-15-jnieto.alaber@gmail.com>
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

Unforunately, not all Amlogic SoC's have a 192-bit key
support for AES algo. In this case, use fallback.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 7 +++++++
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 1 +
 drivers/crypto/amlogic/amlogic-gxl.h        | 2 ++
 3 files changed, 10 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index df42940f1112..6070ee6b488e 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -41,6 +41,13 @@ static bool meson_cipher_need_fallback_sg(struct skcipher_request *areq,
 
 static bool meson_cipher_need_fallback(struct skcipher_request *areq)
 {
+	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
+	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
+	struct meson_dev *mc = op->mc;
+
+	if (op->keymode == DESC_MODE_AES_192 && !mc->pdata->support_192bit_key)
+		return true;
+
 	if (areq->cryptlen == 0)
 		return true;
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 9676b86a5089..f530e238812e 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -279,6 +279,7 @@ static const struct meson_pdata meson_gxl_pdata = {
 	.status_reg = 0x4,
 	.setup_desc_cnt = 3,
 	.hasher_supported = false,
+	.support_192bit_key = true,
 };
 
 static const struct of_device_id meson_crypto_of_match_table[] = {
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index b092d0c89cd8..a44290fcf3a0 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -94,12 +94,14 @@ struct meson_flow {
  * @reg_status:	offset to status register
  * @setup_desc_cnt:	number of setup descriptor to configure.
  * @hasher_supported:	indecates whether hasher is supported.
+ * @support_192bit_key:	indicates whether platform support AES 192-bit key
  */
 struct meson_pdata {
 	u32 descs_reg;
 	u32 status_reg;
 	u32 setup_desc_cnt;
 	bool hasher_supported;
+	bool support_192bit_key;
 };
 
 /*
-- 
2.47.3

