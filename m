Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797691147;
	b=rxM9S57G5ANyvA/eT3xtQcU03Lr8T9rG+WZX499r1g2Erf50QF0c3IEuxUrMvQiDLpeZ
	 DYulpG7GifvU+ODddCoAcF5QUCUzFQi5ozm/lq+jpLZsI/fD79a4XLnqx1rLT8u1qFz/+
	 m+ywKpYMM+MFcyKGkH/S1KXyMD3ZyoDK4SOjyNjyfZg/9MxW05wCQkqVeL3xhQmwCsSWc
	 FxfPEw/WjtGMlAI5S3DTdR6idwcqmxgG8q1cOcCRq5oxhZHqHZonBBFcW1uqXMt3hEHIB
	 xoTvl2DLrPZ92K5Carn9k2gul1Tmbn4Ri/Hr2vFWM/Fccmn+TUmQ6dUVKD/9dnKnNmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691147;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hbVtMMi/pLontuejdcOpAdt9RPgwabNOynRzQa5qIA4=;
	b=zFc2v6pCKTJs0+9F59oGkajjK/h50+AzMDI/4FsuPzhH2y9VEyXMSU6rGfCg95FCLOyY
	 RWy2SijrYEdZbHO6mqDKn3+FKFfulD2gqnkqjenIb8zJkRzM96g9VzAs5iu/zYuTxNs+w
	 Jo4D6WWC7Ox+iodfiXCxfhGufD/nYmkopzkxmbgMf6REItGTIgZXTRVAD/NGF+oY6SDWA
	 zr2KkuMfwCvv1R+/PLtpQzRFH5IvjcZqwrnL4VvcY3mnKyJCtBhrF7dn8Ah/p7i7cAFNf
	 YpMK0eB9dMKYhi4MFRWp6rPRs/St43VJ/W15oHnEgBQbupZiSa+yBUaAlRqyVO9uksg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLcjamTn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76F7606A33E;
	Sat, 19 Dec 2026 14:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLcjamTn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797691147;
	b=N/MH7W5LJe2pnELXApvJUGrhJ7U/LNomJZIaeiMbdkaa27rYmsYH1FQkY9Gmx+7inQZx
	 dItikGwlaR585AKd0fuV0p8OtftNwLlNimW5Dv+bAvjtwKCtyfszwatdZIlp/rjYcHI3V
	 E1jssieH0YkJCseNAmmTF2pbEKRaYBd5e3wzlSWdOTalGiqbF2epB9XpPb2CJElksWtkC
	 GpUcB0Dh2hxKXo+2swvgsuZ8RYSLI25CsCdCiISU3hde8hrmIHlrEL8LtTI0dq+xjDXz9
	 PPWnFpvVYQYrKqUW5/dgv0leuCnGyWVDAwMCJeTSZK2oJR0cNPovOwaEOChWprVPLAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691147;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hbVtMMi/pLontuejdcOpAdt9RPgwabNOynRzQa5qIA4=;
	b=PHaA3u3nkepqjf66Nl7nb9j7L8b/OqQSyohEy3ndGvuh7LNs3K7/W5ZXYOLLnsY5FRIB
	 RIUzMGFC7L89pJ4oriU00ezlL4IICK5eGUk5JmdPZj7to/7MFogujpCRrcF120iL63qyF
	 QHVWeo09zmqVVae3MgH4YYvpoZzz+sknyq6zg+uLz+OSQ2ZDvK3rXr5Y0/Xdb/f8T1naM
	 H1c4U/QZB+/CUB7ho+I/6ALN3G2CnIw929UqBP3X9PP1K/MFIpy05ta1C1bBGLvuM8TmQ
	 4wyV9Vj552+4Ke/KAhCZLVOIPKa8odwXGDkHq1xzRCtLQJvfuBqLkJDpbM+4TOx5/Hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 229A61F000E4;
	Sat, 19 Dec 2026 14:39:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691147;
	bh=hbVtMMi/pLontuejdcOpAdt9RPgwabNOynRzQa5qIA4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iLcjamTnCko6ojMjghlf1/AlcLnqfINJ+yG8CUkJxivLOHxmCrzwfAK0hshfdW63Z
	 7If9HQGoxr521F+pG5r9ujo0gEpLgbpv2L6GGlT2Laj1TWZUw9EEQs+eebv6+M+uRn
	 byGZDCRnK3JpwgauEhTIYTVf2QJ+uWV0LXDRzbL2vG8taxe6T64CsfIZTw0lzrMw2h
	 V3fb+odjvIQhXIGpd/AXEJQSY3vkw18OERUXAf0qHsujD27Lywf/vHNTP/kH0arhff
	 e+3RySxppMBR8RblnkUEfS8L7s/6teNcGzGymkcV5798lrdqHFVcOEuAVjDnqVPflB
	 YXYcUK2+aehCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A3BB8558EA;
	Sat, 19 Dec 2026 14:39:06 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:39:07 +0300
Subject: [PATCH v16 4/7] mtd: rawnand: stop software ECC on raw read
 failure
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
Message-Id: <20261219-b4-cs7542-nand-v16-4-76c5fac6bae5@gmail.com>
References: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
In-Reply-To: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Thomas Gleixner <tglx@inhell4.tec.linutronix.de>, 
 David Woodhouse <dwmw2@infradead.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797691144; l=2614;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=txlMmhdZZkJ2BDYFr12APGCG38cTTbyJ9kxMhfLXAAU=;
 b=PRFXMI64cGA9w0HkppzlFd/+Sn+7dS7erbX3AlzG00NJT9FmFqB6tpIltitAbv3UHGPRJz1VQ
 RhdLzlXbh5oDhJMCeTBelrUlUiIH9PIFpnL6wmisG++qOBdbTng1D0c
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

A failed raw transfer can leave part of the data or spare area
unchanged. Propagate its error before calculating ECC or updating
the correction statistics. If the read failed during a retry,
restore the default threshold before deselecting the target.
Keep the first error if that cleanup also fails.

Fixes: 90424de8d064 ("[MTD] [NAND] Use ecc.read/write_page_raw consequently")
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/mtd/nand/raw/nand_base.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index c7f866fd934ce..9209a05379795 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -2953,7 +2953,9 @@ static int nand_read_page_swecc(struct nand_chip *chip, uint8_t *buf,
 	uint8_t *ecc_code = chip->ecc.code_buf;
 	unsigned int max_bitflips = 0;
 
-	chip->ecc.read_page_raw(chip, buf, 1, page);
+	ret = chip->ecc.read_page_raw(chip, buf, 1, page);
+	if (ret < 0)
+		return ret;
 
 	for (i = 0; eccsteps; eccsteps--, i += eccbytes, p += eccsize)
 		chip->ecc.calculate(chip, p, &ecc_calc[i]);
@@ -3551,11 +3553,10 @@ static int nand_do_read_ops(struct nand_chip *chip, loff_t from,
 
 			if (mtd->ecc_stats.failed - ecc_stats.failed) {
 				if (retry_mode + 1 < chip->read_retries) {
-					retry_mode++;
-					ret = nand_setup_read_retry(chip,
-							retry_mode);
+					ret = nand_setup_read_retry(chip, retry_mode + 1);
 					if (ret < 0)
 						break;
+					retry_mode++;
 
 					/* Reset ecc_stats; retry */
 					mtd->ecc_stats = ecc_stats;
@@ -3582,9 +3583,9 @@ static int nand_do_read_ops(struct nand_chip *chip, loff_t from,
 		/* Reset to retry mode 0 */
 		if (retry_mode) {
 			ret = nand_setup_read_retry(chip, 0);
+			retry_mode = 0;
 			if (ret < 0)
 				break;
-			retry_mode = 0;
 		}
 
 		if (!readlen)
@@ -3603,10 +3604,18 @@ static int nand_do_read_ops(struct nand_chip *chip, loff_t from,
 			nand_select_target(chip, chipnr);
 		}
 	}
+
+	/* Preserve the read error if restoring the default threshold fails. */
+	if (retry_mode && nand_setup_read_retry(chip, 0) < 0)
+		pr_warn_ratelimited("failed to restore NAND read retry mode\n");
+
 	nand_deselect_target(chip);
 
-	if (WARN_ON_ONCE(chip->cont_read.ongoing))
+	if (chip->cont_read.ongoing) {
+		/* A transfer error can end the loop before the last page. */
+		WARN_ON_ONCE(ret >= 0);
 		chip->cont_read.ongoing = false;
+	}
 
 	ops->retlen = ops->len - (size_t) readlen;
 	if (oob)

-- 
2.53.0


