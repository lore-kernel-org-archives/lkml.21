Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244058;
	b=tppsAbmJYJqei/UL4xqT7TtdYruMEH730Y7d1dvXZgXfgzSPtQJWquVP9KaQrPocyQs8
	 9l1v1miLtullakO5HoeH9XcMVKdBLvEe1UuUvkUMHInbH4v69/ICmmRokQW9jAxNdN+nx
	 gwfmEv//Scp89BU9z5YsfbzzFZgP/oIUjvproEWy/O20dhFcTS7LoBLKgQqYiv9321svG
	 bS6DR0ioL0S/+XCvykAlhJVNTe2UHDE+QWY7uFMYmelnMjPiC0nwylftgKGfQNS0il2DH
	 kMZlOCP69rIAgCnjvVzfwBoOeyct6MUdOYem/JWzROkGs79rnBPISUQnij87EThEFJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=InzdEDuX6T7s7C7NL7eBAzuOyu7K5rLpQUKqCvwbsfE=;
	b=2KNRm5D1c5xFhbqmRjm+Ria0CRYg3c3FvCsBIsrvea8Us3/GZTvraSXzkS1LFT/8J6X0
	 qKUvA46rtGGkkswhET8Tnkz1ZDKuzUNp/8Q3DhtmH7vN7gP+GQerUUtQMdxSylgPOSdHb
	 1mqbbZL8Fd8jRc0MsUlGwxDbjFDskAsWwFjcA+kqJ+FhIvyVzNai9nN2HgrOLVBPD2O39
	 8JhHLSZjOYIqGIFa/ZfpHbpvLrK9qn1kph4Sp7VlyR10bBEDO2NfeRhHsH5113SF40kfD
	 +FxgnZQ3BkZngxhB66y2NxTVccbANrhSJphb3FzL8mToux6H8nyowmAtF2bJWWd1RSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdjhwjIS;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE0A606A680
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE0A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdjhwjIS
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so117761025e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244057; x=1796848857; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=InzdEDuX6T7s7C7NL7eBAzuOyu7K5rLpQUKqCvwbsfE=;
        b=YdjhwjISUr4rb4o1dIrXKOLuEUjUy3AWUnSxzJEBTPi8sRBqef2qWvWyAvaoLQl7h+
         otwT931WAYmc4rnbdbsV9I9iK5PGQg7Fkmo0MH9OV4Wg3o7IZQv5ZbQ6sx79K0aed6qH
         g8Raz0nbSgF7wLU281aXuEqCxPq9Rk7vVGvYblOspbGXP923oefizBqNjRQSyiJFlOCk
         mjOwxt12vorQFmtap+w9Me9ZY18ZJ1UJ7cYZBqNBe1hXIWXsJZof8WRrL9Xz5u2M04ft
         uKB/vWIXNDj2h0igiPIhZrOUYMVXWZG78wEZyRPd//Lq4BcRxTqJMtQpiWS6kPaEEQIC
         FNxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244057; x=1796848857;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=InzdEDuX6T7s7C7NL7eBAzuOyu7K5rLpQUKqCvwbsfE=;
        b=pIiFrj+j3bLl+6pmf9zPR3HXfj0Eg/jkyJKsF/DxTZ7B5RrJpTudoERrPzS48ymUyK
         4rFK4UfCF6JdL+E4Q7CeXOxZiGdJfSlnPkQTUadXxU2OFfjKac793Uk/ElODb54fKrNT
         7XtAJSjtZwQRF2r0XMlXacj20e5onK2/LEF/bVR40fXCMCebpa6IPZCVQMTa/AZcFdO9
         cIUwa1VtJS2NF8UX22tEa2GkuB53LFUNhPphOC4VSA7gyZSDatmzxyAP5CfkqE827dhI
         8HV/ugd10Luuj2d3XQVB6s8blGLPldVwkYHyCTZW3QoRDA8SV0CJ75KsiBqC3QZzMjQy
         lPsA==
X-Forwarded-Encrypted: i=1; AL+hErHxXxWFoauQVYy73X7Rl8Gpwt0OcgZbQyKmW41MIh1XSwP4i6oXf9H0KV1Npd5yc5du53mFTUVXFSpKEAU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VupmH7heGffwOVHvYE0x9nJjKYTRAcCfr/2pJfKEE7m/LJNKW
	UxCmOaOnAEA9sw30D4QOgsQINnnsgxZ3ejnT54MahT9CpP0v+nOqx73bFM6e4g==
X-Gm-Gg: AZFdTZekEMVAKzPElH/U6xCOY7i8b2SDamyb3Bw0JfELyVkZROUWQjh77B3VO3rF/ou
	FhLXnXxNmPYnyI3uZZ8erqVHnqAhEPoGk7VRx9XlMgeMIjwCTd9xKhOm7bMvaqlWADYWdupGhMn
	QqGyokENR4eSAt6+il5qN1anUOjVG4EE3qSb5WsMuS/plerVhtMoLAflUKVp2qPRZ5yY71V2EpG
	BbTdspHYfp0rGFpDJZ79HTmwRXqDQoW1kePVwwW8km3HPdU6m45pjfu9psiRM+dmQlFWbau22yV
	iSLPKc88QpMujAaIcLlCaHO+ulwvEMYD8lGsOK1EKtYPYwHp9oA6VQnDd3eoTKUApgsITVDmOSy
	d9Tbzd5ce3ELiTPmy5w0UPeqfTBehtSLxxYk3sLance9cDPDe5tAGmoD3bTWO4kIvd2SRPPBIN9
	9vadmGfmxQX54ehu3O/RrJboF/1HPADqiWzHyC0sR/VHJ8LXId6gRaL6adjVvsgMbQXPX/D45nB
	wIcYNyOy8uCLy+wkHmGx5aAzzmcsiOYtAnWMb3eEJFav5CND8IqOnlg9kTer2CyNJcc/MNnAxFd
	NfO/CO9Gm2E9csV/6FwO6KMrQGCZuL7mSusargR6iEkffEuH0ObtrBSv9Qs=
X-Received: by 2002:a05:600c:a55:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bb88827db0mr878731725e9.30.1796244056811;
        Wed, 02 Dec 2026 12:40:56 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:55 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:39 +0100
Subject: [PATCH v2 4/7] spi: spi-qpic-snand: use the common
 qcom_nandc_config_cw_write() function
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
Message-Id: <20261202-qpic-snand-use-common-functions-v2-4-5dab26aeb815@gmail.com>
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
 drivers/spi/spi-qpic-snand.c | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index a3c921f4ff146..e9c1acc328eff 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -1074,17 +1074,6 @@ static int qcom_spi_read_page(struct qcom_nand_controller *snandc,
 	return 0;
 }
 
-static void qcom_spi_config_cw_write(struct qcom_nand_controller *snandc)
-{
-	qcom_write_reg_dma(snandc, &snandc->regs->cmd, NAND_FLASH_CMD, 1, NAND_BAM_NEXT_SGL);
-	qcom_write_reg_dma(snandc, &snandc->regs->exec, NAND_EXEC_CMD, 1, NAND_BAM_NEXT_SGL);
-	qcom_read_reg_dma(snandc, NAND_FLASH_STATUS, 1, NAND_BAM_NEXT_SGL);
-
-	qcom_write_reg_dma(snandc, &snandc->regs->clrflashstatus, NAND_FLASH_STATUS, 1, 0);
-	qcom_write_reg_dma(snandc, &snandc->regs->clrreadstatus, NAND_READ_STATUS, 1,
-			   NAND_BAM_NEXT_SGL);
-}
-
 static int qcom_spi_program_raw(struct qcom_nand_controller *snandc,
 				const struct spi_mem_op *op)
 {
@@ -1155,7 +1144,7 @@ static int qcom_spi_program_raw(struct qcom_nand_controller *snandc,
 		qcom_write_data_dma(snandc, reg_off, oob_buf, oob_size2, 0);
 		oob_buf += oob_size2;
 
-		qcom_spi_config_cw_write(snandc);
+		qcom_nandc_config_cw_write(snandc);
 	}
 
 	ret = qcom_submit_descs(snandc);
@@ -1225,7 +1214,7 @@ static int qcom_spi_program_ecc(struct qcom_nand_controller *snandc,
 			}
 		}
 
-		qcom_spi_config_cw_write(snandc);
+		qcom_nandc_config_cw_write(snandc);
 
 		if (data_buf)
 			data_buf += data_size;
@@ -1282,7 +1271,7 @@ static int qcom_spi_program_oob(struct qcom_nand_controller *snandc,
 				    oob_buf, 0, snandc->qspi->mtd->oobavail);
 	qcom_nandc_config_page_write(snandc);
 	qcom_write_data_dma(snandc, FLASH_BUF_ACC, snandc->data_buffer, data_size + oob_size, 0);
-	qcom_spi_config_cw_write(snandc);
+	qcom_nandc_config_cw_write(snandc);
 
 	ret = qcom_submit_descs(snandc);
 	if (ret) {

-- 
2.56.1

