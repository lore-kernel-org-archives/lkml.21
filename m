Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022481;
	b=ubcifWA+FbMouCP9acb4jHIQDLtHDsIf1BGQZY5OPTVo9aqiOoC+aln8NMLzAgyyM12d
	 VEt41aHsyZyDm69eJAtUZ6pLfHdVj98G9aJZTzRwFynkhmijVtKCLKyOEy4HDV/GTczc7
	 lQ1iS8pZt0kgU4ds4qTExrZcmHLDm4gwPQW5XAUQkqdVpSF8N1oiUZ75IbS5jEjpnvgkT
	 8Bp7vmZnG/TezjUYXgDcMwdph8tKbiVzHDXpRoldpFEul/MWe+nPYhHZBux4tpT8T3AR7
	 HoK+x6yrP4Y+j5pgMwqxtY8zwxQuLglwlj0MySmpIRsSoJDDxKUBbFsErVyiXlC3QYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022481;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Og6xLPYaYmUoun4YDFcjOvTKt0nPQj0gvAXMVDD27dQ=;
	b=1n9R/ow14A320v9YgohRZet3jLdn2ahPgg/SInfgcgHkmhIbMy7ueW1tjO8ST8ZrOqgP
	 EY33H2xwwiEQEZVJgeN4vcJlliS3uSVnYQvNUFvDme8Vx5fsNMvd0mAZUNxhg6EzK5nJ0
	 +pok50xm+5roQFlY5IQL4cWNZ4N0eUGfzrcVWgVG9lULjyN+S6r2+tEHfdJ12oYvs4w6O
	 xKTVVgaQ2oRKEXXd5oQ8/yytxprrSIMiBZ1yFuqc4on/RuPsPKnuXPFjioXwnFHD90Y/w
	 E/ChFGlxtXmTPVruCPmLPAOcrjvsuzDybtyq2Hp0GWnw9tFeu0Q8SDhuUacibVXeljw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DBBDJlso;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE903606A32C;
	Mon, 30 Nov 2026 07:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE903606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DBBDJlso
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Og
	6xLPYaYmUoun4YDFcjOvTKt0nPQj0gvAXMVDD27dQ=; b=DBBDJlsoFPGZd1Ucst
	ttht3m5cmXiSZGsh1nk0dwhhn2GikHykS0j/73/OmA4h6Z0GoaA4OOvoG68c/bMi
	HVOY4BhJyxOz1YrgHv7G4ITM4o6PGfuF557UdL0AsXbIBCYhkjQchFwL4kK4skaS
	uK6uBi4bkk/QnH2LIlRR/NHVg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3H_WeIA1rMrLCLQ--.18464S2;
	Mon, 30 Nov 2026 15:07:11 +0800 (CST)
From: Qunqin Zhao <zhaoqunqin@163.com>
To: bp@alien8.de
Cc: tony.luck@intel.com,
	linux-edac@vger.kernel.org,
	chenhuacai@kernel.org,
	zhaoqunqin@loongson.cn,
	linux-kernel@vger.kernel.org,
	Wu sheng <wusheng@loongson.cn>,
	Wang Jinwei <wangjinwei@loongson.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH v9] EDAC/loongson: Add CS4-7 timeout filter for cross-node access
Date: Mon, 30 Nov 2026 15:06:57 +0800
Message-Id: <20261130070657.22498-1-zhaoqunqin@163.com>
X-Mailer: git-send-email 2.20.1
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
X-CM-TRANSID:_____wD3H_WeIA1rMrLCLQ--.18464S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFy7GFyxKFy5ur48XFWDJwb_yoWrGFyxpr
	W5C3y5trW8Krn29w1ktrWUZas8urZYqFZrWrZ3Aw4SgrnIv34DZryY9r42vFn8Ca4FkF1D
	Xw18Krs7Ca1UAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbvtAUUUUU=
X-CM-SenderInfo: 52kd01pxqtx0i6rwjhhfrp/xtbC7h9NjGsNIJ8UpAAA3Z

From: Qunqin Zhao <zhaoqunqin@loongson.cn>

On Loongson 3C6000 multi-node systems, when the EDAC driver running
on one node accesses the memory controller registers of another node,
the read operation may timeout and return random values. This causes
false CE error reports because the random values in CS0-3 (low 32 bits)
are misinterpreted as valid ECC error counts.

Co-developed-by: Wu sheng <wusheng@loongson.cn>
Signed-off-by: Wu sheng <wusheng@loongson.cn>
Co-developed-by: Wang Jinwei <wangjinwei@loongson.cn>
Signed-off-by: Wang Jinwei <wangjinwei@loongson.cn>
Signed-off-by: Qunqin Zhao <zhaoqunqin@loongson.cn>
Reviewed-by: Huacai Chen <chenhuacai@loongson.cn>
---
v9:
  - Rebase onto latest edac-drivers-loongson
  - Drop text explaining what the patch does in the commit message
  - Fix SoB chains
  - Reorder the variable declarations in probe()
v8:
  - Fix Signed-off-by name format.
  - edac_mc_printk --> edac_dbg.
  - Remove a duplicate semicolon.
v4:
  - int valid_cs_bits; -> u32 valid_cs_bits;
v2:
 - Assign valid_cs_bits before calling read_ecc() in pvt_init() to
    prevent using uninitialized data when establishing the baseline
    error count
  - Add bounds check for valid_cs_bits < 64 to guard against undefined
    behavior when shifting a 64-bit value by 64 bits
  - Rename device property valid_cs_bits -> valid-cs-bits to match
    standard DT/ACPI _DSD hyphen convention

 drivers/edac/loongson_edac.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/edac/loongson_edac.c b/drivers/edac/loongson_edac.c
index 05b95b712..c297c222b 100644
--- a/drivers/edac/loongson_edac.c
+++ b/drivers/edac/loongson_edac.c
@@ -29,6 +29,7 @@ struct loongson_pvt {
 	 */
 	int last_ce_count;
 	u32 mcs_per_node;
+	u32 valid_cs_bits;
 };
 
 static int read_ecc(struct mem_ctl_info *mci)
@@ -38,11 +39,21 @@ static int read_ecc(struct mem_ctl_info *mci)
 	int cs;
 
 	ecc = readq(pvt->ecc_base + ECC_CS_COUNT_REG);
-	/* cs0 -- cs3 */
+	/* Discard the read value if any invalid bit is set to 1 */
+	if (pvt->valid_cs_bits < 64 && (ecc >> pvt->valid_cs_bits)) {
+		edac_dbg(2, "ECC read invalid, skip: 0x%llx\n", ecc);
+		return pvt->last_ce_count;
+	}
+
+	/* cs0 -- cs7 */
 	cs = ecc & 0xff;
 	cs += (ecc >> 8) & 0xff;
 	cs += (ecc >> 16) & 0xff;
 	cs += (ecc >> 24) & 0xff;
+	cs += (ecc >> 32) & 0xff;
+	cs += (ecc >> 40) & 0xff;
+	cs += (ecc >> 48) & 0xff;
+	cs += (ecc >> 56) & 0xff;
 
 	return cs;
 }
@@ -112,22 +123,24 @@ static void dimm_config_init(struct mem_ctl_info *mci)
 	dimm->grain = 8;
 }
 
-static void pvt_init(struct mem_ctl_info *mci, void __iomem *vbase, u32 mcs_per_node)
+static void pvt_init(struct mem_ctl_info *mci, void __iomem *vbase,
+		     u32 mcs_per_node, u32 valid_cs_bits)
 {
 	struct loongson_pvt *pvt = mci->pvt_info;
 
 	pvt->ecc_base = vbase;
-	pvt->last_ce_count = read_ecc(mci);
 	pvt->mcs_per_node = mcs_per_node;
+	pvt->valid_cs_bits = valid_cs_bits;
+	pvt->last_ce_count = read_ecc(mci);
 }
 
 static int driver_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	u32 mcs_per_node, valid_cs_bits;
 	struct edac_mc_layer layers[2];
 	struct mem_ctl_info *mci;
 	void __iomem *vbase;
-	u32 mcs_per_node;
 	int ret;
 
 	vbase = devm_platform_ioremap_resource(pdev, 0);
@@ -161,7 +174,10 @@ static int driver_probe(struct platform_device *pdev)
 	if (device_property_read_u32(dev, "mcs-per-node", &mcs_per_node) || !mcs_per_node)
 		mcs_per_node = 4;
 
-	pvt_init(mci, vbase, mcs_per_node);
+	if (device_property_read_u32(dev, "valid-cs-bits", &valid_cs_bits))
+		valid_cs_bits = 32;
+
+	pvt_init(mci, vbase, mcs_per_node, valid_cs_bits);
 	dimm_config_init(mci);
 
 	ret = edac_mc_add_mc(mci);

base-commit: 82083da8b2c043972da075d7a5099e098f2991e3
-- 
2.47.2

