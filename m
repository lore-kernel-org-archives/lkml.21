Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744241;
	b=Tp2tc/UW66ZFbogirvoJURh4BcmiQ2T1ri51hhff8OTrjdgmFUF4pphifzc3woYYLaWK
	 WTCofrFqMcjTEaarYy6hfhS2NRcukdlagTE05YkfdC4HIh0uPKHiEOCKsyI7mGA4Nevg0
	 uTDjUQYStMOgfbjvB70A7a9DfQ1C8OMR+l7LmrqhjtikjFlXiVFtsxt4UZWzQBzAs5c4N
	 11TIBV8bg/X++2Xc+nAYJ7jDrARL5fTLc9qYg4Lc/LD8W64aiitkocI8Y1FXYTYMMIJUy
	 c/5cwzMt6HgLyQ09XXzc1l1ifV8bsJoJZ1VHb1JkjK/FGfSSMkJUxUUcxPorl2MjbKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DlO+51m7DtNT72cpucfp5n8JmJ+5+3Njy0s2WN5i6v4=;
	b=y01TI5IfCbEMG6qaGqOCFZ1LnSIV/2cmwN8Y9ek3uKLivUnEeJwfy+Q7OGpbxgjBdVDQ
	 +Xn8uwCON22lUdkqC0i18Xk2hpp2UlJB1Rw73TjZ6ib6FBDyXxE+Fw1o0W8UVRujgBr3x
	 rvsTLSUFWuN5/fVuusjB6m7OJHDxueLTR/1ggVM6/07ByPx8ckrqJb9ofN2e7zjhRdZNQ
	 /XoEv1s/LIFqg84gRe6DjCC0N/Q4JCJAhm2AQQYaZleonu1lIZPXZBa6jEcl+abCoV17o
	 MTpJp+qk8SH3vB/drybmNRWFc8IaaR+UAjs0bH8USRjKO5xCUBrfbSHbwo8hAbwYktg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5x09hmp;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC95A606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC95A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5x09hmp
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso2498578a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796744240; x=1797349040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DlO+51m7DtNT72cpucfp5n8JmJ+5+3Njy0s2WN5i6v4=;
        b=E5x09hmp4wRbjTvw0FD+F8M01hdOB8XUfr2xv++Mg+rbB8VBqKsNmkDWrZVUk79x6d
         TYGNXM+1QGBWRvM02+e/Z+HNu6gFZRe2iBaCmLgDf0hW8kYImi1vPtbYZ/lXx/IEgvi7
         bJQcDkVE1/7Ix/8/hhpsMTcmd7gjZvZRCs/M4fEpiOfWe1INGGqRWxCd7rCYb8WyzPMq
         h663t2IVNrRdK5hZG1T94i7lWsM+2kg9x3+OW5AX/h63YB6q1zCW8rrPeMi9Cx4qpwOC
         EfziyNlu3VfphqJFHqvndZsbue/VYayTjDJUxaF3Uxp5sPYbND89mN2URTEEhIpzgBGt
         uBaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744240; x=1797349040;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DlO+51m7DtNT72cpucfp5n8JmJ+5+3Njy0s2WN5i6v4=;
        b=rsoUPxme8zrMBZYXc1pV11lLoAFdLr9XAe9z6Mm61GZ0KHXLGH1KYslncwCZ+rDv+v
         RVz/u79cxni7UfD/jjUGBguiXg1dmLXnF+ZK0onakrjeQiqeTcNr4Bgcbrg7Goz+Qg+D
         HsOb4nHR3q0kTSOqpxs4PHRYJ7eDmDCi1sksUGlU9tJZPD+qIFsPb+B7p1zpbXawEnI+
         rBtrZ3Lgz4KemGOMWOsxSEUjmJaORglrXgDhrw3js2doyOgddQ2KXGokbPoZXPSd1Fa7
         dMi8ymcvZf5cZCrGtK5uKmiNlghlAbTcExmOFSdzB6yzdciP8XYrw3IWCHGvEmKQlFyt
         727Q==
X-Forwarded-Encrypted: i=1; AL+hErEZen2MJum5uB4frzqE7QApVmX+1fuGJrvHPHnp3bvjlMWGCVapjoAn7w5cMvTpOwncdF3Ra+0G4tcTq0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKasA1ljNB1UIbJPXyZIF9f4RoGZSJFHXHO06ilOMz1epFOLdZ
	kXM2SEBXYNJ/s/AxBUAQfkAdR1ZTPHjmqo45+XZoTD10KvJqKjJ3EGc2
X-Gm-Gg: AZFdTZdYP7G+gVTxsBGs7h+fVgYYbR9nHJxmVSj8ysXL4pBvqZ4EX+z4g4wEXNkfTni
	ZTJYixxjeQ8d0LtKculq2MHZgblk7+R89WmQNIkWg6bryl1hMcNkOnc0IJ6MO/4WRraIYlhF4uP
	6RlEClnIPu+ev4fY5DKb6kr4iR7Ym2QReMI95mld1rIq5P48OhKl1z9Q5rjviiLBvEdE2KH+k7K
	/Cy8pSjMJr5WPS97tJKubwPA5QIHogEwtAvq8vtWRkKyFRa6+WxtbwkqT9o4poGAuuGpEassDz0
	B0xgv6O/4xJOXXA11A7xTK3cI4UX0Dpv1GLmI0HfL4bpDldt2IYLfb0clZA3n7AR4IEDN39gWVs
	g1FA/oWayObep0CdQncvYQ+ET+N17dwRhD0AmmxmhA+qsilB4NKLmcd6qnNeJMuEAeUjMsPidWb
	su2FXspZoyG5r/N/U/1PFATjNrZtbq1Zr2wh+ysxZSX78UXD0NeNL8moBJzx3GHBQcKoLuqvL04
	nY6eVTL8Wgu1Kn1m0tt/5I3olV8po5Twy3BljMvjtnjcE3dX7SVTksTB9dk59VGAg52eiKvlnfE
	NoVdhqkEKGflRAEuE5yzy9xCz6fqTCbzzmTU7A==
X-Received: by 2002:a17:90b:3901:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b5e06c6053mr13435766a91.65.1796744240093;
        Tue, 08 Dec 2026 07:37:20 -0800 (PST)
Received: from lsgdev.mshome.net ([167.220.232.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b85db073casm3030175a91.15.2026.12.08.07.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:37:19 -0800 (PST)
From: Tianyu Lan <ltykernel@gmail.com>
X-Google-Original-From: Tianyu Lan <tiala@microsoft.com>
To: bhelgaas@google.com,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org
Cc: Tianyu Lan <tiala@microsoft.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	mhklinux@outlook.com
Subject: [RFC PATCH 1/1] PCI: hv: Keep MSIX table decrypted in the CoCo VM
Date: Tue,  8 Dec 2026 23:37:07 +0800
Message-ID: <20261208153708.130491-1-tiala@microsoft.com>
X-Mailer: git-send-email 2.53.0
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

MSIX table should be decrypted in the CoCo and hypervisor
may get guest interrupt information to emulate
interrupt deliver.

MSIX table locates in the PCI Bar and these MMIOs are mapped
as decrypted now in the CoCo VM. PCI device with T-Disp support
in CoCo VM may support decrypted MMIO and so the MSIX also may
be mapped as decrypted in the MSI core code.

To keep MSIX table to be mapped as decrypted in T-Disp case, remap
the table in PCI Hyper-V driver and T-Disp capability check will be
added in the future.
---
 drivers/pci/Kconfig                 |  1 +
 drivers/pci/controller/pci-hyperv.c | 66 +++++++++++++++++++++++++++++
 2 files changed, 67 insertions(+)

diff --git a/drivers/pci/Kconfig b/drivers/pci/Kconfig
index 0c7408509ba2..afb184043143 100644
--- a/drivers/pci/Kconfig
+++ b/drivers/pci/Kconfig
@@ -235,6 +235,7 @@ config PCI_HYPERV
 	depends on ((X86 && X86_64) || ARM64) && HYPERV_VMBUS && PCI_MSI && SYSFS
 	select PCI_HYPERV_INTERFACE
 	select IRQ_MSI_LIB
+	select VMAP_PFN
 	help
 	  The PCI device frontend driver allows the kernel to import arbitrary
 	  PCI devices from a PCI backend to support PCI driver domains.
diff --git a/drivers/pci/controller/pci-hyperv.c b/drivers/pci/controller/pci-hyperv.c
index 824cf27e85e6..0dae582eeee9 100644
--- a/drivers/pci/controller/pci-hyperv.c
+++ b/drivers/pci/controller/pci-hyperv.c
@@ -52,6 +52,7 @@
 #include <linux/acpi.h>
 #include <linux/sizes.h>
 #include <linux/of_irq.h>
+#include <linux/vmalloc.h>
 #include <asm/mshyperv.h>
 
 /*
@@ -565,6 +566,7 @@ struct hv_pci_dev {
 	 * read it back, for each of the BAR offsets within config space.
 	 */
 	u32 probed_bar[PCI_STD_NUM_BARS];
+	bool msix_remap;
 };
 
 struct hv_pci_compl {
@@ -1879,6 +1881,41 @@ static u32 hv_compose_msi_req_v3(
 	return sizeof(*int_pkt);
 }
 
+static void __iomem *msix_remap(struct pci_dev *dev)
+{
+	resource_size_t phys_addr;
+	u32 table_offset;
+	int nr_entries, i;
+	unsigned long n_pfn, pfn;
+	unsigned long *pfns;
+	u16 control;
+	void *vaddr;
+	u8 bir;
+
+	pci_read_config_word(dev, dev->msix_cap + PCI_MSIX_FLAGS, &control);
+	nr_entries = ((control & PCI_MSIX_FLAGS_QSIZE) + 1);
+
+	pci_read_config_dword(dev, dev->msix_cap + PCI_MSIX_TABLE,
+			      &table_offset);
+	bir = (u8)(table_offset & PCI_MSIX_TABLE_BIR);
+	table_offset &= PCI_MSIX_TABLE_OFFSET;
+
+	phys_addr = pci_resource_start(dev, bir) + table_offset;
+	n_pfn = PFN_UP(nr_entries * PCI_MSIX_ENTRY_SIZE);
+
+	pfns = kvmalloc_array(n_pfn, sizeof(*pfns), GFP_KERNEL);
+	if (!pfns)
+		return ERR_PTR(-ENOMEM);
+
+	for (i = 0, pfn = PFN_DOWN(phys_addr); i < n_pfn; i++, pfn++)
+		pfns[i] = pfn;
+
+	vaddr = vmap_pfn(pfns, n_pfn, pgprot_decrypted(PAGE_KERNEL_IO));
+	kfree(pfns);
+
+	return vaddr;
+}
+
 /**
  * hv_compose_msi_msg() - Supplies a valid MSI address/data
  * @data:	Everything about this MSI
@@ -2126,6 +2163,33 @@ static void hv_compose_msi_msg(struct irq_data *data, struct msi_msg *msg)
 	msg->data = 0;
 }
 
+void hv_pci_msix_prepare_desc(struct irq_domain *domain, msi_alloc_info_t *arg,
+			   struct msi_desc *desc)
+{
+	struct pci_dev *pdev = msi_desc_to_pci_dev(desc);
+	struct hv_pcibus_device *hbus;
+	struct hv_pci_dev *hpdev;
+	void __iomem *base;
+
+	hbus = container_of(pdev->bus->sysdata, struct hv_pcibus_device, sysdata);
+	hpdev = get_pcichild_wslot(hbus, devfn_to_wslot(pdev->devfn));
+
+	/*
+	 * The msix remap should only work in CVM with T-Disp
+	 * and will add such check later.
+	 */
+	if (pdev->msix_enabled && !hpdev->msix_remap) {
+		base  = msix_remap(pdev);
+		if (!base)
+			pr_err("Fail to remap MSIX table.\n");
+		else
+			pdev->msix_base = base;
+		hpdev->msix_remap = true;
+	}
+
+	pci_msix_prepare_desc(domain, arg, desc);
+}
+
 static bool hv_pcie_init_dev_msi_info(struct device *dev, struct irq_domain *domain,
 				      struct irq_domain *real_parent, struct msi_domain_info *info)
 {
@@ -2135,6 +2199,7 @@ static bool hv_pcie_init_dev_msi_info(struct device *dev, struct irq_domain *dom
 		return false;
 
 	info->ops->msi_prepare = hv_msi_prepare;
+	info->ops->prepare_desc = hv_pci_msix_prepare_desc;
 
 	chip->irq_set_affinity = irq_chip_set_affinity_parent;
 	chip->irq_retrigger = irq_chip_retrigger_hierarchy;
@@ -2757,6 +2822,7 @@ static void pci_devices_present_work(struct work_struct *work)
 	spin_lock_irqsave(&hbus->device_list_lock, flags);
 	list_for_each_entry(hpdev, &hbus->children, list_entry) {
 		hpdev->reported_missing = true;
+		hpdev->msix_remap = false;
 	}
 	spin_unlock_irqrestore(&hbus->device_list_lock, flags);
 
-- 
2.53.0

