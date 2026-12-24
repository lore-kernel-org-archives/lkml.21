Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097477;
	b=IlHp+ozM0YH2H1xObQKAdrmWU+5MDg+aJj3gDm8Y0muKAoOZsMnYa+KdfgIzdxrmIaVp
	 BW77XHG6Smg9p+SJJZsmK7KdzHk5/1WkzTCwpeuNxbcAlcvXz4ZzFNVXklNHJSiB0z8jw
	 0/g8xUdt0r/zznvyfSi/8yQ1Wev3g9dmA9DIaEzR+KdmWSyiChOGqhY1Kd6G4Pte2qqX1
	 P/xaBe0mvcNbVrrWr6mfO/EboOO255OXkNoOX1zefpJrTU1eJtR00eMoTurtTZ594KRga
	 hsWHiRaOBbNmH9eGX/AN0q9MUGeEry9MM1JRKwDmxZys9rwLZteH3GNtkB2z6FSyyFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0k1Kj6oJ2Hwbl60Ys+g7gBH+H3keoqNwg77gVsP8M1A=;
	b=DRKUuU/UGpa4pLIY8r+fy7MWfyonhi6y8/psJ9UsVGr6Hv/CW8sdgiCJ4lde5/4qWl9s
	 /bRxLIWPxPTKvXxcwZBPXsFngWjhPtijIVtUV4k84Roc6IYkr0pkLtMK9Ol+W07Z5tD+t
	 JSvUF/QTPBUMmEDr25VyOIe9BqN1yRtgerohNBmiqZEzyrq/8rnUH7pkmhNXlvgomWh+h
	 ENLymtUqeUqB5p5vYDY2WnMSuspHZ8hX/nL4dDK97jfN+JMPC/YO2uFaD052BPS2zA9vU
	 E9vb2PTp61OGN7Zv+mRSy2x6bpabSjX6NxAklJMgOmK9u9jWbMmvm3i8jtJ1FVroO9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O+gVf1oN;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3676606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3676606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O+gVf1oN
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so2018638a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798097476; x=1798702276; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0k1Kj6oJ2Hwbl60Ys+g7gBH+H3keoqNwg77gVsP8M1A=;
        b=O+gVf1oN4i6p5BcngVpVS88l7msx7tZpuXJCYtNHZNwk8AdzcsH187Ucnl55HRiWz9
         xLlymfQrOIhslnPDh0kH3EaUwn8ma9+IjQvJS+VEerXfT7uccZwao/HN29grMNaFzPor
         giQW4lO8sa1c4nKH45w4mRrcsc+r+qQ/GFCMOHODu0INuFrMBZSSshyLFCb+gXe8elPO
         76qrJ6J8DmCjUJgBOB8Kqtql9D7Dwv/f0PZK4QpkfHq7m0P6IZGkFuzpPuhhCkzjZWES
         md3lpkuMUkCld6e6kOABi0+sBmAsLcRtEbIi+2V9RZ/1D51Yr1jrE63sP59m9f2hWbGs
         tFaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097476; x=1798702276;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0k1Kj6oJ2Hwbl60Ys+g7gBH+H3keoqNwg77gVsP8M1A=;
        b=ZwfS3bqQkkBuHoYuZXjaUsQmBK4kyOZKf+r4gAE2JCzzoUdlwn2iiiSqnxCQnToYJh
         I+HRUoOjzwvhRTNZ23NdQWlEwhDoFJKpu++EPIzTIGf0v4xZfKqZuHpppb6eSGG9nJII
         cDI7xe4fC90yaMwY+R6dqZAdArh53ugaFJMpRSLeiR1ijApzw5F7sXpKYobU65nOWvgd
         hEbduKTKIst3jSLK7DmOPWl8iKdCFVXNUsMUY0ooAG75gjG2rgZhFu6YVtYIroGVK6tV
         52qABtz208yD6JQrK6vxcp1Vn8diY7fXRhXikIUwXEjKlaUoLJn6hEvtdl3KS/HnqMQL
         B+zg==
X-Forwarded-Encrypted: i=1; AL+hErGM4mB/UL9KOVV8eZcfCpXYC4sk7h4PedkmyFNWIz8L/3b7CleWsHhG9jru8aPMJJWZ+r+8NFCssQXqRsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1btihvW/DszkYqjtwL6rGV78k+g8n1GkMn4dHTOtbzNmoEv2u
	s+7yH+wm5Zlurukf9WadfVPqL32Uvz3rEmjomezXUzDsUKgioDKaP6s4aY4F0zSgZ/+3X3xP/8r
	wyS08e5Jhe2tZXuLJZLOL0g==
X-Received: from pfbim2.prod.google.com ([2002:a05:6a00:8d82:b0:8bb:1b05:dd2a])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2e42:b0:3b3:a9a4:a60e with SMTP id 98e67ed59e1d1-3bbbb4c74demr7278468a91.25.1798097476074;
 Wed, 23 Dec 2026 23:31:16 -0800 (PST)
Date: Thu, 24 Dec 2026 07:30:51 +0000
In-Reply-To: <20261224073101.757570-1-cchihchien@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224073101.757570-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224073101.757570-5-cchihchien@google.com>
Subject: [PATCH v2 4/9] PCI: Add helpers for PCIe Tag capabilities and enabled width
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>
Content-Type: text/plain; charset="UTF-8"

Capture each device's supported Completer Tag width (cmpl_tag_bits) and
enabled Requester Tag width (req_tag_bits) into struct pci_dev at
enumeration time while the device (and its PF for VFs) is accessible in
D0, and expose width-based PCIe Tag helpers for P2PDMA compatibility
checks, Endpoint Tag configuration, and SR-IOV VF Tag enablement:

- pcie_cmpl_tag_cap(): returns the cached maximum Tag width a device
  supports as a Completer (10 if PCI_EXP_DEVCAP2_10BIT_TAG_COMP is set on
  the device/PF, otherwise 8 per PCIe r7.0, sec 2.2.6.2).
- pcie_req_tag_enabled(): returns the cached Tag width a device uses as a
  Requester (10, 8, or 5, or -EIO if Tag configuration could not be read
  at enumeration time).  Handles VFs transparently by reading the PF's
  Extended Tag Field Enable (PCIe r7.0, sec 7.5.3.4) and live SR-IOV
  Control register at enumeration time, without performing config reads
  later when the device may be in D3hot/D3cold.

Cache Tag widths after pci_acpi_program_hp_params() so firmware _HPX
Type 3 settings are captured accurately, and refresh them in
pci_bus_add_device() if pcibios_bus_add_device() links a VF to its PF
(as on s390).

Returning integer bit widths avoids negative-logic booleans and keeps the
helpers extensible for 14-bit Tags (PCIe 6.0 Flit Mode).

Based-on-patch-by: Dongdong Liu <liudongdong3@huawei.com>
Based-on: https://lore.kernel.org/linux-pci/20211030135348.61364-1-liudongdong3@huawei.com/
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 drivers/pci/bus.c   |   4 ++
 drivers/pci/pci.h   |   3 ++
 drivers/pci/probe.c | 106 ++++++++++++++++++++++++++++++++++++++++++++
 include/linux/pci.h |   2 +
 4 files changed, 115 insertions(+)

diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
index 679afbc6d310..92572cc516b8 100644
--- a/drivers/pci/bus.c
+++ b/drivers/pci/bus.c
@@ -345,12 +345,16 @@ void __weak pcibios_bus_add_device(struct pci_dev *pdev) { }
 void pci_bus_add_device(struct pci_dev *dev)
 {
 	struct device_node *dn = dev->dev.of_node;
+	bool was_virtfn = dev->is_virtfn;
 
 	/*
 	 * Can not put in pci_device_add yet because resources
 	 * are not assigned yet for some devices.
 	 */
 	pcibios_bus_add_device(dev);
+	/* Refresh cached Tag widths if arch code linked a VF (e.g. s390) */
+	if (!was_virtfn && dev->is_virtfn)
+		pci_cache_tag_bits(dev);
 	of_pci_verify_node(dev);
 	pci_fixup_device(pci_fixup_final, dev);
 	if (pci_is_bridge(dev))
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 07725a127603..5aba42e971bf 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -538,6 +538,9 @@ unsigned int pci_rescan_bus_bridge_resize(struct pci_dev *bridge);
 int __must_check pci_reassign_resource(struct pci_dev *dev, int i, resource_size_t add_size, resource_size_t align);
 
 int pci_configure_extended_tags(struct pci_dev *dev, void *ign);
+void pci_cache_tag_bits(struct pci_dev *dev);
+int pcie_cmpl_tag_cap(struct pci_dev *dev);
+int pcie_req_tag_enabled(struct pci_dev *dev);
 bool pci_bus_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *pl,
 				int rrs_timeout);
 bool pci_bus_generic_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *pl,
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 7b13d8599b76..54bde596d58f 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2385,6 +2385,110 @@ static void pci_configure_mrrs(struct pci_dev *dev)
 		pci_info(dev, "Max Read Request Size limited to %d\n", mps);
 }
 
+/**
+ * pcie_cmpl_tag_cap - Largest Tag size a device supports as Completer
+ * @dev: PCI device
+ *
+ * All Completers handle 8-bit Tags (PCIe r7.0, sec 2.2.6.2).  For VFs,
+ * 10-Bit Tag Completer Supported is inherited from the PF.  The width is
+ * captured at enumeration time so callers do not access config space or
+ * dereference the PF later.
+ */
+int pcie_cmpl_tag_cap(struct pci_dev *dev)
+{
+	return READ_ONCE(dev->cmpl_tag_bits) ? : 8;
+}
+
+/*
+ * Read the Tag width currently enabled for @dev as a Requester directly
+ * from hardware.  Must only be called while @dev (and its PF for a VF) is
+ * accessible in D0, e.g. during enumeration or Tag reconfiguration.
+ *
+ * Return: 10, 8, 5, or a negative errno on config read error.
+ */
+static int pcie_read_req_tag_bits(struct pci_dev *dev)
+{
+	struct pci_dev *pf = pci_physfn(dev);
+	u16 ctl, ctl2;
+	int ret;
+
+	if (!pci_is_pcie(pf))
+		return 5;
+
+	/*
+	 * Per PCIe r7.0, sec 2.2.6.2, 7.5.3.16, and 9.3.3.3, 10-Bit Tag
+	 * Requester Enable applies independently of Extended Tag Field
+	 * Enable, so check 10-bit enablement before falling back to 8 vs 5.
+	 */
+	if (dev->is_virtfn) {
+#ifdef CONFIG_PCI_IOV
+		if (pf->is_physfn && pf->sriov &&
+		    (pf->sriov->cap & PCI_SRIOV_CAP_VF_10BIT_TAG_REQ)) {
+			u16 sriov_ctrl;
+
+			ret = pci_read_config_word(pf,
+						   pf->sriov->pos + PCI_SRIOV_CTRL,
+						   &sriov_ctrl);
+			if (ret)
+				return pcibios_err_to_errno(ret);
+			if (PCI_POSSIBLE_ERROR(sriov_ctrl))
+				return -EIO;
+			if (sriov_ctrl & PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN)
+				return 10;
+		}
+#endif
+	} else if (dev->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_REQ) {
+		ret = pcie_capability_read_word(dev, PCI_EXP_DEVCTL2, &ctl2);
+		if (ret)
+			return pcibios_err_to_errno(ret);
+		if (PCI_POSSIBLE_ERROR(ctl2))
+			return -EIO;
+		if (ctl2 & PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN)
+			return 10;
+	}
+
+	/* PF Extended Tag Field Enable applies to VFs (PCIe r7.0, sec 7.5.3.4) */
+	ret = pcie_capability_read_word(pf, PCI_EXP_DEVCTL, &ctl);
+	if (ret)
+		return pcibios_err_to_errno(ret);
+	if (PCI_POSSIBLE_ERROR(ctl))
+		return -EIO;
+
+	return (ctl & PCI_EXP_DEVCTL_EXT_TAG) ? 8 : 5;
+}
+
+/**
+ * pcie_req_tag_enabled - Cached Tag size a device uses as Requester
+ * @dev: PCI device
+ *
+ * Return: 10, 8, or 5 captured at enumeration/configuration time, or -EIO
+ * if Tag configuration could not be read.  Does not access config space, so
+ * it is safe regardless of @dev's current power state.
+ */
+int pcie_req_tag_enabled(struct pci_dev *dev)
+{
+	int bits = READ_ONCE(dev->req_tag_bits);
+
+	return bits ? bits : 5;
+}
+
+void pci_cache_tag_bits(struct pci_dev *dev)
+{
+	struct pci_dev *pf = pci_physfn(dev);
+	int req;
+
+	if (!pci_is_pcie(pf)) {
+		WRITE_ONCE(dev->cmpl_tag_bits, 8);
+		WRITE_ONCE(dev->req_tag_bits, 5);
+		return;
+	}
+
+	WRITE_ONCE(dev->cmpl_tag_bits,
+		   (pf->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_COMP) ? 10 : 8);
+	req = pcie_read_req_tag_bits(dev);
+	WRITE_ONCE(dev->req_tag_bits, req > 0 ? req : -EIO);
+}
+
 int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
 {
 	struct pci_host_bridge *host;
@@ -2416,6 +2520,7 @@ int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
 			pcie_capability_clear_word(dev, PCI_EXP_DEVCTL,
 						   PCI_EXP_DEVCTL_EXT_TAG);
 		}
+		pci_cache_tag_bits(dev);
 		return 0;
 	}
 
@@ -2570,6 +2675,7 @@ static void pci_configure_device(struct pci_dev *dev)
 	pci_configure_rcb(dev);
 
 	pci_acpi_program_hp_params(dev);
+	pci_cache_tag_bits(dev);
 }
 
 static void pci_release_capabilities(struct pci_dev *dev)
diff --git a/include/linux/pci.h b/include/linux/pci.h
index c6a5fa85b40a..8b0c6d0d7efc 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -391,6 +391,8 @@ struct pci_dev {
 	u8		rom_base_reg;	/* Config register controlling ROM */
 	u8		pin;		/* Interrupt pin this device uses */
 	u16		pcie_flags_reg;	/* Cached PCIe Capabilities Register */
+	u8		cmpl_tag_bits;	/* Cached Completer Tag width (8, 10) */
+	s8		req_tag_bits;	/* Cached Requester Tag width (5, 8, 10; <0=err) */
 	unsigned long	*dma_alias_mask;/* Mask of enabled devfn aliases */
 
 	struct pci_driver *driver;	/* Driver bound to this device */
-- 
2.98.0.rc2.307.g244b56dba8-goog

