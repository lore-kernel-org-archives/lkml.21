Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664231;
	b=1ZD+q1x+V6lQZlR3DsupN+e0WYoQyjF0cKfqvbr1INrGtwdCPovijlr4N2zrshRLRJdS
	 5O3KdUOJVLffePD9gptMjjdLqWkWUij+GR9NZ6P5osHLL5I86rtThXp3Jq8caFVhFdYXR
	 owPYCLn3JqaFbSRv/ppkJop6HoPzhO3GtU7UY6LiCOwcLjtoKlI62Fe4sVGEKFtBKPYlo
	 6Rymkyv0zHcXSXagwRGTkapAOpwrRLF3whaTBqHi0YpEfZliDgKkeWwpl9Dgs6ansTOZ3
	 sk5BqcxbrY/SW7GZwFTA/L7fin1ajGbpC/vDHpoDqVks6HNK7iBUgfkqLwzEYzRl/vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3DXGUQ9jJmhHuo/ivbTJPveIy3J/sfMtOwoTCDrBkwc=;
	b=nn9+3wVMVGFCpXbYeBmyt2JP+TIZysR7KusC2SYcdXXg5trm3lyoKDpqFDzTBcYy/s/4
	 EjTUOpjjHdkdokwWLm+Aa/ed7zhcYErbIDtFxefD9zBPspSESquFqtDowT4XUgb+SpJle
	 q+/XItyb5ZvRX7CGVAj0zikmA2o4CC01iLNeX/k1mZjtOyvS5pNANInZqGArKanfEReeY
	 aplcluEFn5pnSBYWJqwug70/gUSsaQuJA4U0tN+8jhZjkc6Ze1RSkoG4PcHxpslsSmhFn
	 /URYNalM5eFSkDbMSQsGKH/CCjybY8Yc+G/eGxJZ0VIKYjsB3E0+FDxwvn6bSO+vW8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aX50hc3G;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF74606A697
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF74606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aX50hc3G
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso24091655e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664229; x=1797269029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3DXGUQ9jJmhHuo/ivbTJPveIy3J/sfMtOwoTCDrBkwc=;
        b=aX50hc3GNx7t65LtsEB8lIr8/ilDdFv95rUqhIdy3ElF1Uw8G5XEz82VOIjC+V3Z4G
         Zu33uzMksCxXl7/uXIA704PRsWOm/48BWkPm4dOfhwPD82kxjZIofOqL6vzt9JsBjzBF
         OE1EaG80Dn3OeqdWDAtVtsDaZ0fa4AnxAuh+9CeTC8OpDJtRnqKMYEIx67A6+bYrEDiZ
         YXGZO4y8z1AS84aDoAS7jT2rudJjqXeywggBJV0F6VuHCbNEgiaDjba0enEbN+eb4jQc
         djFyRTuPfBQE44AoNkSm7+AZImEPlxevm9Bmxb73A0wICUU68boNZDyr3LqlZ45au4oR
         fGrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664229; x=1797269029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3DXGUQ9jJmhHuo/ivbTJPveIy3J/sfMtOwoTCDrBkwc=;
        b=rI7JuZlr3K/WRx5eH8X4p4ZEKjrTwLBs+sg1B0T+Z3na7ghLlHEAhi8/25tMIbP62r
         G5u7L4ZFa7ZsNieoYiGesDedqxlTkMNJH4tNQwXGh66ddERYr8PQoAvczfGCrgMW36QB
         e0CY/gtT2NUppQ8pB8CKPcm2qyf2NZ8NI61dLVgGf49bsFVu2rfK/XRxbiCSHM6J6gWk
         H+rr/IppUcY1depSaZW5ScIBlFu9nLT/Xt6XjeXbeNtEazuKEdNU5hA3n0f5F0CXy3Ol
         1iQA2P2qkpuzq29jTlQY9+9Q4You3pbR8uzdBfXmHmhvPRx0EBAfr400rasaqWAQRuRn
         U/qw==
X-Forwarded-Encrypted: i=1; AL+hErH/c6+ihayVDSxdsWsKZvcrUZFYNheJhUBXKNFNlCPpqWsA0ec8ZsYRhi6Uqr9ZYT5J+aAv08R4YaRG81Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9A9eYT+hDKLEnASlKfLC3H/Sh9XefDgxwbdgBc7wAI2Xm1DXDl
	f8kC13Itohl/fXCi/y0pKTVUk76rP2ZUHvuDyKdOCsX9GfN6RYqO+TXf
X-Gm-Gg: AZFdTZdClv+OL777nX150ODi2jxax3RVBA20yiPQN3q6fYkrkgJHMpjJBzjWWe7PFoT
	jn/7i/5VcaQBO+AqzKlv75aeIz7QWikY7k6fZBMCNVQPaM2wFv6BVyKKlHI4Aq7YljsEziW57pw
	YKslGvB3Jr6sbxIw/agvAr+4Dpmnbg2vfVErYIckWF9MLSha5PYj/yPT+QtUfMknmzcfHBFhuJC
	33iCu7b6tjmjZlpuCfY9MpE7yomvXGFq+TgUtoKVYQTJ9clud7PqvYn3+Ilmde/OxPdroVbVY2F
	LVq0Tp5k0JuYTMkR2MMMWLD+NRF55ugulEmwweq29qaFG+oQurlPO09WTG75QWLZ3zvTdoUv67g
	rvhrfQLBV1x+3nSMpEhU/Mo6ITrwNp40SOU/yEC9lpsF7a6u9qVmbfkb2yB5fITVpi72VOlsr7B
	S5dSD8wirqMVQ8074nb0VWtycw9tgtO/uqgHZaZ5cOfyXcIbLhnlYfX/uFmQ6Vv2xtLHcKTiI26
	nGE2RAGYLkN7i6CoZCuXEPDuHsxDZMlRxnHNoZibuFn3srxfqsFngds8YQ0Ad9HIC9zwpFjSgLY
	U2t0owdi18Hc+JOpVFYcDhBwREzAalxJARs=
X-Received: by 2002:a05:600c:6994:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bbeb8d0a44mr212846745e9.26.1796664229126;
        Mon, 07 Dec 2026 09:23:49 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:48 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v3 3/4] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Mon,  7 Dec 2026 18:23:43 +0100
Message-ID: <20261207172344.3616028-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The buffer of a DMA transfer is unmapped in the DMA completion callback
only. When the wait for the completion times out the transfer is
terminated, the callback does not run and the mapping is never released.

Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
or has been terminated.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index d8b4b1df2fa8..fbfabceb29ac 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -485,6 +483,8 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }
-- 
2.56.0

