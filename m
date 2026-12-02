Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244055;
	b=l73kHb4cOUxFIfDRGthtdlpvQuTOzFLGOImUwY8rClS7PvB1RYa5+QthD5JFGH9A2nJC
	 bPQ1zFvO4O/uHCGXut6crAZT3KranJ8laRg2p13T/sCGZd9V2b6yudnmjfZEKECrehhJz
	 PRCzorouoX2XjouGLIKbUqgdTp9V4s/8jdxEKORVhCVWkmaXY8v/rEy3wxWGa7bT4QIIt
	 DVnY2vSEAahBmHQiixOH2KGq62VMor/mD+qgH73Y/b66Il4TtIzUX5esMM6J4IjLDJvH8
	 1AcR9Ch1agqpYQMcYD3JVf30vQ5gNbjtgPtNi2LmB99dTOHTLPFLjZUe3AOUT1tvcpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=N3ueSKIkS1fzkKvfRJzN1EH5E3kpem6HChkGuRAugJM=;
	b=PnPtKgaR36VYvblgs4lAtZ4tHBsZ0cMGX3P6v1psoywqRwI/uTBp/qHWNSiwwQigCilw
	 sjJjceBJkBe4SCKw7S5sndTv1wMk+HUK4+umHgTtQhSC9SnRVEtHWSbjGETqoTbJmLbv/
	 er3xb25Thw1dAerBMwcESsUATbYvsG/dFMnsFwxrKGwVN8CJ2iWqYDYPcxUJoiNrdSYA/
	 eXhaIT7/+PguLYvhuisht1lJB946aFdVNPTsMJE1MKwzfthROE/AnWh6lX1c181YdEsIb
	 XkkzQm0MTclVoyplqRbPudoMRqetF+r6F2/9xnXJ6krcI63eZRJzDZQ6K6LFfOc5ICA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OzLKWCMS;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30CAB606A33F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30CAB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OzLKWCMS
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so126033725e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244053; x=1796848853; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N3ueSKIkS1fzkKvfRJzN1EH5E3kpem6HChkGuRAugJM=;
        b=OzLKWCMSvVzeiBJBca9KH/s6BPq2iqbLQbVeINkSLlGEdD+pxsKkp1+K/LBBtn+RC6
         pRQ1Ap7qTCqMMkD902JET0kOxIE3+lKtLoCl+BgwqAlStzVRiIBkdyvOUh7GthGb5nhX
         If13ictgWlK82pcgZ8CrJw5K6CpzAoFR0oMlyrwfRLaqUJyBg4aPJOxJGJtjgn+084CZ
         Nvr49AC/9uDkmFPga1AhPx7YcjaWjLJpfOgrrm4o5LaV0VkXCijwzvrpVg2QIyz8s2HM
         Gz41ox4bQoS2Bvxd9RQKDxCFXH3PBhctk9LfdDzdbCdQ60lM/HRZ42IBrw7r+qR1KZwG
         F+IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244053; x=1796848853;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N3ueSKIkS1fzkKvfRJzN1EH5E3kpem6HChkGuRAugJM=;
        b=eJ9mwa5zOy9r0E0jCktPfH5pgRXj7ROaQsBiKF3fMQhyHEbT5pFhqxKa4DtTZDcoN8
         CpdAh+1pQ2RWF9xfiXuzSeSsgTgbLXI1DXReuhxgynH2UaC4G2XvWKBfjESFNyuR6Vxe
         NQLXW4nampxREkeIZ7do0iCjiyYmTqQp6KrANzXlrZC+PyRuy7WZQ94+5F4ONdInC77f
         8CxQOVlZhFdGOptK+s5fo2alvTQpk7d6N7rYUbw76zEG3Wb/KRM7hE32PcRO987zCvS2
         iC7wSXhF0CCyVDqSc8ipN7UWBI/Vuk/AuO3wlwril9ysHY3pKGkkRARsbc9qVsuEXBKb
         YSgQ==
X-Forwarded-Encrypted: i=1; AL+hErHIwlw7VDpGsDJVv/MYhvtO31p16sf3Om+PLhW0ifPMzEB1/Pec8tXdlgEEgkft8QqZ5hVACR/jkVUdvjQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FoGyd4wbcniuGAiV8fgswBMR2Qg7frVYZkOLQItsEcvwambjj
	teCPQpRQ1ADLG+CCdCYymK4DCPXrRmLA+AqBNCA2L/HNnhcnEQNR0rfi
X-Gm-Gg: AZFdTZd06qrYI1fPXbOQpzQTDxer+Eh8d9MQGaTLsPoMF5mIbzXz5nyntbqv4bZ8i1N
	fN238owlp5q1vZW9NroMCH8Nf3v16SFqrMIMYsiK1sXEexbg/M8zIcN6eozfKgtlLUPcwkebOyi
	bqUGJZ83mva/dX0KT9uOSG/GR2z/Jn/52GUqPv828IwOb3fLUyKP3XWJyXQ0aFZ2Yx2XFdCrPk4
	o04tDUWvAza2fdMmxXUC/1FGUTHj3mdK6LFbNVhw9UyVSAYFrBHnEbqdIjXEEUPa+8NI+W8LG3b
	SGKt92lFa+XoLmoORb/FMEw/P6LxOMFjppV9o5Aq+fc94Q36ZKtdkBF+cYTN0Td7eKVBxAUPRKW
	BvDpEd2Er3Vwi7MdlkVclm0k/sysbYC06XntFUgO7rlxNxs3eS/10bbbt0woDbeT07OaDFZjRWP
	gvgjsfx04f0+VOiMYq2i2BtoEMHIZw2MdCtQcj2PrLqZ/EV+zlh/uJSASJqDeAQRd0y6BMF9dWt
	aFg+jLUH6ks8Q5pMEW0U4AS/YJgMYwea9afeNBIqgdYK2KRb1V23BogfEpr2kss8hnwntAuECi6
	5rpGAKgA3zZYNyLOMGViYcbZUuB9sdSNwwFJDLQfUZ3aNNw7gSqbPRLHswg=
X-Received: by 2002:a05:600c:5493:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bb8881c734mr904124265e9.7.1796244053473;
        Wed, 02 Dec 2026 12:40:53 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:53 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:37 +0100
Subject: [PATCH v2 2/7] spi: spi-qpic-snand: use the common
 qcom_nandc_config_page_read() function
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
Message-Id: <20261202-qpic-snand-use-common-functions-v2-2-5dab26aeb815@gmail.com>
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
- rework to avoid depedency of change-id:
  '20260922-qpic-snand-fix-singlecw-readloc-c4c89b4369f5:v2'
---
 drivers/spi/spi-qpic-snand.c | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index 1f5d67c9be36d..23bf86396445f 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -518,17 +518,6 @@ static void qcom_spi_set_read_loc(struct qcom_nand_controller *snandc, int cw, i
 						   read_size, is_last_read_loc);
 }
 
-static void qcom_spi_config_page_read(struct qcom_nand_controller *snandc)
-{
-	qcom_write_reg_dma(snandc, &snandc->regs->addr0, NAND_ADDR0, 2, 0);
-	qcom_write_reg_dma(snandc, &snandc->regs->cfg0, NAND_DEV0_CFG0, 3, 0);
-	qcom_write_reg_dma(snandc, &snandc->regs->erased_cw_detect_cfg_clr,
-			   NAND_ERASED_CW_DETECT_CFG, 1, 0);
-	qcom_write_reg_dma(snandc, &snandc->regs->erased_cw_detect_cfg_set,
-			   NAND_ERASED_CW_DETECT_CFG, 1,
-			   NAND_ERASED_CW_SET | NAND_BAM_NEXT_SGL);
-}
-
 static void
 qcom_spi_config_cw_read(struct qcom_nand_controller *snandc, bool use_ecc, int cw)
 {
@@ -591,7 +580,7 @@ static void qcom_spi_config_single_cw_page_read(struct qcom_nand_controller *sna
 	__le32 *reg = &snandc->regs->read_location0;
 	int num_cw = snandc->qspi->num_cw;
 
-	qcom_spi_config_page_read(snandc);
+	qcom_nandc_config_page_read(snandc);
 
 	if (cw == (num_cw - 1)) {
 		reg = &snandc->regs->read_location_last0;
@@ -769,7 +758,7 @@ static int qcom_spi_read_cw_raw(struct qcom_nand_controller *snandc, u8 *data_bu
 	snandc->regs->exec = cpu_to_le32(1);
 
 	qcom_spi_set_read_loc(snandc, raw_cw, 0, 0, ecc_cfg->cw_size, 1);
-	qcom_spi_config_page_read(snandc);
+	qcom_nandc_config_page_read(snandc);
 
 	data_size1 = mtd->writesize - ecc_cfg->cw_size * (num_cw - 1);
 	oob_size1 = ecc_cfg->bbm_size;
@@ -874,7 +863,7 @@ static int qcom_spi_read_page_ecc(struct qcom_nand_controller *snandc,
 	snandc->regs->exec = cpu_to_le32(1);
 
 	qcom_clear_bam_transaction(snandc);
-	qcom_spi_config_page_read(snandc);
+	qcom_nandc_config_page_read(snandc);
 
 	for (i = 0; i < num_cw; i++) {
 		int data_size, oob_size;
@@ -955,7 +944,7 @@ static int qcom_spi_read_page_oob(struct qcom_nand_controller *snandc,
 	snandc->regs->ecc_bch_cfg = cpu_to_le32(ecc_bch_cfg);
 	snandc->regs->exec = cpu_to_le32(1);
 
-	qcom_spi_config_page_read(snandc);
+	qcom_nandc_config_page_read(snandc);
 
 	for (i = 0; i < num_cw; i++) {
 		int data_size, oob_size;

-- 
2.56.1

