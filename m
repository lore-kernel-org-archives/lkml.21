Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244061;
	b=W/ZP3lgHTD6haQthX0e2pa43Jp48oYlceX6KTq9aZn3rH2OGEUydXipiunFOhYgF2LXF
	 HMnh2GXgxXLul902UyYmtgv3gpIhjVIMuc+MwRjwiZ6V/HOFt2A/u7O4ro1FypqGmBm3q
	 qtuzl+/6clwdgRu9wikWt5PJoetMZpzcNRthky/0k9iK8gJpBMSxSk0u6duSXBK6vqIba
	 F1aYGhZn9dc9V5NTiBO1dXI/7f/9n7O4fsmSINu2436fG7y/E4OcIwy6PePnqiFWuQgCa
	 Ar2oZevEy7SjNBFPsPXb2t+DVmVYgJEmCjSegsPPQBq7yHkQSzWNBVR3YO5RdLQEo/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nbezUSpmJ7fghHIF9sXjUjR+RKHeveRDsWs+9oqIqXk=;
	b=N63urQZcCQxSQUe7P33l1W6rioHFdX5wt0dD7Yx+lAXX+yyK2SivuzNDhm1SDGaxkBF3
	 wkW5+LqciH2j6gdP940CSj86DPTyDXlh0xfm1MF1acidl8lt+Kry+49jXGxEy+7Rvs2Kp
	 EOBRbNqRXNlcyXjbbuNgafgRQ+qAdi9h9MLvaWVdep8fQwcMyxE274vuLJeG/L7NbUQZw
	 cW7DDbeEFQ13T/O6TckMddsQCrqPTJjk/THpTYUUPmqPDwg5C9U8+zItRse+dv4aRR60x
	 NrFsia1Ir8GxA/eGeOoN6Et3LrpCWRo5pxausI7b1mJ0xcHpTC3Zrhh36Dgor/kbbpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxImhg3o;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E243606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E243606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxImhg3o
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4aa5833c263so12933677f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244059; x=1796848859; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nbezUSpmJ7fghHIF9sXjUjR+RKHeveRDsWs+9oqIqXk=;
        b=IxImhg3oJfZ0sTXYy5zDdLPxaLYvyi/xb8iM0AnhaIlHRLML0k0a5cambEHKHoFcWh
         9z8A4JajIQ/Uqn61I19o54w+3PISc8BonwruaPMJJVXkgu5JgGD91VqUZGsvbupoiYKF
         4PGmg4srPac74OhXRhClpQ6uzkXpyvIlNzpYeN5l+MH4HN7sw4ln2F9hmXt7DeQQZ9Fw
         0COLl9p4iJ2RiHsOEepjbE/9xyA37L9AONHVwpe+Cf99YMoPuaayEVLcVSGNEoHlQePp
         My80Ena2DcP9g/Jq32yOh6Nw1pbIU3m8xS40PQdWolEdqEp6Ge1eSQW6PM86FOrCp3U0
         Bxqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244059; x=1796848859;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nbezUSpmJ7fghHIF9sXjUjR+RKHeveRDsWs+9oqIqXk=;
        b=CB5qpGC5MvQi5eHI8sal8daSnVf7K3oKXJAqZGFhofRjuR/UwUIv6MgcsFRIypReKn
         YYkVxPjl1zsZ3su1PSV/oxzBxhieIT/GtDIGQOgvVoi6kSDY8WiS0Hdm7A3RtDcuurd8
         wmw1Ee49qQRY7pVZKXa+Sdd44At1Lvl0j7+A73cN07YvXNbIbsBoRD7KmLUpgSmuM+XV
         xb6jREZc9WGcg97FXEjPRe6QrT9oGy9NUn31cZnkQ1IGA/OFZHME3i4tuM7cJa6kmREQ
         Tzo3xHhaxV7XnLp2ORnNpa9ep1nCIqaDLV2V/kvGi+GlVJ8/PhNcFJmHU+F34bMR4oh3
         gGew==
X-Forwarded-Encrypted: i=1; AL+hErFM5HYjzblTWP97DKHtoHDFzxUzG+9VssQERNjlEdesSeQn+ALeeaUIGOOowTk1LxvIi4exOOtHjo6KCAo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+gv5rUmpeyu75HoQrZj/hwjhzWzmAnwFMV+i6tX+qxyqfgppY
	U+4ePQ2/LKaiIdSnJ/XUd0ryVqFplGUUL0fX3KNQiROc5DE4smaYozvg
X-Gm-Gg: AZFdTZfWHY3OyGOnVJGfkzMc/ys/FBbNgwSZhTyAtQbg/8RNHUFmMd6cjaPJ+usSPjU
	jyn91rfwpkhrJLiaHZ6Uj+x+l7ocnyyRKnsduG+vZRGJosH5GVtIBC9oh7OA+EcxpcMRQ8eCMJ0
	8SWSrSfAKs7HpeyGPoaUtFHISjO99vx4Rw1EZkOT2gU5+X4WyAEetGmb+0rEQ+SpWV+KW4rPm6t
	bU1rXx5IQbJJLxG+HcbZmiQIY90/NpXeJScFgpZ4y0iOq6nIQC9gu5vtawfPJdeZP0O+NGJjqTC
	6q/bjTCQdOxc/x4vhm3+ZUi/gt/E23+rtXjiaMUFPH+W30x5yxNZtuIJMKxuU2C0xCB+RyxzMEF
	sbf8yg90feeMIGH3dl92tHScVYKbezTA0umk8Rb5f3pwMj2W1N85T++7S6zPNXgqtiaMxWP2vBc
	QltBN2KfFrIMG6cmdEpPlY8H1kXV1N1ubTRIu1FbEBU8+yKlQUzmAtbN0hLnOIrfSUxak+gmmW7
	Gg1Bqz2t/ATTBOmuu2VVIUfbASTzs2XMvPS1NpRDSUuW/DOD3UzkOe+5cI1ZOc6RGuCZyzX6ZNx
	RbL3OU+Ty2T9zIiFkf4Ob3VlOAduqDE3xVJQPw+gGNiYp5m1qu4efVH6iyM=
X-Received: by 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bb88822642mr942740305e9.31.1796244058926;
        Wed, 02 Dec 2026 12:40:58 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:58 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:40 +0100
Subject: [PATCH v2 5/7] spi: spi-qpic-snand: use the common
 qcom_nandc_set_read_loc_first() function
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
Message-Id: <20261202-qpic-snand-use-common-functions-v2-5-5dab26aeb815@gmail.com>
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
 drivers/spi/spi-qpic-snand.c | 27 ++++-----------------------
 1 file changed, 4 insertions(+), 23 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index e9c1acc328eff..67e8062107a51 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -122,27 +122,6 @@ struct qpic_spi_nand {
 	bool quad_mode;
 };
 
-static void qcom_spi_set_read_loc_first(struct qcom_nand_controller *snandc,
-					int reg, int cw_offset, int read_size,
-					int is_last_read_loc)
-{
-	__le32 locreg_val;
-	u32 val = FIELD_PREP(READ_LOCATION_OFFSET_MASK, cw_offset) |
-		  FIELD_PREP(READ_LOCATION_SIZE_MASK, read_size) |
-		  FIELD_PREP(READ_LOCATION_LAST_MASK, is_last_read_loc);
-
-	locreg_val = cpu_to_le32(val);
-
-	if (reg == NAND_READ_LOCATION_0)
-		snandc->regs->read_location0 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_1)
-		snandc->regs->read_location1 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_2)
-		snandc->regs->read_location2 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_3)
-		snandc->regs->read_location3 = locreg_val;
-}
-
 static void qcom_spi_set_read_loc_last(struct qcom_nand_controller *snandc,
 				       int reg, int cw_offset, int read_size,
 				       int is_last_read_loc)
@@ -514,8 +493,10 @@ static void qcom_spi_set_read_loc(struct qcom_nand_controller *snandc, int cw, i
 		return qcom_spi_set_read_loc_last(snandc, reg_base, cw_offset,
 						  read_size, is_last_read_loc);
 	else
-		return qcom_spi_set_read_loc_first(snandc, reg_base, cw_offset,
-						   read_size, is_last_read_loc);
+		return qcom_nandc_set_read_loc_first(snandc, reg_base,
+						     cw_offset,
+						     read_size,
+						     is_last_read_loc);
 }
 
 static void

-- 
2.56.1

