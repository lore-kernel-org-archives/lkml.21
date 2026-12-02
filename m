Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206255;
	b=Shz+hnMLUgZY5CTeRJrYizD26v0GGVmk/4uLM/rZoUlyUazGrA6EkdRuFxTBm4aBB5I/
	 khDHwMMpeku/y46LswIzP9/ywB/X2P2jyc8bHyagFvY/ZF9xl+pREjCVuvhu5S90jB7ze
	 09+kPFAlk9t/Rk9KxGRQBgZl6ORFy8AGPTnY5ZpZtmazfPdszm4heqKUANMLoKXlnEFNF
	 EwIof2Orlc1ukm0dCfLK45j1SCvI+goBBaKL/f2X9lq/0Ty7Z/1ZpKgowhjbSrk30bd+5
	 lrz8eLnSu1R0tguqL3OqHxY0IK4AjuUU7yS2f3AKGBvMqykOX7zKxNb/f6vBiEb3tgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X5YVvV6vHMcU5kHSKr3HyFQG5tHJwE0SH4iS9jSSmfI=;
	b=0ypBQIV1yrDqGa5ElGhMVloOlD+9oURHjNX1s862S5DooiOuDe3b8GyL5wl+MtLhsmpT
	 cbrIdHhMAfN4Ssn3nBAVV7cJD0pkZHKC23z0Cqx68nt/A0MBlsvQCocFiG3LNqK+WIIma
	 hZ37EAOIajeIz9LCMXSm0sU6JjZjtIP0EeK+TjTvfg5QlIGfyi5c+fFEVzPGcsq4O9YBS
	 bIAZBYLWEv8zaDEX552HARLvMHp+ccPqT7L4NhFO5/2XsPgCVH5k02BwzpQF3BfBl9Pls
	 PiTAhXNtiWWxWTISHPru5qT0AxRu2tY9JhnGRh3Yp5RD13x0WdOLu13EE2ZZYo1pKmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdttagO1;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDA5606A6AF
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFDA5606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdttagO1
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso5986939f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206253; x=1796811053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5YVvV6vHMcU5kHSKr3HyFQG5tHJwE0SH4iS9jSSmfI=;
        b=cdttagO1rY0EoBxPHG5tdk5a5Nyi5EUKQkSHpnQRpF3CKjQbV4ZiIAD2Qsshh07BTr
         irEr5ipqWFr+HCGaB+MpmlkAZzaqjaSHzm76C/Fn4HKISijZGvak36jVIx1oNxVckdrO
         8eeGIMqX8K9c4NUxletvBI5nAhEsWrws/ucLfQvMdawoTp3OByFcPIHr0rSVkO0N3fpq
         ouymnlvVFCgAXKDFEMen+J/hQAE9PYDvn2nRBXHnCm3s48nwGmv6QSN0h3bnXG9DuAIa
         07GPmhDx/06b3d1JaqKnBgQ1riFP5+G4SzvPMpTvFYcNPCxP/YiPP3ov8cAmGE5NUqIs
         Adzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206253; x=1796811053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X5YVvV6vHMcU5kHSKr3HyFQG5tHJwE0SH4iS9jSSmfI=;
        b=dv+ZGJmiiqvNdZl+UedZEgxnYxEpwkOWsGu4fEKcmQ8BomHhOS+CEOVWmFFJQYjK4N
         PDPh72lU/BkdAYhQlBQdf2kEl7V0W4AMOpKMFQ34oD0Gf5CJJw3RMwwqlhnt+PybzDXL
         O7jCzsdIRDF0P0Jgg+6ydFgRqf3V5hm0iYqoKRpJe2+AYGaTbfiDArOOJsaWjqvp49ms
         ALtRR53RzT8YjZxX1mdxpoIlI6C3IcLnQnrcZI21VGdHOWu3uxUz/eBuuwiJw/X0Ekdl
         iDNm3M176oyx3XDCFD1KpD24lllE2IZUK8HIxul8nmRPtcZ3amM8OLrTuRrmYBkm9Mz7
         XBFg==
X-Forwarded-Encrypted: i=1; AL+hErGD7dQqV98fiHHX1WL5rovGi+ufo+pg6nIsapgs9k2XIZ6lW8RqBC0qM0p9uzCEH8H/anujnm2dcM4FCw8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mvPOH9uHXoLAXJuNif8ajyv7JdH/buebQ6xOMBcFvfK6qQrbW
	F9kE7eiM/WNF50cHyUmxgqOW081Mh4aaMgkYEkmq3idGMC0qm0j7d1KO
X-Gm-Gg: AZFdTZeoy8cWI4QsUSROrIoqa0ZsbQjFuBv566V38dPwgumpOghm9IoMtFBwlI7rON3
	+I4/YSdb8cCwH6TpHfx53E/M1ia9jd32t/mGrOyQ+Kc0s3Xvs2BhOhqmk/X4LkKlF7OXBup/uPs
	mY7q5bjQ+GEX1tkTHwAUwJL2tofDT7dd0TP1xPMvqtjYUrnwFoZmkaxA9ZqxmCUY2180HTs6c5h
	ko7kBejnaS1kxx8vUO+v9jC+eoZ17tCiiPSgRERoxCqyKFocfUX0Kx7OatMG+Pg4xJE4prYT4bq
	T6kaF8cS0WMTBJgIJwjQQGRIpLDLiIumZEX/k+rjYEbVyeb0/J67xCJLboBI7Y6MiQlVunYAcr4
	I7/dxh45RHU7/2a0ABb3wl5xnDDc3LoRMMfTHv+aLnbGyFcAoUQ5hGuiAzETMnVz4P6abSLv26q
	kVtXUeyt40rLuRhdZPLgnrIQqsP7o5tdbtJT6t/R9X3etAxUWsKvp0of6zdnsLvTThQCJLiyaOi
	WaVHYr4syN+oauCtksogZtYNkQ8jeS87bbJnm6SYzKxWJnnUEsCHkSX2MePGxgiKEFkVAFTjBkr
	ivG/4I76qm5TBoioilOu/6kt+TAZ87hcdORtq+SyirCHzg==
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr841007545e9.15.1796206253209;
        Wed, 02 Dec 2026 02:10:53 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:52 -0800 (PST)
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
Subject: [PATCH v15 26/35] crypto: amlogic: fix probe and algorithm registration error paths
Date: Wed,  2 Dec 2026 11:10:27 +0100
Message-ID: <20261202101036.116145-6-jnieto.alaber@gmail.com>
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

Fix error-path issues found during review:

  - meson_allocate_chanlist(): propagate a negative platform_irq_count()
    (e.g. -EPROBE_DEFER) instead of replacing it with -ENODEV, and unwind
    the
    channels already allocated when getting or requesting an IRQ fails.
  - meson_register_algs(): clear algs[i].mc before calling
    meson_unregister_algs(), so the entry that just failed to register is
    not
    unregistered again.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 8ce3f6640753..c11d7d8250ea 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -106,7 +106,9 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 	int i, err;
 
 	mc->flow_cnt = platform_irq_count(pdev);
-	if (mc->flow_cnt <= 0) {
+	if (mc->flow_cnt < 0)
+		return mc->flow_cnt;
+	if (mc->flow_cnt == 0) {
 		dev_err(mc->dev, "No IRQs defined\n");
 		return -ENODEV;
 	}
@@ -117,14 +119,18 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 
 	for (i = 0; i < mc->flow_cnt; i++) {
 		mc->chanlist[i].irq = platform_get_irq(pdev, i);
-		if (mc->chanlist[i].irq < 0)
-			return mc->chanlist[i].irq;
+		if (mc->chanlist[i].irq < 0) {
+			err = mc->chanlist[i].irq;
+			i--;
+			goto error_engine;
+		}
 
 		err = devm_request_irq(mc->dev, mc->chanlist[i].irq,
 				       meson_irq_handler, 0, "aml-crypto", mc);
 		if (err < 0) {
 			dev_err(mc->dev, "Cannot request IRQ for flow %d\n", i);
-			return err;
+			i--;
+			goto error_engine;
 		}
 
 		init_completion(&mc->chanlist[i].complete);
@@ -169,6 +175,7 @@ int meson_register_algs(struct meson_dev *mc, struct meson_alg_template *algs,
 			if (err) {
 				dev_err(mc->dev, "Fail to register %s\n",
 					algs[i].alg.skcipher.base.base.cra_name);
+				algs[i].mc = NULL;
 				meson_unregister_algs(mc, algs, count);
 				return err;
 			}
@@ -178,6 +185,7 @@ int meson_register_algs(struct meson_dev *mc, struct meson_alg_template *algs,
 			if (err) {
 				dev_err(mc->dev, "Fail to register %s\n",
 					algs[i].alg.ahash.base.halg.base.cra_name);
+				algs[i].mc = NULL;
 				meson_unregister_algs(mc, algs, count);
 				return err;
 			}
-- 
2.47.3

