Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117901;
	b=1yK/om38D03+gGyO2qY58RO1VxKJxzhLvG2jp06O3JHLsggDt39SWgArqy6a+30bkX5b
	 gFOYMKAOkAXgKJhUXEfxENvu7VShGLB1yteAdw67E5Am84BIYhYpHpz9lTeKJcLWkjd+U
	 IdQxaODysVg76J/R66gtJxIQ4b1AaB2QCV67AOPfedpy940pXphkMumViljM/Z1ScPND0
	 WXYhbQeMc/SQ+AGMMnHDOERqszWCdH6I+vqu70w0Wq5yJE0xBklbewjrBrqbMEhmSP42Y
	 m73S/yVW1827JV64RZjwbtlJfZaAVajbJLw2uLAXuPaVwtkOGxgJuqVKwK93x6EOm9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kT9nOOm7Kg+mvcWR0KskuEnANgvnAPqFoBA4K0kuUXE=;
	b=X2wzdP4BPOb46tBFD6rdQ3Juj7ZYAyUuuBueGuVD42j8cVTE3HI9UGzfCO0KVMZ5ki4i
	 vzhVZRnKEEKORiAw/rbbgCgJu/gMmkdxS1i5/irdOgDjROCaHcS7xoHii8+IKL+fb8eV2
	 B575HXhjZ6DVMIQrPHwkffkHUlom8Si577BTe72Xp2ciPWqBjRIVyr3Y9as4RYoJOGe4P
	 t76yExCNaeTj2UzKXtV6RV7q/l8m040v5F4W7e9S/QYUSpgmwii/ppPv9robLJ+18ewT1
	 c0J/1jcp56FkfOlY8Jg7F/dsxD+04ctKx88iKVvm81aIx5+2GuHkwuWtHxApwrs5cyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqMNZcRb;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5147E606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5147E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqMNZcRb
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb72b6e1b2so9678245e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117900; x=1796722700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kT9nOOm7Kg+mvcWR0KskuEnANgvnAPqFoBA4K0kuUXE=;
        b=kqMNZcRbBuDZJfFrP1AGfIQesYNQlZzvRQzZhvQeoSIBLrYQcK9RzWBPsWOUZiQ2i9
         uC6UFK1DWsmySYxOFGhRdjRuEfjGEK1212Mb9Mpal1s1MmWXJNYq9k3SzzJq7suWPNCx
         n7uAiyX0Ruz6Bi5i48GNEvN819FwCtqGGbfBWaflqG7ieJHmOM5cwvJLjvLzJbOZojns
         FC7U/49Et7C7a5yKvv7PnFRUqiqcc0n27K1ec1H7db6KVwxT0ZNQXwl4SiBFf41z4m5+
         nxJODF4nwkKe8wtV/x06WxeZ9O+KJkeybAPI0dLNUokYa9/drx64NabInx6QuF+1alpD
         nsow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117900; x=1796722700;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kT9nOOm7Kg+mvcWR0KskuEnANgvnAPqFoBA4K0kuUXE=;
        b=mEbjuhmJZr27K9d0P9s3G4kFEp/YWH4gFDHGuVrUUU6fjXLoyx848dT5K63Sz3L4/D
         bCKe3LwQNq0rKy4W/gp3TNC8ssDXhdzF9w1lw+Gpki9ZMhsUN2IkuCW59UOrgXmHBV/n
         f7DiA89lid4EYHho1NFppUwmFGDaNyrk60q4civUwnAp2m6mQWr2daTAWZ1PJ3Jf1ilZ
         YhFohr36VcXnJXw9+C8XH4lgtc6SO1jmIbmlJ1kM10tXcB4Y+3Rzj6hpT9D5LYl0lVBk
         ypfnFlAcxRJ9G+H0R01mGR5oNChoel0m3JfvkWzF9zkjqSeSDElMSjQUFdP6Q1gCqe5T
         SMjg==
X-Forwarded-Encrypted: i=1; AL+hErGjprfaGQPfAywjLOOcc76e7jglIszejq9cpVLLM8X28uKzq1nPUI67BHXiDZJ1c07RWsw2+vbGptdJyks=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8R7/xawTiEncFUWKFSTUaBchziziq5ExkhZKxAtesFm/2q1dw
	3kh79kxceBpCkNqlWn9vh9t+WYSjzI7GTKnHxLGOXxBgh2DqiaGqS3bC
X-Gm-Gg: AZFdTZezBKzUl/2wIQwtO+56K/8/9Xv6HXHCD7gFFUVMfQz1zEb7shxumwv4wF8Ntbf
	a4v72GAiyC+l8hi0oS5pGuRwfPIhslZKorsTVIHS4RAVRYFQxhsw2HNOSb4KtIE3LK3/orBGSZk
	KJ+zGCEN+iZTgDsFPuUZpNheXN7adlL604m6kKIRMWIGERi+1yYyBSpf/U9STO4jZ9vqlOm3H+8
	U6ONQEUsYE1TkzSYUhqvIJxhN5WZHKJ9rwlDoHodh8FesyJCuuIn4hXIe9aJeAIAXEPdNDMmLvK
	AN600dH4I+Nz2ww1BcQ/sRqKZSyJ4TNWB1+6ud0KfW42fvSBJq9nhfEeDb0W3ETl3RzenXnqnuh
	qJc5W59OtXYpjEzuFGW9REIUCd7Tud8k+GG/Nomrwb5EOuy32z1zklhoCyJl1IXSCqwq3QcVrE4
	Gy/oKLu6gcjt8Uc4hSP7rgHXrwpN7hMMWpRQSuQWSqzUl0J2G3xMp1HQzpS/JWCvqUGT+xrSjvc
	fTKRY8k2SYCg3whnMrfoIR/GMblKiYTr32OtbAXPj1y1Kdrvt0toLNwZ0XYLgEUnSJQk1scVmKo
	xToWyEssDeqHQLhsi0Eo/LZgLAtrETqADURuZriSplP5tlAjM16qvZNSWd8ZWEiUB2mtzK8psMg
	8ZL43HSXf9YuEi4tcte4=
X-Received: by 2002:a5d:5e01:0:b0:4a8:eed3:770 with SMTP id ffacd0b85a97d-4abb47b25eemr75845024f8f.4.1796117899553;
        Tue, 01 Dec 2026 01:38:19 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm71768869f8f.58.2026.12.01.01.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:38:19 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Akhil R <akhilrajeev@nvidia.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Dave Penkler <dpenkler@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Dominik=20Karol=20Pi=C4=85tkowski?= <dominik.karol.piatkowski@protonmail.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-crypto@vger.kernel.org (open list:CRYPTO API),
	linux-tegra@vger.kernel.org (open list:TEGRA ARCHITECTURE SUPPORT),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] crypto: tegra - Fix dma_free_coherent() size in tegra_sha_do_init()
Date: Tue,  1 Dec 2026 10:37:08 +0100
Message-ID: <20261201093717.7521-2-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

tegra_sha_do_init() allocates residue.buf with rctx->blk_size bytes, but
when allocating intr_res fails it frees the buffer with
rctx->residue.size, which has just been set to 0. This could leave the
buffer DMA-mapped.

Free the residue buffer with rctx->blk_size.

Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
Fixes: ff4b7df0b511 ("crypto: tegra - Fix HASH intermediate result handling")
---
 drivers/crypto/tegra/tegra-se-hash.c | 2 +-
 drivers/gpib/eastwood/fluke_gpib.c   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/tegra/tegra-se-hash.c b/drivers/crypto/tegra/tegra-se-hash.c
index 23d549801612..8a76df20eb95 100644
--- a/drivers/crypto/tegra/tegra-se-hash.c
+++ b/drivers/crypto/tegra/tegra-se-hash.c
@@ -387,7 +387,7 @@ static int tegra_sha_do_init(struct ahash_request *req)
 	return 0;
 
 intr_res_fail:
-	dma_free_coherent(se->dev, rctx->residue.size, rctx->residue.buf,
+	dma_free_coherent(se->dev, rctx->blk_size, rctx->residue.buf,
 			  rctx->residue.addr);
 resbuf_fail:
 	dma_free_coherent(se->dev, rctx->digest.size, rctx->digest.buf,
diff --git a/drivers/gpib/eastwood/fluke_gpib.c b/drivers/gpib/eastwood/fluke_gpib.c
index 1363f0a1f570..f08a8229aa99 100644
--- a/drivers/gpib/eastwood/fluke_gpib.c
+++ b/drivers/gpib/eastwood/fluke_gpib.c
@@ -585,7 +585,7 @@ static int fluke_dma_read(struct gpib_board *board, u8 *buffer,
 					      DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 	if (!tx_desc) {
 		dev_err(board->gpib_dev, "failed to allocate dma transmit descriptor\n");
-		dma_unmap_single(NULL, bus_address, length, DMA_FROM_DEVICE);
+		dma_unmap_single(board->dev, bus_address, length, DMA_FROM_DEVICE);
 		return -EIO;
 	}
 	tx_desc->callback = fluke_dma_callback;
-- 
2.53.0

