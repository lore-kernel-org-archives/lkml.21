Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318250;
	b=2+SiwDLPtuBUMgzov3en1tI/k49igyU2LIedZTKl2TBYfLpTi9X02ZuabBg+6O0aoYS+
	 ZJ7RJBOPFyJ9GrfDYcnPSr25G61ELN1W4ks3JHlSKS8EamUgAO42p7vydLpLUapNCMRmg
	 C7y3PlRENCgxsIVNADCCjMP9U6FPDaLOWKlk6Nn6Hq5zLsNZuPCSFEVoPNV9OsJmeWM1z
	 e6SYqC6UaKZb+2Y8S6LkD6NRav4urqNFlT8Q4bwrS+5OJNdVtnVB4bQPpiK2RPSxrRJC8
	 ItSJe6OTxmJ5ZGN8dL1C8/nbiR6OJkYfA9MPXBvv5qOhKY5dpet2xhqhlDiKTeShYmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ceiyIKv0Dot+eIkBd/ep/JxEI+VFsj1x0/mAJySljYA=;
	b=oVBW7HbaAR9b/fHYy0TVyxvYd7kR789Yj4SU0yyBFIMWq+76IUhRU13/OkjmWeLxIYwr
	 bP4vL/ZvSHVujLZp35tzd9uGpHidF3ltF+TihItMzb3Wgbgs0b6ADJLTI5Upf+S2Lyzx3
	 rluqGFxJhkgc7nsaMGvzTtlnkIgKaWjT+egJbx/x0J95o2SIcfgIqE5Yfwd28PUEyeKbe
	 2JmLrpDZqMonbGDcHrbiJn7L/JKZgBGcgprZqHmxTWBIHFTn3r/8Sx1QOamSbkainDmEx
	 4TpuvMUCQ/KdfdIuMrfgdy3i6uTLOHg80XBt0QAWH2c9l+9ueF7CU1Tch86erQInqgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GO3KWahh;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629FC606A69C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 629FC606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GO3KWahh
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-85f37d25fa3so115565a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318249; x=1796923049; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ceiyIKv0Dot+eIkBd/ep/JxEI+VFsj1x0/mAJySljYA=;
        b=GO3KWahhRNNj7OYQyg+w2KOnf8cVaVKrKY4BH83K5/J1ZJTIn/pl48sfT1/mMAIOmz
         y1XWy5RY9p77tnM1Dp11xBXw9VnAv7v+NJ5/hVzsbdreIfKyKTHgeQteSo5GSKzFewEU
         XLyQRM/Zh80+7AS8VwYAsN7cKWulaVXFGvkXKstDn+vJCb35YOWdG3sryYpXq1aB85TJ
         DDWoyE9uXg412K6MxWHbsDVZc6FWFWbk3BEXiX9UmWhNNdhBPjKOfkZa/Sp5nNwCzxOn
         sLXfe8ExoaG+G/wud9HSGunh9s7QCWFtGKT9U3j+vcPycBbQq2EI/BzyolBhZj2wDM3l
         X0AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318249; x=1796923049;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ceiyIKv0Dot+eIkBd/ep/JxEI+VFsj1x0/mAJySljYA=;
        b=iJJPRNqPa3QIz2nqlm8moFgGAqvYOr0ndbyHRgYlVZV41NipEpwcJF2p5lGtCKOlig
         PMea4DZsOz0Amf4H57zyOzFt4QIPuwkgGQfku7kCQwawJI0xc8zWqnYBecuN4cJQjqpF
         6a9Xo4R2XiFjCYRkIxl8sOFJLoWHbe0URrs0r90CcnWkfd42m6hg3C4+Us2Bba2foWtF
         p6XG2VFIdVtZPB6K6tK1VU3vFUBrQTbn+NQtDNAdDGeKiF1U8N6R8tUzoCGqe3hcdKou
         Q8o3swbhkmD/V+jxkAihMM8CyM+oykjTXgv9Qr5HxsvQ+eF4rI5+b6Dir3JGRfvoywF8
         d6Eg==
X-Forwarded-Encrypted: i=1; AL+hErE+OZ43kSN2CkGJ6sue4nwa2KbYeH6F+GvdpdFDKZAEwRRDP/6pJv+bBgRC/mDmUWYl/H43OCoQSCxdaMk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Hj949SiXNFLsGj/fjAVY4BX/NPItE6JaP4b29Xwr+aiTw48V7
	1vb5ky8ly6zTesfO4qf2G+ziU3S3W+olVtpHCFIP9X1wpVRLan4DVDObklDxeeqWtxfhQgAvJPD
	38dlEqQDxmw==
X-Received: from otbek7.prod.google.com ([2002:a05:6830:7107:b0:826:a87e:af1b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:441a:b0:71a:f498:3048
 with SMTP id 006d021491bc7-71b394384c4mr34060941eaf.25.1796318249042; Thu, 03
 Dec 2026 09:17:29 -0800 (PST)
Date: Thu,  3 Dec 2026 09:16:41 -0800
In-Reply-To: <20261203171642.440891-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203171642.440891-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171642.440891-3-irogers@google.com>
Subject: [PATCH 2/2] PCI: endpoint: Set .owner = THIS_MODULE in remaining pci_epc_ops
From: Ian Rogers <irogers@google.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, Nathan Chancellor <nathan@kernel.org>, linux-pci@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, Jingoo Han <jingoohan1@gmail.com>, 
	Marek Vasut <marek.vasut+renesas@mailbox.org>, 
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Shawn Lin <shawn.lin@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

pcie-designware-ep, pcie-rcar-ep, and pcie-rockchip-ep are currently
bool Kconfig options (where THIS_MODULE is NULL), so omitting .owner in
their struct pci_epc_ops definitions does not affect runtime module
reference counting today.

Initialize .owner = THIS_MODULE in all three for consistency across all
struct pci_epc_ops definitions and to prepare for annotating
pci_epc_ops::owner with Clang's require_explicit_initialization
attribute.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/pci/controller/dwc/pcie-designware-ep.c | 2 ++
 drivers/pci/controller/pcie-rcar-ep.c           | 2 ++
 drivers/pci/controller/pcie-rockchip-ep.c       | 2 ++
 3 files changed, 6 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-ep.c b/drivers/pci/controller/dwc/pcie-designware-ep.c
index e6060bb0bbbd..d5223597b5c9 100644
--- a/drivers/pci/controller/dwc/pcie-designware-ep.c
+++ b/drivers/pci/controller/dwc/pcie-designware-ep.c
@@ -8,6 +8,7 @@
 
 #include <linux/align.h>
 #include <linux/bitfield.h>
+#include <linux/module.h>
 #include <linux/of.h>
 #include <linux/overflow.h>
 #include <linux/platform_device.h>
@@ -949,6 +950,7 @@ static const struct pci_epc_ops epc_ops = {
 	.get_features		= dw_pcie_ep_get_features,
 	.get_aux_resources_count	= dw_pcie_ep_get_aux_resources_count,
 	.get_aux_resources	= dw_pcie_ep_get_aux_resources,
+	.owner			= THIS_MODULE,
 };
 
 /**
diff --git a/drivers/pci/controller/pcie-rcar-ep.c b/drivers/pci/controller/pcie-rcar-ep.c
index e33c66caa1a6..b9df4699178c 100644
--- a/drivers/pci/controller/pcie-rcar-ep.c
+++ b/drivers/pci/controller/pcie-rcar-ep.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/module.h>
 #include <linux/of_address.h>
 #include <linux/of_platform.h>
 #include <linux/pci.h>
@@ -463,6 +464,7 @@ static const struct pci_epc_ops rcar_pcie_epc_ops = {
 	.start		= rcar_pcie_ep_start,
 	.stop		= rcar_pcie_ep_stop,
 	.get_features	= rcar_pcie_ep_get_features,
+	.owner		= THIS_MODULE,
 };
 
 static const struct of_device_id rcar_pcie_ep_of_match[] = {
diff --git a/drivers/pci/controller/pcie-rockchip-ep.c b/drivers/pci/controller/pcie-rockchip-ep.c
index a20536d50c9c..4a6c9dfeab83 100644
--- a/drivers/pci/controller/pcie-rockchip-ep.c
+++ b/drivers/pci/controller/pcie-rockchip-ep.c
@@ -14,6 +14,7 @@
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
 #include <linux/irq.h>
+#include <linux/module.h>
 #include <linux/of.h>
 #include <linux/pci-epc.h>
 #include <linux/platform_device.h>
@@ -704,6 +705,7 @@ static const struct pci_epc_ops rockchip_pcie_epc_ops = {
 	.start		= rockchip_pcie_ep_start,
 	.stop		= rockchip_pcie_ep_stop,
 	.get_features	= rockchip_pcie_ep_get_features,
+	.owner		= THIS_MODULE,
 };
 
 static int rockchip_pcie_ep_get_resources(struct rockchip_pcie *rockchip,
-- 
2.56.1.839.g22a8290db9-goog

