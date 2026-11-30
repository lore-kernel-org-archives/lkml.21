Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079257;
	b=rg+Ezj0/SZ5plPziHbqLAvCiz2D9/k6mskmaWRb6laL284EbyawUNQ/rtEyEzSildH4U
	 mnYxM7vFNv5bo6hM+gb/4KOI85YWr965bT7KSoiaVuGWVqaLP9FT5AnZY4nmkCjALY1iN
	 c+QEAc9tBIZIiZAOtdFCo1/z+t3eb+pgj34t2IdB6TE/KMyow8tfkfAg5uwnqNC2hhb0u
	 mIO1RJF3eMe8Tgq/yqxwpHtDxI/vFYerV/KBwUFdYI+vX9DeAhLqbTnI13PqoKrADxBBe
	 rikIA2c7V36oxYaY0pTTrHg+QVJnqmrwOGgQ3pmtfHQ4+0gM10OmDu5qK/YLakd9PrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079257;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=JSwyvesidAvwnM+W0cOVFdRILybu0c+Y/u4hwLvZMXU=;
	b=091q+1bSsU/N076J/2J1RxjaKA3yBb0GyW0S/QeAN4gPvYqr/ip9WASUleRlPXNXElmq
	 KmchFRBsv8ahlYcQou6wenPFvz1iVC3mIxE8aDbuZUhx2J5BFnfK5rQO58QUSMXtI7W5J
	 nVIuHkJGzrdm7iGCN1lKbqrNoQI2ZYE6GDinLaoME4lB8qRNf/g4Rp8R9hczdqDAoChrf
	 Xfx4uiH2AnkjgLjVEQEkukvGhnysuEbtdHeL8r4bTCHrdw933uQk9TC5Q0hTkNlS8RvxP
	 savKm123yBErbHf2H7cGqMmey71OKq2cprl6Hb9RZP81bWjywrCymTtWTmX9EJCZXSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ClgYMLph;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A23606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A23606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ClgYMLph
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cdb684859cbso6394396a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:54:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079256; x=1796684056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JSwyvesidAvwnM+W0cOVFdRILybu0c+Y/u4hwLvZMXU=;
        b=AI0NEQgibO4EqG6B3ypYlr44VOyyN22LJlrTloI+6vcUooGbjBydvWkMVBlLdFB7EJ
         zo8rmjOrfuO6JMoMf45v1kTwsZ6XJ/oAp3Od2df+J32KtgLnVuGyHfg2KqkHhp884bWl
         BsLm9FFcK1Hw6URINkE4yi/XqLmmIBksTAVSrRJwbXqlTecZ0N0KuapPggYn9VonMLD9
         Nabf2KmYxG0ZCwHCKbtUWR80p/NQVvkHt69JuIXF29fgSfSBSS+3beiYJATZd8OE478y
         EHUtARfG65j443dP5cyRMFeTSKCH+6KCzzOKYYDKXXL4cZtQiKqkqTqRv1rvKtmJv8KA
         PDSA==
X-Forwarded-Encrypted: i=1; AL+hErFuaD45wk096X2Ty5vAFtmGxG/RK81R0KA6amGPg/KiPNUEuHnMng7JBT/DMqr2FPbSdXHm/EprvNmJvIY=@vger.kernel.org
X-Gm-Message-State: APuU4Z93TNl9U6YHd8XzPiITvwtc9hp4upKwWCDCZSvi6xtSe3Cvzk0M
	8tw0h6LCYb4Rp7O0ap1VsBAP4v2xNHBIyYTy2PZstSEVlZEwg2jxAYq+WQd5BIyhF37N7qZNga5
	MmiidCv5YJQSODnpvh1RNQ5i8qxL3ArA7ATvW6GwIIfL1k+xQ0WLNhdupQP2OGq53btySZYM6QR
	1E6W1axcTauxqBdnoBcZMtp0S3uShn6crOrGOy2WiATF9LYHVxMs41z1X8t7FH9ASCeAiQ0n4d5
	q5EzONvzdl7C8i5x52Ba/Dp
X-Gm-Gg: AZFdTZdRK/wcMGIeDQECl7FnOBeDbQBCSuz2gy5jiOoQWddtPuAXunI1QXD7Tshsg29
	kFRHE4NZYZY7O1Lg+VX2MCUWlx0cO/N9XQHoQtvlcgpAgyMb3yyJt+J3o4PdQ1subUmjRlHhqGX
	wddbg16t5AT3dJvR3nw3i5mWSAlxMjNB94Hv4asqG5dU+N05QhPwcbsYx15bRRnHti2RJoRlOn2
	UTCp6xGoVMcjOOG8cBc+RuPyYk5lcdYK6J7TkYtA30sCvLmtI2uTqns2Zqnpk6/x0flexA6kIAB
	E7hGed/0fH/rehW/CFqiscn2GZB6BgEpOOX5raYIHrYNp2Ib73mQ71/n9lE5B9mQ4JeGYo25byI
	J4uE5+iDH287tFB7dkQ3Y/4HAaybfnqtHxx7moHzZywn1iDS4ozQGyhbMzHztMaRxoCZmxnyqBD
	mp5DiQ0RKCuMdJCPrxjmI7sqNdK4ppAhJ+R+4dnJCZcF4=
X-Received: by 2002:a17:90b:2e49:b0:3b4:625:3d2f with SMTP id 98e67ed59e1d1-3b41cb212bfmr31913658a91.55.1796079256048;
        Mon, 30 Nov 2026 14:54:16 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b42a5a2de9sm22097406a91.5.2026.11.30.14.54.14
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:54:16 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9213e04641dso214287946d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796079254; x=1796684054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JSwyvesidAvwnM+W0cOVFdRILybu0c+Y/u4hwLvZMXU=;
        b=ClgYMLphnbF8jPBH2Nn7BaNQv1leyFo1nzdTbiN3F9A1dAaXldGjIjUNltkKw7L6Da
         VZ1D9aTSGC6c1wlpRqPbPW8G4yHQzhpMMOJHyobilfx6K3oqCkjEp2j5PAB/AuIaIfQh
         AQYfha5gbI1KwBN8jtWftoCQ3aY/RHyYoeTvs=
X-Forwarded-Encrypted: i=1; AL+hErFfOpIjhXAra0jdMoy0Ddv4o0WNrugJzfxPuy6J3OOFU1cqvclnC/QP3FhyWP4yIWYDqCg98LisAzK9NsI=@vger.kernel.org
X-Received: by 2002:a05:6214:3d9e:b0:91e:760c:b8c5 with SMTP id 6a1803df08f44-92134b6d1c0mr701656346d6.44.1796079253586;
        Mon, 30 Nov 2026 14:54:13 -0800 (PST)
X-Received: by 2002:a05:6214:3d9e:b0:91e:760c:b8c5 with SMTP id 6a1803df08f44-92134b6d1c0mr701656016d6.44.1796079253174;
        Mon, 30 Nov 2026 14:54:13 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a1d948sm306174916d6.40.2026.11.30.14.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:54:12 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-mtd@lists.infradead.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	David Regan <david.regan@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	Aleksei Sviridkin <f@lex.la>,
	Jeff Kim <jekim@issi.com>,
	Han Xu <han.xu@nxp.com>,
	Bill Lee <blee@issi.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Gabor Juhos <j4g8y7@gmail.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Frieder Schrempf <frieder.schrempf@kontron.de>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] mtd: nand: spi: add Etron EM73C044VCF support
Date: Mon, 30 Nov 2026 14:53:35 -0800
Message-Id: <20261130225341.1989256-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: David Regan <david.regan@broadcom.com>

Add support for the Etron EM73C044VCF SPI-NAND chip (manufacturer ID
0xD5, 1Gb/3.3V, 4-bit ECC). The device only reports four ECC status
states on read, so the exact number of corrected bitflips is not known
for the "some bitflips corrected" state and the maximum for that state
(3) is reported. The "correction limit reached" state reports 4.

Signed-off-by: David Regan <david.regan@broadcom.com>
[florian: forward porting, commit message]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/mtd/nand/spi/Makefile |   2 +-
 drivers/mtd/nand/spi/core.c   |   1 +
 drivers/mtd/nand/spi/etron.c  | 116 ++++++++++++++++++++++++++++++++++
 include/linux/mtd/spinand.h   |   1 +
 4 files changed, 119 insertions(+), 1 deletion(-)
 create mode 100644 drivers/mtd/nand/spi/etron.c

diff --git a/drivers/mtd/nand/spi/Makefile b/drivers/mtd/nand/spi/Makefile
index f6b2a094fafc..02c27ec2ea67 100644
--- a/drivers/mtd/nand/spi/Makefile
+++ b/drivers/mtd/nand/spi/Makefile
@@ -1,5 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
 spinand-objs := core.o otp.o
-spinand-objs += alliancememory.o ato.o dosilicon.o esmt.o fmsh.o foresee.o gigadevice.o heyangtek.o
+spinand-objs += alliancememory.o ato.o dosilicon.o esmt.o etron.o fmsh.o foresee.o gigadevice.o heyangtek.o
 spinand-objs += issi.o macronix.o micron.o paragon.o skyhigh.o toshiba.o winbond.o xtx.o
 obj-$(CONFIG_MTD_SPI_NAND) += spinand.o
diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index 0fd5ce99b23b..5fdceae0fc2e 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -1381,6 +1381,7 @@ static const struct spinand_manufacturer *spinand_manufacturers[] = {
 	&dosilicon_spinand_manufacturer,
 	&esmt_8c_spinand_manufacturer,
 	&esmt_c8_spinand_manufacturer,
+	&etron_spinand_manufacturer,
 	&fmsh_spinand_manufacturer,
 	&foresee_spinand_manufacturer,
 	&gigadevice_spinand_manufacturer,
diff --git a/drivers/mtd/nand/spi/etron.c b/drivers/mtd/nand/spi/etron.c
new file mode 100644
index 000000000000..7f75f8968fad
--- /dev/null
+++ b/drivers/mtd/nand/spi/etron.c
@@ -0,0 +1,116 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2022 Broadcom
+ *
+ * Author: David Regan <david.regan@broadcom.com>
+ */
+
+#include <linux/device.h>
+#include <linux/kernel.h>
+#include <linux/mtd/spinand.h>
+
+#define SPINAND_MFR_ETRON		0xD5
+
+#define ETRON_STATUS_ECC_LIMIT_BITFLIPS	(3 << 4)
+
+static SPINAND_OP_VARIANTS(read_cache_variants,
+		SPINAND_PAGE_READ_FROM_CACHE_1S_4S_4S_OP(0, 2, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_4S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_2S_2S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_2S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_FAST_1S_1S_1S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 0));
+
+static SPINAND_OP_VARIANTS(write_cache_variants,
+		SPINAND_PROG_LOAD_1S_1S_4S_OP(true, 0, NULL, 0),
+		SPINAND_PROG_LOAD_1S_1S_1S_OP(true, 0, NULL, 0));
+
+static SPINAND_OP_VARIANTS(update_cache_variants,
+		SPINAND_PROG_LOAD_1S_1S_4S_OP(false, 0, NULL, 0),
+		SPINAND_PROG_LOAD_1S_1S_1S_OP(false, 0, NULL, 0));
+
+static int etron_ooblayout_ecc(struct mtd_info *mtd, int section,
+			       struct mtd_oob_region *region)
+{
+	if (section)
+		return -ERANGE;
+
+	region->offset = mtd->oobsize / 2;
+	region->length = mtd->oobsize / 2;
+
+	return 0;
+}
+
+static int etron_ooblayout_free(struct mtd_info *mtd, int section,
+				struct mtd_oob_region *region)
+{
+	if (section)
+		return -ERANGE;
+
+	/* Reserve 1 byte for the BBM. */
+	region->offset = 1;
+	region->length = (mtd->oobsize / 2) - 1;
+
+	return 0;
+}
+
+static const struct mtd_ooblayout_ops etron_ooblayout = {
+	.ecc = etron_ooblayout_ecc,
+	.free = etron_ooblayout_free,
+};
+
+/*
+ * The EM73C044VCF only reports four ECC status states when reading a page:
+ * no bitflips, some bitflips corrected, correction limit reached, and
+ * uncorrectable. The exact bitflip count is not available for the "some
+ * bitflips corrected" state, so the maximum for that state (3) is reported.
+ * The "limit reached" state reports the full ECC strength (4), which is
+ * what makes the MTD core return -EUCLEAN and ask for the data to be
+ * scrubbed.
+ */
+static int etron_ecc_get_status(struct spinand_device *spinand,
+				u8 status)
+{
+	switch (status & STATUS_ECC_MASK) {
+	case STATUS_ECC_NO_BITFLIPS:
+		return 0;
+
+	case STATUS_ECC_UNCOR_ERROR:
+		return -EBADMSG;
+
+	case STATUS_ECC_HAS_BITFLIPS:
+		return 3;
+
+	case ETRON_STATUS_ECC_LIMIT_BITFLIPS:
+		return 4;
+
+	default:
+		break;
+	}
+
+	return -EINVAL;
+}
+
+static const struct spinand_info etron_spinand_table[] = {
+	/* EM73C 1Gb 3.3V */
+	SPINAND_INFO("EM73C044VCF",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x25),
+		     NAND_MEMORG(1, 2048, 64, 64, 1024, 20, 1, 1, 1),
+		     NAND_ECCREQ(4, 512),
+		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants,
+					      &write_cache_variants,
+					      &update_cache_variants),
+		     0,
+		     SPINAND_ECCINFO(&etron_ooblayout, etron_ecc_get_status)),
+};
+
+static const struct spinand_manufacturer_ops etron_spinand_manuf_ops = {
+};
+
+const struct spinand_manufacturer etron_spinand_manufacturer = {
+	.id = SPINAND_MFR_ETRON,
+	.name = "Etron",
+	.chips = etron_spinand_table,
+	.nchips = ARRAY_SIZE(etron_spinand_table),
+	.ops = &etron_spinand_manuf_ops,
+};
diff --git a/include/linux/mtd/spinand.h b/include/linux/mtd/spinand.h
index a51829a8cdea..e9eea7060390 100644
--- a/include/linux/mtd/spinand.h
+++ b/include/linux/mtd/spinand.h
@@ -434,6 +434,7 @@ extern const struct spinand_manufacturer ato_spinand_manufacturer;
 extern const struct spinand_manufacturer dosilicon_spinand_manufacturer;
 extern const struct spinand_manufacturer esmt_8c_spinand_manufacturer;
 extern const struct spinand_manufacturer esmt_c8_spinand_manufacturer;
+extern const struct spinand_manufacturer etron_spinand_manufacturer;
 extern const struct spinand_manufacturer fmsh_spinand_manufacturer;
 extern const struct spinand_manufacturer foresee_spinand_manufacturer;
 extern const struct spinand_manufacturer gigadevice_spinand_manufacturer;
-- 
2.34.1

