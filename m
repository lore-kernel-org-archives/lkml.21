Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698230;
	b=ZEsVp5H2gEYCfVatjMB3rkx9fFJbNworAdE0hxfwRsqt6DdbSQPWhiRzFw62JVinEim4
	 Jifw5tb5X1OCpyHJeDt4wKjqpNGtbPmFXEilv5Ewr210xDGGaymLenxNVqTcaPQPTGEw3
	 ZO8F7iVNSd3PxJLOhuHWfWuYVAJdVzyU0Ptl/5oLX4Spvu20fdmsnKAy9V96GOhtCC5OA
	 CZr3JqWN3rJaEfQwRBD813CtZ2aRRcvptNpt7jg87CNyoYxYbZC6wtxaukEBwBzUG4QGQ
	 Wz7gpLut2qPqtbovpLeS2P9TOi+hKIuiaOTEc0BOddKKYQHy+31NMD+sbxNFAGdIv4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m/W+fMcP6T4xFC8T1bwtRqfnvX7rUXHgJjVzS6qC9SE=;
	b=u2qf5AVQ3osP4hzLHWJ7FPWAXOU0LCVxWa0xwb3NythL37s5gBiLe0WImesirj3DpyoR
	 K7xUBEuu+VMRG14Syz2WcBPI1xoTqwjaD6qUpoPE/UdOW6g+RjEkP/I+mOahjDBZ3Lvw6
	 BUcOklZITJ9vh0E1hs60jSkppKVsNcvimSU967yM7FUtZz5S1N6X6yRS6xNCneiQN5/VE
	 9GpnFN7YGSjS1vvgbVxHywc1Qjqegw6kSV4L82a0sqp3/OazdiOAI1LLNB6XOZXP9cF0v
	 8JxHDDYW6a/2hC2tYK7YdZOY2PD3v8PcGF+17EcMOVcrdWvtGvZuABnfZ5jmn4bpsqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIQ8YmKo;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB19606A6AB
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAB19606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIQ8YmKo
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so77025a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698229; x=1797303029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m/W+fMcP6T4xFC8T1bwtRqfnvX7rUXHgJjVzS6qC9SE=;
        b=RIQ8YmKo9HBoCAbt1hAS43V1D3jR0eZC4KxI6cozQWEBOO4X8ACrOVbNnVs8M3dh8R
         NIVlIb8eV+CsciYYN1mAnvWMCe1kHULQRA2awWnncB5dGXkCaXNLcz0ng+j0yJyjLtiW
         tqn3NDjwQUpTfzpKFQMC5LpYDWAAfbrqAqiPaqzs9yyXJcYtnZ0oEcUidhTq6KjK47QN
         kUCli1qYG8a0F1Inw95Jcr7YNfInpsBJIqhst4u+rI9Nc+WuY6MQKBHd0vfZQzYa0aLu
         sYWZQXQikkWIP4xLXcV50UTBKHnvv1zdJrd/nuAAQw8RFKsODxvQA9DKANtFQzxKMlA+
         PDkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698229; x=1797303029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m/W+fMcP6T4xFC8T1bwtRqfnvX7rUXHgJjVzS6qC9SE=;
        b=nyDCS1ZcUHXX/gYK8VT1j4jQbGv4/xJI/5s05O55gX7zY14UOJKSUWXnm9NyJ8PSMQ
         mMB9JaNF5H8rWEsoEP3nvLXnGWo/iI5onWyD+aArhu+mwRh2oF1dIImbI2298l9PW1U4
         of94FQ8ifnLwUrIUFxlgxErJ5YldhG3m1amK3RYdGX0iIfK/CjA2Ed8LToOLWSjlnCHq
         KjxiEYYA6YADyEnc3w/ncMo9UJtKcRO6gWPeNmTu5XbIZ7O5XveyEDRHJOvdf+ZDqgc2
         urrMuNioK/9jBAo4goCWfB3wnQT8BsUjQpPqCJDzlGGrOWTEeLRezJ+gIpyAPGe3cm/Y
         yN7g==
X-Forwarded-Encrypted: i=1; AL+hErEkseg5FLIJhwUZ9G7jkCDWGe9qj7EOJ0kd7hc4JWov9m/a9npMXXQhXB1jr2X/6zDEy176KMX2g+0ZekM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG9uCfaYLIMNCt/feGcmYyvungD1gYMwX4A6n5UHQm0Ulp1LjR
	QH6IP2ZJHauE8c7iCdLB0vbea3mRhpol8cw2hSqWXi2lfOGG+mNQgPws
X-Gm-Gg: AZFdTZfF8XikHGmD89TZq/VRSzW7X877B7AKA7ZQyo4/GU6Xem4vpPaoIBbZcxmVllR
	moYUkTVqgoktxyJqYM5rHQxkL43rUCVgkeob0chqYsjV+fJgtXbHNDqxRw3k7XvFIE5u0MIfdTB
	9sbMKF6xPJ5pp8JOXWoWQjaDyMAWOp4uvFr6nVy5iYu4tAbgKaqGeRQGBNeFjpBjq9B1AUyzeoJ
	TuwS8JcJTLiKe0CXZeoPF4TyBTwJhzxJp/DE6MhAFpW5WBLGTM++rnGsYkeqruiXs9XCE1ZN1eV
	qYf7YzJixWnzAcOHBbCQd6B4CRNzEW2rEsmG5hcLeKvteXXdZLmkRdkOO+ioBDqK5JldZBrh1Tu
	iSL++PFJgMLeMF60OHkPA/30w7YtIfyJf6G1WoImS9qzd1kcQXJvZwvPn+eO0OuZ45grqdnk5so
	WY0kC2LaOLBTDEBQfk4m0WY8U5BdR53pfDHYmstbnejvcmObJkyolyjhtQocO2A2IvcUG+sYXTn
	0r3EgjzJferhbkly3RR7sahQzTxC4iuz4C194DHCQbqZiSE3tb7VTbN/vqnPzOyr2JPueGR/zGF
	VvQUTnSJEcbcU+445RbW+I9Nii/mA2n/hpb/BqYLeg==
X-Received: by 2002:a17:90b:57eb:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b5e056759amr10729177a91.7.1796698229283;
        Mon, 07 Dec 2026 18:50:29 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:28 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 3/8] crash_core: serialize crash header preparation against hotplug
Date: Tue,  8 Dec 2026 10:49:27 +0800
Message-ID: <20261208024932.2843062-4-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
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

From: Wandun Chen <chenwandun@lixiang.com>

crash_prepare_headers() counts memory ranges before populating the
allocated crash_mem array. The weak implementation used by ARM64,
RISC-V and LoongArch walks memblock.memory, while x86 performs the
same two-pass operation over system RAM resources. Concurrent memory
hotplug can change range source between the two walks and make the
populate pass overflow cmem->ranges.

Take device_hotplug_lock when preparing crash headers during
kexec_file_load(). The x86/riscv memory hotplug path already takes
device_hotplug_lock, so call __crash_prepare_headers() directly
to avoid recursive locking.

Sashiko reported this issue in [1].

Fixes: 3751e728cef2 ("arm64: kexec_file: add crash dump support")
Fixes: 1bcca8620a91 ("LoongArch: Add crash dump support for kexec_file")
Fixes: 8acea455fafa ("RISC-V: Support for kexec_file on panic")
Fixes: dd5f726076cc ("kexec: support for kexec on panic using new system call")
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Link: https://sashiko.dev/#/message/20260806101002.1F84E1F000E9@smtp.kernel.org [1]
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/riscv/kernel/crash.c  |  2 +-
 arch/x86/kernel/crash.c    |  2 +-
 include/linux/crash_core.h |  2 ++
 kernel/crash_core.c        | 17 +++++++++++++++--
 4 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/kernel/crash.c b/arch/riscv/kernel/crash.c
index fe5a4b306aae..ac8df2edf2a7 100644
--- a/arch/riscv/kernel/crash.c
+++ b/arch/riscv/kernel/crash.c
@@ -70,7 +70,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 	 * Create the new elfcorehdr reflecting the changes to CPU and/or
 	 * memory resources.
 	 */
-	if (crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
+	if (__crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
 		pr_err("unable to create new elfcorehdr");
 		goto out;
 	}
diff --git a/arch/x86/kernel/crash.c b/arch/x86/kernel/crash.c
index e6f23933a6df..bef008a0cb22 100644
--- a/arch/x86/kernel/crash.c
+++ b/arch/x86/kernel/crash.c
@@ -465,7 +465,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 	 * Create the new elfcorehdr reflecting the changes to CPU and/or
 	 * memory resources.
 	 */
-	if (crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
+	if (__crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
 		pr_err("unable to create new elfcorehdr");
 		goto out;
 	}
diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
index bc087124cd78..28e7a81cf263 100644
--- a/include/linux/crash_core.h
+++ b/include/linux/crash_core.h
@@ -61,6 +61,8 @@ extern int crash_prepare_elf64_headers(struct crash_mem *mem, int need_kernel_ma
 				       void **addr, unsigned long *sz);
 extern int crash_prepare_headers(int need_kernel_map, void **addr,
 				 unsigned long *sz, unsigned long *nr_mem_ranges);
+int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
+			    unsigned long *nr_mem_ranges);
 extern int crash_exclude_core_ranges(struct crash_mem **cmem);
 
 struct kimage;
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index faa0f22dbb41..43c0bb0ddc8f 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -15,6 +15,7 @@
 #include <linux/memory.h>
 #include <linux/mm.h>
 #include <linux/cpuhotplug.h>
+#include <linux/device.h>
 #include <linux/memblock.h>
 #include <linux/kmemleak.h>
 #include <linux/crash_core.h>
@@ -344,8 +345,8 @@ int crash_exclude_core_ranges(struct crash_mem **cmem)
 	return 0;
 }
 
-int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
-			  unsigned long *nr_mem_ranges)
+int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
+			    unsigned long *nr_mem_ranges)
 {
 	unsigned int max_nr_ranges;
 	struct crash_mem *cmem;
@@ -382,6 +383,18 @@ int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
 	return ret;
 }
 
+int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
+			  unsigned long *nr_mem_ranges)
+{
+	int ret;
+
+	lock_device_hotplug();
+	ret = __crash_prepare_headers(need_kernel_map, addr, sz, nr_mem_ranges);
+	unlock_device_hotplug();
+
+	return ret;
+}
+
 /**
  * crash_exclude_mem_range - exclude a mem range for existing ranges
  * @mem: mem->range contains an array of ranges sorted in ascending order
-- 
2.43.0

