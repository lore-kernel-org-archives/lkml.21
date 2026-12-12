Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036288;
	b=v/n+4NZ7ZJ0zEpXRyrvY5aFlwRdxU03uEeyNQej09SmFNwXOtvVYJ882nDr8qqRr+wGk
	 V0wjpDbxQ6yqXpfRBYWo2T7r61l4dgx0AeN19eLH2cZ3XkAcHnzzVpf/Dt7GhHMaN/hFm
	 ifLzwYBN49arVRy0dqRMON4EZnR9Zw9Zo+UlcpctYt8BpAE+HHpLVQfvptSh+lb494Aq6
	 VsXYAFsvToB5lQUImCGfzQ8MrGIPQtSl7Mlcu+s0+05+l2nYLPSifuRVK5whJC38RhHrP
	 khTFd/idySvs2/FgtQ48jKYqNc1rXQ835oSNk8S8bmZg+zo+/sQifEH1pI5Q+k0imbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AmYuV2yYOVCcVTDubmuIUEFwQZ1CsI8BCMqEbfy6B/Y=;
	b=lYdnbin960J48EjORFWLZUSXgRgwYH8HKF227Sqefu5dk/A8Z2Mc6KMIMYUHyC74opta
	 5+BFroBuvvispvrLmLAvBjfaeFr0SOXdPbqyvqEsJOZ1H9cEvN+KkSk9x0ZlScrX7VsBH
	 0aHYWArYFjZ6HQk7dOMWRnSL3+C44hDBYQl2iXU9KpKCqK6gghvy7HfoOl3vGiyhtac9u
	 bwol6d98S9gJyhVe0uI1OzSg1YMZDTbfWc0eldVptJ36uNChqlZqsBQFt5daIUuCWqpld
	 WngM9OYwAV2xyzM4vxhuVs6OMlMM3p5ZLFTLmHdS9xObqAlhylwsuAQwbpRSUuvs1ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qsjzqAUG;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E98606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E98606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qsjzqAUG
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so700490f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036286; x=1797641086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmYuV2yYOVCcVTDubmuIUEFwQZ1CsI8BCMqEbfy6B/Y=;
        b=qsjzqAUGwH0wIhAp1RulezZIT9QDCdTwB4jDeJFm45Cb6mgFNAQQOk0FuK0r+Hu4I5
         xfQY5TYJe8ljwi7/wDzzfnYZ7vj1zDnotE27Qftg1MRZKCgKBD+OCTiRXy/GgLB1GdQ0
         f2StbHKoLiGoKXXJdcymPQWNZHoS1Mt2OqhjLpBH+y5DvTVVl/7j9kSra9hop3keGad6
         GsHltQepPsM0A4ZhzLX8aYNrwAIFLpNvEXUWyXlBp5/XXtm+5pk7/I+pBN3Xzx6PWk8/
         e5T/q4S9QOz3UY1U3BD+Am0gN33OD0jSJWgvb1fji8rHYYWTU/A+piBokCjf6KgNdIBA
         xzbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036286; x=1797641086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AmYuV2yYOVCcVTDubmuIUEFwQZ1CsI8BCMqEbfy6B/Y=;
        b=VehHF8b1brOxF4Upygpy59ub2xXn0osbVfFwDV0gM1ke8mGKxVLsS2VK29I0Osf09f
         sLO1a82EVqhFNAJyYTkVs9HXNntvFZcmVlJvnR270QqMbUCtxWMBsJGj6STjPgxdPbI1
         J/q6xgnhXsCCHqmVkFxuQZ9cxFuXRXxSnyQjy9qQ9+0zscLgEKhJJVTVBmuEE8JbpIhM
         aIlu59GWp/lWN9XcEhhxck09kYCq0wbM4rA/dhCaK3I3T/QP/dpPN/9QTHubkuAa7LF6
         Q9vUW25qBs5ur+H/p+mS19wlcAPg9u2bOLnkyQSdFHIQ5ni+fJTzKTvG8RFB6y9vw72e
         g5QA==
X-Forwarded-Encrypted: i=1; AL+hErGY1cZwjLpVdQLFCZ6uU6jfmU0KlS1hLbAIiYT2OBtAcL03QzFJx9ZDPi48Bls3FZZ0S1mQDRpflMDsG5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8+f/vJSyoA3D8x5pXHE2/g8hx6ckvmgE41h83jfJZNG5Sdkr5
	385+a1+beCp2JCVazdYOt3W+TQUotdES0YFqHsAoJunlSiF4uS7B73I=
X-Gm-Gg: AZFdTZeYl9Dn7vtw04T2Ql3WEtZmvQ8cpQGdIpK7wY10sp5aeC+8Xq9AQAsIKQF0oGY
	qny3Pllg5F1Pk6D8qnpmXAo4CTJM5QXer1000nhKsiwUbC9ExWbJG9vLKmf6dNlWBSql7TC5uQV
	E2KxnfZ0/cINVh9oaa0qzMVho+I8TYQzFV8e0MA7Pc3ZLmjopHHnE52Z/xiulq/6T829qjbz8PD
	WNeIuUdYrGiLu4CV3zY/D8HNZaK3gW2YoYaeAZloswdX7PF/yod7GBHoDVeY2IbV3qyc3refRoL
	+sBPcdfZc/q61BwNgLPc/o1QQPDhi3ekRSdJT8F3y9o+GoAGpAGqOB0W6S9eThxE6EIbKdv7CeO
	H2uXcfsUVQx1pEy9kSbQP2Sv7/kkoKpV5S5QdHPZ+2OuiMjMu5lmdWGecPUzRg3JT2OVjnx63fX
	hqsF1RjQmIyy4QR6nD68Z9iyfS+q+BWcZiZVgCbghgSPLYCuv8i6Hm2Oonuvc0GMfOGIvqe40D0
	0oSK0CJ8awPEZUzdQT6GLHLoVNX3lM+Tm3RmJQXB8uph6n0elnVHbgc9gH8tlv3y73qdxCI6Tkx
	73OYOyZK1e9gwOTHghV8XYAgBxpMDy+pdRTEX+FmCCodNcm30ivyyzFS2mL2puoisFF6qos=
X-Received: by 2002:a05:6000:200e:b0:4e2:b53c:87b9 with SMTP id ffacd0b85a97d-4e4b74d8bcdmr1513503f8f.25.1797036286455;
        Fri, 11 Dec 2026 16:44:46 -0800 (PST)
Received: from gm-5411 ([193.207.133.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm9159988f8f.28.2026.12.11.16.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:44:46 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 4/4] i2c: imx: unmap DMA buffer on transfer timeout
Date: Sat, 12 Dec 2026 01:44:16 +0100
Message-ID: <20261212004418.25588-5-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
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

When wait_for_completion_timeout() times out in i2c_imx_dma_write() or
i2c_imx_dma_read(), dmaengine_terminate_sync() cancels the pending
descriptor without invoking i2c_imx_dma_callback(), leaking the
dma_map_single() mapping (and any SWIOTLB bounce slot).

Move dma_unmap_single() out of i2c_imx_dma_callback() into
i2c_imx_dma_write() and i2c_imx_dma_read() after
wait_for_completion_timeout() (and after dmaengine_terminate_sync() on
timeout) so the mapping is always released exactly once.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/i2c/busses/i2c-imx.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 89f2b764bbc49..45c6b200ceba4 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -1220,10 +1218,14 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 	time_left = wait_for_completion_timeout(
 				&i2c_imx->dma->cmd_complete,
 				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
+	if (time_left == 0)
 		dmaengine_terminate_sync(dma->chan_using);
+
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
+
+	if (time_left == 0)
 		return -ETIMEDOUT;
-	}
 
 	/* Waiting for transfer complete. */
 	while (1) {
@@ -1324,10 +1326,14 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 	time_left = wait_for_completion_timeout(
 				&i2c_imx->dma->cmd_complete,
 				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
+	if (time_left == 0)
 		dmaengine_terminate_sync(dma->chan_using);
+
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
+
+	if (time_left == 0)
 		return -ETIMEDOUT;
-	}
 
 	/* waiting for transfer complete. */
 	while (1) {
-- 
2.25.1

