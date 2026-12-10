Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925768;
	b=3NLoM1HwIQNMcZUCBOgDe26acld5G79thRUw/Vj7qfvdoTJ5aaB88tnqFUfw096pjhkL
	 d/Bj6y8fAj5t5yHuZaYimym4urdnDywy5D9MyJEi7Ys8CT2XWJn43hlyVHBfEh5bmdbm8
	 kXtDFLA8B6Jj/ZaY27Da/RgKG/ExaPFybC/n6+cMp3uhJn2oaT0rd4Y7TD96+2oRk+e5d
	 Ifcpy6n1EATLEYryWYN+j6dq9b8dICN+Lq6ufZcue8mbLNteo3OpA8jhh2+9IwP9sI8hh
	 Bgu5h3qJBmbAxl8GjKpUsdyCsoGwHPDunspTya+5A657Db5YpoIzWpaXpbsEszb2V+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925768;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=u6YA55I58rBgiv2REE2uXrKZeWX4RjmaBtswxh/10u0=;
	b=SgKWWzjxmqqSOYe6vnkL4hDJK0VUq8BViHs4NKPDn6dDXXDJyTBrG0JJ2BtcaOwIMyDD
	 Ylwi9U/PGccmcBBZHe01JjqxAbyRftMg0VIzQQwNETGdGDu3YYzL+zsRRkd+5aFLM8zxM
	 hfsEQWTRf8OOdMT9IYpM877u8dgEvxhyjL0eB0We3TaGJk0CQhDMFbSOeNAcZh1prSN46
	 4jUe/0BbqkZ9i64nzUNpedxkc8b5FL3Sbgbe/v75JTUrlwySeZt/vN61x5qqT/nZV8TRM
	 VA/r0xIdi7SLbgt6pyOqKXGnTbItpeVA3g8XGz5c+vw95xnq+7HPq6xxlD8Z2vqdiVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=QA1iSwEO;
	arc=none smtp.remote-ip=203.205.221.209
Received: from out203-205-221-209.mail.qq.com (out203-205-221-209.mail.qq.com [203.205.221.209])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38668606A31A;
	Thu, 10 Dec 2026 18:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38668606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=QA1iSwEO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796925757; bh=u6YA55I58rBgiv2REE2uXrKZeWX4RjmaBtswxh/10u0=;
	h=From:To:Cc:Subject:Date;
	b=QA1iSwEOlMR2hkhyYLtKgd6XPpMVqhPYSsn8xDSmmJUxMLZcTYBnIJQ+/xw1A/syl
	 3z0IcT0i7fJUL3so9thexw4afyGbawVpKJakTS0JqZYSUUDqvNwlGaWTBLhOWeWmNZ
	 Zu22hDwN46SYbB+XZLfc0dsRT5iO9W0ASZWUVZ3s=
Received: from aosc-gaokun3.lan ([113.200.136.234])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id A232A30; Fri, 11 Dec 2026 02:02:34 +0800
X-QQ-mid: xmsmtpt1796925754tk0swh73r
Message-ID: <tencent_9324A0BD5FEC4C8F34258EC75BB4F80E7105@qq.com>
X-QQ-XMAILINFO: M2SvzgchpLqfMcucQ6CBZCxuaWTVR9jiL3wi8xx+05vg4oeDio+T2Piq0OoY37
	 L+M+mkcZOtkF9t2XLOGaQTRbssNaOMtizKCwrr7NvBK56sq4kN+m4pAegLw6F+REf0XpZ9F3ETIt
	 Reh4BS3xW5/5I+ZxvR3Yr4swpG7VZ5XuljI4PgVaIMQ9f9GkDjN5QEVS0jzDQrQngJ122neoCutq
	 M4aNKLYvwHd2dGhAaPhjnz/4iCcl/A+ZQ9FCnj4laKGSQYrGkhvTLbkuxXtjQCpjetxwjNuujVkn
	 Cx3YecGPR5ae1KICQgijXthoDRcQ4b2n5Kp83iYcG43OLI58R+T/CvvOtQHeerMDCI7Z/Me+ohRP
	 Dry34sa3ql3yxMZ3iFikPn8ciVJAADcSl8C6Tp374eWei03BdMm0ieldAgYe8UWfxSYAAPDKB/oO
	 aNTL5z4nFuz5h1USpYLLo3eih7GClBt8FrzpP6Xg7Fnn4zfwVKM+pFPaOw9MgUrx2N7CDtvpKHyA
	 D9kkk5bMe9Y70ECLys0FsSd1QcQK+VjPtI0qS9LDQ+MJ6yM8ZWJYd0jga58/WOP2ZA1HkCk7c2Be
	 5Kw0yT1iYDKwmXpV8NMmHAkhLedxKuMRaiGvwsOSegCHp4snbJTEiev1Newo/GKW/DVjv6ZftPD0
	 CNSz7Szoh1S32XNjROjAdyjikOyq4B9czF94gECQr8rOI04Y4O7hiKIwjcKnB1xm1ZFTmHAowyID
	 gRZDCkG8TdwWRGSLVL0I8yOGlgZfN7/MQE6p2M3ikQBmqJHc51Y1NU/nDL8pph5Ijom4r/A4f5nF
	 24HVoNu9bfoyVwBvwr1N31O7VO92NgrSZuP4AObUe8HUkojskhOZMd0ZLT2P3dwZ/OYW8I4r8mAl
	 IgeNQSzumUe0wakIEcBRhZAFCe9GEttfgv0saEvIe9nC0U3v1lD1hOj9J/OUXFCJcVANqVy93RpB
	 rBsRDUgOrtLNoWay2E7lc6hO25aQUtsl6UUWompnWOWW3mkJNLqsyotdw+9r8knEN5gG/iOjqY6X
	 5ZJArqLtATOAPvZRM5pJlTfDtjMm4DUmQc5KRJ0ZcCvEjyRAXSOZv1YRX1bnoYjta9TXEOx1PVSv
	 AoAiQLSYirTvHNodwlyWogQBK1W9/7SnabkHqz
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Gray David <3059305632@qq.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Xilin Wu <sophon@radxa.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] misc: fastrpc: cap SC8280XP CDSP IOVA below 0xf0000000
Date: Fri, 11 Dec 2026 02:02:34 +0800
X-OQ-MSGID: <20261210180234.14697-1-3059305632@qq.com>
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

On Qualcomm SC8280XP (Hexagon v68 CDSP, firmware
CDSP.HT.2.6-00722-MAKENA-1 on Huawei MateBook E Go), the CDSP QuRT
kernel (qurt_mapping_create) rejects 32-bit IOVAs in the top 256 MiB
window (>= 0xf0000000) as well as below 0x80000000, returning
AEE_EQURTMEMMAPCREATE (0x8000054d):

adsprpc:CDSP:fastrpc_loader.c: mapping_create failed for addr: 0x2ff800000

Because of_dma_configure() and fastrpc_cb_init() configure a full 32-bit
DMA mask (0xffffffff), iommu-dma allocates top-down starting at
0xff800000, causing every CDSP user PD creation
(FASTRPC_IOCTL_INIT_CREATE) to fail out of the box.

A reserved-memory iommu-addresses region cannot express this constraint
on existing SC8280XP DTBs since the fastrpc node has #size-cells = <0>.

Add an optional dma_limit_cdsp field to struct fastrpc_soc_data and
configure both streaming and coherent DMA masks via
dma_set_mask_and_coherent(dev, 0xefffffff) for SC8280XP CDSP compute
context banks. This keeps top-down iommu-dma IOVA allocations below
0xf0000000 (within the valid 0x80000000..0xefffffff window).

Match SC8280XP via of_machine_is_compatible("qcom,sc8280xp") in
fastrpc_rpmsg_probe() when using default_soc_data so existing SC8280XP
DTBs work without requiring a new DT compatible.

Tested on Huawei MateBook E Go (SC8280XP) with fastrpc_test and ONNX
Runtime QNN HTP v68 inference.

Analysis and patch drafting were assisted by AI; all changes were
reviewed and tested on hardware by the author.

Signed-off-by: Gray David <3059305632@qq.com>
---
 drivers/misc/fastrpc.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8..0b3c12b 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -306,6 +306,7 @@ struct fastrpc_session_ctx {
 };
 
 struct fastrpc_soc_data {
+	u64 dma_limit_cdsp;
 	u32 sid_pos;
 	u32 dma_addr_bits_cdsp;
 	u32 dma_addr_bits_default;
@@ -2495,6 +2496,17 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 		dma_bits = cctx->soc_data->dma_addr_bits_cdsp;
 
 	spin_unlock_irqrestore(&cctx->lock, flags);
+	if (cctx->domain_id == CDSP_DOMAIN_ID && cctx->soc_data->dma_limit_cdsp) {
+		rc = dma_set_mask_and_coherent(dev,
+					       cctx->soc_data->dma_limit_cdsp);
+		if (rc) {
+			dev_err(dev, "DMA limit %#llx setup failed\n",
+				cctx->soc_data->dma_limit_cdsp);
+			return rc;
+		}
+		return 0;
+	}
+
 	rc = dma_set_mask(dev, DMA_BIT_MASK(dma_bits));
 	if (rc) {
 		dev_err(dev, "%u-bit DMA enable failed\n", dma_bits);
@@ -2627,6 +2639,17 @@ static const struct fastrpc_soc_data kaanapali_soc_data = {
 	.poll_mode_supported = true,
 };
 
+/*
+ * SC8280XP CDSP QuRT (qurt_mapping_create) rejects 32-bit IOVAs in the top
+ * 256 MiB window (>= 0xf0000000) with AEE_EQURTMEMMAPCREATE.
+ */
+static const struct fastrpc_soc_data sc8280xp_soc_data = {
+	.sid_pos = 32,
+	.dma_addr_bits_cdsp = 32,
+	.dma_addr_bits_default = 32,
+	.dma_limit_cdsp = 0xefffffff,
+};
+
 static const struct fastrpc_soc_data default_soc_data = {
 	.sid_pos = 32,
 	.dma_addr_bits_cdsp = 32,
@@ -2730,6 +2753,9 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	unsigned long flags;
 
 	soc_data = device_get_match_data(rdev);
+	if (soc_data == &default_soc_data &&
+	    of_machine_is_compatible("qcom,sc8280xp"))
+		soc_data = &sc8280xp_soc_data;
 
 	err = of_property_read_string(rdev->of_node, "label", &domain);
 	if (err) {
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.56.1

