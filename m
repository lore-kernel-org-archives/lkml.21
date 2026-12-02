Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246350;
	b=WcP7b1P2o8KOAOkWwZBEDUAvC1JvhWL3cRzgw3hVviCNg14LxyPyWWHGNZlQ5j4Chkub
	 y8foLow1ZkL3ZOobxWyZYr6QPPLMYfcBzz3Ji6SWff6OpOvfbfYtvGlgk1E3+R99Bnf8F
	 g5czgBkOzJJSi1Q0GyIvr4NehI1yasmt+E6PFSEkR5K2Ix/4M3ehWPYEb/aV+5MQVztZa
	 7Jjty1XyB8c7Ds0GYHENuCTRcRaJWUidR4qaCN7/agqxw5cPT4bT3VuJvNPhjFkewMa8N
	 WGf6xUKwe3sKiMIFXOqxj2jiNhXP73rVcQrj3JxFB8/X2QrM7tk8NlqN4zB1sm1mNEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-FB-Internal:Content-Type:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=laVoi3moDBLsM5mU7M4YI5ZmyphGdb967RGJtDGF+tE=;
	b=iwGYpVLPbm8HRrpNFu8MeVxhO+ethWoqzQq25aF3HZl7Fcm/WKhWzi8y/CKrhw1BxIEK
	 ecQ8dKyborUV7pejSSxKmCjPO48i5yjnG8IgGM64czFhoZmN93nXGFwoj3GYipe+DNikE
	 JEqLteMSuXD9b+kzkwEXKY5SxDm72u2vc+IDeuMGNTIEyYcDrFyz95+6tMcbm4PGE+Iq2
	 BK9szg799taknxE46tRJ+P0BcWx3eyv74Dy0x0mtclZDs2dka0hYYmK/jKo+wouDNxMMV
	 PSQj0CFBQSM9wYGGf3ofGjE75gKRu9XHGPtdowJTh0qzdw9ttVRZBwDFG0+TRPz9+WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=kf1MD5ol;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F8C606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F8C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=kf1MD5ol
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LFRpq2601394
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 13:19:09 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=laVoi3moDBLsM5mU7M4YI5ZmyphGdb967RGJt
	DGF+tE=; b=kf1MD5ol+HdkH8zYkG+dNfST6pvxzfiUfhiOp90tN+TiErHFWzyT4
	s/LsHdzKshaKdicd0+rUwkmcxMDzE74N0xWZxvyvc+roCzWH97LluJ8I5CUT6fmY
	TFNRNIDkpThf3pDa7UW/Jo2/akiYOEgiVPN9+nsyGAP1l2BCDfXg/854wqwFzQrQ
	2pfyu9Nhdo4ko2O9EQR+wV8h4SL8aweyv2TiRwQpp0JsbFrRzK7TTXPY6tZvympm
	NY9rKRJeh1MC2DFSBJ7f6Y+KI5WghEI5mrbputmtsrNZ4Hffo0VBSfUq+fR724Qt
	RGhFImrWAESKWFuvRWFbm+/sQtnFmZpRg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja52g0qst-12
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:19:08 -0800 (PST)
Received: from twshared24494.03.snb2.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 2 Dec 2026 21:19:04 +0000
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 035942FEC66FE; Wed,  2 Dec 2026 13:16:14 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <tglx@kernel.org>, <bhelgaas@google.com>
CC: <maz@kernel.org>, <lrizzo@google.com>, <hch@lst.de>,
        <changfengnan@bytedance.com>, <namjain@linux.microsoft.com>,
        <linux-kernel@vger.kernel.org>, <linux-pci@vger.kernel.org>,
        <linux-nvme@lists.infradead.org>, Keith Busch <kbusch@kernel.org>
Subject: [PATCHv4 2/3] PCI/MSI: Add pci_msix_write_vector_ctrl_and_flush()
Date: Wed, 2 Dec 2026 13:16:10 -0800
Message-ID: <20261202211611.1523977-3-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261202211611.1523977-1-kbusch@meta.com>
References: <20261202211611.1523977-1-kbusch@meta.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-FB-Internal: Safe
Content-Type: text/plain
X-Proofpoint-GUID: _7mCo3_HTZ1Tc4TbhZZn30K5AydMvPxZ
X-Authority-Analysis: v=2.4 cv=CIq/zhrD c=1 sm=1 tr=0 ts=6b108b4c cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_1IyUuN4QrATX339ibzo:22 a=VwQbUJbxAAAA:8 a=ciTdvHU_ZhPc3bwExRwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfXx1izu8YWiQZA
 pcLbFxQH1rI+y4fNUFDTWLQI9uimJDNj+m3a75cZUUzuU+nSkhbry1PNPwmwpbHuk1XL2yI5kav
 h27Q9qHJT1ZCeq3qw7xCzNVI9UyjySk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfX6oitrLxIA+Js
 KPEsSmgUhPWr2nk0+rIF4hsb0SSYzXL9taDBsq/gRUwBTkr3hos9rEddsqQUfzsn0ghCkmwxBp+
 UyITEk7SHbNU/Z1pe5UPecJM3oTEw5fGPgBc2ET3YajelDDYHY7U4lZimibD901CKdfdt3Bl9SQ
 kzBRt/6hj8smo5BcAhhpuCeKwgBvMwi/xXLaj4FMMCAkcO/CeN0kHss80vhbnD2dRvnX39F64Tz
 /A9Kmi1EQLTC/4sCce5PFC3zvrcEeUdNCDuUDqPDoMKgNVYWtlGIkQbMFdyuYjXhe5uKcv093L0
 AWwfMDhYPw9MJ+vSAPhuM3VTn5J5CJ5cskunrG6sy1P/CFCgqrsp6i+vu36xokZkl4h86K6xN9p
 8Cz5FmaWkglVmzl5Lze8fjtgOnFf4HOrUxklsHkDnj0kdrjK1xqpga9IX4lclzKz/HBj3Q/rG8V
 Ejz+jR5lryhNBLsp7gw==
X-Proofpoint-ORIG-GUID: _7mCo3_HTZ1Tc4TbhZZn30K5AydMvPxZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

pci_msix_mask() open codes an offline check and a flushing read around
pci_msix_write_vector_ctrl(). Move both into a helper so the mask path
reads as a single flushed write. No functional change.

Suggested-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 drivers/pci/msi/msi.h | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/msi/msi.h b/drivers/pci/msi/msi.h
index f987cf897264e..9fbb96906a6ba 100644
--- a/drivers/pci/msi/msi.h
+++ b/drivers/pci/msi/msi.h
@@ -44,18 +44,22 @@ static inline void pci_msix_write_vector_ctrl(struct =
msi_desc *desc, u32 ctrl)
 		writel(ctrl, desc_addr + PCI_MSIX_ENTRY_VECTOR_CTRL);
 }
=20
-static inline void pci_msix_mask(struct msi_desc *desc)
+static inline void pci_msix_write_vector_ctrl_and_flush(struct msi_desc =
*desc,
+							 u32 ctrl)
 {
-	desc->pci.msix_ctrl |=3D PCI_MSIX_ENTRY_CTRL_MASKBIT;
-
 	if (pci_channel_offline(msi_desc_to_pci_dev(desc)))
 		return;
=20
-	pci_msix_write_vector_ctrl(desc, desc->pci.msix_ctrl);
-	/* Flush write to device */
+	pci_msix_write_vector_ctrl(desc, ctrl);
 	readl(desc->pci.mask_base);
 }
=20
+static inline void pci_msix_mask(struct msi_desc *desc)
+{
+	desc->pci.msix_ctrl |=3D PCI_MSIX_ENTRY_CTRL_MASKBIT;
+	pci_msix_write_vector_ctrl_and_flush(desc, desc->pci.msix_ctrl);
+}
+
 static inline void pci_msix_unmask(struct msi_desc *desc)
 {
 	desc->pci.msix_ctrl &=3D ~PCI_MSIX_ENTRY_CTRL_MASKBIT;
--=20
2.52.1

