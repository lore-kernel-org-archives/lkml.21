Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664230;
	b=Dmu7QZs7Acz1ZNg42kw65S9zQl9i/n2plhhHRvefeDceVzHM/whvkpJUm7xgOJqnP9b7
	 yhXrYzajrFciiPoszeN4HvSK8lVDrdc5wlv3T7KpgbyxT7UAygLgkWLeTX0UKobVLJ9tL
	 voEY8RaaXwQtzTeKXsbgQMGaVu/UOLn49nZcW6U57OIwql5KwWfme8CZUcZyBg0CxfNVF
	 8j602+KEGqd0zxUk/AiyKIr4UcSbo0mjqnBgE6aqzFW7cSgnf956iq83mrwsJvhyG9ye+
	 8aTKCaf67d7S6tYk0JV66TTGXDX98WhEN95gzMpM/YI7ZOKMG3f+6ONnVF7gG8gkIJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yJvREzWTGlPKQz+Z9AfRzZI+9oPa/wgsksEKLBPBmDg=;
	b=MjrPqxePTKk8cN5a9RJYyUbswmnA9efrIK1mJGAu/3HnsxFrBuzmAOYyRhN4HsU4Be31
	 QLni5UxP2jQbfaV/aZt8wxT6D9EPTMZLbZ3ugRE/QUS/NKNjeMOspjG6efaSOvw8/HRFq
	 ybtctgI0MOtcjrilaRIOHHSg+nmJF9GT7NX0i2NZMfrlPIvK9fBg21UW7kuzqexNErFow
	 +W2r3wmdx/OXVEawKClZ1CcP2pO//Sh3rjqzdvYfaiuqHezLHEYmA73Hdt+InFhovQkaU
	 HxPD0gQpxK0xQV7zpSi2tEQxdzVsfaMTRPPNaxcpv0YCpLyGgIdvNWIw4pq3qK5MPBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdVE8Jrs;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2395606A686
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2395606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdVE8Jrs
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492690dd5daso2632661f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664228; x=1797269028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yJvREzWTGlPKQz+Z9AfRzZI+9oPa/wgsksEKLBPBmDg=;
        b=IdVE8Jrs3X+pY7RPy2apXCxhT9cF22uE5A9689pQPDTdZaNwIXcEk9x7c8MdOaBC42
         gwfSImjUBMGlPlBs5CdyMeQDZoCUkTOgpQ29g7R8OaHPDQ+TbH4sq34QP1iZ1K8iLUbj
         +13+1ro/qKrZPJ4pM/sNZxivHAuAf6VUxy9U3gkKFzRIZCDkLTWHukAEk0BandIQA+HR
         wM6hzKlvZZGngAROhAPV2VNmZV7TtJLk/+RK8x+TaLhlG8GUOH69ywivPmKfpFphKzHf
         KJpyA/mX1Mu7eoYsLED1Ob3Yo7v2X9IdUN+9qHjWa3O2K4gYU/lyqxGdTuSGFF5vQCKm
         GBeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664228; x=1797269028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yJvREzWTGlPKQz+Z9AfRzZI+9oPa/wgsksEKLBPBmDg=;
        b=XBv837bgdqrpO1NyNUY/COiywDtb2oYEIMC8SE5WE0L76sH90q8fGzlPaQJGgSd8Rb
         fNUkuaBjgj4C7LIwYAEUnMkZmiMdfETyLTKAjxm8M5lDlfve/A2maXJrCxvlZ1FzN1fi
         Afkok1OU+bgtYRYVsJ3815FM7Xx/M52dXQcDf/N4tU4HYTXhX/JZPl2aAmxdS2esC+IY
         AVdSTbeYcYZg4I1/bmrIC9hf2cjMS1kWtTBxi2+i/CInDiVHzJYip+gaYJ/6SiqdYEuU
         +qyFclawHfYwzRiCBExY/TAciAFw2S5aYsp6FLvV0763MDSU9WlaXIi4ODsw0jUEvhxo
         ozjQ==
X-Forwarded-Encrypted: i=1; AL+hErEtd3yzobWzT4F2GdX0IhL5hLWRBOXcGlEkCtA85foOfjxkFcvX1MiCX5t1l2dskPX8aRIYTcTd2PKlniM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUEbQAowJiEubRwav9oSg+SRRfhjeasaARiioRbFpsI9uQhArC
	mmm6JRsc0IbyQFdtZej3oLg1JcsYEH4X81GdAxHvFj1eeub4eAzNLS85
X-Gm-Gg: AZFdTZdFiLHgk9G9pY1udwm9R6zdAJQz+ZOkC69zaDK85NsHaQK1/Kh9e6HbDfyyvqA
	n+WZHfHdfI1LwZbgXvc08qT5BMRlm9HRV5ZgdQDm2xLMQIuatb09uBmjrK9q5+nDFv1HGv41fcs
	6UZ/tny48TPUCQo76jtBzvGbfh+KZanWttUc9fDLzysxZ1g6OqBizr4/Nmq/Jz9Pt0rkrriRSbw
	dE/di/5C4ASgTugy1iAVr1uE0SEOhKTO3ipB+j2CJ3IMOkV6lsHaSKw0D/afEuqIRgfDVFu/5cE
	D18yUSF5/24YZaIhlGj4Em/A8hPK24IyuQG3yYO2nwEw6l3hAfkJG74oJFXZ+0FVOSobcUypOEb
	/QPbd1Y8+qmX7zLFtZkHqOTWZ7H0yfblgXjYMjJdFSPXJw40bw7MuVSflqQe2mddZiBuxuA/vAX
	Ut6890QujouhtXjsW4qIT5KuemRrRtqKuLHfy2C8pNCviKKG6vISjc1/cNiHCTOVMsNazuF+TjJ
	kAvOCpPGsu8uedKXLkqeR5qKHt6ioLG20e0DMz9O2VtudUpgHaAbH3RW3758GruBGwAOSigvWaU
	9rAw/2f6HYgQnioGQPpjg81uVXAgL2urbkA=
X-Received: by 2002:a05:6000:98c:b0:4d1:45e4:6e12 with SMTP id ffacd0b85a97d-4d1e291c48emr22273126f8f.3.1796664228167;
        Mon, 07 Dec 2026 09:23:48 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:47 -0800 (PST)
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
Subject: [PATCH v3 2/4] i2c: imx: wait for a DMA transfer in one helper
Date: Mon,  7 Dec 2026 18:23:42 +0100
Message-ID: <20261207172344.3616028-3-mehmet.fide@gmail.com>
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

The DMA read and the DMA write wait for the completion of their
transfer in the same way and terminate it on a timeout. Move this into
i2c_imx_dma_wait(). No functional change.

Cc: stable@vger.kernel.org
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

