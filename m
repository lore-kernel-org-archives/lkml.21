Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753444;
	b=0QfSG6hw8Xl8vfj1LBaeFtqKM7jEtdYG2qPg6xDHZiXEbdaSTHleru8dA3aY+ozK6zuR
	 bd/p9M7avDc84XDvqSwgm/p5RBU/uKvGQeeUHhW3V6sIzfCF3B/KxFpQpkWk54o0jd0L/
	 AmMamS6Pe38T19dfahIQ0bnc5kY4E7d7Y9cC8KTDNWG8IUXYon3xh54cL9iZYnHogplkZ
	 Ozp9xdk8YTKPBtfJbtMwvu/uSJaU5l+bSELiDeGSusYC6rr6wkc04TYznP8NiPdc3Ejuw
	 a6OsCz6FSnHk57UdkVt6LpmiREz18IEgJhybYGyRmVWh4rAr+abQC2PnLtDGKJNe24Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ett1gxjVRB8QU0/31St587xIw9zQ6invp8exTSJT8NM=;
	b=blTy4p3Y1nKIN+NwhOnaVo/U01ffoZeCFQpxT1ER/yCrgQ8L5lJ0kp0Gc1m1N+BDnkZC
	 EvnNv2H2HQN2A4Jiq30tojkiRp7osPe8xz0a+H6E+Y9sKRlDzZ02L0xfaaDGBMo4Zidbl
	 eU6lOk3sRqQYXG7iJubE9DZmzqEftQ8lWKH54ns6zefOwnc6IIiYqm+B1x9qwvJN4IPmB
	 BAd39bnaeiX4pe98hZ96ArlsIOCbVrgXpauqGeC2pElm2zSehS73Ur+/ZnwPawoEFK/dp
	 uP9Qa9k4FjEr2MgZZLfNkM97n4fm9nXmjzkSfRQRcgw0iGErVW490AZWH83hoy7h39Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpxdtaer;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A094A606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A094A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpxdtaer
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4b467581b98so307785e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753442; x=1797358242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ett1gxjVRB8QU0/31St587xIw9zQ6invp8exTSJT8NM=;
        b=vpxdtaerUE8Tf2cInd5HN4Bj5HUnls+5nrnbzxVo405qNZzbEwiQ74pHRV2UnM7yGw
         uiW0YTUX+76+DM0Ke04KS45Hsc+KPyeFpQCcra1PvaYaKM9QjFvHvjBBA9Uy96tuZ8HY
         EIpjl77cxA+i92gZlczH2KnSDVfg1sippD32D/N8OmfpmwBCAq2kuLMaeZBt5DNxSnDt
         9M3K9bMoM0l7jRWhSxm+Wrukwh5En5mLtQGcET0roHX0js4wK1o+8bZxmurNkYCRneSi
         pFtl5tEDO4Q37l+q0aH/itq84Y8jO3VAK99joUhdSYx5KtH2VduOidA0NoVOtjEDJeM6
         XPtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753442; x=1797358242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ett1gxjVRB8QU0/31St587xIw9zQ6invp8exTSJT8NM=;
        b=j3nwZ5jpTpMSRQ66RwlJDDEzJAIfDfDAbvpEetmzDcPA+enmdG2zMiDgLfaAqV1aos
         Inz9YQhQDzaHU7XAQ8ViEvMQLJUUqh2u5wrP8rthZ32IEZRTZeigNwKk69akXKFmPUmz
         PfTKloGHa1X3OxKNEI2nYkQzjqXXlp6SzFxzZ7b8sma50Ttz+D+n2UnnEreY9Crq2KCQ
         Qo4kaVaqbntgLuF3sz7I/ebpFeYOYSYiZP82KEd22Tex7Ewyq52+LZT+XeLiW2gFdpS8
         ThnTfxCTIn43mbTZ0nLucY7LyeHDsLyugUd0Y1ya/vfxdQm8apcjh8aCavLfx8mPunbk
         CAnA==
X-Forwarded-Encrypted: i=1; AL+hErElU4D2SDTySxJzO3y++PCYjMraz2ACtvZ9bkwMBqZMH1EfxmhV9oECPjdeMPqbcU+yDLos6tkUYEUwKsc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xrtkcdV6JWuh586/2XABj/jrDxlcqvfoZejYsmqkI6tJqF2Ic
	sGqJG83XTnMkb/r7LLPFYd26E108+n/BEe084oXB2ZX06VsMHHIzhhlQ
X-Gm-Gg: AZFdTZedl3nGfXNfHXmF5/MOgvTaUmP8Wz2kEVj1ZRQgVMHVxfIst81Z63D5ep5pil4
	OJr73M44bOcibz64fzzGNPxeyiUAqaI+YKCv1eaL9+eTJ6ZTjEsB7NjiejulW56jdbzWJhJhB+7
	1XzqcVvz3bhNP3R+gzsJYliUDIyogAzMMtfEz3mTU2ua1+Yl//lwDwDQVWZG5HhUhP2+bfoWQjn
	zvuI34CgRib4SHqmIxjeQuz2LnOtajOS4mljaYB26L6ZWnDfkXO79UewDR5yf40Y3jHsuUDb7Bl
	/hCkcq4RgQY9R1duUvwwK1S/G3mfh9PuQ89uFk2Xas4OKjJtjdDpmVi5bgxaxmCn9gNnm4RTcWu
	YVfuSvI/r0wCKQYkHRxcjS99nnQcLx6eWmcK3w/W/zeopDET/h3kSAJ3XbZk0wsea6p7DUAKD4L
	VyUpkddUxz69RWWrsTltmIRz/b9BxocJoJTKrxrdVamLIFRpXfESHdZDQBUHVzL6VFFxkaGy4lZ
	AtgdQLhZCFe3SiTdDhHGBDJehUcAoUhM8rv+CDVvmYYVFpceJVWD4oEyhJbb28/5tnirW4qb7rB
	vt8TCtDgEmTg74sgFC7UpL9A24gVKyr0xNDeX4Kn6CGujyDXArylnO+a
X-Received: by 2002:a05:600c:3114:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc0ed2dfffmr3249465e9.24.1796753441633;
        Tue, 08 Dec 2026 10:10:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:41 -0800 (PST)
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
Subject: [PATCH v4 2/4] i2c: imx: wait for a DMA transfer in one helper
Date: Tue,  8 Dec 2026 19:10:34 +0100
Message-ID: <20261208181036.1795541-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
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

The DMA read and the DMA write wait for the completion of their
transfer in the same way and terminate it on a timeout. Move this into
i2c_imx_dma_wait(). No functional change.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 37 ++++++++++++++++++++----------------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index f20727ffb5ce..d8b4b1df2fa8 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -474,6 +474,21 @@ static void i2c_imx_dma_callback(void *arg)
 	complete(&dma->cmd_complete);
 }
 
+static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
+{
+	struct imx_i2c_dma *dma = i2c_imx->dma;
+	int result = 0;
+
+	if (!wait_for_completion_timeout(&dma->cmd_complete,
+					 msecs_to_jiffies(DMA_TIMEOUT)))
+		result = -ETIMEDOUT;
+
+	if (result)
+		dmaengine_terminate_sync(dma->chan_using);
+
+	return result;
+}
+
 static int i2c_imx_dma_xfer(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
@@ -1192,7 +1207,6 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp = 0;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1217,13 +1231,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 	 * The first byte must be transmitted by the CPU.
 	 */
 	imx_i2c_write_reg(i2c_imx_addr_byte(msgs), i2c_imx, IMX_I2C_I2DR);
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* Waiting for transfer complete. */
 	while (1) {
@@ -1298,7 +1308,6 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 			struct i2c_msg *msgs, bool is_lastmsg)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1321,13 +1330,9 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 	if (result)
 		return result;
 
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* waiting for transfer complete. */
 	while (1) {
-- 
2.56.0

