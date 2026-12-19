Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706215;
	b=ttm7Q/EPaZ9KczUfwcHgpl2XrU9PBDyNsgGSt93Q8tW2rF9D71zXMNUkxXgw32vRp2N/
	 Uy7RKMGYOEn5ToN3rNNK1BpBFYZ4aKXPZT0smUeew19C5WFGfK6+86SPe9M7wSlscPrWd
	 6st9cuMyM0V7rWvWQPJ/Jt1L0A3/TOpzMyOIF172Tz2bWGzOUkr4OZwbkR5AgaYiH5iSg
	 7yfgq6ORqa6WIO4pOyuAeG3PsfyDOlwcw9dsJGQycoQNMAuNlIlMpYybKg8S/ZcJD2WDV
	 NdLDj8Mqt31IdIPZgH0wk3CpbinlMB/IT4GVIqV8MH3mZ5msGLuLLcnMTSYmSS/5m5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9mdSvMcfR8zqM8bT3k7USDxWr0LnbEvXeUCbs3/9g2o=;
	b=0UouCX+OdA5aEzyziib20Eq+0+84HbYrzYjE5m358rz8+wLPsZ9fkhgKhrP5T/ULA/dm
	 Lic2gmJxsNgXB8XajG8uJIZAfE5E1ZTJsey7NuBgaOvtkj8rdbHhzcX77Ms2bPnCdMKVO
	 iPe/65dXXY/sQVaneo4rB3uEFuWHQvlT4zPePTFeknkG4xOjSr/TvYtYNHn3cth3s0ted
	 wv35S540DmJH4v79cRu8oq4YCGJt6H6auwr9hOMb+vTrqCv8eqGyTKL7Gj/7Ca5TqxetI
	 vMQhSdXMupRGjiIV52ora2Znm/rtiZ0SZpydT84wZZqU3P+NkLUeQH94lqJ8mc2nGTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIPzhTzV;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240CB606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240CB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIPzhTzV
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b95ca1837dso1359816a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797706214; x=1798311014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9mdSvMcfR8zqM8bT3k7USDxWr0LnbEvXeUCbs3/9g2o=;
        b=eIPzhTzVQedcmLLCld7FerTqtp2yVz6QLI/T1VmotIUQH0KaaJr3KEFnmkvxj6yD9D
         1CccPruU2NHzziBMXlx3MGBmd8n76r2hBAliMkuv0UQvs4DtOGHdOktKoE8u4RQKnhCl
         tRFbJIwaIN4wZt4L50nvOKIeCJ/5K/e+cY1iFsVlqHIOjk6moSBLHdVqL4DmLGpidaQw
         CsjZs7iSlv5nrcFYk2bWqttVkqZaxc2VkkN/AvUy6LQetxohJ9ozP2AewOpM0IxrCd9l
         3o5aTXOJjGnxd8aGK/BMHBLBqd1KZLcm+3t7NH8DGFjczgkr265Q8uQFDEiktHsg+2H5
         DgrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706214; x=1798311014;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mdSvMcfR8zqM8bT3k7USDxWr0LnbEvXeUCbs3/9g2o=;
        b=lfQ+h0Qvy+5TBb6PJP1mqK/qmXoWOV4+Vam7AvWiu6m6fXWPdZ/fdY0epoVi3/KfFm
         yDSItmYHC/1NMbfmyjNpv7iM+xjFOF3p2o4GwUUw/JAlOhQt+x0FcwRUi4jwqYJyPZYs
         g77vP7eUxFraVJoIzde/QcXtbQXRwreH8VOFteEScxfv+aqUyIZR6oEBwvyb1SDWq+At
         tZWJRaGsQSm3zrL2YjnNHCCLoxgFA0Fnz6ydwdVc/KY5JrXe8SMXbpSLpNmyGc+QylDK
         hXBNt5SCnpH1jyzaWQost5oz4q+uyUkG/KvnCpkcZmP79TVCvXSYACdgbQmSUAFoZ7vh
         RStA==
X-Forwarded-Encrypted: i=1; AL+hErHFFJkS8/MmbigrubTFd65t7a7Ya60w2r/AiwiFu2qtGPk5aSPO30/TjnfaRcmkKcN8rBEFurbkw4JzhdI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuB8vmvs//sf6lJCgwN4rF8+C4H36fHHIaFYSsFcI9l8ZHflvD
	0Iipw3qsLf7pujk3I3Xygq286B1FhCOmtoUGnNq5zFRMtCvZTxScUNWM
X-Gm-Gg: AZFdTZeQLS5c8sSESi2YOr/sK1HCqqNR9koiQyZbxR5tbTKEDhAz9W4NHww6WHwOLjE
	AvkQ0bOzaCRp0jeJ3/XqjjIqOnZjfq9y8dl9s4wRgGtchfOllq5q9pfwTGQWHPImTyb/9GeCN5N
	4anFrkcjtF05Z4lMctXEWXyT1xMsI5aDi7NSzbVdh74SB5jQVXnToi7cTHpyElMzlTSBa/02iYg
	I17p3zpC2i0HMyIz/KJMOol+yo3T2Rw+kRskkarl8/3dQcP0R4wnQgNkHplgkV4RktVlOJOZRCx
	2zZNytYuFAy590IQMZydDK9WXFudYRIaUcSaZ7xH0Zohd10L7uQljYk3KfpZdSsG1qFHcYKXVy3
	BoHoDmKOabV1bJLcq0rsc3tz/mJMZSKLBQFdqdK14fBtgzuXcnfKQbCTw5nlUvrtiz+6SKRTy85
	zlmbtUmYV4q8n4kMvb/E76pdq4RE4HTblCc/opDgcVYMTBJLLmXFMoej8Kdn2IaSNnwboAITxtX
	m8nO2nFfjRpssviiAwzc3VAD6Ot6DOvIeg8eC2I+NhQzYsXardIIWk0j6D+APodrp8Q9zX0p19Y
	zUR6azhYmADbupP7i85pqk+D4R3ioDA7KmjA9Pn+8pfWxv8/Qn5oSq6/8rNu8hSWPDv+/o0EpJc
	K7bF1P341W1ud+LyY5za+tjztyzvt
X-Received: by 2002:a17:90b:2e51:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b9b34872bemr2079884a91.3.1797706214548;
        Sat, 19 Dec 2026 10:50:14 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939d534sm5471287a91.0.2026.12.19.10.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:50:14 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/3] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Sun, 20 Dec 2026 03:49:50 +0900
Message-Id: <20261219184950.913310-4-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
References: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

risp_conf_dma_prepare() returns -ENOMEM when the ConfigDMA buffer is
full, but none of the rppx1 block handlers that call it checks the
result of the write callback. rppx1_params() then returns 0, the
remaining register writes are dropped without notice and the truncated
configuration is queued.

Keep counting the pairs in the writer once the buffer is full, without
storing them, and fail risp_io_params_buffer_prepare() with -ENOMEM if
the count is above the number of pairs that fit.

As the result of the write callback is not used by any caller, change
rppx1_reg_write to return void to make that clear. The rcar-isp writer
is its only implementation.

Not tested on hardware. Build tested for arm64 with W=1, and the writer
and the prepare path were checked in a userspace model built with
AddressSanitizer.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Suggested-by: Niklas Söderlund <niklas.soderlund@ragnatech.se>
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 .../media/platform/renesas/rcar-isp/core-io.c | 21 ++++++++++++-------
 include/media/rppx1.h                         |  2 +-
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index 611dfbea52ad..1385d070f88e 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -503,20 +503,21 @@ struct risp_conf_dma_write_desc {
 	unsigned int count;
 };
 
-static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
+static void risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check */
-	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
-		return -ENOMEM;
+	/*
+	 * Increment the number of pairs but ignore the write if it would
+	 * overflow the buffer. The count is checked before the buffer is
+	 * used to detect the overflow.
+	 */
+	desc->count++;
+	if (desc->count > RISP_IO_PARAMS_MAX_PAIRS)
+		return;
 
 	(*desc->buf++) = desc->base | offset;
 	(*desc->buf++) = value;
-
-	desc->count++;
-
-	return 0;
 }
 
 static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
@@ -541,6 +542,10 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
 	if (ret)
 		return ret;
 
+	/* The writer can not fail, check that all pairs fit in the buffer. */
+	if (desc.count > RISP_IO_PARAMS_MAX_PAIRS)
+		return -ENOMEM;
+
 	/* Fill params header. */
 	cpu_addr[0] = desc.count;
 	cpu_addr[1] = 0x0;
diff --git a/include/media/rppx1.h b/include/media/rppx1.h
index 2e761046db38..0ea4c7e41265 100644
--- a/include/media/rppx1.h
+++ b/include/media/rppx1.h
@@ -27,7 +27,7 @@ int rppx1_stop(struct rppx1 *rpp);
 
 bool rppx1_interrupt(struct rppx1 *rpp, u32 *isc);
 
-typedef int (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
+typedef void (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
 int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
 		 rppx1_reg_write write, void *priv);
 
-- 
2.34.1

