Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247511;
	b=z8OQa0M5RKA07oFoJzUHf6uuC7m4Mym2ElllPjtgbk6L7DolBj4p2lATyfIGc3or5xB9
	 AZjCdjFenm0ObH9eS0zMVcD6Fmp+W0KFEk6Ep+9EjO7ES6Z+pcPU0+E4RVED33icN4Jcj
	 qAhRcltCoJuhVs1KAuPu2KQAWhv6LlUXphzrLk0nDP1h9rVdcEFuk3A0sG+r7oMz20wft
	 3LmOut3g+JQvmEPl5bSrDfkZBkRAC1HMCWdPAq27brfLpxTLJGPHSu+Nz6DtGabmha4uY
	 MAOjxyA1JNh/HD5ixj0j1y4oaxtzTQG7rHW8Hksn/WbDiBdIFzZd/WTPYLQFDL0OaqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247511;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=55UYiSMjZbB+qBscEOP67weY1lXyFFl14xmfZaGN82I=;
	b=veM8ZGCnEyRnFBflfFbq2IGJ5GdbrP64vTGmYmZe3DFFEztURo+Z1x9USIaSp9MMtadw
	 jH2M22xr0KE/TBTX69wJseYtF2I5dWHYb1iij0If2j+L4Oj/VCi2EXKUiyPZmin516LRZ
	 iRd0OTKzwa803jkwMOP50/DPea7FQIo8WjxtO0A/qXONOuSvDHpiCfMpuJO0VE5boQsD0
	 SG9uch9u42FEJ1wU/jWa1awcVTYdK0yB6ilXOpUAfKIthtgUaheRSHcbgK+Txlb15CsZc
	 FOfjMF8ZiQKN0qjSJAmpOxwA8wF2BsvH/4cpveDZcktjIYHDYJ8ti+xorqHeNfeuFkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Sm6Eebxl;
	arc=none smtp.remote-ip=209.85.160.98
Received: from mail-oa1-f98.google.com (mail-oa1-f98.google.com [209.85.160.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6093606A335
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6093606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Sm6Eebxl
Received: by mail-oa1-f98.google.com with SMTP id 586e51a60fabf-4d3dc583029so2841021fac.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:38:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247510; x=1796852310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=55UYiSMjZbB+qBscEOP67weY1lXyFFl14xmfZaGN82I=;
        b=Rd3LM7lYmwKCovUu+EqMHMcwrW7wdmFWSs2+ERIZK/PKzooQowdGuOa/GW7kFGv/tQ
         adt8EHQWk+zPEmzOIA/hyrj5wiVtUl5YemNoGqajtoz5JeK0RS/akrC3GYw9cCFPvgnz
         pHmiJfh+fGhysGIyES/v8EqZFIIHiUDV5vHgcn7tlbBifvT26P1l5CaRJUD+T8fdB7Fd
         grRpefF086wB2ZfFh7gf5TTYf+Wi5w+jVsPQ0ua1rx6SjAGleLpBSHk3j2Ltx4uHStNb
         YE/IooynDHId+MqZG0QtcUfCKietEaR0lJcYpbeBcX+6cfKWHwtKDrOSpLfKoyLuXReS
         3Q9A==
X-Forwarded-Encrypted: i=1; AL+hErEoLgL1bsqGwzShLssopFfMUD7ZJa3BVC3UuppAvCRpbQ/8YqUY7xdyBayPEdMWgK2NejTrx7Ay08aUgAQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RNoqPPzfVU0MqdhrB3zTi5VSiCns1lB7V19SNfIXn/O7c+eV7
	EVfE7anp5H0gMArwIWKTbCMPZMwLlhRFhFvEJmo++1M8SwQrOFZ9xBs7d2/UnAHsdCyJ/ErLlQ7
	9fAGARuFMb2QHcInX9ciaNQwdnH2PE0U+zMF47cldYZTabJZG4RTXS7U+/Qw9CB10Sn8uKDibCI
	UIXwF2ZMk9hn13rTzVRpu96S/pPk9T/yAeIUcnT37J7jTkXiqCK5OPbsGcLCWiN9o8jpPcdNMYK
	uuIUiVHnywBOza891ifMbFHtS90
X-Gm-Gg: AZFdTZcHsEXl+r5sDRUrkCZcfS1S6kP8NVvxN2wOGePNhdTO7uRUVB80JroUhYUMMEm
	61fwqgpiDPNfCO9h/qVA2eaXRTnmZ9OH153P7acWB1tszs54+yoJae7adACB1J3ZZvM9YGxb/la
	tqoqYnwzJs+Q9YAqb+ZcWDVeYRbmON+cWRbvzJDekNMTsd380kqWxA26aB1xfQ/IxWPibmselzM
	74k2IkHIwCgNpazyr1w/kKtP9WdnHsh47BsRXbMBFPfopAKxkoK887HNsCG02TsKv+w9CahnSHi
	vqvh4OXPFNPU913n2pDIL2h6HNNvkqiybxUTYgyRBzZR9YJBjhmeBz1FAc9bBHCDgj2S1Gpnu9B
	RGQkGeyOZrMNEo0jQM/eigtcXVDx5iSIjI0WJqFLxvXo6Bor+c10xRpAhRxjUuaeviA5G48SjiM
	yyykW/krvnW4pGffxO9fL1l7gzcuKs9LXv1lOvpovbl7jc
X-Received: by 2002:a05:6870:1685:b0:4b5:65d9:5bc1 with SMTP id 586e51a60fabf-4bc7655da38mr37371908fac.0.1796247509659;
        Wed, 02 Dec 2026 13:38:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 586e51a60fabf-4bc6069827bsm199318fac.19.2026.12.02.13.38.29
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 13:38:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b55f4f3bb8so9159187c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:38:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796247508; x=1796852308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55UYiSMjZbB+qBscEOP67weY1lXyFFl14xmfZaGN82I=;
        b=Sm6Eebxlb9Dc/KZlK1cc2bVBpStxYro40yAO3gYkNhw5C2iQqErUpHdB/pTqdYlKGM
         9J1CTXPi8+Q61TOhnt2N63UleuSZA3zrAhhqqco03FBn3rbFlu3mjykwAfx0+a0jfdz6
         +dnz0qoscNr7cYpokFVQp26PjJ9Y+6jjZZSGM=
X-Forwarded-Encrypted: i=1; AL+hErGaGf9hNSg4oJFc25kLwRPAdD+l3dydhR9NQg42+0pmZeKvQnL+lfd2RMIAFTwkXyq9OpMqlqNMy0KYt/c=@vger.kernel.org
X-Received: by 2002:a05:7022:e981:b0:1b4:caae:3324 with SMTP id a92af1059eb24-1b5568ac1d5mr53309747c88.21.1796247507789;
        Wed, 02 Dec 2026 13:38:27 -0800 (PST)
X-Received: by 2002:a05:7022:e981:b0:1b4:caae:3324 with SMTP id a92af1059eb24-1b5568ac1d5mr53309685c88.21.1796247506925;
        Wed, 02 Dec 2026 13:38:26 -0800 (PST)
Received: from vmware ([192.19.50.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm113416487c88.6.2026.12.02.13.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:38:26 -0800 (PST)
From: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
To: gregkh@linuxfoundation.org,
	arnd@arndb.de
Cc: Cyprien Laplace <cyprien.laplace@broadcom.com>,
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>,
	Jerrin Shaji George <jerrin.shaji-george@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 2/2] vmw_balloon: Add arm64 support
Date: Wed,  2 Dec 2026 21:38:21 +0000
Message-ID: <20261202213821.22333-3-jerrin.shaji-george@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202213821.22333-1-jerrin.shaji-george@broadcom.com>
References: <20261202213821.22333-1-jerrin.shaji-george@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This patch adds arm64 support for the VMware balloon driver. On
arm64 the hypervisor handles the balloon's x86 I/O port protocol
through HVC #0x86.

The hypervisor assumes 4 KiB pages, so depend on ARM64_4K_PAGES, and
keep big-endian excluded.

Return -ENODEV unless the guest is VMware. On arm64 that means the SMCCC
conduit is HVC and the DMI system vendor is "VMware, Inc.", which
VMware's arm64 firmware reports in SMBIOS.

Based on the VMware Photon OS patches by Cyprien Laplace and
Keerthana K.

Link: https://github.com/vmware/photon/blob/5.0/SPECS/92/linux/aarch64/0005-vmw_balloon-add-arm64-support.patch
Link: https://github.com/vmware/photon/blob/5.0/SPECS/92/linux/aarch64/0003-arm64-VMware-hypervisor-detection.patch
Co-developed-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
---
 drivers/misc/Kconfig       |  4 +-
 drivers/misc/vmw_balloon.c | 82 +++++++++++++++++++++++++++++++-------
 2 files changed, 71 insertions(+), 15 deletions(-)

diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index c40e89cc5724..127f75d9aff5 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -346,7 +346,9 @@ config DS1682
 
 config VMWARE_BALLOON
 	tristate "VMware Balloon Driver"
-	depends on VMWARE_VMCI && X86 && HYPERVISOR_GUEST
+	depends on VMWARE_VMCI
+	depends on (X86 && HYPERVISOR_GUEST) || (ARM64 && ARM64_4K_PAGES)
+	depends on !CPU_BIG_ENDIAN
 	select BALLOON
 	help
 	  This is VMware physical memory management driver which acts
diff --git a/drivers/misc/vmw_balloon.c b/drivers/misc/vmw_balloon.c
index 3edb934dd7fd..6b4232b11dcb 100644
--- a/drivers/misc/vmw_balloon.c
+++ b/drivers/misc/vmw_balloon.c
@@ -32,7 +32,14 @@
 #include <linux/balloon.h>
 #include <linux/vmw_vmci_defs.h>
 #include <linux/vmw_vmci_api.h>
+#include <linux/dmi.h>
+
+#ifdef CONFIG_X86
 #include <asm/hypervisor.h>
+#elif defined(CONFIG_ARM64)
+#include <linux/arm-smccc.h>
+#include <asm/vmware.h>
+#endif
 
 MODULE_AUTHOR("VMware, Inc.");
 MODULE_DESCRIPTION("VMware Memory Control (Balloon) Driver");
@@ -447,26 +454,56 @@ static inline void vmballoon_stats_page_add(struct vmballoon *b,
 		atomic64_add(val, &b->stats->page_stat[stat][size]);
 }
 
+#ifdef CONFIG_X86
+static inline unsigned long
+__vmballoon_call(unsigned long cmd, unsigned long arg1, unsigned long arg2,
+		 unsigned long *caps, unsigned long *result)
+{
+	unsigned long status, dummy2, dummy3;
+
+	asm volatile ("inl %%dx"
+		: "=a" (status), "=c" (*caps), "=d" (dummy2),
+		  "=b" (*result), "=S" (dummy3)
+		: "0" (VMW_BALLOON_HV_MAGIC), "1" (cmd),
+		  "2" (VMW_BALLOON_HV_PORT), "3" (arg1), "4" (arg2)
+		: "memory");
+
+	return status;
+}
+#elif defined(CONFIG_ARM64)
+static inline unsigned long
+__vmballoon_call(unsigned long cmd, unsigned long arg1, unsigned long arg2,
+		 unsigned long *caps, unsigned long *result)
+{
+	register u64 x0 asm("x0") = VMW_BALLOON_HV_MAGIC;
+	register u64 x1 asm("x1") = arg1;
+	register u32 w2 asm("w2") = cmd;
+	register u32 w3 asm("w3") = VMW_BALLOON_HV_PORT;
+	register u64 x4 asm("x4") = arg2;
+	register u32 w7 asm("w7") = X86_IO_W7_WITH | X86_IO_W7_DIR |
+				  (2 << X86_IO_W7_SIZE_SHIFT);
+
+	/* x1 carries the full target when 64-bit targets are negotiated. */
+	asm volatile ("hvc %[magic]"
+		: "+r" (x0), "+r" (x1), "+r" (w2), "+r" (w3), "+r" (x4)
+		: "r" (w7), [magic] "i" (X86_IO_MAGIC)
+		: "cc", "memory");
+
+	*caps = w2;
+	*result = x1;
+	return x0;
+}
+#endif
+
 static inline unsigned long
 __vmballoon_cmd(struct vmballoon *b, unsigned long cmd, unsigned long arg1,
 		unsigned long arg2, unsigned long *result)
 {
-	unsigned long status, dummy1, dummy2, dummy3, local_result;
+	unsigned long status, dummy1, local_result;
 
 	vmballoon_stats_op_inc(b, cmd, VMW_BALLOON_OP_STAT);
 
-	asm volatile ("inl %%dx" :
-		"=a"(status),
-		"=c"(dummy1),
-		"=d"(dummy2),
-		"=b"(local_result),
-		"=S"(dummy3) :
-		"0"(VMW_BALLOON_HV_MAGIC),
-		"1"(cmd),
-		"2"(VMW_BALLOON_HV_PORT),
-		"3"(arg1),
-		"4"(arg2) :
-		"memory");
+	status = __vmballoon_call(cmd, arg1, arg2, &dummy1, &local_result);
 
 	/* update the result if needed */
 	if (result)
@@ -1809,6 +1846,23 @@ int vmballoon_migratepage(struct balloon_dev_info *b_dev_info,
 			  enum migrate_mode mode);
 #endif /* CONFIG_BALLOON_MIGRATION */
 
+static bool __init vmballoon_supported(void)
+{
+#ifdef CONFIG_X86
+	return hypervisor_is_type(X86_HYPER_VMWARE);
+#elif defined(CONFIG_ARM64)
+	/*
+	 * The balloon protocol is carried by HVC. HVC is undefined where
+	 * firmware does not provide it, so do not execute it unless the
+	 * SMCCC conduit is HVC.
+	 */
+	if (arm_smccc_1_1_get_conduit() != SMCCC_CONDUIT_HVC)
+		return false;
+
+	return dmi_match(DMI_SYS_VENDOR, "VMware, Inc.");
+#endif
+}
+
 static int __init vmballoon_init(void)
 {
 	int error;
@@ -1817,7 +1871,7 @@ static int __init vmballoon_init(void)
 	 * Check if we are running on VMware's hypervisor and bail out
 	 * if we are not.
 	 */
-	if (x86_hyper_type != X86_HYPER_VMWARE)
+	if (!vmballoon_supported())
 		return -ENODEV;
 
 	INIT_DELAYED_WORK(&balloon.dwork, vmballoon_work);
-- 
2.52.0

