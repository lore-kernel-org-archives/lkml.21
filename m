Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985325;
	b=u1UW74nCRkV1deoq0dRcOG/q9DL9BCzecVjjQmAh/BF3L97NuWTeb2ziIs+O677LAcUu
	 TbchQlG9E3zKF5O8XAuneL4ct1CqUoYnCh0ZmfP+3V+NiqEmDSqwRDwMdY3jxdFutzSWN
	 8/khtREOWanzGimFrjJdbXdIJWCZ8iwJ/sASRLRiFF9nZ+2a1flCvjvggg02lzdh2Nbye
	 lo/m7je2Up2dVIVGaTMtpEs2DfW1bTKHk3jXRicfemDhIHpNMTv4JGYFkoj8eWZbIPSh1
	 7dI6sSwjQyhCj/oddUf7EBOw8AiEg2Q4ps9Vp0Xjh9+i3VIHAQqzS+59Yxr/E619fNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9qNzkO2AOzB3pPW4qtlvTI38vjBn7j2zRcv8LfKxgXc=;
	b=zmFCTaLBSwTuUmkQos+lT/uya3UQ5qJCtV1sL8zWijSrFT4Af/yBahKKckO1ys7vIhiP
	 RNwgu9VWx4THZSV8V83j3Mov/rdAQUuqfXWJFkAYhVXOLnNM+IqpSCHPN3Ciios/jVD6H
	 WTxa3k+f7Y8Mm4BTvAlnsUs3J5MIOA5CUl2fte7Hh8rtfHobL1uCPhbC0fNFmsc5T+mcb
	 EzXKDc9hdhQUzMeR0rdYdh4aaiNIyq+hKXd+RQxuQpcnUxrmlj981jwKDBV6Y1xJcOfwv
	 Rpkvrz2sSFWz7Kr5lsSZlRyemhrEGqf1nFtRcHvv7yo3xUfIvQftPRw+hZXnDYt7wPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LirPjXa6;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8727C60A2602
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8727C60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LirPjXa6
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-45eb9967696so1149492fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797985324; x=1798590124; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9qNzkO2AOzB3pPW4qtlvTI38vjBn7j2zRcv8LfKxgXc=;
        b=LirPjXa6ArRzqEMPcMBPjEQRnEH7KziaGNx0kR6vEQvzVIlaEEASRcaWs6rkARQcYW
         DIVsl/Ve3F8ivKVEGpxtKRDXhfkPuq+RCO1CCe5gJhBAGmW1k3dXopVpeR0+Y2YRklZu
         8GsqUZXKmWJjPD0VWH9gdyIKl/T2p6J+sbY475qQ6PLe5ZVWo+EUWNNdqdqGJAM9kFKI
         urwxZIprCzOTt26kvSTVw0xtWqR0qTjOOHnFDG0vrOUy78hDb+UJPOLrlo9qcO4I8TqC
         HQQwGIQO/Sxr7kqDRxnzfOkG0DzCmeZirOi1lSd9ZuYpIWz3WepMIY1pFkXwv/xmoX+X
         owtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985324; x=1798590124;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9qNzkO2AOzB3pPW4qtlvTI38vjBn7j2zRcv8LfKxgXc=;
        b=26x+mOOlZpvUVENpR3ECEy/q3CfshYVqNLWdzSZTwkkQ3uqExUsx6ROlFBgEoHeAop
         TwuWKl/jGSFcooz0jZyTeLRuFZBd9qO6l+9mqVw+mcrXwBfUTi4FqVtlVJqUkTZuJTqQ
         tv7dZ/835lVb2wzMbwIES93KGAvuqeFQ6+tOWhIRCDptfTa9mIEGc2zvv3q55SHz+BL3
         JSHr1L2leJ8QQAkxpslC6eOH1nZ1yNKudbRH97W0Y+rnI3+fmzENXkNt8TT5PluUSm6U
         pbjIPyBeUWOrunFm0jyPKBhiTgznEQBDvMBoGwvkUl+7fZga4q7lSngf5G20UHNQcSAT
         G73A==
X-Forwarded-Encrypted: i=1; AL+hErEh/D5iyl4jPUYwsTeiivKkBgcNqZXwKu6Vk6RttbRuNV4U9mxqWyKSap0R7s2kzhBV+IqxkzjDOyILIiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb0/DJb6bIV7cPRJNn1QQWGxgfg8KAaBm4nlxCjGiJ9WXZJ2S5
	+BXU5omGQGMQWeqyn8CM/PMFe9J+MviGwz4ulFqzqiwECBF5UreHqCmgpS4NLGHF9VJb6vQdfVL
	Z9met+Tcroeodaws1RvnyisDISw==
X-Received: from oasx11-n2.prod.google.com ([2002:a05:6871:cfcb:20b0:51b:bc04:bbe2])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:4412:b0:4c8:cf91:e606 with SMTP id 586e51a60fabf-51980e15a9emr3353889fac.9.1797985324310;
 Tue, 22 Dec 2026 16:22:04 -0800 (PST)
Date: Wed, 23 Dec 2026 00:21:59 +0000
In-Reply-To: <20261223002159.724622-1-almasrymina@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223002159.724622-1-almasrymina@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223002159.724622-5-almasrymina@google.com>
Subject: [PATCH v5 4/4] vfio: selftests: Test BAR write faults after clear_refs
From: Mina Almasry <almasrymina@google.com>
To: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, David Matlack <dmatlack@google.com>, 
	Vipin Sharma <vipinsh@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a regression test in vfio_pci_device_test to verify that huge_fault
on writable MAP_SHARED VFIO PCI BAR mappings handles write faults after
soft-dirty tracking clears VM_SOFTDIRTY and downgrades vma->vm_page_prot
to read-only via /proc/self/clear_refs ("4").

Use sysfs_hpage_pmd_size_get() to read the runtime PMD hugepage size,
vfio_pci_find_ram_bar() to locate a verified RAM-backed BAR of at least
PMD size, and procfs_smaps_info_get() to confirm both huge-fault
eligibility (THPeligible: 1) and active soft-dirty tracking (VmFlags
contains "sd" before procfs_clear_soft_dirty() and is cleared afterward)
so unsupported configurations skip cleanly instead of false-passing.

Zap existing BAR mappings via PCI_COMMAND_MEMORY before each sub-test to
verify both:

1. Read-then-write fault sequence after clear_refs, exercising in-place
   huge PMD/PUD write-protection upgrade via wp_huge_pmd()/wp_huge_pud().
2. Direct initial write fault on an unpopulated BAR VMA while
   VM_SOFTDIRTY remains cleared, exercising
   vmf_insert_pfn_pmd()/vmf_insert_pfn_pud() with FAULT_FLAG_WRITE set.

Suggested-by: Alex Williamson <alex@shazbot.org>
Cc: David Matlack <dmatlack@google.com>
Cc: Matt Evans <matt@ozlabs.org>
Cc: Vipin Sharma <vipinsh@google.com>
Signed-off-by: Mina Almasry <almasrymina@google.com>
---
v4 -> v5:
- Switch to vfio_pci_find_ram_bar() (returning 0 / -ENOENT),
  sysfs_hpage_pmd_size_get(), procfs_smaps_info_get(), and
  procfs_clear_soft_dirty() library helpers, per David Matlack and Vipin
  Sharma.
- Use readl()/writel() instead of READ_ONCE()/WRITE_ONCE(), per David
  Matlack.
- Reword test comments to describe behavior without referencing internal
  kernel functions or struct fields, per David Matlack.

---
 .../selftests/vfio/vfio_pci_device_test.c     | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/tools/testing/selftests/vfio/vfio_pci_device_test.c b/tools/testing/selftests/vfio/vfio_pci_device_test.c
index 1b1baa1e1c854..e5254ffcb9187 100644
--- a/tools/testing/selftests/vfio/vfio_pci_device_test.c
+++ b/tools/testing/selftests/vfio/vfio_pci_device_test.c
@@ -1,10 +1,12 @@
 // SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
 #include <fcntl.h>
 #include <stdlib.h>
 
 #include <sys/ioctl.h>
 #include <sys/mman.h>
 
+#include <linux/io.h>
 #include <linux/limits.h>
 #include <linux/pci_regs.h>
 #include <linux/sizes.h>
@@ -104,6 +106,67 @@ TEST_F(vfio_pci_device_test, validate_bars)
 	}
 }
 
+static void zap_bar_mappings(struct vfio_pci_device *device)
+{
+	vfio_pci_cmd_clear(device, PCI_COMMAND_MEMORY);
+	vfio_pci_cmd_set(device, PCI_COMMAND_MEMORY);
+}
+
+TEST_F(vfio_pci_device_test, bar_write_fault_after_clear_refs)
+{
+	struct procfs_smaps_info smaps;
+	struct vfio_pci_ram_bar ram_bar;
+	u64 pmd_size;
+	u32 orig;
+	int ret;
+
+	ret = sysfs_hpage_pmd_size_get(&pmd_size);
+	if (ret == -ENOENT)
+		SKIP(return, "Transparent huge pages unsupported\n");
+	ASSERT_EQ(0, ret);
+
+	ret = vfio_pci_find_ram_bar(self->device, pmd_size, &ram_bar);
+	if (ret == -ENOENT)
+		SKIP(return, "No RAM-backed BAR >= 0x%llx on %s\n",
+		     (unsigned long long)pmd_size, device_bdf);
+	ASSERT_EQ(0, ret);
+
+	ret = procfs_smaps_info_get(ram_bar.vaddr, &smaps);
+	if (ret == -ENOENT)
+		SKIP(return, "/proc/self/smaps unsupported\n");
+	ASSERT_EQ(0, ret);
+
+	if (!smaps.thp_eligible)
+		SKIP(return, "BAR mapping not eligible for huge faults\n");
+	if (!smaps.soft_dirty)
+		SKIP(return, "soft-dirty tracking unsupported\n");
+
+	zap_bar_mappings(self->device);
+
+	procfs_clear_soft_dirty();
+	ASSERT_EQ(0, procfs_smaps_info_get(ram_bar.vaddr, &smaps));
+	ASSERT_FALSE(smaps.soft_dirty);
+
+	/*
+	 * Clearing soft-dirty write-protects the BAR mapping. Read from the
+	 * BAR first to fault in a read-only huge mapping, then write to it to
+	 * exercise upgrading that mapping to writable.
+	 */
+	orig = readl(ram_bar.vaddr);
+	writel(~orig, ram_bar.vaddr);
+	ASSERT_EQ(~orig, readl(ram_bar.vaddr));
+
+	/*
+	 * Zap the BAR mappings while soft-dirty remains cleared and issue an
+	 * immediate write to exercise faulting in a writable huge mapping on
+	 * an initial store.
+	 */
+	zap_bar_mappings(self->device);
+
+	writel(orig, ram_bar.vaddr);
+	ASSERT_EQ(orig, readl(ram_bar.vaddr));
+}
+
 FIXTURE(vfio_pci_irq_test) {
 	struct iommu *iommu;
 	struct vfio_pci_device *device;
-- 
2.98.0.rc2.307.g244b56dba8-goog

