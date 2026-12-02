Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244063;
	b=J1L4ypKbf3GOUjM3gqTdrAaBHv4MDvU8l1nAsAQwhgw531+zbm2kqcgHF3YBMGoatrKa
	 yjjX4KnQkFku3CeTv41jU1xAFGZIE2xJHvtuOidesSeAn0Wj6YDWNL/zvs9tFONy4fwwd
	 eHbAJyPyEjN4zKcSAWmoByOuIrTMLPSD/27trsLwoI6gWcvx0u1xYbvw1BID3fdduhGpy
	 Fg1fcM4cXkSMnDYCGR4VkrDqhu6oobr8tqCZu9uZswjmW5DTy2lMV86hLvH8e5/dJ4vF3
	 J0VVAzVlk0zWfWnoXVnmCUQdqp7PlJA+mrJgyZgTH4NqrRpEgUtYuIsXquIUu6OccrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kY8BmLVqyTagEjC/Ox5c/+62NgTWaN+7n1iEb8wHR/M=;
	b=FVugB7d4v824gs1JX5EgGD17D50fHzsPca2sQbI6BTHXzHM5b/6rNYH0pw4OZv/nefT3
	 IJq5kRw4qFykI17WuB7zqQAeJZmupWY0JR9jAkaZ9qVN5GrDY5CHwNb0UpzJ0kku9223t
	 IXyW9ENGFzpEph+QqKN/FDGHzuqX5I0NhsxnNbTmQ6SVNfRQbD4W86h8pfEGulocZ6vo8
	 EUhxoGNDTETdOuhiVUSsWpuosFgjgu9LiQJq3I7A1DpWv+DjoLEqYPCKEbxaTP7uN+IVH
	 eS+vCU49SnCQ8ocubZTaSXCcuvj/UXYjGTTiiLszkFGVStFaZ0Qvqje3eqOGYdw8g0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLpwO2xI;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144B9606A683
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144B9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLpwO2xI
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so112007665e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244061; x=1796848861; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kY8BmLVqyTagEjC/Ox5c/+62NgTWaN+7n1iEb8wHR/M=;
        b=yLpwO2xIt+CnyTS+igbzGOREnMVjziZ8fVqep+AxDNk6lfCQt4QBQRBeh5jgpwi691
         5/XSuTCvgrfzUdWP7CLyUIsbdXuyb1jT33aK3xTOSu/Nm/DX3LLmFAZA2D2ihJb8zypp
         TDDv93uE0JfLJBB21KgsF1buoVAEhwSi6arJyPL62e/kK6okMh7/MjWPNxj881TfNHLs
         GraLrZT9iRg3n5extSbNMBW3EOQGYMR9NJtiXloaY/u6S52uURxek3kTzwBAQ0eFGvOt
         v5pQCvz2kshJVipqPzpgzPab23yQHyHLPJjjW5mpesFr4siYUrxN1kDpjfpnV+Jzt9qY
         FOWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244061; x=1796848861;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kY8BmLVqyTagEjC/Ox5c/+62NgTWaN+7n1iEb8wHR/M=;
        b=NyDFFDRdj06S10WQDTElx/Kghm/1c1PStsHrgOEHQUAeM6cz0Cey+jHgZGTWTevHbU
         +P5hq4mep5NP2qVVQfFU82IOCY872kq7obnbib2y0DRo6DHdSxCqGKqy5vZIEOAUFrqg
         MpnyB8SYXcLHCP0TWSBOr4KogPIcxQkALxY0Ve+1F4mv/rXejINWsnCDRprQ6LRqmirU
         l8lGozYgrAoodQjM+wSNolN08NjAXmlOe2s0ByzdYsglU5z4CmNE/sQW9KJ3CW08nrSz
         1cJAvR8Qt4tSZLo1qwE2CwGe2zcpRjvSfzLNpqjX0JgBq/+D2uMSF2AXJa5VVZjI3Xox
         g+BQ==
X-Forwarded-Encrypted: i=1; AL+hErGFe1BEOpiLmq68WupDUgILNVHEWMHcG2lAbRjmkp+aVygwoO1RE0jHjyLViKVLg9tknEHkVm+1xu3Bsfk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lDH5qEMTXbvGpC0Tuqai8/KiVgqfM2ZIjljtyBsVY4HwbuNwh
	r2vjs2vzclRAnxLIZTIIOfy9RszxUTNS35sAdapG4NUhUBgnAmsxXn25
X-Gm-Gg: AZFdTZdHbteNFf97kzVnrVaTbDGYOc1+cpEvA2Ix+QXxssRFXKyxVYJqbZ4htWgrOMp
	lCufGlpWGhU7pAW/vPelUIm1Co/pLBL+8ls+pFLLk4MS8Q9COXIUxWRQgc5hYbdKYbQeH7RY3Iw
	LWQiTwIbAoBBMp6cKJtDksRoPJQl80TM7IMgI7cPjgA2EEKiOYDoAGXTStCZkgdLu+hvC3BbUaz
	qDNdUqfdjOoKzZrbCt2pam43rspSZD5Z+kUtcOnHF2X7vqYpwurFuNep3HoWjhRPDXYWS5c42pn
	M54Qr1NMyw/KgSe/ie1Ye78y3nkRy53qsrADVfQz6B+zd52f5EAenhadLi6GUHon/jGk9Q7I5+z
	7MsfyRDskWMAPbbHiUNs62jU1DCDcdFptsI0KGXSGNTgxReJiZxamA89Iyz4QDaZbek93BRX2Dh
	Bh2vYpDvMC+++gXXQlNfd0W6HScH/MNGDIUvqfLne6S2cDRNCYtwzH47XyxjJjarotONcdu5nND
	8yAnWAALdwWJdlYdfcfqOBukliUf5sog5hY3LVhMuNsSh6JW+980plea7yzXndjpZ9lWspuhuU8
	uUqEbxM9+/zIv0S6XEAbJeyOhpq+m5x/9qXoY/FfbqVEeXMtAdC++AqdMvhV
X-Received: by 2002:a05:600c:a317:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bba5f20897mr456714625e9.26.1796244061491;
        Wed, 02 Dec 2026 12:41:01 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:41:01 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:42 +0100
Subject: [PATCH v2 7/7] spi: spi-qpic-snand: use the common
 'qcom_nandc_read_stats' structure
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
Message-Id: <20261202-qpic-snand-use-common-functions-v2-7-5dab26aeb815@gmail.com>
References: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
In-Reply-To: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Md Sadre Alam <md.alam@oss.qualcomm.com>, 
 Sricharan Ramabadhran <quic_srichara@quicinc.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 linux-spi@vger.kernel.org, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

The 'qcom_nandc_read_stats' structure defined in the 'nand-qpic-common.h'
header and the locally defined 'snandc_read_status' structure are
identical type wise and both are serving the same purpose.

Drop the local structure and use the global one instead to reduce
duplication.

No functional changes.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Changes in v2:
- No change.
---
 drivers/spi/spi-qpic-snand.c | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index 12a0f0bdcfdf6..36bbcf30313c7 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -64,12 +64,6 @@
 #define BAD_BLOCK_MARKER_SIZE		0x2
 #define OOB_BUF_SIZE			128
 
-struct snandc_read_status {
-	__le32 snandc_flash;
-	__le32 snandc_buffer;
-	__le32 snandc_erased_cw;
-};
-
 /*
  * ECC state struct
  * @corrected:		ECC corrected
@@ -621,7 +615,7 @@ static int qcom_spi_read_last_cw(struct qcom_nand_controller *snandc,
 
 static int qcom_spi_check_error(struct qcom_nand_controller *snandc)
 {
-	struct snandc_read_status *buf;
+	struct qcom_nandc_read_stats *buf;
 	struct qpic_ecc *ecc_cfg = snandc->qspi->ecc;
 	int i, num_cw = snandc->qspi->num_cw;
 	bool flash_op_err = false, erased;
@@ -632,14 +626,14 @@ static int qcom_spi_check_error(struct qcom_nand_controller *snandc)
 	snandc->qspi->ecc_stats.corrected = 0;
 
 	qcom_nandc_dev_to_mem(snandc, true);
-	buf = (struct snandc_read_status *)snandc->reg_read_buf;
+	buf = (struct qcom_nandc_read_stats *)snandc->reg_read_buf;
 
 	for (i = 0; i < num_cw; i++, buf++) {
 		u32 flash, buffer, erased_cw;
 
-		flash = le32_to_cpu(buf->snandc_flash);
-		buffer = le32_to_cpu(buf->snandc_buffer);
-		erased_cw = le32_to_cpu(buf->snandc_erased_cw);
+		flash = le32_to_cpu(buf->flash);
+		buffer = le32_to_cpu(buf->buffer);
+		erased_cw = le32_to_cpu(buf->erased_cw);
 
 		if ((flash & FS_OP_ERR) && (buffer & BS_UNCORRECTABLE_BIT)) {
 			if (ecc_cfg->bch_enabled)

-- 
2.56.1

