Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713238;
	b=UIM5c+H6BkookZYVeFi2bSQsF3BOltVVZ3CS+yod3pabFprko1jmlZT8PBc8uxhMC+Mi
	 xfIMAMpSzFz1kJnraQs60uTcc5JdQwwVeXMPiKATb9Zy0YiZAWDWMM+UNOq54MX1lP9ef
	 Qlgoo/CyPZ2VMtk5FoJ6rCYnIoZPgJs5FhgWha4Sv20LrUFSyasQAKzxzxuH+7n4TxIGl
	 ETIieY6nvPKRk2Q3BQh7/YEBk6zLwYdBtFa3B1o08VBFn4NPacbwJ/mwQR8w1NCAflvG7
	 qzIxncNMGng/KQUAVAJ18uWyvH67Z3iT2IPG2Pouzfcb8V9LLkXyWKKBjpDAL+rdXRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713238;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=RS0fIua8G7iim+dr3oqhqXfHXVxAMkXN+q06zWDGMoQ=;
	b=LjvF5vdiBFYz0OYlebtBi/7TRZO8y+BVwaYmvprLrbVVhcn+371kEhT/g8eFsdco8aPo
	 z3skLubCYyJqXPyxTsHNAs0HvcKCw67rC7JlrJwH6o6p2HN5RiLq+WjCAuWMtdXvPv9WJ
	 ObFlrJonjLiRtrVhXN7W75aoj2RXcxxTenLZSSU7IRGfZLJfg9f8flAL0IzwTL/EgvRuy
	 IaZknQWUpJNbQD2L+24o37m3/nt4HvlIfaNNF+Q1v8UOcqz5UsekNB5Ry3QTwllSU5Ss2
	 8qwHRC36qQyJA+oJJtZUVa/nQYbLxFWw8dnj93trR0ihhaVmH/wmxiNjSRDFlRyzAYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ypc92SNp;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92256606A691
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92256606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ypc92SNp
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f0458cc9easo42639305ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:00:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713236; x=1797318036;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RS0fIua8G7iim+dr3oqhqXfHXVxAMkXN+q06zWDGMoQ=;
        b=rELgsGaJ6pKV6DW+ndo2SqEMQj7uZ2tdK+fPPagFnxQgaqFdflCv4MqEr66XZa47pa
         JWYuZTlX1103rwmOuWmYD3CYMnisKHzCiu9tw0K2bieJzBcK3Dm4r41OBwQsBtHKxA43
         kQMwnNJcAWZB3I8grDpmGZw3R9X6K2L7jFu7AEm0J3dDo+Lcx5UDgJMsp+GxjNhYgb7B
         JrLgaYOWiM/qfT5qtdglNVXNbIsEh6sUtA4ADwOJeqd9rsmpZJ8nYxmAeZBN353gciJo
         BOe9LSLIUfV4HTGW/tWnPBPB89Y4/e5oqd0817DWDHdVAJNDMIVxNyN5ItMdrb/fH/NJ
         oEnw==
X-Forwarded-Encrypted: i=1; AL+hErG802F7YstanItrdJh6ZzXCFg1rWqfPUyNE0QZlkE3yZV9IpvsJsCMwAl+zKhzUYClTnpBIsmlP15U5bM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAmFFK8+z9lZRNTSBGiX09JxVGm/TgOLmdQVXXxcwawabdPGpV
	12pW1AB14zvRVwFBOLNh0a33lKg9VwV8Nyhqt2xRgmPaq7e8Oh5FtLMCP+KWnAqOwIMI1SS7L0e
	omjBhey3xAjVTTXDmDO3dG+SYVZtRaUokuRHJ0M9uCK+n/zywFGCrvu4ks0ZKfbNzTUMDQx9hBo
	R3thgYEjtv9AF6FuqZYaiep/voX/AhEdpZXTyEcBNchEyP7HNAF6s1tzTQgCt+Z8BZ2Z3CG0js/
	dg/heprNf6Mgf1ygdWNsB4IPUub
X-Gm-Gg: AZFdTZeZnLTjAl1bdBUp4BXlHpuxImqf6cReghxibg89z13oqJA8r+SnKGriZOlt7QR
	pCPYLSvdtzTOy3nhKwMkUrJwFd65FIoqLkqPDpAleJvykOKbw3YJ2UYBI5bcBN9GA/c6ab199VD
	60lJOpUbEMfXPPQYVAN9gNiTjGkMITEUYKknZOE0/PGjgvZOhUn7Oxd1ijK73bTbbbGKqgmzehU
	CSAzk0Sohl6d/OaxDfYznMrXRdXog0HIh0y08oVzbilVDYDbFjfu1KDkWbLdz4atQosn2deHPCy
	1/x1hZ8Auf1mHd+lrfApcwlv5t+tzbfy87OeaxKNNUN3yg7uVQv0+uaSzLB14zF4lJx3QtzFiOC
	hNfN2+3GZSIhOwsjiBgyM2kgGSBw3eaUKvn9aSTGVPRIf3OFZAZmTkgbXx9Rt2vqhcdU7CBYDCT
	j80zh0uCPMKe8ITwmDPwH+EaX5KnxciEnmI8ahfLvlmH1Z
X-Received: by 2002:a17:90b:5688:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b5e061c059mr11640102a91.10.1796713235485;
        Mon, 07 Dec 2026 23:00:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bddce9asm1084631a91.7.2026.12.07.23.00.35
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:00:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dfb7ca12so81199836d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796713234; x=1797318034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RS0fIua8G7iim+dr3oqhqXfHXVxAMkXN+q06zWDGMoQ=;
        b=Ypc92SNpx1QQdQzJ/9GDhGF7+RoLr2v0aXxFGcrDuybLLyscBHGL9brJwPpZrRY1Mi
         +gde7uWqkPExpqvJDfzLAh305ZMpaTsCPMJ9Ym3eEqvt5tPnNraiG+8TOkUHgTpFyj98
         77P+pJck9NS5bPaN3PW3tAdNTvl3D7FDasxlQ=
X-Forwarded-Encrypted: i=1; AL+hErH6na7cq3oqwI7nf/7Zzg3ndbVP+QYtvB7sDs2OPa5Zc9lWSOAyaaFILsCqbi7JZubDL7O9FxeCQzZ+Fls=@vger.kernel.org
X-Received: by 2002:a05:6214:62f:b0:921:d8a4:6980 with SMTP id 6a1803df08f44-921e2472d45mr182279696d6.35.1796713234199;
        Mon, 07 Dec 2026 23:00:34 -0800 (PST)
X-Received: by 2002:a05:6214:62f:b0:921:d8a4:6980 with SMTP id 6a1803df08f44-921e2472d45mr182279256d6.35.1796713233546;
        Mon, 07 Dec 2026 23:00:33 -0800 (PST)
Received: from vmware (c-73-71-201-56.hsd1.ca.comcast.net. [73.71.201.56])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm108428446d6.6.2026.12.07.23.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:00:32 -0800 (PST)
From: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
To: gregkh@linuxfoundation.org,
	arnd@arndb.de
Cc: Cyprien Laplace <cyprien.laplace@broadcom.com>,
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>,
	Jerrin Shaji George <jerrin.shaji-george@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] vmw_balloon: Add arm64 support
Date: Tue,  8 Dec 2026 07:00:13 +0000
Message-ID: <20261208070013.24933-3-jerrin.shaji-george@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
References: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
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
through HVC #0x86, which the driver issues with vmware_x86_inl().

The balloon protocol works in 4 KiB pages: each batch entry is a
4 KiB-aligned address with status in the low 12 bits, and a batch
holds one 4 KiB page of entries. Depend on ARM64_4K_PAGES and say so
in the help text.

Return -ENODEV unless vmware_hypervisor_detected() reports a VMware
guest.

Based on the VMware Photon OS patches by Cyprien Laplace and
Keerthana K.

Link: https://github.com/vmware/photon/blob/5.0/SPECS/92/linux/aarch64/0005-vmw_balloon-add-arm64-support.patch
Link: https://github.com/vmware/photon/blob/5.0/SPECS/92/linux/aarch64/0003-arm64-VMware-hypervisor-detection.patch
Co-developed-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
---
 drivers/misc/Kconfig       |  6 +++-
 drivers/misc/vmw_balloon.c | 69 ++++++++++++++++++++++++++++++--------
 2 files changed, 60 insertions(+), 15 deletions(-)

diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index c40e89cc5724..5920a581fdbf 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -346,7 +346,8 @@ config DS1682
 
 config VMWARE_BALLOON
 	tristate "VMware Balloon Driver"
-	depends on VMWARE_VMCI && X86 && HYPERVISOR_GUEST
+	depends on VMWARE_VMCI
+	depends on (X86 && HYPERVISOR_GUEST) || (ARM64 && ARM64_4K_PAGES)
 	select BALLOON
 	help
 	  This is VMware physical memory management driver which acts
@@ -356,6 +357,9 @@ config VMWARE_BALLOON
 	  be allocated to other guests. The balloon can also be deflated
 	  to allow the guest to use more physical memory.
 
+	  The balloon protocol works in 4 KiB pages, so on arm64 the
+	  driver requires a 4 KiB kernel page size.
+
 	  If unsure, say N.
 
 	  To compile this driver as a module, choose M here: the
diff --git a/drivers/misc/vmw_balloon.c b/drivers/misc/vmw_balloon.c
index 3edb934dd7fd..2a2c1a94c35d 100644
--- a/drivers/misc/vmw_balloon.c
+++ b/drivers/misc/vmw_balloon.c
@@ -32,7 +32,12 @@
 #include <linux/balloon.h>
 #include <linux/vmw_vmci_defs.h>
 #include <linux/vmw_vmci_api.h>
+
+#ifdef CONFIG_X86
 #include <asm/hypervisor.h>
+#elif defined(CONFIG_ARM64)
+#include <asm/vmware.h>
+#endif
 
 MODULE_AUTHOR("VMware, Inc.");
 MODULE_DESCRIPTION("VMware Memory Control (Balloon) Driver");
@@ -447,26 +452,53 @@ static inline void vmballoon_stats_page_add(struct vmballoon *b,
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
+	struct vmware_x86_regs regs = {
+		.ax = VMW_BALLOON_HV_MAGIC,
+		.bx = arg1,
+		.cx = (u32)cmd,
+		.dx = VMW_BALLOON_HV_PORT,
+		.si = arg2,
+	};
+
+	vmware_x86_inl(&regs);
+
+	*caps = (u32)regs.cx;
+	/* bx carries the full target when 64-bit targets are negotiated. */
+	*result = regs.bx;
+	return regs.ax;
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
@@ -1809,6 +1841,15 @@ int vmballoon_migratepage(struct balloon_dev_info *b_dev_info,
 			  enum migrate_mode mode);
 #endif /* CONFIG_BALLOON_MIGRATION */
 
+static bool __init vmballoon_supported(void)
+{
+#ifdef CONFIG_X86
+	return hypervisor_is_type(X86_HYPER_VMWARE);
+#elif defined(CONFIG_ARM64)
+	return vmware_hypervisor_detected();
+#endif
+}
+
 static int __init vmballoon_init(void)
 {
 	int error;
@@ -1817,7 +1858,7 @@ static int __init vmballoon_init(void)
 	 * Check if we are running on VMware's hypervisor and bail out
 	 * if we are not.
 	 */
-	if (x86_hyper_type != X86_HYPER_VMWARE)
+	if (!vmballoon_supported())
 		return -ENODEV;
 
 	INIT_DELAYED_WORK(&balloon.dwork, vmballoon_work);
-- 
2.52.0

