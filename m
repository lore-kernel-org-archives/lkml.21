Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244056;
	b=IV/nrm9F/FLws0/b7Zv0MduH9N1ft5HWM6LLN1g8+CS2mk6oBCIf4ozoCXVDhYg2bvqW
	 Fx8M3v7DIAfweK+zwgkzkqcRsvouaZkFNjCsNK128hfvmw4pd+5Gmk9+RJ5mYdlU8DUtX
	 AlO3NDp3X5xrTw/+PVAySiRVSyrCoWQPJPX/U97B3dR0vQexyYTmaMlFDTOSohy1lJ2Jh
	 Ec5qvuSr/rUgZl0BXK/YpyI+Wx08j3MNUOi174WZ4MfRwOEhe7uYMtuaVBG9KFKcj2wWi
	 rK5cOiOP5zOsrdAhXpNFTLGIABAANprldTxqkYstnTOazpeRqJ3u97Wr0gc2Zn3ajBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0Oglk1V1GFWh3KPafhTITwboDxd2u2EzKO2XvTRR128=;
	b=iUge6RlK5Ld6WUppCuWLarsz3wNC0IGSJE13AyD5vFKPtFxown5AsWdyBelViCYvggdZ
	 U7o81bGvhE2v1287ojnXXeJO2rEfX6DhgcGZdDEDh5dpHOX2zRRxirBCCukDwLpOJmbai
	 YXbQTCFUoG9ZJEfJqDVSYa423dEjnACqQYXmyAS/m0DM18JGMxOzbbOQzs/tVGMyiEJ6B
	 rmkcQBWQ5gX4CkXli/KKGSRL0JUw68KWfg7ULCL1jYrrYUfYe+ut/Zq9zB4t+Kfqdv1lq
	 u7b/HGNVjeYZF/X4cnTC3kRH7iUo3DPJJm9vqzL0WL4VYDb3wWuoOqPi28+G+jJrjyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0i4tr2US;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAAB606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BAAB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0i4tr2US
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so112007035e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244055; x=1796848855; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Oglk1V1GFWh3KPafhTITwboDxd2u2EzKO2XvTRR128=;
        b=0i4tr2USftX2jTR46P3Dj22cKLKsrppKcdL6Ig4km/pEDsZRh9sP9sEkX6BbPLMXAs
         MRAcm3TQNEXuMRiv1HuB95WLG7eLimdjgQQmgY7uX9fkkXFCZ09K+TNmnwkUGX9vRKcB
         z6TD6by+GSVop1h838nPhHD8OCMYdzL8+DZPlXF6gvlEwzybqlHghPz6vveBUWIdPqbX
         Ld/2r4mtahRs3v2433LOq+FGvBr4+j7Uu4NgS55VFZps3I29ODdwd5rAfS98Z2Cx8Fqw
         ssJNhMHmd3YN3YI13d50FzROoSiveUrf5S22oVyEAIivgdLhaJ3UmFaPvPG6gpJaYanT
         p4tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244055; x=1796848855;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Oglk1V1GFWh3KPafhTITwboDxd2u2EzKO2XvTRR128=;
        b=kvzwgOQOoINSOMhCjpoI6odZTgfgdSJE8xi5SWZDEzJW4yqlAQl4rZj/t6asZxAL0W
         UBTmWk3a7Zo90M4G5/bXXiRClVu7MtA5Z2EJrL60uQCgaI7+NwnRgf3sBA9Z9NTx93xO
         Xk6uPcEdNCDHQlNVdYpk6Dh9srw986ikBlr4fyJZrnHqqFNlwK5bJKiPDrS+L4vfxu3l
         mt8/pydqlupE3G3o8x80onwUOE4l1h2Cbh3QFBcsRF/mCFAuCUsCsiXTsfVeuq1KzUXZ
         8D2NohzUDKaNbqVozpSrHqDpGDXR2VD7NFDxnFA0vS8iXSbmOFKP6AS7XUwri0/x7Cg7
         vDQQ==
X-Forwarded-Encrypted: i=1; AL+hErFWEUcM4z7jvfpvKAo/NqUFzFzyljxCk4VE94UFKJd1l5e/MahQDHinzVzVr1YcuDajXVnNr5dKZCVS3Hc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+u4DQpreo46i5ppqRdf90iZoVBKkR0Xdh54WYz6c20jWLsJcDE
	nueLKO1RqHgIEIpJWapFmIEULTiG4GZQSJQpxelR9bg1gdQsmxHp9YKA
X-Gm-Gg: AZFdTZdB9lLGpphq1vNnlxcWi5mMS1+ybmEvuiunxDC6MgEBnZIIV3l2Egv5h1C0/V8
	afzt8qPjMgm8MDlfPjr2fHeav0Z7ZE3a2ihHE+hKtOU1rZ0+vRzntvupTqVF7X57rdTYN8KMNdw
	ksUd+iApzhDWZTyKj2k1IioM8AjmdCAIQ/DBDA9lECPLJb5qu99Pltmvb1GBV1/0jQ4uBYGmu+0
	+klE6uJEUpRZv0x8kZDr8//4RQAeQL0kCAl7LGL8VDzFAfsr2jdYPGOSbI79u5aJDEHcGpOD3Bk
	y9zhQm67RgKpsYY5YUqNSxjzMs4pSO9YjPicL6eutZOkDyX8jfrd/ocsEDRmdQyx1Lhoq1zj/Ab
	b+u/xDF4UW7Hed+7cegWQXFVgCFoOYZfS8dQAjUXDac6kwD0J04AZXP8qYQT1gKb2tgkB/VKPX4
	hPrP9F7lJ5H1ooYEmhKqYZMx8mOeyCs3HQ4DHQuClVZ5K9ct5ebq0Ijfx/KUhQNEOoaJg3BaPB6
	kG99RbsbST1BjVYC7PCGNRV0yvMVQlDtU16owgGLEfOm+kkIJjMMmdp06Hdr9Qw8+PRC1hV3vaQ
	IVfOKb79RLQNThPmwY5B0umWCBG+OsOj8w+29g9/SKxxAXhme+lCISXiNjn6
X-Received: by 2002:a05:600c:1911:b0:4ba:38a9:85e3 with SMTP id 5b1f17b1804b1-4bb8880eecbmr874597615e9.12.1796244054725;
        Wed, 02 Dec 2026 12:40:54 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:54 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:38 +0100
Subject: [PATCH v2 3/7] spi: spi-qpic-snand: use the common
 qcom_nandc_config_page_write() function
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-qpic-snand-use-common-functions-v2-3-5dab26aeb815@gmail.com>
References: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
In-Reply-To: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Md Sadre Alam <md.alam@oss.qualcomm.com>, 
 Sricharan Ramabadhran <quic_srichara@quicinc.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 linux-spi@vger.kernel.org, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

The common function from the 'qpic_common' module provides the same
functionality as the locally implemented counterpart.

Use the common function and remove the local one in order to reduce
code duplication.

No functional changes intended.

Note: in comparison to the local version, the generic function runs
additional code when the 'nandc->props->qpic_version2' flag is not
set, but that does not affect the behaviour of the current driver,
because the respective flag is set since commit 52efc89ccf66 ("spi:
spi-qpic-snand: set 'qpic_version2' flag").

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Changes in v2:
- No change.
---
 drivers/spi/spi-qpic-snand.c | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index 23bf86396445f..a3c921f4ff146 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -1074,12 +1074,6 @@ static int qcom_spi_read_page(struct qcom_nand_controller *snandc,
 	return 0;
 }
 
-static void qcom_spi_config_page_write(struct qcom_nand_controller *snandc)
-{
-	qcom_write_reg_dma(snandc, &snandc->regs->addr0, NAND_ADDR0, 2, 0);
-	qcom_write_reg_dma(snandc, &snandc->regs->cfg0, NAND_DEV0_CFG0, 3, 0);
-}
-
 static void qcom_spi_config_cw_write(struct qcom_nand_controller *snandc)
 {
 	qcom_write_reg_dma(snandc, &snandc->regs->cmd, NAND_FLASH_CMD, 1, NAND_BAM_NEXT_SGL);
@@ -1124,7 +1118,7 @@ static int qcom_spi_program_raw(struct qcom_nand_controller *snandc,
 	snandc->regs->ecc_bch_cfg = cpu_to_le32(ecc_bch_cfg);
 	snandc->regs->exec = cpu_to_le32(1);
 
-	qcom_spi_config_page_write(snandc);
+	qcom_nandc_config_page_write(snandc);
 
 	for (i = 0; i < num_cw; i++) {
 		int data_size1, data_size2, oob_size1, oob_size2;
@@ -1205,7 +1199,7 @@ static int qcom_spi_program_ecc(struct qcom_nand_controller *snandc,
 	snandc->regs->ecc_bch_cfg = cpu_to_le32(ecc_bch_cfg);
 	snandc->regs->exec = cpu_to_le32(1);
 
-	qcom_spi_config_page_write(snandc);
+	qcom_nandc_config_page_write(snandc);
 
 	for (i = 0; i < num_cw; i++) {
 		int data_size, oob_size;
@@ -1286,7 +1280,7 @@ static int qcom_spi_program_oob(struct qcom_nand_controller *snandc,
 	/* override new oob content to last codeword */
 	mtd_ooblayout_get_databytes(snandc->qspi->mtd, snandc->data_buffer + data_size,
 				    oob_buf, 0, snandc->qspi->mtd->oobavail);
-	qcom_spi_config_page_write(snandc);
+	qcom_nandc_config_page_write(snandc);
 	qcom_write_data_dma(snandc, FLASH_BUF_ACC, snandc->data_buffer, data_size + oob_size, 0);
 	qcom_spi_config_cw_write(snandc);
 

-- 
2.56.1

