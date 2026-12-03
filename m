Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318248;
	b=ZxW9WaRoMeX9KwM3T02EvMPq3AiUS3EAbF2d4dLglwAty5VkiAv275lKheOJj/ruWHHh
	 6BSHXf56dBMv+bVRPCk7/hEzIdXAwDtER/Fzx0WFo9sy55RcA9xczt1CtrlHvsehfsQ1I
	 aGCD39BHiEZJebNSvtn3g7H3XoOBFGbgiLIkVzutAXsT+P8w5gieDBmOJiMTN8mJd9HBe
	 BmjjqfozBUryLyQRSqi/UB/6TPNnGmGVII93eQEep1yc0D0YfP1WroDZLDpM00VXIzRoD
	 0hUc/3+PDDnqX0kM5G00LWAbNVV8jGPpxQCaCP2C0j4loabZt5XtDfs1CRNNtCbOD/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8KpcnAPIuzbM/LDJ/LMKkReOv13naiOHH8XuWDNniP8=;
	b=DPqMquMei6Jieu7Imjqx7naSdvTs18nVnsiJnmhInxmw49pfzUwlYwrpJVbBdohIKRGP
	 AgJ+utWG4w/FG19B8aJvCSAVsfClrMqDLnqT9KcYh3GZUS0UVckfYfi8BVi1Zb2PPMb/q
	 oZLsGbiq7KyqH5D8LIvxl9BCDvUPJY4crfVqZeVq02yVMd/+k81ADGd1b9Zk+Ylk/bDs0
	 ExiQVbltFqFSj15UJm4ReW3HbXlEk5ZraxjS7kXc5ciB0rBXek16Key/50YS46ySGcN2X
	 Wrusjy716wrpUxmKXzx6B9xrb3FKvcfHHuhJCKJTTE6xKi2MpNLu+X3nbga7yAjKSOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IpM6fg4F;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC146606A68B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC146606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IpM6fg4F
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so15846753eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318247; x=1796923047; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8KpcnAPIuzbM/LDJ/LMKkReOv13naiOHH8XuWDNniP8=;
        b=IpM6fg4FUL1HELFas2L9g0nXk822XKcWPAGvqObvi1XjZOvGzdZURx3zsYKxYmZ+zQ
         8vDxuC1qrveECm6p2qS3/OHLlDNSIh2DaCxZowTz1524PAgoEDt1AkD3B+J3pjusz7xt
         dx44ecf0eafEjaJOJvNnlGb/Ig+jbbH3NwD41KDfEIJPBYVSjenzwcQVnO93ZxNXQrJ9
         3iBCRh69p2mN/ZWC7POlRh2FIbG/A+ZPaGT1Vcc6iEi7F4RLVy0KsoIIrtyIs7ZlYmL3
         CS3W/Ovc7nwEIkJYh3kgJ3qeeumC07bHUnPnnDVCCrwwjkdgKBcsqwIw4eC9Ofki4n3b
         w17Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318247; x=1796923047;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8KpcnAPIuzbM/LDJ/LMKkReOv13naiOHH8XuWDNniP8=;
        b=0yxvu/CsGPtt43xSDd/3ArjWFhcrgPfX7tK277aOqzjEHakJJcYS07/BrZN/61wyMO
         7GV4fCSwHXWLt9mG7UjTetbrM6YucYb/26xZSGNpdkWgcqpsWmf26Q5wxr4BZYs49Eup
         kJ0/efmPMtyEzQMbqg4K5+hp4OyxBOXWEOjJEO/dJVWGQhDw89P9IxSwD0LK86LSKGRB
         K1jYBTgdLqVaJiFNcJYdiXCXyrGDSkpBfgpmMLAda4JyJIAT5v8BPXGSOHgnjGLTN3jq
         4tdLY9j9ZMn6foM9yV3tR605XxpkZv5byZHzJIOIDVakvwNC+mMz7MC6QQE9s4TUazZf
         qwAA==
X-Forwarded-Encrypted: i=1; AL+hErHb2bDooF+r9qQZpmIGQ8MowQuPx6pfSbXH6i8K2MhGho75y8ghoSv7fQcxevThuLRVWDcgzffcMafiMn0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CPuDNTcoVWy9XSK3WviO4e853+K1pmtPXSt6nky5m+CJHEq9u
	5QKG+sbkJh7Zz2pw/2Gu1WyhPihTIDu50chPJn0Q3CbW91Oh4Bu3KoIoVitux3oODRWlPMELRh6
	BPxM3lCgB+g==
X-Received: from dybnj2.prod.google.com ([2002:a05:7300:d082:b0:386:a9a2:8073])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:66d2:b0:387:2c32:61eb
 with SMTP id 5a478bee46e88-3872c326766mr7842228eec.26.1796318246510; Thu, 03
 Dec 2026 09:17:26 -0800 (PST)
Date: Thu,  3 Dec 2026 09:16:40 -0800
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
Message-ID: <20261203171642.440891-2-irogers@google.com>
Subject: [PATCH 1/2] PCI: cadence: Set .owner = THIS_MODULE in cdns_pcie_epc_ops
From: Ian Rogers <irogers@google.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, Nathan Chancellor <nathan@kernel.org>, linux-pci@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, Aksh Garg <a-garg7@ti.com>, 
	Cyrille Pitchen <cyrille.pitchen@free-electrons.com>
Content-Type: text/plain; charset="UTF-8"

pci_epc_get() calls try_module_get(epc->ops->owner) and pci_epc_put()
calls module_put(epc->ops->owner), while __pci_epc_create() ignores its
owner parameter because epc->ops is const struct pci_epc_ops *. Because
pcie-cadence-ep can be built as a module (CONFIG_PCIE_CADENCE_EP),
omitting .owner leaves the module unpinned while an endpoint controller
reference is held.

Set .owner = THIS_MODULE in cdns_pcie_epc_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 37dddf14f1ae ("PCI: cadence: Add EndPoint Controller driver for Cadence PCIe controller")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/pci/controller/cadence/pcie-cadence-ep.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/cadence/pcie-cadence-ep.c b/drivers/pci/controller/cadence/pcie-cadence-ep.c
index a967f7762283..eda5e2da90db 100644
--- a/drivers/pci/controller/cadence/pcie-cadence-ep.c
+++ b/drivers/pci/controller/cadence/pcie-cadence-ep.c
@@ -648,6 +648,7 @@ static const struct pci_epc_ops cdns_pcie_epc_ops = {
 	.map_msi_irq	= cdns_pcie_ep_map_msi_irq,
 	.start		= cdns_pcie_ep_start,
 	.get_features	= cdns_pcie_ep_get_features,
+	.owner		= THIS_MODULE,
 };
 
 void cdns_pcie_ep_disable(struct cdns_pcie_ep *ep)
-- 
2.56.1.839.g22a8290db9-goog

