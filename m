Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244062;
	b=OVMKcmhhzIgH9cRglXBmFxTzlexNUZ4zuuCHowwDTh1cyi2x1ItBG8gFwExd6Lf3pPOh
	 KKy14ackpyUApahf3mmRTMuIdAOGquOgCooD0jteUWnliKEnWItDwoScCcVSjR0R3kyGs
	 P9rTUO323WOwsMsJ3HxasaBMMck8t1Uftwvnzn56DQgDA5YHRlIuIEtT/ThPMYG18crm0
	 SzcYQKhV7qpjV88ygCrXQRQj4SN1pCbtnApA9kd2T1bTH6IitoZalCv3xeaOPGJSrJoTk
	 /oe3zpgDPyfHyGNJQ3hYSxaYtql7zLXTm5oJgNYG9R38uk14u9LookEzOkTJHQTAmpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2QIGB7RyM1ItL0t7wd3epQPp5qf/UlpAqAOavq34XuY=;
	b=yg5aO9aJFVvZoVdRuIBtZwC6gQysK+5aIDBN0Qk7VmMykGxvllL3QD+zV4pm8xiDeZ8l
	 3kGoFPa+eHRsOb4Mp8TzpERPQ87PYDccc70xlxfDqkj3JfhRngygr8L6JLxy5h1m32Vlu
	 SKCpfkybwVO5FgffuaufiDW/v4rpVkWFBuTI0KB+xNAFhWKm2+f9sW13gH41TpGrM1FYI
	 JoyJprmxLX/whNsW+csv7Z5vt/NgwCqFEk1hhNwIUb8zzr3oeHH9ChwPB5iLrUn57mrV5
	 YYuMyeGmARV3yRLCSYtuGRdjaUahv0o5v2dde31sY8nzJ84GnsVgEnJI60fEShFjAUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiK+c6Nm;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EE7606A69E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0EE7606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiK+c6Nm
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so3096305e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244060; x=1796848860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2QIGB7RyM1ItL0t7wd3epQPp5qf/UlpAqAOavq34XuY=;
        b=BiK+c6NmxCIwr7IG8VwB/FuY2udZTd6Wg9BYBvLNsemBwLKjsv+1Usz9aPmLb+9ncd
         3rwskyyY3riBSy4sQ9AUrwMAWdJvNHDocW1EIpXpwDuzE7YEQfFlUGIPxKzO+JEcUB+j
         Ar057+v6ZzL1jKK8DtlKAm0TZeDJq+zXqKWhxgxz7BL8W31MuTPm+bjfWeYfxrv7NZ7b
         OXiITviU9xJolC5k/Yno8DyKahQUBnEqc4gavhdB9RsR1Rplp3cU45m+wup7bJlCZN65
         S5BvrM0IwQA7yeR9XJIhkFKnWY4CbEaqeHHUdbI1M3LkUMsN4/XJpdQ7oLrSPblLwebN
         MZPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244060; x=1796848860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2QIGB7RyM1ItL0t7wd3epQPp5qf/UlpAqAOavq34XuY=;
        b=sOHS+2x+WbIaKvA7ecdDChqQjJ3D/FAjf/SzvgYzdsgigXf1mwhdYjiuki1mz9rshs
         MxrJzbQcb63ljtQu2ERSlApsWpzGxcP66jNFTCDecViHIcs+/EXy3McORpPO2cWGii9L
         92zukWjedOeK7osxAOh5ad8HpcvFwiJvGMdEQrfyZ5z00SChnMCY3a7nPsOngCpQuX6A
         L+2sCJ3KuG8t0V6lGQEQ88b7J2Dnop+nAIXUZuvLcnacdKuyIlYoeam9K/ntJEz5QyHV
         sZ3IG8jPvTrvQGiS0aoLfgDQatm1F+t8jRUUTDgoiGUMjljPL7JLA/mPa8Jng3ZAeEfV
         e3Jg==
X-Forwarded-Encrypted: i=1; AL+hErHLOW0fNF7LjB30mAnPH7CXRB0H2ondXTvZYkdvftb/RPVZOaftOdmwiCUrLm8khe5LWbtVMPaR7wwS8OQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HW0Q/ybz3TDyoK0NLpCWDpsodPj1Hb1JbJH+5IeOcKxKz2f6+
	0Zwl9HVRogrUCS3t0QEy/nVtXLuq0LQozMfADqkJckpN3PRVdr10rDwD
X-Gm-Gg: AZFdTZdNlgM7lzKP2RzsT7efsjLpu+DPGq+tXkDpq/PbgX44bS0JY6tqHisGsS4VD+I
	PMrKu26b+ntg1ue92NEzP981NVzdXYvPVhEGzhHraJvgCf5bipzPyB+HMu3s/piXzcj94Uc6IIZ
	rA5TbAsPIUoFGW7iAzSF9F/6z/dkXPtT9TTckWTdQvMyK3rM9DfU6YGUhdZrCF9EqLU2H0xCCED
	nU4GF7VRyTp3NvIWSU2F4aojvkkNXDYoWO/0ZpKnwDSUXEvkQExombU8Qrzt9MUGqZaF+XEXq06
	m21hS/oxLBs6xgmhnnN5as2+jYVBkFuDtGkuNA1ySnQ0OlNWYqhYWjmDhWY+l3MXxEWWqHSR8j5
	aMO/FOrQtfyOig6j51BvEVvCJ4gV6mnAXYrcCIV36E6fl5oC/Ep4MUpsrsB+PLf9X24Z3Zvi9OX
	js8NQdfBXosKnIGcA0BJiib2Y3mCpGEysaeTr7KSqS4ouVrKYlGeuY5X0YwGkSYTbMyt9RTfMgz
	hba+nlzYm18jBHoH+wf0UBm0KlXbSn6NDv0o+icmLwi4Mg8K6Ned2T4INcxplo1GOT2XB0yYn2u
	wpNC/neS1RxXkg7BgMq02X7nW1LKV6nsSFXZLXhqFzSCjqZjVi4fsuCmUShXcbaTwZGi6mPmOFy
	kZWWv
X-Received: by 2002:a05:600c:828e:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bb88785898mr829415235e9.0.1796244060276;
        Wed, 02 Dec 2026 12:41:00 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:59 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:41 +0100
Subject: [PATCH v2 6/7] spi: spi-qpic-snand: use the common
 qcom_nandc_set_read_loc_last() function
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
Message-Id: <20261202-qpic-snand-use-common-functions-v2-6-5dab26aeb815@gmail.com>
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
 drivers/spi/spi-qpic-snand.c | 26 +++-----------------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index 67e8062107a51..12a0f0bdcfdf6 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -122,27 +122,6 @@ struct qpic_spi_nand {
 	bool quad_mode;
 };
 
-static void qcom_spi_set_read_loc_last(struct qcom_nand_controller *snandc,
-				       int reg, int cw_offset, int read_size,
-				       int is_last_read_loc)
-{
-	__le32 locreg_val;
-	u32 val = FIELD_PREP(READ_LOCATION_OFFSET_MASK, cw_offset) |
-		  FIELD_PREP(READ_LOCATION_SIZE_MASK, read_size) |
-		  FIELD_PREP(READ_LOCATION_LAST_MASK, is_last_read_loc);
-
-	locreg_val = cpu_to_le32(val);
-
-	if (reg == NAND_READ_LOCATION_LAST_CW_0)
-		snandc->regs->read_location_last0 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_LAST_CW_1)
-		snandc->regs->read_location_last1 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_LAST_CW_2)
-		snandc->regs->read_location_last2 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_LAST_CW_3)
-		snandc->regs->read_location_last3 = locreg_val;
-}
-
 static struct qcom_nand_controller *nand_to_qcom_snand(struct nand_device *nand)
 {
 	struct nand_ecc_engine *eng = nand->ecc.engine;
@@ -490,8 +469,9 @@ static void qcom_spi_set_read_loc(struct qcom_nand_controller *snandc, int cw, i
 	reg_base += reg * 4;
 
 	if (cw == (num_cw - 1))
-		return qcom_spi_set_read_loc_last(snandc, reg_base, cw_offset,
-						  read_size, is_last_read_loc);
+		return qcom_nandc_set_read_loc_last(snandc, reg_base, cw_offset,
+						    read_size,
+						    is_last_read_loc);
 	else
 		return qcom_nandc_set_read_loc_first(snandc, reg_base,
 						     cw_offset,

-- 
2.56.1

