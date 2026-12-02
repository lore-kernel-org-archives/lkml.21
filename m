Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244054;
	b=Ev8dApCdokd8MdOsCxW4ie5PceIie4sP/xecM2LsmFWV3bAosj2dONnsirlptey/2NjN
	 l2FSBxKNc+esdLUefEnEuWzijInm37HueTu0uSSQWlCfmrNsDFx0Df2NnlaPiijbAJgiH
	 +oNor2TlVT/vaNNzRKx5dO/1UPt0+qlX+B/HxCiVwD6QWg+Pt7zK3CHSmy60E5AkNA3IE
	 UwcFemUCicuBs8Op8m35FdvddmI47e2OTQKoT/ZhNDKXbVlIK6OXOHnlm69l2dAq1+trF
	 qsztAc5P88dyzs6vEYwKJh+Pk2QHXy83c7dPjSFZtpjFV5WwluHydlBCdZF82jPSVuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KEj23K3Zm/FUcPLxtc7v9hmWP/Fx8LrDIZcE93PRaVo=;
	b=fJavIxOSlzDG5Y101f45ZfZk2hHIIorFuCegUVWCN1iQSIFbLoIhbg4F5Q0fJ1Td3lF5
	 3YSUu08Bw5wtjefNcEW0u4UmTkmmsP/H6iLSsLF/3UrR0bqCbOwvXYKj8KDlaJT/7Yxpd
	 UQMUtTITiyFMbzYYQIi3eucb4OW1XP5lCBRpcdlE3AbhY2YkfaWYWvZJy0NVXiYd9XmdV
	 pmIOfpNyGwqDOOZeV+JvQH4vY5lWkKp//LrzSIwMYyIjRD2CE5CxTrYBWA7lKB7tJu9AS
	 C10AuQK6+x65ScX8z5vkkRmRQone/JFoy4IqQxuRyvjkFedALIf+Mnu/AgHPCNnfmgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x+M5/muj";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E31DC606A337
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E31DC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+M5/muj
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b467581b98so125736355e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244052; x=1796848852; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KEj23K3Zm/FUcPLxtc7v9hmWP/Fx8LrDIZcE93PRaVo=;
        b=x+M5/mujtAX/hvnbTuWd/YJdmnZWNTlJg7wxfatTzVyQfM3SRN9Ad38V2ASImDW3Xt
         QCGti/CqByYxfc1LDOHQFmNE3kdbjT5uxIx1fKVwQy0cvH+MJkayI/4xbyMJ70WSmO3K
         yYO6iK+2LMkkNa6uZdq+3W44OmHSRKL/xumBYnp8g4HYU5meZeJ8ImDfj9R7uGlsbpMO
         wGZ7u9FLMMkP60kbkOgndqT9rrEYdRHcOfiMiZ1TqWVykSaBEmJpb+siqmRflb+6M07r
         pRZmBnnSuJ4H51CdPlSK7zRB15hbOJFr22naGXVnR9kXwib+gm6SqC5C7czxtxzT6dYM
         DFEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244052; x=1796848852;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KEj23K3Zm/FUcPLxtc7v9hmWP/Fx8LrDIZcE93PRaVo=;
        b=YqZaQY0nY3lqga8kbMGrzwYEt6hAxUag/Sk3EfoaTHPbvspjxKxEqll44AtzBJhD8R
         aiN4EyTYCvTebf7wn8EbDmy3hLrg22hiih/MSjzyAifMRu7kMVSyaiWaUEPLqyBbII2N
         4Al3V1lmxCZwhIkIgmMgFJQhCyp1ZQoMRUOhTzAbAE9PsxIxZ41b+95tCNeukBCHJ+MH
         2FoU9YY745B+JnIU4fifkMy61nR6rJsdByxVt/CMBOm8yuGtjWrp260rOwUAo+0vYexk
         h5Wv0KothciwfXYWHN+tTcAL5xBepkpPqDeaLjkTqw7EDkzCMAYHN5ECc9UTSCFKWEpI
         hPQw==
X-Forwarded-Encrypted: i=1; AL+hErH00XOSU3sKm0AoC/8sxMZpScp7k/cdxnDPlCsFCnzA9d8aruvP2SEYx0oChNVO0YBxfHNLO6mK3Al4V7Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6HvVT9L2RNQ94Js7R7O/cy3FLAIcoDPcy3mhSMy14KZrD+lco
	7xwn1sFn+GIE3jrBfn0q6yCtRfsl1cEAQZI6bBh14MPw42NsSvkYjicu
X-Gm-Gg: AZFdTZd8L3epZ2YnMkSqnLmO5nZJS7q9TpPYF4u/rXdmY+9q61SUDTPCflGVblJUMYw
	x4VPhpK6G6AZrKmkWZRIGF43ucYgGkB11YcKoznvzb/4Zah6UeYRx4OP0Yie1mY7K7fFJDkQi/y
	ZGm5Y7LlsMH0EDm7DelcTgexlCoHr7xlngE1hR4Dcjb/ANopLYTRSOb6vg0uXtx4PmFnzBWMeef
	Kx1vS/Xi0sgvy3c982jHzCD1PBhnqN56zmAGgOhmpxCRQV3ZHV1mgMOAmRNVk0676+w8jlySX0e
	3jf3H0Et2xR618Rr4oH3b5YH1q8b8NpxE1Hb/Z5xcnOxjiw/gDohD1NLDoWYvR8B/jdPQTpTd7A
	lU4ffimYonIcdEeO5nE0tbTMnjxXSsG7APycQxygmUGGkjaZ+XDDVavsQw8TPI0TcB7B34hs2OB
	O3aU0jh5Kur3GMWFWtQGeksxxrK1hVn2pq3ik/a8esuaSQJ3fwNDa9ru8sDp3WZMR5/ZUqIEHlu
	NgKWQcQgXBnMyZxj2ihCYo3B+6ZEO/kIj/mrt6n+n03ixKLPmJ1JW4GDwX8ntPnQaokf5ranUoa
	brgEskMkgCF9dExZf5STjnzBAAfZjKM4svUde4uIc6UMBt55hpKXobtyb11OwkZOiK39iuhnLFG
	DT3Un
X-Received: by 2002:a05:600d:82e4:b0:4bb:6847:7927 with SMTP id 5b1f17b1804b1-4bb8882677cmr845372235e9.7.1796244052362;
        Wed, 02 Dec 2026 12:40:52 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:51 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:36 +0100
Subject: [PATCH v2 1/7] spi: spi-qpic-snand: use the common
 qcom_nandc_check_flash_errors() function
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
Message-Id: <20261202-qpic-snand-use-common-functions-v2-1-5dab26aeb815@gmail.com>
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

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Changes in v2:
- No change.
---
 drivers/spi/spi-qpic-snand.c | 20 ++------------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index 6cb6e02d2498b..1f5d67c9be36d 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -603,22 +603,6 @@ static void qcom_spi_config_single_cw_page_read(struct qcom_nand_controller *sna
 	qcom_read_reg_dma(snandc, NAND_FLASH_STATUS, 1, 0);
 }
 
-static int qcom_spi_check_raw_flash_errors(struct qcom_nand_controller *snandc, int cw_cnt)
-{
-	int i;
-
-	qcom_nandc_dev_to_mem(snandc, true);
-
-	for (i = 0; i < cw_cnt; i++) {
-		u32 flash = le32_to_cpu(snandc->reg_read_buf[i]);
-
-		if (flash & (FS_OP_ERR | FS_MPU_ERR))
-			return -EIO;
-	}
-
-	return 0;
-}
-
 static int qcom_spi_read_last_cw(struct qcom_nand_controller *snandc,
 				 const struct spi_mem_op *op)
 {
@@ -662,7 +646,7 @@ static int qcom_spi_read_last_cw(struct qcom_nand_controller *snandc,
 		return ret;
 	}
 
-	ret = qcom_spi_check_raw_flash_errors(snandc, 1);
+	ret = qcom_nandc_check_flash_errors(snandc, 1);
 	if (ret)
 		return ret;
 
@@ -830,7 +814,7 @@ static int qcom_spi_read_cw_raw(struct qcom_nand_controller *snandc, u8 *data_bu
 		return ret;
 	}
 
-	return qcom_spi_check_raw_flash_errors(snandc, 1);
+	return qcom_nandc_check_flash_errors(snandc, 1);
 }
 
 static int qcom_spi_read_page_raw(struct qcom_nand_controller *snandc,

-- 
2.56.1

