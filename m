Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623375;
	b=qh2teUoCjtRRHbsneUy1slWGm+nJOJJ0h4ft/gtw4v6A5BrcOoTugUvHpLPsOT4+v8zE
	 C93MwhBDucH5jRRfOHSFv+RTp3qsFcGCgXu0Euhn3aB64GdZ2LCcmz8fUFNAR7s5k1Xix
	 KXuqVY55I0K7uJNkTAz3jSo+ym3gfcN8PSsgWN8zF/CymwRswGeUMsyKHgi5qpGVZj9qv
	 n363Qh3Wr7SIX+MomvsNd4Mk37sMgx5mem2vioRLlkYC/Cf38SALpEr/qHYBt55m8ys0Z
	 ncApAdP/SBBQP2WOIkrQ2IuRrn3y4h6sVtpoyoyf845uokNneCGH/wwk9gLABxmQX+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623375;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Y8nsPLCoSMIQRT/bAZuffzwosAE2uuc+aFz6jdh45OY=;
	b=IaDCVzULJEsi2g8TLBfbaRDlPxH8IU6owsyACtIR4OAPbbygmLalsqOqSliZItprEXPm
	 Jnr8HEVl9OW+0S5Bk2R2/rzfHcKYTUy/K1nzs6KLVXZ3E6oss7UHwQxwdmxdnTJJHr8RD
	 BPOslVAK/FR1jPJBi6faFK0Y7omBpYoobDsQ1g3PitebK65TTW2wRM65Xq6Kw3oqhx/gs
	 yfolduCoJXCf6hcMLg7vDlzQX+/nfSM3AS6G1ZQvxRpbfFbTnx1L3hDBv7PhwohYUPXRj
	 GMy9djz5gZmXJJMae7wBlgmKbHw1WJ+H93y4TB2/YKORIIASRYzETdEv3NEkYB+LI5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=qxNEc3yW;
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39254606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39254606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=qxNEc3yW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796623364; bh=Y8nsPLCoSMIQRT/bAZuffzwosAE2uuc+aFz6jdh45OY=;
	h=From:To:Cc:Subject:Date;
	b=qxNEc3yWRDmo3QusULiV8eGNyyKKqQlL/xXk3mYqGm150CQuGkn3cOZ2iRm8buF8z
	 p43F1JNfwVmgd003WnGAA5kFvQ78HGRXnCDg1+JBOU2ZNeoLkQcZZg/2WXuL5R2Mqv
	 0HpceT3fzOWjsgCfXbWMqiRDLkJ8xX5GK4yO3au0=
Received: from MYJGMC.localdomain ([61.173.147.186])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id AA1B273; Mon, 07 Dec 2026 14:02:42 +0800
X-QQ-mid: xmsmtpt1796623362tvozjuk03
Message-ID: <tencent_DC0BAFD4C669D2D7CCB436407E55E559F307@qq.com>
X-QQ-XMAILINFO: NmhoXJR/eu5xxoTeafLvWOQ8QACetSKxORGnQsmA0NC6rgSsuIPK6vX7ePPX41
	 /yBHpzkHZCSsyO0MIewAPSRQ79W6fYHvLT+ORJS31fcLonGCN1eVyCqYO/XV8ubhbMfI7vPuSJX+
	 EfA/vBS0B2WOr28fiuj+kE26iHDcjUgWsH9FpQlHMtGOtVGy8Vm16ARLBH97ycRW1tDvIRl5dxHn
	 zy6D/78w8OviPCo1c0cX0W4YLVbgPxdNceF0I+rx88YSM52I4VabE6nrH8wca6kShatWWjvJP7b4
	 64c07IMQSXXDuX0gLdwlhQ7tpaPw+8kwWSqzSvwK5VaYBWkPmG1pbJRVg+MwpK86P3whScOq3yyS
	 6Fa7Fo5ZgD5PrOxhz5bjF+NtC9aEfYOGWs7NsZfjunwpWCoh3Wh7UTQY1qfj26VxrRwRLvvcLN6k
	 BdWgHrPI2V1FPvgK2R7kCkaaYWET9OGYrDs8p/cNgwZmwAVJqzzGmGcAFGlfQjzw5CcknSOW2JLe
	 SeePNpUYS8aE3udCJG/471jhpRDrYELxkZP6ejc7DCkxqcuYZrG2bEFsd+2UmtdGVmHEajz6adZB
	 unzNye/aOjdasgCcEwMYjJ5/SqchGN0HYxZDMUZqdyAtkPlykAwkei/vGM68S/bsx2PUulmvrb7M
	 FzS/f+VD77G1wBhsdozfsmTDZSY5sDLMjv15+K6ONiP2KSJIvvRg9/dLUZdUE0kE7oQvmLcAkLmc
	 PjsrfZb4TkatPvyUZ4vbMqjcnjsQhhD52IIf2VNIQZDkfcsyO85PJzWVCLmSh/7Kbd8fYdF7ljz2
	 fozjkjthCbHs76pUXG6qlz5U4AVpgvtSE4mqXCfQjr8WXFCAxDi3PYTngsNMSyiQRnzlrRW9FaLy
	 bjiQtj+JY40Yurm/kR4TE+ZwNYGnFdh3JzhEUpsrSHhvBdGhwaG8cxc85iH/K+vcaDBP5X/tCSy5
	 83Rn3Rttq/bWFjXo6aZqdnmjY7VSh7hrqQCwjiavk5Hy8z7Ym4PYnGV0nfhpP7zi7ygfS0JJthua
	 hKNvosH8/a9vno4EASGA7uFEDXolIPIXj4XIoy2rJn1k7ZjHt7xhRBc9U+3pM=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Pengji Li <wjjsn@qq.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	linux-mtd@lists.infradead.org
Cc: Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Daniel Palmer <daniel@0x0f.com>,
	linux-kernel@vger.kernel.org,
	Pengji Li <wjjsn@qq.com>
Subject: [PATCH v2] mtd: spinand: foresee: Add support for FS35ND01G-S1Y2
Date: Mon,  7 Dec 2026 14:02:30 +0800
X-OQ-MSGID: <20261207060230.304446-1-wjjsn@qq.com>
X-Mailer: git-send-email 2.56.1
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

Daniel Palmer <daniel@0x0f.com> wrote the original FS35ND01G support.
This patch carries forward the CD EA 11 device ID, geometry and cache
read operations from his submission. Reuse the existing FORESEE
program-load and cache-update variants for single and quad writes.

List the device's 0x0b fast cache read before the 0x03 fallback.
The QPIC controller accepts the 0x03 operation during selection but
its page-read command mapping supports only 0x0b for single-bit cache
reads. When both operations have the same estimated duration, the
SPI-NAND core selects the first one.

The device requires four bits of ECC per 512 bytes. Reuse the default
SPI-NAND ECC status handling and OOB layout. Status 00 does not
distinguish a clean read from up to three corrected bits in an ECC
step; status 01 reports four corrected bits.

The device allows one PROGRAM EXECUTE per page and requires programming
pages in increasing order within an eraseblock. The driver uses the
existing SPI-NAND write path without tracking the history of each page.

Link: https://lore.kernel.org/linux-mtd/20210811084924.52293-1-daniel@0x0f.com/
Co-developed-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Pengji Li <wjjsn@qq.com>
---
Changes in v2:
- Add the 0x0b single-bit fast cache-read variant before the 0x03 fallback.
- Rebase onto mtd/next at 4e5457fcbc14.

Testing:

The 2021 review observed successful ECC reads with incorrect data.
nandbiterrs injects errors by programming the same page again, beyond
the device's one-program-per-page limit. nandflipbits erases the block
and restores only visible data and OOB, so it cannot preserve the
original hidden ECC. These tests do not establish the device's on-die
ECC behavior at four bitflips under the specified programming limits.

On a TCL T20 Pro running a Linux 6.18.64 OpenWrt RAM image, four raw
reads of a once-programmed page after read disturb each showed two
bitflips in the same 512-byte ECC step. In all four paired reads with
on-die ECC enabled, the entire 2048-byte page matched the original.
This used the existing SPI-NAND read path. Separate 6.18.64 RAM images
verified single and quad program loads and data readback on this board.

The available setup cannot manually inject four or more errors into
the same ECC step while preserving the original hidden ECC and
respecting the device's programming limits. Three-bit correction,
four-bit correction and uncorrectable reads above four bits remain
unverified on hardware.

This mtd/next version was build-tested with W=1 on MIPS; the board
results above are from Linux 6.18.64. The QPIC path was checked by
source inspection and has not been tested on hardware.

OpenCode assisted with the implementation and T20 Pro tests.

 drivers/mtd/nand/spi/foresee.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/mtd/nand/spi/foresee.c b/drivers/mtd/nand/spi/foresee.c
index 5ff183160..c12591395 100644
--- a/drivers/mtd/nand/spi/foresee.c
+++ b/drivers/mtd/nand/spi/foresee.c
@@ -94,6 +94,14 @@ static int f35sqb002g_ecc_get_status(struct spinand_device *spinand, u8 status)
 	return -EINVAL;
 }
 
+static SPINAND_OP_VARIANTS(fs35nd01g_read_cache_variants,
+		SPINAND_PAGE_READ_FROM_CACHE_1S_4S_4S_OP(0, 2, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_4S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_2S_2S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_2S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_FAST_1S_1S_1S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 0));
+
 static const struct spinand_info foresee_spinand_table[] = {
 	SPINAND_INFO("F35SQA002G",
 		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x72, 0x72),
@@ -125,6 +133,14 @@ static const struct spinand_info foresee_spinand_table[] = {
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&f35sqa002g_ooblayout,
 				     f35sqb002g_ecc_get_status)),
+	SPINAND_INFO("FS35ND01G-S1Y2",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xea, 0x11),
+		     NAND_MEMORG(1, 2048, 64, 64, 1024, 20, 1, 1, 1),
+		     NAND_ECCREQ(4, 512),
+		     SPINAND_INFO_OP_VARIANTS(&fs35nd01g_read_cache_variants,
+					      &write_cache_variants,
+					      &update_cache_variants),
+		     SPINAND_HAS_QE_BIT, SPINAND_ECCINFO(NULL, NULL)),
 };
 
 static const struct spinand_manufacturer_ops foresee_spinand_manuf_ops = {

base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e

