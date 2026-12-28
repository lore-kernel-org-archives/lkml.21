Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455233;
	b=ilR9ON/Q3O1rlsQG8PqbqbHWexnHgEXTYTWcWnMqGML3BAww3966dwjM5gEKZ5H9W4qs
	 asJYM2npJt3ErFOPL5udGCx3K7oLJt/30+qSAOD3W7oEZK5YMj8Z7bgsdkuumCjNCPNJw
	 SPxuXQBv4naTDEFs/O6Iltn1yvClX/A00/z/WdV181cDC9JhrHtbwYY411s2wcMmgEcrP
	 EFM0JTWzWjxD2T/A3iGR1zozLv5KFzUhZOj+VPte5PY/oPHmdqP1rW1k86ZQji/gO3hFy
	 LVLeSIholoNrr5+YhMFT2xiB79YIWXvubSdU72r/I3q9ZElRimux6f1qVZRaBGp3/NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=c/+8Ig55H8y5RMbWDRdVbg+7BVHuzn6pJ02NjN0uW0E=;
	b=o+Coclab1whpwHCfdHL2guorTw3PZDeRib/ZvuHBThs3fwxm6nQvdpza7E3hSK3SyMqf
	 k/Jrr4FwdPDg6mOzxO21HYVgdAZuk7M1431EZ7NS6g23geBd895L4K2LaAXhNdwrbGprs
	 QUGgCXsOQQJIUAFtktwc7k3/7P8B7XSqSbB2f08by6If2+PiK3kN02XHk47DrCGHOnHzI
	 RnO0mWVC10SidXhmvTTbxV6wOAL7tn/2zJY+04GTXF5VL+1kVyeCdRe7QC3jeE6c4E3Qp
	 NLvJIHlKnixN1OG5erzRsvONIQ8KBo140Dd0WgdkqEotLlZXs6/1pC0gxo2IPQZgLzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Nd4DGJVq;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C6CE606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C6CE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Nd4DGJVq
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab327ff1bso3407484eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798455232; x=1799060032; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c/+8Ig55H8y5RMbWDRdVbg+7BVHuzn6pJ02NjN0uW0E=;
        b=Nd4DGJVqs6O/FE6jt8YvyzPBoJEfN4HyuYQatYlkVI1PM3qyD7SqQ4eYfPOVYUT33v
         vrt7cmAexqY7cPHUxmycoIc6rkK4C8ACWynALiuuJYbnTAnuCdwQUkHCRn2jRfk/TWf4
         XwfKhuFqh480idUJRC86DGwtT8IAP+IEowwSQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455232; x=1799060032;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c/+8Ig55H8y5RMbWDRdVbg+7BVHuzn6pJ02NjN0uW0E=;
        b=ObzyszLL8430beWvjDgZGL2TXDlQ0ZCf3ES2AvIHnPgveHLLuI11Fj3lMlutx9UbW0
         0guB129pWgz6xccfiwltYetwkjLe7DW4k5rRDuwFTLcIxlkVJJJZdUjc5QJAT0+VmMmO
         qaEe6sKljJ2/3AHD6V0hXfCLZRuj/cPfEZua/Q2wk8OQU4LcfDbvx0Lmm4GNbITQ7Si6
         o7UBk6R2ejRm9v1DNqpXBMQpk7Qmxul+3oKb58YSoqvtH8S93wuOSIlRXAMLZsYa+Rzt
         8pg3bJLcxISksxeVW8P0U12smEfUMu8TKByWsbicJcLKrpV2PnKwDfXlWlWszszvHOl8
         rR9g==
X-Forwarded-Encrypted: i=1; AL+hErEhVgP1NJwQNHxNeLciyFjBZ0dxU9jcH7QQ1ECPlnH4Vxq82QEb02PJ/QrMice0XvR5kxWokya3wmE4yoA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz+oW4sucqxJSO2oWmZGCz6a0hA2RR0X9OISsBqoBg8OYhzIsi
	GVJg4I3SXOYKJ2pB2ysE6cyhs5+GDmhyLbLIBmA8yQS1/MQ5anNpQwc3xBl96PMgTgqIvIrroAs
	ZUnPTnw==
X-Gm-Gg: AZFdTZe623YYevT6x5toEVS/b/K91H1ZYKMkW35qC/0q4Gtgu3cbG4Bxma7lJRBUvhf
	GIOINUC3xJUDH1ncLr0sr0E2dWHviogwO5rsqXb5A7X1ZSSE7oPOy+O4zcPbxknXFY2CDfaSqht
	Ntvz1ZlHGB5thi38jqf1B3ysB730zHExh9zZmeXnhvXYIVHy+yRe0/voIjkTnpK0kAvAAr5TreD
	Feuc19JCQY69rlmaxfsRCSgswVA6IJPCRJ3jljzPn/ys8vfn8fmoFhmcP3H7mhQqAEje5MTwq7p
	2PI6BcKPZRXvBp1R7MFLG9grV8Lh9Rx3eDKmJh3pICpBj0jGjIICNZN3q3HNLIqejjSBRs+81ka
	MkeaSFGAccVgkkr6isZODRNQAfO/8yJIfaFGPfqoBRwGAWFzTdEdWDuODBqcfZd57wo6S1oz4y1
	1DeBSn064gPL1PO2WbG6Nr0qVOuSzDToJn7GwCIFbeUiepkPTqtHSF80e3LKMQtK9Ura43zhzG2
	FLB/xIDIb5N6oUFmjPSr+6yDejytvkjbBNHIIEG0ZC2UYS+ziaczs7qnAt0+K0GNxxo5xWOICAE
	dSD0nW4Z0L5tuakdmoQ7Fk1JghVu0tOyq8yKllxq7zBaWoD0e1a7wrtFH1aKRbS9drrnHuOh0DU
	74vwIER7Qc0/Ds/vne+QQX2EKVgutjXgH8uIvBGiY
X-Received: by 2002:a05:693c:8604:b0:38d:289d:b304 with SMTP id 5a478bee46e88-38d289dba0dmr14137506eec.1.1798455231595;
        Mon, 28 Dec 2026 02:53:51 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm21674342eec.17.2026.12.28.02.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:53:50 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Mon, 28 Dec 2026 18:53:19 +0800
Subject: [PATCH 2/2] PCI: mediatek-gen3: Allow MSI and INTx IRQs to wake
 system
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
Message-Id: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-2-d3adc44b5934@chromium.org>
References: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
In-Reply-To: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Jianjun Wang <jianjun.wang@mediatek.com>, linux-pci@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0

The MediaTek Gen3 PCIe MSI and INTx irqchips lack wakeup support, so
enable_irq_wake() fails with -ENXIO. As a result, pcie_pme_suspend()
disables Root Port PME interrupts instead of arming them, breaking PCIe
wakeup when the controller stays powered during s2idle.

Set IRQCHIP_SKIP_SET_WAKE on both the MSI and INTx irqchips. These
irqchips have no dedicated wakeup mask registers, and all supported SoCs
route the chained pcie->irq directly to GICv3, which already sets
IRQCHIP_SKIP_SET_WAKE.

Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index 6c1e124e72a4..4ad4e3b5d5c5 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -613,13 +613,26 @@ static int mtk_pcie_startup_port(struct mtk_gen3_pcie *pcie)
 				 MSI_FLAG_PCI_MSIX		| \
 				 MSI_FLAG_MULTI_PCI_MSI)
 
+static bool mtk_pcie_init_dev_msi_info(struct device *dev,
+				       struct irq_domain *domain,
+				       struct irq_domain *real_parent,
+				       struct msi_domain_info *info)
+{
+	if (!msi_lib_init_dev_msi_info(dev, domain, real_parent, info))
+		return false;
+
+	info->chip->flags |= IRQCHIP_SKIP_SET_WAKE;
+
+	return true;
+}
+
 static const struct msi_parent_ops mtk_msi_parent_ops = {
 	.required_flags		= MTK_MSI_FLAGS_REQUIRED,
 	.supported_flags	= MTK_MSI_FLAGS_SUPPORTED,
 	.bus_select_token	= DOMAIN_BUS_PCI_MSI,
 	.chip_flags		= MSI_CHIP_FLAG_SET_ACK,
 	.prefix			= "MTK3-",
-	.init_dev_msi_info	= msi_lib_init_dev_msi_info,
+	.init_dev_msi_info	= mtk_pcie_init_dev_msi_info,
 };
 
 static void mtk_compose_msi_msg(struct irq_data *data, struct msi_msg *msg)
@@ -785,6 +798,7 @@ static struct irq_chip mtk_intx_irq_chip = {
 	.irq_unmask		= mtk_intx_unmask,
 	.irq_eoi		= mtk_intx_eoi,
 	.name			= "INTx",
+	.flags			= IRQCHIP_SKIP_SET_WAKE,
 };
 
 static int mtk_pcie_intx_map(struct irq_domain *domain, unsigned int irq,

-- 
2.98.0.rc2.307.g244b56dba8-goog

