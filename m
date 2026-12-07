Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637774;
	b=4nmGGhBLg1RVFUlhnSGnlsgncETvVoAyiJ9Oz/z+ERCmFoNzWnjoY3N2hl9RHGDoPmLv
	 flXB7Q4rX7lwCUxoBCV4Hj+32jl6iZd72Adv/MBHziAmMOTvhdaaM399D3w+iTqL1/vVe
	 tUSm4qWHyhd48cv8IugIAAGI/qPqRwKSX4P9JHz7ncjMxAiDuealN0hMO/62zmo6EBiDp
	 uzSc7A601ZmgKDPvebn1BRQVwOeDJeVhSosz9p20E30S0dDkDUmBZ5898PC1xxTUn8hFf
	 8eLr5lRz4VQByj2TaSmpy47DsW2zuZoeuVF0u9dTKRUtEobF+bRqwuVtbRoFscVwOuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637774;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=SUfTe2pdyIMGyPH4nJDYodajlIVhpN/CXgnLV75i+Hc=;
	b=JZ3sa0MweSfR4pjtHuCgn6bWN2M07/4ExbDoeqX7FCQvkHKdajA0fKKLcVDhH/uKT+N6
	 D8pWnrVS+efxw7YG4sPVkHs9qDZ9S6YSP1ShXetn37unDOnjld/qoC2LjZrxYpbki8/Cv
	 IfiQxsipSddXBPeH4vSR8ntGYB85y8uPb4e8+f6eFsrnTtfU+xR26m65Zq131Sz6DfgHU
	 fcdAeET6aRnnxSsIa8i3lAzSxpZg7CXqoOpMkC6d7KqsHKQ+5bk5Vl0++g5QibMoN2Wto
	 htSDw8CNQmA/kIPrf2V0OAPBi2LcGh0N9DEI6pcF9l7fdn5K4RrcjJYrW0sEmnndnAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cDCktlHy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=EXhRYmq1;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F07D606A31D;
	Mon,  7 Dec 2026 10:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F07D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cDCktlHy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=EXhRYmq1
Date: Mon, 07 Dec 2026 10:02:49 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796637771;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SUfTe2pdyIMGyPH4nJDYodajlIVhpN/CXgnLV75i+Hc=;
	b=cDCktlHy8AqgRfR7Pn8MZHHOITKQlY4h97B03fTMMlyNDPKVfqn7YNArHdWulNYaTOb7qC
	Y98jsTdQIlOkYxach9Qt96kLxIZc29YjUydwo8ZlkTD6dL75yFLbk9WnSCeLeU0hd3IKxq
	eyc0kY5FibEt23F3Cm3xVcruReQrOfAEVfiiem1lsqGlOd5k5WRxrwNY+kTd7X/D+OJR+Y
	Q7gtSBV+qWOgh9h+mWjM/3VTb83omwerv5Q2kXzGGHm0uln79LpDmdy+NUEg3viIVkatPr
	p2T3YVE43jqVuIF/RmMO02544wuMZRr1ZfMfRUpup5Z6XpOqXMuu0IcZuZc7ng==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796637771;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SUfTe2pdyIMGyPH4nJDYodajlIVhpN/CXgnLV75i+Hc=;
	b=EXhRYmq1LURqrz4anhy/hBrnTHK9/tP0Yeni82sxVqt8gcKtxsdf+xNm3LCh8S6Sd+5ZEs
	2aRMsu9A8cIn7CBw==
From: "tip-bot2 for Keith Busch" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/msi] PCI/MSI: Implement irq_mask_noflush() for MSI-X
Cc: Thomas Gleixner <tglx@kernel.org>, Keith Busch <kbusch@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261202211611.1523977-4-kbusch@meta.com>
References: <20261202211611.1523977-4-kbusch@meta.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179663776942.2286038.3002011950161051237.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/msi branch of tip:

Commit-ID:     12545321e2eff415ce901a7786441d450673b528
Gitweb:        https://git.kernel.org/tip/12545321e2eff415ce901a7786441d45067=
3b528
Author:        Keith Busch <kbusch@kernel.org>
AuthorDate:    Wed, 02 Dec 2026 13:16:11 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 11:00:48 +01:00

PCI/MSI: Implement irq_mask_noflush() for MSI-X

Implement the interrupt chip callback and wire it up in the domain
template so that disable_irq_noflush() becomes optimized.

Adjust msi_lib_init_dev_msi_info() in the MSI library to remove the
no_flush callback when MSI_FLAG_PCI_MSI_MASK_PARENT is set. That redirects
the mask() operation to the parent interrupt chip, e.g. ITS on ARM64, which
is faster to access than the PCI device.

[ tglx: Massaged change log ]

Suggested-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261202211611.1523977-4-kbusch@meta.com
---
 drivers/irqchip/irq-msi-lib.c | 1 +
 drivers/pci/msi/irqdomain.c   | 6 ++++++
 drivers/pci/msi/msi.h         | 7 +++++++
 3 files changed, 14 insertions(+)

diff --git a/drivers/irqchip/irq-msi-lib.c b/drivers/irqchip/irq-msi-lib.c
index a1e12aa..852f79b 100644
--- a/drivers/irqchip/irq-msi-lib.c
+++ b/drivers/irqchip/irq-msi-lib.c
@@ -127,6 +127,7 @@ bool msi_lib_init_dev_msi_info(struct device *dev, struct=
 irq_domain *domain,
 	 */
 	if (info->flags & MSI_FLAG_PCI_MSI_MASK_PARENT) {
 		chip->irq_mask		=3D irq_chip_mask_parent;
+		chip->irq_mask_noflush	=3D NULL;
 		chip->irq_unmask	=3D irq_chip_unmask_parent;
 	}
=20
diff --git a/drivers/pci/msi/irqdomain.c b/drivers/pci/msi/irqdomain.c
index 6e65f0f..2b9a5a0 100644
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
@@ -182,6 +187,7 @@ static const struct msi_domain_template pci_msix_template=
 =3D {
 		.irq_startup		=3D pci_irq_startup_msix,
 		.irq_shutdown		=3D pci_irq_shutdown_msix,
 		.irq_mask		=3D pci_irq_mask_msix,
+		.irq_mask_noflush	=3D pci_irq_mask_noflush_msix,
 		.irq_unmask		=3D pci_irq_unmask_msix,
 		.irq_write_msi_msg	=3D pci_msi_domain_write_msg,
 		.flags			=3D IRQCHIP_ONESHOT_SAFE,
diff --git a/drivers/pci/msi/msi.h b/drivers/pci/msi/msi.h
index 1a34af8..5dd9db2 100644
--- a/drivers/pci/msi/msi.h
+++ b/drivers/pci/msi/msi.h
@@ -59,6 +59,13 @@ static inline void pci_msix_mask(struct msi_desc *desc)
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
