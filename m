Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246351;
	b=QSJYUs1br5uvcXkR5LP2MtBsrAwkjYLZ8b0/XaHqNAao5Ft1WEj6iCYQ8Pq/grq1D4oh
	 Vvp2CaWq2/aY2ueP/Ej+eVgJOcijqhdaoY1ebVgLZxorAA0B0epak7cohIi7cfs9MW6ME
	 gBgaGB4Mmg6Z6iN2inkvffOI9tUw+g0t9MlbkBRr38vN6ncFv1owDCTzovoiAoR8sxen/
	 wWu/cBwwWHgxNA2jZFOu2r6sbYSZQrD9SA+b9De6weWe1tCwatogPRkPETTuufcMFFc9T
	 VMAscQfdx9YfA7U3dA04aH5+hUmOE6AAGYG29oXZzjP6eK1pZHnHkR0S1Ur8lWuPdvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-FB-Internal:Content-Type:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=GubIFqk67Ik4Bk0a0IFZMyzOymRDvNsG7TgAjCCuUgE=;
	b=YEi5WzXM8aWp7YWMEcoE3dJNx4poH7tT8kFEFfosrGInvEz6dfBtIeR+vVBTxDU1IREI
	 cqKgeu8hSN03/+NQakGp72MEa8fOPyFNdsyfhvgxYP5bfB9LxwSkVsNvbbMEx12HF1XLy
	 wF/LRMzTH9A5giUiMrT0DrtVTpn+pnjsi7etpWDsjGxm27bPuGKTvxBv47/wbuyFqTyCE
	 pfmtCJevQcKX6+jEEdmOGedPT6YG4gg4gHgPHfCue7hXcnVOwqc2WGheLMk27CET/MDoe
	 0iO1j0ibJCi1xYpNU9oomexy6B42MJKMqBzV717xJQNbkSId/rM58sKF3QeGwrKZQkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=f6ilteN7;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A78606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A78606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=f6ilteN7
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LFktf2442204
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 13:19:09 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=GubIFqk67Ik4Bk0a0IFZMyzOymRDvNsG7TgAj
	CCuUgE=; b=f6ilteN7JMrIaGvGLp6Dm+/XJk3fK5eqhnjGUhNJ1uhqk1Mpwqaus
	Acor4rdS01LV0ObVIeG1WOSnh0aGC5IaeJkfZJvGof0t5yYhRuszJJgYikFLQjC2
	OhQ0po9vGoLBAyMVAmTSGDFM58IaupRJlPxyNkWWwQUQGoD3YvK6ZYUKYB8SigOi
	CDA/KGgscGDly8q7pDLC/neOjG3mV6mYl/iV2Z53pg2TAv1k7YVdoyGf3UB7tn5Q
	KCQVhLXNCtHAQmZudKYGAiewMSP23UIDjZloUlvcZWm53xZUxf+fxSCWza0k6bGj
	o1skaaPawTK6+sOGuw0PZcnq2jpd6lH2w==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja4731w9t-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:19:09 -0800 (PST)
Received: from twshared121089.14.frc2.facebook.com (2620:10d:c085:208::7cb7)
 by mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 2 Dec 2026 21:19:03 +0000
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 1272B2FEC6703; Wed,  2 Dec 2026 13:16:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <tglx@kernel.org>, <bhelgaas@google.com>
CC: <maz@kernel.org>, <lrizzo@google.com>, <hch@lst.de>,
        <changfengnan@bytedance.com>, <namjain@linux.microsoft.com>,
        <linux-kernel@vger.kernel.org>, <linux-pci@vger.kernel.org>,
        <linux-nvme@lists.infradead.org>, Keith Busch <kbusch@kernel.org>
Subject: [PATCHv4 3/3] PCI/MSI: Implement irq_mask_noflush() for MSI-X
Date: Wed, 2 Dec 2026 13:16:11 -0800
Message-ID: <20261202211611.1523977-4-kbusch@meta.com>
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
X-Proofpoint-GUID: VO0zkYKTLsk5kLMrfWN4OU3b4xCmcYxG
X-Authority-Analysis: v=2.4 cv=Valir1p9 c=1 sm=1 tr=0 ts=6b108b4d cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=jCddH8ec0KUNCymVuxII:22 a=VwQbUJbxAAAA:8 a=jXiZFK6jqXgbQ3uZ6tcA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfX4HJGDzu3/fc2
 Elb3aIjVhzGRbMbYodFGEhJ1opC0BenBzwoN24R6A5dNbq++UCQIwSoYe/EvY2CQRfj/QqxliL4
 e3P/QUA3T3hkj4JPoV8pVuXm6Vdo9PBW8IaEcmm9EjpmMQTkFnkvCUCW7cr7LKcaSQLmepxj68S
 56QhkhQC8gTGTAvNiiq0udO5pC09HuMuXLOhi6EhDJDZ4+ji0pf3R/KAVa2ESMATbumXdxaeBNx
 AC39HQnNb4UgE/X8jtW3TSbGviFofSCZ7pA/L05c2uqtOPcHzHOj66wSgEDnGYW7AqayXIAbqWq
 eXlA9u5rOEbkT8EJRU1DwkO+tiEH2eT9bhDcqf/PWWuPHmCVCOKsq9G4VTw5BzCuJ2FfDXxfpOx
 UDUR1t3e11njPqjFubMaSEZhFqRzqUut8Q4q1yPCr8aTrJcQ+OKVH5Ukii/BQHjsCcUyN0ERkrU
 q+S284t5ySsPZ+zQoIw==
X-Proofpoint-ORIG-GUID: VO0zkYKTLsk5kLMrfWN4OU3b4xCmcYxG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfX0WVGHSoM6V8x
 1uPV5nBAeSDnfXWiplUBwy0nxL0lFonq+6lnFB2KjVeY+T6YXT2lsQN6h97HmBoYXrgi29u35ea
 +UCylp0Mf1deUI9kWjIHeWY80zQKeP8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

Skip the read-back that flushes the MSI-X mask write. Parent domains
that mask on behalf of PCI/MSI keep using their own irq_mask().

Suggested-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 drivers/irqchip/irq-msi-lib.c | 1 +
 drivers/pci/msi/irqdomain.c   | 6 ++++++
 drivers/pci/msi/msi.h         | 7 +++++++
 3 files changed, 14 insertions(+)

diff --git a/drivers/irqchip/irq-msi-lib.c b/drivers/irqchip/irq-msi-lib.=
c
index a1e12aa820e7d..852f79b9d4b0c 100644
--- a/drivers/irqchip/irq-msi-lib.c
+++ b/drivers/irqchip/irq-msi-lib.c
@@ -127,6 +127,7 @@ bool msi_lib_init_dev_msi_info(struct device *dev, st=
ruct irq_domain *domain,
 	 */
 	if (info->flags & MSI_FLAG_PCI_MSI_MASK_PARENT) {
 		chip->irq_mask		=3D irq_chip_mask_parent;
+		chip->irq_mask_noflush	=3D NULL;
 		chip->irq_unmask	=3D irq_chip_unmask_parent;
 	}
=20
diff --git a/drivers/pci/msi/irqdomain.c b/drivers/pci/msi/irqdomain.c
index 6e65f0f44112e..2b9a5a0c305fb 100644
--- a/drivers/pci/msi/irqdomain.c
+++ b/drivers/pci/msi/irqdomain.c
@@ -162,6 +162,11 @@ static void pci_irq_mask_msix(struct irq_data *data)
 	pci_msix_mask(irq_data_get_msi_desc(data));
 }
=20
+static void pci_irq_mask_noflush_msix(struct irq_data *data)
+{
+	pci_msix_mask_noflush(irq_data_get_msi_desc(data));
+}
+
 static void pci_irq_unmask_msix(struct irq_data *data)
 {
 	pci_msix_unmask(irq_data_get_msi_desc(data));
@@ -182,6 +187,7 @@ static const struct msi_domain_template pci_msix_temp=
late =3D {
 		.irq_startup		=3D pci_irq_startup_msix,
 		.irq_shutdown		=3D pci_irq_shutdown_msix,
 		.irq_mask		=3D pci_irq_mask_msix,
+		.irq_mask_noflush	=3D pci_irq_mask_noflush_msix,
 		.irq_unmask		=3D pci_irq_unmask_msix,
 		.irq_write_msi_msg	=3D pci_msi_domain_write_msg,
 		.flags			=3D IRQCHIP_ONESHOT_SAFE,
diff --git a/drivers/pci/msi/msi.h b/drivers/pci/msi/msi.h
index 9fbb96906a6ba..c358059215fb2 100644
--- a/drivers/pci/msi/msi.h
+++ b/drivers/pci/msi/msi.h
@@ -60,6 +60,13 @@ static inline void pci_msix_mask(struct msi_desc *desc=
)
 	pci_msix_write_vector_ctrl_and_flush(desc, desc->pci.msix_ctrl);
 }
=20
+/* The device may still send an interrupt after this returns */
+static inline void pci_msix_mask_noflush(struct msi_desc *desc)
+{
+	desc->pci.msix_ctrl |=3D PCI_MSIX_ENTRY_CTRL_MASKBIT;
+	pci_msix_write_vector_ctrl(desc, desc->pci.msix_ctrl);
+}
+
 static inline void pci_msix_unmask(struct msi_desc *desc)
 {
 	desc->pci.msix_ctrl &=3D ~PCI_MSIX_ENTRY_CTRL_MASKBIT;
--=20
2.52.1

