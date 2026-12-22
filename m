Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927513;
	b=m1Xz5qXYZA8Jb7Hv7M/37aEIbugqFd6asjkVjkPnsvUUKHLsjStZl2XYTptVIvb0xthh
	 pBivg1nS91LHTQEyIIc9i5xALWqYhniqklw6+BjU7/cmKZQLseUSyiOU3UVAr4mVc9CSR
	 3tan1CotxZhJVLxeAbPZCSDrorJUC9EZUhCGygcQBuHbH+v938EXeBH13KNZAVEsQRZvP
	 qFItcPdQQb1Wh+44QDfVth1siLYCGXG/krXb9XLfImHcP5cL1y0C5KES1rOL1O/z3FLmr
	 N/eCBahsFNUhPxb9RK8mH44ZI6pLq9WSwTpuEu80htcZqWGRyhcu/2PuRicglGpGXMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info;
	bh=Q/fRFOT5F5t6NNPbyF0pDDd+0tJ8daT1UsFwH0ovvnU=;
	b=d/a8BGFK+p+5m0Kf1bumRxv/40+cME3it8DgsL0FZB8Q7psW/3lvNQmCjHhJIpsQ3Qvq
	 pX5iWJWSRCZNigX7vNEGM4treL0c1Nathf165E7cq/YEAiW0FXwjn3w2ZGHWtJIGcc8wt
	 kgF/htS4xnNhClTHzcQeFRphdpQej7DinEDfvDU6ceGQ0jygsCZBXFsCQ5bwv1QTfEImQ
	 JFleNPr9IzS99JagS5KlYVF7hkgNnnG8yYtqzSTbtew9mItMXFsJjHoBa8PSse2S5Yucm
	 jPUY9nnoYiW0bCQ/5xdG3H1PZALQEVgNSG6H0e8ymIkhadVLyGuz7lI2jM5iAHsHR0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=Y6TkLbtv;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B724E606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B724E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=Y6TkLbtv
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BM7wI4v1864434;
	Tue, 22 Dec 2026 08:18:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=Q
	/fRFOT5F5t6NNPbyF0pDDd+0tJ8daT1UsFwH0ovvnU=; b=Y6TkLbtv5YLOpf85E
	zy/jTik7xP3CQ1FVHciFI6IAKsoVOCH+v4jsjiuB95M1rIH27X2EA/DK+ynonk/0
	7alitVSZuOIjk8WZ/sbx+NA95SzXVvnNcv7M7w3RhvLr4Mq7GdIamCws3RE6Mp/r
	z5J20At4vLrQVru2TE5+9apXbhLJnPB4W/nGCTJ0z3hkuLjDBSDyTrPWwDVrz6q0
	L2f++tPvxVf5Q/XG+49U3N5IWulplUf5de+LTX7KlpuwLLOP5IvP6/qryCh1eAyJ
	omi7bPR7NSX/qx2bqD/DR6+1MMorVkHfKTgFabxrPSeV3w3phKL8zlGb0z6VjVtS
	+UR1Q==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2whvac-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 22 Dec 2026 08:18:14 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 08:18:12 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Tue, 22 Dec 2026 10:17:49 +0200
Subject: [PATCH v3 7/7] drm/imagination: Rename FW processor heap size
 defines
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
Message-ID: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v3-7-b62ef6c09a6d@imgtec.com>
References: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v3-0-b62ef6c09a6d@imgtec.com>
In-Reply-To: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v3-0-b62ef6c09a6d@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>,
        Luigi Santivetti
	<luigi.santivetti@imgtec.com>,
        Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
        <linux-kernel@vger.kernel.org>,
        Alexandru Dadu <alexandru.dadu@imgtec.com>,
        Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797927483; l=3891;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=Ri6hgRnukRQJl7WoTz9sHv1uUzExagOzekCWtUBMedY=;
 b=RX48oA6feNYqa4f17IWlRZTIclePUTDYQRcdHZ67TylqheVQCYXItsQhRhu7qwi88+gD9b4pO
 TcKAZ1I/AMqDXTe4i/njigUPOHU971UjfPSQFyvKYzgqJF68zRloM1I
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: SYzjLIsttR8ELW5-K_G2p27cAjkAM96I
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b2a3246 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=k72maQoMBWBFsxFvAHcA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX++wU1sVad7fw
 t/sUdiezXLTfzoHB4VBpuByEUfoDHoMGt5u3yWZQzX7DnSeI+7DqlBsWvlnYXYt6jYu0b47AsJ0
 1yuRsN26HMh62NN5qaLQMzulqG8LendDtHmBNNyVb6IUsmtRlZxoSUk+jSYODIqgxfwRm1urBrm
 m+oHwpVRz80gIsvNAym/slIdb7nKybKn1hM2aCcCSl3ARh1tlWhbjJiLL2mz8LMnRZkEB7S84eN
 Ar6U71Ge+brKhH0xKYTP5Ki/Smo0OIKR2BqEw8D1DEvMvEgB9tRNke0yiSZ/WjX28eXDPILR6YQ
 vH69tNBWNnbYRR34mrmTOOm/1e/8lIcwlZV6SAktOUEqlIDwzMHfdXWlwK5XPPk7Sy0gWK6MpZH
 92meufFoFV5Luwz03Tl0gfFoFB98PdjhakGyzkQUGlGFJ9tZ/NRsHNmwx2aweZng3JKfTpxRie2
 Tn1yngO+nVznoBKoWWA==
X-Proofpoint-GUID: SYzjLIsttR8ELW5-K_G2p27cAjkAM96I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX9JjiWLgghy16
 ZqcqT+pi/cqU5GuPHJZLw+eo+5jAOVSvlO8eLGEdj2SycuZHXXe13U+1fdB5RERfU+g0V6qMsn/
 mR9IhsHjvufYJMZiB4xzYC5LKQwqvJM=

From: Matt Coster <matt.coster@imgtec.com>

Update the prefix for these defines from ROGUE to PVR as these do not
depend on any specific GPU architecture.

The MIPS firmware is only present on Rogue cores, but is renamed to the
PVR prefix for consistency.

Signed-off-by: Matt Coster <matt.coster@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw_meta.c  |  4 ++--
 drivers/gpu/drm/imagination/pvr_fw_mips.c  | 10 +++++-----
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |  8 ++++----
 3 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index 8f0bea285a84..328b8f4e6ca1 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -19,7 +19,7 @@
 
 #include <drm/drm_print.h>
 
-#define ROGUE_FW_HEAP_META_SHIFT 25 /* 32 MB */
+#define PVR_FW_HEAP_META_SHIFT 25 /* 32 MB */
 
 #define POLL_TIMEOUT_USEC 1000000
 
@@ -496,7 +496,7 @@ pvr_meta_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
 static int
 pvr_meta_init(struct pvr_device *pvr_dev)
 {
-	pvr_fw_heap_info_init(pvr_dev, ROGUE_FW_HEAP_META_SHIFT, 0);
+	pvr_fw_heap_info_init(pvr_dev, PVR_FW_HEAP_META_SHIFT, 0);
 
 	pvr_dev->kernel_vm_ctx = pvr_vm_create_context(pvr_dev, false);
 	if (IS_ERR(pvr_dev->kernel_vm_ctx))
diff --git a/drivers/gpu/drm/imagination/pvr_fw_mips.c b/drivers/gpu/drm/imagination/pvr_fw_mips.c
index ec0dad1692c3..df0312ea0d1f 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_mips.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_mips.c
@@ -11,14 +11,14 @@
 #include <linux/err.h>
 #include <linux/types.h>
 
-#define ROGUE_FW_HEAP_MIPS_BASE 0xC0000000
-#define ROGUE_FW_HEAP_MIPS_SHIFT 24 /* 16 MB */
-#define ROGUE_FW_HEAP_MIPS_RESERVED_SIZE SZ_1M
+#define PVR_FW_HEAP_MIPS_BASE 0xC0000000
+#define PVR_FW_HEAP_MIPS_SHIFT 24 /* 16 MB */
+#define PVR_FW_HEAP_MIPS_RESERVED_SIZE SZ_1M
 
 static int
 pvr_mips_init(struct pvr_device *pvr_dev)
 {
-	pvr_fw_heap_info_init(pvr_dev, ROGUE_FW_HEAP_MIPS_SHIFT, ROGUE_FW_HEAP_MIPS_RESERVED_SIZE);
+	pvr_fw_heap_info_init(pvr_dev, PVR_FW_HEAP_MIPS_SHIFT, PVR_FW_HEAP_MIPS_RESERVED_SIZE);
 
 	return pvr_vm_mips_init(pvr_dev);
 }
@@ -168,7 +168,7 @@ pvr_mips_get_fw_addr_with_offset(struct pvr_fw_object *fw_obj, u32 offset)
 
 	/* MIPS cacheability is determined by page table. */
 	return ((fw_obj->fw_addr_offset + offset) & pvr_dev->fw_dev.fw_heap_info.offset_mask) |
-	       ROGUE_FW_HEAP_MIPS_BASE;
+	       PVR_FW_HEAP_MIPS_BASE;
 }
 
 static bool
diff --git a/drivers/gpu/drm/imagination/pvr_fw_riscv.c b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
index be17478ccd94..5d8af258ae4e 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_riscv.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
@@ -18,14 +18,14 @@
 #include <linux/ktime.h>
 #include <linux/types.h>
 
-#define ROGUE_FW_HEAP_RISCV_SHIFT 25 /* 32 MB */
-#define ROGUE_FW_HEAP_RISCV_SIZE (1u << ROGUE_FW_HEAP_RISCV_SHIFT)
+#define PVR_FW_HEAP_RISCV_SHIFT 25 /* 32 MB */
+#define PVR_FW_HEAP_RISCV_SIZE (1u << PVR_FW_HEAP_RISCV_SHIFT)
 
 static int
 pvr_riscv_wrapper_init(struct pvr_device *pvr_dev)
 {
 	const u64 common_opts =
-		((u64)(ROGUE_FW_HEAP_RISCV_SIZE
+		((u64)(PVR_FW_HEAP_RISCV_SIZE
 		       >> ROGUE_CR_FWCORE_ADDR_REMAP_CONFIGx_SIZE_ALIGNSHIFT)
 		 << ROGUE_CR_FWCORE_ADDR_REMAP_CONFIGx_SIZE_SHIFT) |
 		((u64)PVR_MMU_CONTEXT_MAPPING_FWPRIV
@@ -109,7 +109,7 @@ pvr_riscv_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
 static int
 pvr_riscv_init(struct pvr_device *pvr_dev)
 {
-	pvr_fw_heap_info_init(pvr_dev, ROGUE_FW_HEAP_RISCV_SHIFT, 0);
+	pvr_fw_heap_info_init(pvr_dev, PVR_FW_HEAP_RISCV_SHIFT, 0);
 
 	pvr_dev->kernel_vm_ctx = pvr_vm_create_context(pvr_dev, false);
 	if (IS_ERR(pvr_dev->kernel_vm_ctx))

-- 
2.43.0

