Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578936;
	b=KQBbysPUFD9RckpymgqZ133v2wN2/ahakzqlM5SzODmZoL7biec6WnCIlyDohsCgKHEU
	 PpeO/b4jYx/RwLqKbsW+ZwoywxXHdUa7CrxDyfeW1E5uFm+r5VlFDUv2qD8qMy/zobW0N
	 HPokvJ7m1IKGJmGz7T3tQVMOO4oBkt+B0QMSFyuBqkEaVLzwuxcAnn1AaDzjeE/mvs2hf
	 fdd7odEQT9y2Wbk1qGgRgvRAhWhtPSmBc9GpbKlV0aA/1mkPf3v+FEE92jmuav4EhKeGh
	 Ow9BElXc3eZ8lXDzvRImT8+GVZJuhfDIEP60cWfazEw1C2FtSeBBzoi9lA/f/MUg6ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=o8tYxuQ4tYrjcYtWl7woo+UH6Hig8Bgp6im/FYG7zy8=;
	b=V/zk1AI0LgxL6vvuTlIdNEMwYD+bOFEulCCypPOD8hKC3MFJZa7+tM+FFzUR9DFsf96i
	 G4g545TIJfzUopYHJ+8FgonC8yK84svu1Yq0LTBO3Rxh3Jq6LR0hR1pHHuv83e5CELwgv
	 c5IJ4wjwz+AAfo+Y8vgMrHXXf5jYwQOjY8rdAEP6m0D9merPyG8naKHwGmkznmRNbIE1W
	 PZpsGzxLZLRcrZwPTMetKnJP8TZYLYv5NvmgDykjIllkKhxUdfx6BPzK3mNrkXhZ90JnC
	 uZiiCrL/5PZpym1mvtasf2O0TxP+Oo26F2FFTfzoIdcrIydPmLjxxG+N3UBXI0vsBKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PhmuKsV1;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EC0606A695
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8EC0606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PhmuKsV1
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso1208057b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797578935; x=1798183735; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o8tYxuQ4tYrjcYtWl7woo+UH6Hig8Bgp6im/FYG7zy8=;
        b=PhmuKsV1Y/mAn5fl0ArcwKj117OLnCFgmYQDPffrBYoqrr0n5UB6Y+NZiPWgl/JhFU
         7u9eQvsE+WcKZ8CdBeuIq4aIaI7RqWL6b7+4dsMnUC+cLDXYmQ2sZOlRBCz0xuvVSDw+
         IHNfMh4KxQvjGde0m8M/YhkFj5ZPkkJQAjZNn8ecofmgad6GQFUo0eybJoGjtTwDhIpd
         2xF0KQd/kPgnfsjsUWQXuvtuGQLMukA+JbMB81/Vop+pbgE8gNhpcJsyShdpn9MKCXhW
         BZ3LAgDOUjNa2s3Qcx13lEJ8DAq/FdmedPTKqFqq+ODakWwM++a8sehNqLQ4yarzaJAs
         DVuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578935; x=1798183735;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o8tYxuQ4tYrjcYtWl7woo+UH6Hig8Bgp6im/FYG7zy8=;
        b=xc7JoJ4V4I06jcRN+KqEn5lcvsXfMc/UohDnONVpQ7GXNZO59Iu7AosU1elQ/xXbal
         K4sSXpdZ6q5pqb6Mo0lFHrHMmaA1S8EZalBaZGOcedBFUIO+QKFv8z1+jqOJjXs2O17n
         2870G40wt3kMoHOVNj7YyJ+ImaPvpUahLU0jRtFld4i3x9/z3m02AAc889gBhlBxC4UF
         dw9CFuqBpYl+XR0GgYz63vlXWXrxFyBzK39gvAjbQWSZ0sFcqitAyALyMDuQ/pIKItop
         YfX1Jwqh5RZahDwWs6Z+wlK2xC027rWZ/d2IblwFeq2MSc3LfQJwhn2yDqROR2gDdp75
         vDIw==
X-Forwarded-Encrypted: i=1; AL+hErGOTRrJO0UXyYAlGXTpgnO4KKV4OVBrSOiYRQwlwq+4IiFM6ZQ8PXEyZGJlgX5nDhrU9EKpvJv9LGzp/rY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGznWbOELw76LjFbmoVCQdYdTRCwYEKAQXFFB6ejUPwQq6/pHvU
	kf9v4EMf8MHZV4upfmovNv1clT1IZTLyGuTcVGSzMzqUpQmfoLL9fFhe6WF6ZdwCKop9xfmGm3X
	mP5cn7Lu2MzSKTVpLXIsNsg==
X-Received: from pfbdu24.prod.google.com ([2002:a05:6a00:2b58:b0:8ef:412c:37ca])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:14c4:b0:8e3:ce80:8f2b with SMTP id d2e1a72fcca58-8f211ecda2fmr3575544b3a.40.1797578934938;
 Thu, 17 Dec 2026 23:28:54 -0800 (PST)
Date: Fri, 18 Dec 2026 07:28:29 +0000
In-Reply-To: <20261218072840.122022-1-cchihchien@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218072840.122022-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218072840.122022-3-cchihchien@google.com>
Subject: [PATCH 2/9] PCI: Cache Device Capabilities 2 Register
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>, Potnuri Bharat Teja <bharat@chelsio.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Dongdong Liu <liudongdong3@huawei.com>

Add a new member called devcap2 in struct pci_dev for caching the PCIe
Device Capabilities 2 register to avoid reading PCI_EXP_DEVCAP2 multiple
times.

Use pcie_capability_read_dword() when populating devcap2 so pre-v2 PCIe
devices cleanly cache 0, and also populate pdev->devcap2 in
quirk_intel_qat_vf_cap() for Intel 8086:0443 QAT VFs. Convert existing
PCI_EXP_DEVCAP2 readers in drivers/pci/ (including pci_configure_ltr(),
pci_enable_atomic_ops_to_root(), pci_configure_eetlp_prefix(),
pci_configure_ari(), and get_rp_completer_type()) and cxgb4 to use the
cached value.

Signed-off-by: Dongdong Liu <liudongdong3@huawei.com>
[cchihchien: rebased onto pci/next, used pcie_capability_read_dword()
 for v1 safety, populated devcap2 in quirk_intel_qat_vf_cap(), converted
 additional callers (eetlp_prefix, ari, tph), dropped v11 Reviewed-by]
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c |  4 +---
 drivers/pci/pci.c                               | 13 ++++---------
 drivers/pci/pcie/aspm.c                         |  5 ++---
 drivers/pci/probe.c                             |  7 +++----
 drivers/pci/quirks.c                            |  1 +
 drivers/pci/tph.c                               |  8 +-------
 include/linux/pci.h                             |  1 +
 7 files changed, 13 insertions(+), 26 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
index 1ced6df6eac8..a267e83393fc 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
@@ -6287,7 +6287,6 @@ static int cxgb4_iov_configure(struct pci_dev *pdev, int num_vfs)
 		struct pci_dev *pbridge;
 		struct port_info *pi;
 		char name[IFNAMSIZ];
-		u32 devcap2;
 		u16 flags;
 
 		/* If we want to instantiate Virtual Functions, then our
@@ -6297,10 +6296,9 @@ static int cxgb4_iov_configure(struct pci_dev *pdev, int num_vfs)
 		 */
 		pbridge = pdev->bus->self;
 		pcie_capability_read_word(pbridge, PCI_EXP_FLAGS, &flags);
-		pcie_capability_read_dword(pbridge, PCI_EXP_DEVCAP2, &devcap2);
 
 		if ((flags & PCI_EXP_FLAGS_VERS) < 2 ||
-		    !(devcap2 & PCI_EXP_DEVCAP2_ARI)) {
+		    !(pbridge->devcap2 & PCI_EXP_DEVCAP2_ARI)) {
 			/* Our parent bridge does not support ARI so issue a
 			 * warning and skip instantiating the VFs.  They
 			 * won't be reachable.
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index d12a793ea856..14bd26a2827a 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3567,7 +3567,6 @@ void pci_free_cap_save_buffers(struct pci_dev *dev)
  */
 void pci_configure_ari(struct pci_dev *dev)
 {
-	u32 cap;
 	struct pci_dev *bridge;
 
 	if (pcie_ari_disabled || !pci_is_pcie(dev) || dev->devfn)
@@ -3577,8 +3576,7 @@ void pci_configure_ari(struct pci_dev *dev)
 	if (!bridge)
 		return;
 
-	pcie_capability_read_dword(bridge, PCI_EXP_DEVCAP2, &cap);
-	if (!(cap & PCI_EXP_DEVCAP2_ARI))
+	if (!(bridge->devcap2 & PCI_EXP_DEVCAP2_ARI))
 		return;
 
 	if (pci_find_ext_capability(dev, PCI_EXT_CAP_ID_ARI)) {
@@ -3758,7 +3756,7 @@ void pci_acs_init(struct pci_dev *dev)
 int pci_enable_atomic_ops_to_root(struct pci_dev *dev, u32 cap_mask)
 {
 	struct pci_dev *root, *bridge;
-	u32 cap, ctl2;
+	u32 ctl2;
 
 	/*
 	 * Per PCIe r7.0, sec 7.5.3.16, the AtomicOp Requester Enable bit
@@ -3803,8 +3801,7 @@ int pci_enable_atomic_ops_to_root(struct pci_dev *dev, u32 cap_mask)
 		return -EINVAL;
 	}
 
-	pcie_capability_read_dword(root, PCI_EXP_DEVCAP2, &cap);
-	if ((cap & cap_mask) != cap_mask)
+	if ((root->devcap2 & cap_mask) != cap_mask)
 		return -EINVAL;
 
 	bridge = pci_upstream_bridge(dev);
@@ -3820,9 +3817,7 @@ int pci_enable_atomic_ops_to_root(struct pci_dev *dev, u32 cap_mask)
 
 		/* All switch ports need to route AtomicOps */
 		case PCI_EXP_TYPE_DOWNSTREAM:
-			pcie_capability_read_dword(bridge, PCI_EXP_DEVCAP2,
-						   &cap);
-			if (!(cap & PCI_EXP_DEVCAP2_ATOMIC_ROUTE))
+			if (!(bridge->devcap2 & PCI_EXP_DEVCAP2_ATOMIC_ROUTE))
 				return -EINVAL;
 			break;
 		}
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index 0f7fb1f22771..f9896c0d4ec2 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -1297,13 +1297,12 @@ void pci_configure_ltr(struct pci_dev *pdev)
 {
 	struct pci_host_bridge *host = pci_find_host_bridge(pdev->bus);
 	struct pci_dev *bridge;
-	u32 cap, ctl;
+	u32 ctl;
 
 	if (!pci_is_pcie(pdev))
 		return;
 
-	pcie_capability_read_dword(pdev, PCI_EXP_DEVCAP2, &cap);
-	if (!(cap & PCI_EXP_DEVCAP2_LTR))
+	if (!(pdev->devcap2 & PCI_EXP_DEVCAP2_LTR))
 		return;
 
 	pcie_capability_read_dword(pdev, PCI_EXP_DEVCTL2, &ctl);
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index dfe89479d7d3..42d6a2bc7009 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -1639,6 +1639,7 @@ void set_pcie_port_type(struct pci_dev *pdev)
 
 	pci_read_config_dword(pdev, pos + PCI_EXP_DEVCAP, &pdev->devcap);
 	pdev->pcie_mpss = FIELD_GET(PCI_EXP_DEVCAP_PAYLOAD, pdev->devcap);
+	pcie_capability_read_dword(pdev, PCI_EXP_DEVCAP2, &pdev->devcap2);
 
 	pcie_capability_read_dword(pdev, PCI_EXP_LNKCAP, &reg32);
 	if (reg32 & PCI_EXP_LNKCAP_DLLLARC)
@@ -2480,18 +2481,16 @@ static void pci_configure_eetlp_prefix(struct pci_dev *dev)
 	struct pci_dev *bridge;
 	unsigned int eetlp_max;
 	int pcie_type;
-	u32 cap;
 
 	if (!pci_is_pcie(dev))
 		return;
 
-	pcie_capability_read_dword(dev, PCI_EXP_DEVCAP2, &cap);
-	if (!(cap & PCI_EXP_DEVCAP2_EE_PREFIX))
+	if (!(dev->devcap2 & PCI_EXP_DEVCAP2_EE_PREFIX))
 		return;
 
 	pcie_type = pci_pcie_type(dev);
 
-	eetlp_max = FIELD_GET(PCI_EXP_DEVCAP2_EE_PREFIX_MAX, cap);
+	eetlp_max = FIELD_GET(PCI_EXP_DEVCAP2_EE_PREFIX_MAX, dev->devcap2);
 	/* 00b means 4 */
 	eetlp_max = eetlp_max ?: 4;
 
diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 39d42fdca4f2..71e4215c8345 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -5746,6 +5746,7 @@ static void quirk_intel_qat_vf_cap(struct pci_dev *pdev)
 		/* Set pdev->devcap here since set_pcie_port_type() failed to find it */
 		pci_read_config_dword(pdev, pos + PCI_EXP_DEVCAP, &pdev->devcap);
 		pdev->pcie_mpss = pdev->devcap & PCI_EXP_DEVCAP_PAYLOAD;
+		pcie_capability_read_dword(pdev, PCI_EXP_DEVCAP2, &pdev->devcap2);
 
 		pdev->cfg_size = PCI_CFG_SPACE_EXP_SIZE;
 		ret = pci_read_config_dword(pdev, PCI_CFG_SPACE_SIZE, &status);
diff --git a/drivers/pci/tph.c b/drivers/pci/tph.c
index 4d064b86befc..8c5dec99f856 100644
--- a/drivers/pci/tph.c
+++ b/drivers/pci/tph.c
@@ -202,18 +202,12 @@ EXPORT_SYMBOL(pcie_tph_get_st_table_size);
 static u8 get_rp_completer_type(struct pci_dev *pdev)
 {
 	struct pci_dev *rp;
-	u32 reg;
-	int ret;
 
 	rp = pcie_find_root_port(pdev);
 	if (!rp)
 		return 0;
 
-	ret = pcie_capability_read_dword(rp, PCI_EXP_DEVCAP2, &reg);
-	if (ret)
-		return 0;
-
-	return FIELD_GET(PCI_EXP_DEVCAP2_TPH_COMP_MASK, reg);
+	return FIELD_GET(PCI_EXP_DEVCAP2_TPH_COMP_MASK, rp->devcap2);
 }
 
 /* Write tag to ST table - Return 0 if OK, otherwise -errno */
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 84056ae02885..c6a5fa85b40a 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -382,6 +382,7 @@ struct pci_dev {
 	struct pci_dev  *rcec;          /* Associated RCEC device */
 #endif
 	u32		devcap;		/* PCIe Device Capabilities */
+	u32		devcap2;	/* PCIe Device Capabilities 2 */
 	u16		rebar_cap;	/* Resizable BAR capability offset */
 	u8		pcie_cap;	/* PCIe capability offset */
 	u8		msi_cap;	/* MSI capability offset */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

