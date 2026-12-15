Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.43.8.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349294;
	b=0EbZrilpIiwDYBSo6fxfWtTH4Y5zKnXwYtEFdpZJDImxTKXu5bxyHs+JnXeFVdQR14aa
	 PBpNcb66deSWDgJhM7P+g+Yar0XJjy6UmLGgFb/2SMHhaPb6SiTLArtm5jDUYxT7VG0FM
	 GqiAUf5FX6Xvh7dpTojeY84FjOif3/VtZbxS5dvnth6ScHUo62AFy70ZJ++o4nNprGKCV
	 SyD5jFPqa3senAyn1taQSuCtFjxuEu2ZNs/chyJEhB80XlKAZcZrsA6t6pCF/y5E/8FAC
	 cogRLDh6rBCdpP9Eb/qLM+02S0/XFa/wsJjKTPa+bbObfwpCkA5mNLSkNdJRDUTxmkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349294;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Spam;
	bh=BPCZoPO9AKM4Hwqgz4/Bs5PjIGRBYHGdA2xN3Ek6v9Y=;
	b=I1Gh0On5EfnOHx1RYGIv3rDcIH24aU6pdZpHXtmX6pWNJHTrJn2I50xsOK810VpPRYEw
	 rOrAQr6qR/qji2L/G2aRqcU6EgtIaMCihwt6nmtA57Wy3ALevvcSyWvD5eppt7phMV+7n
	 hCeKbmbVSqcTEgMog8fFfhxqMNB4JbVqbvT9dqx+Cva0B9ZRgrzvL5elOlWyokaJEIELX
	 at7FOoPuPC535pXSlGZGdtlMqv/XNc2LFPymyr+XgyMcTNq3zLJZclFpXtJhn6H7YzFdu
	 Xczx+iyQdFo+CE84q9LS5e91ERPmDvCgEA9l/PJWY5JnFom951W7G3y140+TtWcP6Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=altlinux.org;
	spf=pass smtp.mailfrom=altlinux.org;
	arc=none smtp.remote-ip=193.43.8.18
Received: from air.basealt.ru (air.basealt.ru [193.43.8.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C627606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C627606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=altlinux.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altlinux.org
Received: from Dragon.ipa.basealt.ru (unknown [193.43.11.2])
	(Authenticated sender: dovydenkovas)
	by air.basealt.ru (Postfix) with ESMTPSA id 288E8233AC;
	Tue, 15 Dec 2026 18:41:20 +0300 (MSK)
From: Aleksandr Dovydenkov <asd@altlinux.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Kees Cook <kees+treewide@kernel.org>,
	linux-mtd@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Yifeng Zhao <yifeng.zhao@rock-chips.com>,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org,
	asd@altlinux.org
Subject: [PATCH] mtd: rawnand: rockchip: write nfc->page_buf in raw page write
Date: Tue, 15 Dec 2026 18:41:19 +0300
Message-ID: <20261215154119.1005865-1-asd@altlinux.org>
X-Mailer: git-send-email 2.50.1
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
X-Spam: Yes

In rk_nfc_write_page_raw(), the driver prepares the page in the
controller layout: data, system data and ECC bytes for each step in
nfc->page_buf, but then passes the original 'buf' to rk_nfc_write_buf()
instead of nfc->page_buf.

This leads to:
1. The page being written to the flash in a wrong layout, so a raw
   write followed by a raw read does not round-trip.
2. An out-of-bounds read: 'buf' is only guaranteed to hold
   mtd->writesize bytes, while rk_nfc_write_buf() sends
   mtd->writesize + mtd->oobsize bytes. This may happen when the NAND
   core passes the caller's buffer directly.

Pass nfc->page_buf instead, matching rk_nfc_read_page_raw(). Also clear
nfc->page_buf unconditionally, so that bytes not covered by the ECC
steps do not carry stale data to the flash.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 058e0e847d54 ("mtd: rawnand: rockchip: NFC driver for RK3308, RK2928 and others")
Cc: stable@vger.kernel.org
Signed-off-by: Aleksandr Dovydenkov <asd@altlinux.org>
---
 drivers/mtd/nand/raw/rockchip-nand-controller.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/nand/raw/rockchip-nand-controller.c b/drivers/mtd/nand/raw/rockchip-nand-controller.c
index dbc195db9ef0..abca227b323e 100644
--- a/drivers/mtd/nand/raw/rockchip-nand-controller.c
+++ b/drivers/mtd/nand/raw/rockchip-nand-controller.c
@@ -523,8 +523,8 @@ static int rk_nfc_write_page_raw(struct nand_chip *chip, const u8 *buf,
 		return -EIO;
 	}
 
-	if (!buf)
-		memset(nfc->page_buf, 0xff, mtd->writesize + mtd->oobsize);
+	/* Bytes not covered by the ECC steps below must not leak stale data. */
+	memset(nfc->page_buf, 0xff, mtd->writesize + mtd->oobsize);
 
 	for (i = 0; i < ecc->steps; i++) {
 		/* Copy data to the NFC buffer. */
@@ -581,7 +581,7 @@ static int rk_nfc_write_page_raw(struct nand_chip *chip, const u8 *buf,
 	}
 
 	nand_prog_page_begin_op(chip, page, 0, NULL, 0);
-	rk_nfc_write_buf(nfc, buf, mtd->writesize + mtd->oobsize);
+	rk_nfc_write_buf(nfc, nfc->page_buf, mtd->writesize + mtd->oobsize);
 	return nand_prog_page_end_op(chip);
 }
 
-- 
2.50.1

