Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798830753;
	b=dm59GNynFzvJqDvPFafmQrlw7tdKRPIGulLPt+gwT1BW6vn0oomJdVwuW1YsITj+p1bf
	 uVoEWn+YvhBSy6ltRGNZ1YY0Q7ygOPIE9CGUURBAb6m0USK4OHM8COn2bI1dzBZ+JczoO
	 KzaUz7rtL4KSE1Jic1L8ei2fD2XFtOj4ufG78dEh1lBq53qdEYfVq3XHjX/17ubMRoEeF
	 LvpT6g7objF/wDKAF5ih9tkxCyi8Sr0fTO3UAqHfQCZfb1ik6RM6I7UTSiOsFbzhGJ0Q1
	 oAYcwYYGBJX18yYnUZFUHdE6pl+MrT7Alc7rx+DE/KdIJdaACY75UktFIeod/UiPUTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830753;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F8jXTRxUmvplRIOryMt2NrjGmk7JOXIBQMhLyi1YAB0=;
	b=yZWQlnWr/zqo/sPA43MBZRMod6Zu4h0vvo+aDgjeZKTMh2VnUXJC3rIrKRX7xcTEaeVG
	 d5pXcvehVdURXZ1a3erLwzXv/JbIQQmQQiBp35rjsfTuHrNb+xxaIW9ixk8Nuj2qiKTw3
	 WUnJKhMfMYnhC+aRS5GBnLAFPu6GBi9/XapyY9r9scsUNvUbdCxCNmMxe7n5UAC95inGY
	 kMXJLgNH59ENMLKUoQRuIiufqpEuK4MiVymKmELKP6RyFHnMuX77l21C0sP8yOhzCYq9E
	 Bz0nU16xRC1xlDyFRMiKMUI0sreNaIV0f+kz4QNBA2/eHycQjxcTlaB+UoAcjBrbq/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nl9qItCu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B5C606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 19:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nl9qItCu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798830752;
	b=WTbaOAFlJ1gAqctFORpUVd9zZE3FcKUFM7yD9DWiBYTJf09tmQ3hl7H6yGmKXekqVNCh
	 0QUtqqf7/7OL/XBrJCzI2QvxTP5RZKT+iOgVpYdxmoUsh05RCJ93l28c27tGIbn1wzP8g
	 h/5ztDVQ5/YrFO5NZML5GNYj7mzJbwquxM26BLUhCPcmELYsDRKS5FHQVEiv+9BECSUg7
	 XzeQvwpre28OaGw2BWSy8E42cWFa9eBFZFPsl1nnLYcf7tSvdKeTKa+CVeTv5BIKaW9VM
	 NEVp+bz1Zzs0T0W6KuNY0t8fCVNNsJQuPqE02ohAAIzTVsb+amYCdc6h/Wd7yt7nI+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798830752;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F8jXTRxUmvplRIOryMt2NrjGmk7JOXIBQMhLyi1YAB0=;
	b=KTzKMHuUTvvTPPcyqk5xJ+9s/fbhICJAeR3K+prznvyq0toACBIABeOJXviQcMPRcRjQ
	 +Bk3L1wgdYpHf9Sb3JX6oDl3CL98GPZt+VhZ5awntG5Fkk+Z3ftgYc9YGLJObJK+8uqjK
	 +CjTgMFVbEa5GLk6PpsQ1FJGDgg2ZEHkuJAXuAcaA7kmRrjCAl8hLmjPv8tga6QeVJHIR
	 jopaMLY+apeSpaTvQ5mEvzOkZlhzDzNPPN21Lvawnt6w+7UxQZn+JQo8RydrAUrpkSZhV
	 K7O6JIiVJRqCPUaxM6akYe2D4sjU73wV8fRLZv3yib4QJai1i+hwnaxaIwx5NMmMJdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 22EE21F000C4;
	Fri,  1 Jan 2027 19:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798830752;
	bh=F8jXTRxUmvplRIOryMt2NrjGmk7JOXIBQMhLyi1YAB0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nl9qItCuby4rnDGiDNlDh+M6CpdeCI4F92X2sfi6VvVuqasPh+uKNM5ZsYVfPN4iC
	 /W/+1NnFhKi9fCSovrnXxb0gK1TB9/97Pw7OAHUdkptWapphmbOqa1mhN/M3vPcBeu
	 fX2ZE1q3MHE7BSPoSD5nYatxX5HFS+iv2LM3YKldZAO/7ww4yhd3CViVhDUVX/qHud
	 FrzChW3AEGT+ChfthGH7UeabO/NZmuOVom39Ur/LhywjPe4k/MqFsFYOn+kd58Fmhl
	 IC+tK9ZiCvnthDSHFOfKEpPt17B4ALI75ldKI+ijcygUYh3cZALKIVvzDs8XmVCPRv
	 hMQy9cDnvpqmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6AAE15518E;
	Fri,  1 Jan 2027 19:12:31 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Sat, 02 Jan 2027 03:12:30 +0800
Subject: [PATCH v2] riscv: cpufeature: Disable Ssqosid when srmcfg is not
 accessible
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
Message-Id: <20270102-riscv-ssqosid-probe-v2-1-81cede590a87@iscas.ac.cn>
X-B4-Tracking: v=1; b=H4sIAJ36N2sC/32NQQ6DMAwEv4J8rhFOFQQ99R8VhxBM8YXQGEWtU
 P7elAf0OKvd2QOUo7DCrTogchKVsBYwlwr84tYno0yFwTSmJXMljKI+oeorqEy4xTAy2nH0nZl
 bS2yhLLfIs7xP62MovIjuIX7Ok0S/9L8vERI2E7dEXd9bZ+6l5LR2vvYrDDnnL9I7c/y4AAAA
X-Change-ID: 20261231-riscv-ssqosid-probe-5bbc82f651e5
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Drew Fustini <fustini@kernel.org>, 
 =?utf-8?q?Kornel_Dul=C4=99ba?= <mindal@semihalf.com>
Cc: Han Gao <rabenda.cn@gmail.com>, linux-riscv@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798830750; l=3695;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=8Kq7aXpJLVOAuHjTY2t/evUlfvbdK6lcrYn5sg9LIVQ=;
 b=zmDK3qsvXQkATMe05reKny/FrDHtCmE3Vw+uBbd2Qm/9KrzTp5f/reKVNVlFJ79eUCWEKVLTx
 a7yF2eC0ooWCeMLWyGt+Pv/UrfaRmLiThizCJ3zxPuTHhVQAZ9pO6od
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

If the firmware lists Ssqosid but S-mode cannot access srmcfg, the first
context switch panics:

  Oops - illegal instruction [#1]
  epc : __schedule+0x680/0x10a8
  badaddr: 0000000018169073 cause: 0000000000000002

Probe srmcfg on the boot hart and disable Ssqosid if the access traps.
The probe relies on exception fixups, so make RISCV_ISA_SSQOSID depend
on MMU.

Fixes: 326ba66db949 ("riscv: Add support for srmcfg CSR from Ssqosid extension")
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
Tested on Lanxin LX500, and in QEMU with ssqosid added to riscv,isa-extensions.
---
Changes in v2:
- Make RISCV_ISA_SSQOSID depend on MMU and only probe when it is enabled,
  fixes the !MMU build (kernel test robot)
- Link to v1: https://lore.kernel.org/r/20261231-riscv-ssqosid-probe-v1-1-0de6118995a2@iscas.ac.cn
---
 arch/riscv/Kconfig             |  2 +-
 arch/riscv/kernel/cpufeature.c | 27 ++++++++++++++++++++++++++-
 2 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff33166ce49de0b78e212315255757a77..cf6e39cd26898fd24e58daa40720aede274ecedc 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -592,7 +592,7 @@ config RISCV_ISA_SVNAPOT
 
 config RISCV_ISA_SSQOSID
 	bool "Ssqosid extension support for supervisor mode Quality of Service ID"
-	depends on 64BIT
+	depends on 64BIT && MMU
 	default n
 	help
 	  Adds support for the Ssqosid ISA extension (Supervisor-mode
diff --git a/arch/riscv/kernel/cpufeature.c b/arch/riscv/kernel/cpufeature.c
index 42abd59c2cca5e49209949fe8108c61636a0bc64..33018a11a39f37479f66222547123553fe8909b4 100644
--- a/arch/riscv/kernel/cpufeature.c
+++ b/arch/riscv/kernel/cpufeature.c
@@ -17,6 +17,7 @@
 #include <linux/of.h>
 #include <asm/acpi.h>
 #include <asm/alternative.h>
+#include <asm/asm-extable.h>
 #include <asm/bugs.h>
 #include <asm/cacheflush.h>
 #include <asm/cpufeature.h>
@@ -384,6 +385,30 @@ static int riscv_ext_ssccfg_validate(const struct riscv_isa_ext_data *data,
 	return -EPROBE_DEFER;
 }
 
+#ifdef CONFIG_RISCV_ISA_SSQOSID
+static int riscv_ext_ssqosid_validate(const struct riscv_isa_ext_data *data,
+				      const unsigned long *isa_bitmap)
+{
+	/* Firmware may list Ssqosid without setting mstateen0.SRMCFG */
+	asm goto("1:	csrr	t0, " __stringify(CSR_SRMCFG) "\n"
+		 "2:	csrw	" __stringify(CSR_SRMCFG) ", t0\n"
+		 _ASM_EXTABLE(1b, %l[fault])
+		 _ASM_EXTABLE(2b, %l[fault])
+		 : : : "t0" : fault);
+
+	return 0;
+fault:
+	pr_warn_once("Ssqosid detected in ISA string, disabling as srmcfg is not accessible\n");
+	return -EINVAL;
+}
+#else
+static int riscv_ext_ssqosid_validate(const struct riscv_isa_ext_data *data,
+				      const unsigned long *isa_bitmap)
+{
+	return 0;
+}
+#endif
+
 static const unsigned int riscv_zk_sub_exts[] = {
 	RISCV_ISA_EXT_ZBKB,
 	RISCV_ISA_EXT_ZBKC,
@@ -689,7 +714,7 @@ const struct riscv_isa_ext_data riscv_isa_ext[] = {
 	__RISCV_ISA_EXT_DATA(sscofpmf, RISCV_ISA_EXT_SSCOFPMF),
 	__RISCV_ISA_EXT_DATA(sscsrind, RISCV_ISA_EXT_SSCSRIND),
 	__RISCV_ISA_EXT_SUPERSET(ssnpm, RISCV_ISA_EXT_SSNPM, riscv_xlinuxenvcfg_exts),
-	__RISCV_ISA_EXT_DATA(ssqosid, RISCV_ISA_EXT_SSQOSID),
+	__RISCV_ISA_EXT_DATA_VALIDATE(ssqosid, RISCV_ISA_EXT_SSQOSID, riscv_ext_ssqosid_validate),
 	__RISCV_ISA_EXT_DATA(sstc, RISCV_ISA_EXT_SSTC),
 	__RISCV_ISA_EXT_DATA(svade, RISCV_ISA_EXT_SVADE),
 	__RISCV_ISA_EXT_DATA_VALIDATE(svadu, RISCV_ISA_EXT_SVADU, riscv_ext_svadu_validate),

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-riscv-ssqosid-probe-5bbc82f651e5

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>


