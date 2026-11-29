Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942592;
	b=Zz1hmNanFkAe6gyLgGZREwavCN1Qlh2XWOcI/ELjpju/yQW6ff8OhFKxjudADPRkej9M
	 xx6zZvHe5vehzjejT4JfEO4IpugKllAeYjgxQixDnubIuMld9FJKZmLN9+pWpmms/ybDc
	 uzMd5G1K+Zc/3VST9fQmATkvhBEYgOi2Z87gQUQwFM0lRLb2/M4UtnpDskq4DiS4dqMpY
	 8Bx7JSXKN63pY3sdO9ZQh4PXbJM5rx2Qh7IHtqUrCtzTxaK/4pJldU3qn2D/464Xvmfve
	 MLXBdXYlTzPS4Q1YycRHPEwpR9PgPrXF8HP9hoYS5/PNF1s/KSYdokAqkDyNVJeIt7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cY0CGWUkBKcmhdmuvv0TqYf1dFcGMAkxpxoY5IqNWwI=;
	b=szz0MaHqoy1VHYHGWQTg1Z+eP6j8GE+g/+ENHDa8A+bLzAiwGtYJMqu5rfEjiCxB+QvS
	 CkY/hHr32Y5b194BAO+a82cH4z1lnATzOHpVEJdaIYKUhD27OVCCTnIg3k/vrSwMGJfIw
	 5FrClL2IJat2vbMuvO876YFdX1Omzpb7eq8vrspHJlzaKR8yZQgdDubtOA8Ix4cN9JAzh
	 jOLZ5sW8r4GAs+6QljbVQnlTvKbjBAbNn1BM1QVO4Pb5VWNloVXJFpOrS8Pd9JYLqwW+6
	 IzlPl1QZNzaXA4bTKrAxE9vwdpUXrW0kAN/aYERSKwT+wKC8GEOTec7GDUTVHm1zZEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbYACgMO;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E8B606A69F
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E8B606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbYACgMO
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04f61282dso43549125ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942592; x=1796547392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cY0CGWUkBKcmhdmuvv0TqYf1dFcGMAkxpxoY5IqNWwI=;
        b=AbYACgMOVmQGHGeD+t/Ftp4hu3X5h902DV9xqad7mXE9mFszYypznAy/se7o9HkOKt
         5eUI2XHQuYXcUspYUBTftlJNiFlZbuyEShzpF15T983LQiB7LcgdFms1CGVN4Qh7XkA0
         8N2zYQcY95dpdJCeq3KRtrSYDZfQsYK8MFuHJ1cYcISbFHb5oNb5XkvR4nNWvgKHGtB9
         4la06+LRzErnx/6NZVD9WCckUpLTWWe/H9ldO+efyCnFBrVSCp7wvY3iOanVz6QS4fhx
         7nnKryYqAU+310ALDrBx0XQh7UyK/f0y91V21aplvOdSWOPiyMlP35NRDsY5A4Bgx+vM
         oq0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942592; x=1796547392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cY0CGWUkBKcmhdmuvv0TqYf1dFcGMAkxpxoY5IqNWwI=;
        b=aQVb7QhD+GHz5bFAHtk7WKRd1+uAtt/6HqvdaW3jyB+3TDI3lj3vdEZhN7HkAfjwmy
         VMh8lmo9eHB09xx/7BfTX9jSAyuUmk5a84HfX7aYCMngsDVcJ1RwMiI80SjSkWmGQnPV
         3onIkA0gROzptJwZLAuw/O0GWCmS1QMjPMhzZ63MfqVdmr0t8E7QByg+9Hu6iOJcjsDK
         Hgoa1UZh2NmlJ4VQmiPxy/5qBzGnZa0kKRQ0V5nY26epoIgzyNA0/h7D+PczrEPA4mLJ
         wbt1mEUAd+NktlqQYcCQMkswTRlZ7ULJggaK8ZXOhFNy+WXT9JjeEGlIEeJlndf5l9W6
         2KxA==
X-Forwarded-Encrypted: i=1; AL+hErHX/skZSDIM5sUB0MHf4+7XQyjRNxDpDxwWnlynHTpcmVu83j2uv/BX5wDs4jdoC75lt6pHn697Vk1sZf4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+A+oyv4yEEjADCarqo83ANtjZLRmgXKkxdJlYEYSKGlK88L7FU
	ErEkfJmkjQ6RDNZ+DyxwCLPYyRLwPLb6vy61C8+4d7bo2XDTVwV5nqHK
X-Gm-Gg: AZFdTZflGEpQW4TukIg95gY3MGaMRwHr2KOLD6lLWUdHa/miy1HYgSXkkVbfUL1PGXn
	K0VWCQNNUmfZrrfYj6mRhE3E2iC+iYajcKKmAwICptDIz+1gejSbmgfXnpANd3ppvwcAKGnRTUU
	eDv/ZgM4vLZ5husTGi4srjxHCf/Y6kTfEukqHiKaIYJUkd3I5mFgR7dVheUFpcIVhrzMfiXD+rj
	mj5pAOBthjBSfI7rEH8yk8YvuRVQhB+Cjvpth5nsKpIrrVRN/75KvO/4/bLIhX5hui6D0uGjWJ6
	8QJ0Fb3KJwCOhA/0SPjDbs72PwsSDw8N4d6ZcqqKB4GmKDkpIB+pxVU65elLy5QXhv98/ruoQr2
	dxeKg461AnxuBxeDL0zmNdz+q34jT/gXU+LAr52Gy9jJ6RSu1xU2s4ia2RLHhhcXROA2AdJca6J
	t6htEdJcIiS8Dodj2GiWy3vyuezkpgVuOVcEK8w3l4LaeMfcANW7KE/8GkOnSIFFoaQdCtMct/L
	HKM0wufT3xXuFvLOuW8yTUHakoQsaeO1XSz+ce7Pzdu77i6MJOX+AHfyGMEi6tZu8SZ+tO2xI5z
	4bR/pD26ixEzbHCZYdu31Ec1pK0WAj25nXqxDk85ZNzAXRzAVe+LqqmtYeNnJVvIWXBy6dlcYWP
	jI7LHuzgOWfSULCandP7b1R9v1TYKzUZv8ZANPU8poW5Y9MCmfP9EB623LxuN2jTddVbejDqBKW
	oFuEgE
X-Received: by 2002:a17:902:ef45:b0:2e8:7686:4d46 with SMTP id d9443c01a7336-2f03f1b8118mr312849155ad.34.1795942591569;
        Sun, 29 Nov 2026 00:56:31 -0800 (PST)
Received: from localhost.localdomain ([2601:1c2:4100:453:29cf:2f71:51d4:4a57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2091sm144767735ad.20.2026.11.29.00.56.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 00:56:31 -0800 (PST)
From: Jack Wallner <jackwallner@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	linux-crypto@vger.kernel.org
Subject: [PATCH 2/8] crypto: nitrox, octeontx, octeontx2 - Use ALIGN() on DMA addresses
Date: Sun, 29 Nov 2026 00:56:04 -0800
Message-ID: <20261129085612.22266-3-jackwallner@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129085612.22266-1-jackwallner@gmail.com>
References: <20261129085612.22266-1-jackwallner@gmail.com>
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

PTR_ALIGN() is meant for pointers. nitrox_cmdq_init(),
copy_ucode_to_dma_mem() and otx2_cpt_alloc_instruction_queues() pass it
a dma_addr_t. That compiles because PTR_ALIGN() casts its argument to
unsigned long and back.

A later patch in this series makes PTR_ALIGN() do pointer arithmetic on
its argument so that the compiler can keep track of the object size,
and documents that the argument has to be a pointer. Use ALIGN() for
these addresses, which works in the type of its argument.

No functional change: all three drivers depend on 64BIT, where both
macros give the same value.

Compile tested only.

The change and this changelog were written by an AI coding assistant
(Claude, run in Claude Code) at my direction. See the cover letter for
how it was used and tested.

Signed-off-by: Jack Wallner <jackwallner@gmail.com>
---
 drivers/crypto/cavium/nitrox/nitrox_lib.c         | 2 +-
 drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c | 2 +-
 drivers/crypto/marvell/octeontx2/otx2_cptlf.h     | 3 +--
 3 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/cavium/nitrox/nitrox_lib.c b/drivers/crypto/cavium/nitrox/nitrox_lib.c
index d35303857..e40fcebb3 100644
--- a/drivers/crypto/cavium/nitrox/nitrox_lib.c
+++ b/drivers/crypto/cavium/nitrox/nitrox_lib.c
@@ -33,7 +33,7 @@ static int nitrox_cmdq_init(struct nitrox_cmdq *cmdq, int align_bytes)
 	if (!cmdq->unalign_base)
 		return -ENOMEM;
 
-	cmdq->dma = PTR_ALIGN(cmdq->unalign_dma, align_bytes);
+	cmdq->dma = ALIGN(cmdq->unalign_dma, align_bytes);
 	cmdq->base = cmdq->unalign_base + (cmdq->dma - cmdq->unalign_dma);
 	cmdq->write_idx = 0;
 
diff --git a/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c b/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c
index c66cd3229..0cac7f104 100644
--- a/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c
+++ b/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c
@@ -853,7 +853,7 @@ static int copy_ucode_to_dma_mem(struct device *dev,
 		return -ENOMEM;
 	}
 	ucode->align_va = PTR_ALIGN(ucode->va, OTX_CPT_UCODE_ALIGNMENT);
-	ucode->align_dma = PTR_ALIGN(ucode->dma, OTX_CPT_UCODE_ALIGNMENT);
+	ucode->align_dma = ALIGN(ucode->dma, OTX_CPT_UCODE_ALIGNMENT);
 
 	memcpy((void *) ucode->align_va, (void *) ucode_data +
 	       sizeof(struct otx_cpt_ucode_hdr), ucode->size);
diff --git a/drivers/crypto/marvell/octeontx2/otx2_cptlf.h b/drivers/crypto/marvell/octeontx2/otx2_cptlf.h
index 1b9f75214..c71647c46 100644
--- a/drivers/crypto/marvell/octeontx2/otx2_cptlf.h
+++ b/drivers/crypto/marvell/octeontx2/otx2_cptlf.h
@@ -178,8 +178,7 @@ static inline int otx2_cpt_alloc_instruction_queues(
 
 		/* Align pointers */
 		iq->vaddr = PTR_ALIGN(iq->vaddr, OTX2_CPT_INST_Q_ALIGNMENT);
-		iq->dma_addr = PTR_ALIGN(iq->dma_addr,
-					 OTX2_CPT_INST_Q_ALIGNMENT);
+		iq->dma_addr = ALIGN(iq->dma_addr, OTX2_CPT_INST_Q_ALIGNMENT);
 	}
 	return 0;
 
-- 
2.43.0

