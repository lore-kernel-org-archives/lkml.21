Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698217;
	b=5GPXBSq40bNDmav2b2BNRKXxR5QUf8ivt/DApt96zvrlRGqWvagK68RLeckBAODuJ53P
	 e8r7HcCSpBhTTCdMH5eGcsKw22eoZ0ZOthzYjB1v61xFXgxEwrnQLxvelbOVTDE/OLFMX
	 Nn/7UIGe2efN+qFfTBnLHLRtlnDsOWeanca21+gOTTCM24+2CYBlpnT5CTZYnkKcYWW6z
	 EiQeGxolI3gFF+0pNnpHIrU39wzaF/aOa5oFBzNgTNQB4AGM9Eu8sVDOkgLdXIFc+MTkr
	 GN2DSPnUoyn/pd+1nlIPjgCQszQn6GXAlsFYEOKc0YIEDN7V1/gHokKo4WBklbTpruA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rsgagqZ48Fp56btvuhIXw4Jxwlw6ssXYkTMNzBv7coA=;
	b=2xmwyza65/JXR4UT+QCYJIeH9VdHwA8pvDsbvEwD/N+zWy5HoTDzD923Rzqruju+//4w
	 BH6Cyi6bxLHWPcqrOIdhsRDrVTS3jzR1cWiI9Nr6VeuveNCAc30NnHX1uEC/4uUQBNpII
	 XJPErVV3u3Z19JO6u4q13bHMaXyxVLsR4TzMIznX2V7SFHikzsZxlr8oJTN2RcTjICqBv
	 IYdH0tRB5j2X97i7w0RnFq/rr5LY21nVAYe0jxqgyBhXqWcdOSGAx9q9xtSX3ZQNJ0FeR
	 QjhL6+aYWNhhdkp7wnyqldbYZj99z0dJKVTV7hqDgGZvhe8Sm4e8WaOL/ls4oZ2DwfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w501qXiw;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12773606A6A9
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12773606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w501qXiw
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b497279c25so1652830a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698216; x=1797303016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rsgagqZ48Fp56btvuhIXw4Jxwlw6ssXYkTMNzBv7coA=;
        b=w501qXiwlnFpO8OHCvjsAJbBMkbH9Tj8h7v9eUpD6lcMyQaGuoFUqrEyFJ7VrtqnYS
         vfuXiFeLLh+Gno9TeeoljBbFtg/cCIJKGk4rgYAZ5kRvK+dOiBl76cyTvx3HFLkCxqWT
         Izfsw3mwSoMc8cnEl7E4ue82UcI/GxPjRE9GN9ImzAFDmFhxjN+Uenw3ikH6EuqwxKZo
         v/WFeNn8oGY9+V3/sSyQsQoEEAvU9WsKTLBWi8lxaBzV768Pf3iWL4XBK1jeTDM+9nP4
         4rGuG1wynACWF4zpfDLv3dZOO1s4GKi2+Bcd7x62elII7Ut6Pyk5EBOh+sbhOWuRHoG+
         6BfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698216; x=1797303016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rsgagqZ48Fp56btvuhIXw4Jxwlw6ssXYkTMNzBv7coA=;
        b=Y2jwhy06zes8Vd0AnP5TRCC2T5MmXhYU4yduSBzzZf9ozqDZkj/kKsktDEOvCb5fN9
         utaAasRCMRfyUjDerr1aeCBd3CkAEQSHQ4SsXldXB3nC6oOrOk3S85rNGDB7wn3qqyX9
         fkLwhsaASCt+Yn7KfdM9U3jinakVLX+MyShCagAwkHaZlv+8bs9RdjL7iCc/DY1HcNE+
         YZO5K3YVbmXsytGcPkfPawRsFfjzhcktXTkS2fsrUG6DyopR4BH1rVbIyKe5aDXq2852
         T2lxbZslyVl8gpKz8kX44znQUMARe/DIZORW04OSa4Ax+DcTvmsBomEgQWmwrO5OtNd9
         kOSw==
X-Forwarded-Encrypted: i=1; AL+hErGF33kx/LtwubiEYEawjfrzEXxODgbppDNkOJiDbIpEcotkXd1AguVPAX2mC5L4AlU95VOjuWTVD/l4g2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFV3Mdth1t8bjjBLz1d50a4okVsV+6IQoAlk4BigEHM5Jw6qDm2
	S2/jEzF0lZZMfGIJFHd+aAl81OnR6ERqgWdRcIZ9gjKvStznZOcK6okb
X-Gm-Gg: AZFdTZev8AX7xp5J0EcpjeCq2VSTZahn10DqxM1iCzYjcBkCXatPdASkONVwd9Sil5P
	IhZ/h3FVnHNig7R2eQxOhgvNjKvfS9JryQ+IqNioepF2FlSonDI0JnKL49ysvTnKHr/9AN1FEMM
	c1BvpVAI5ObRU+r3Mg2/bK4oRZ/IygAkHQyWJt+6DxXxk31NkeWmpavhQbadm0qv6+cOfGeaSHx
	fwHkdpjZQuMaFOss5Vj3JdJydYIGvsxwb7dQF4GmTwPErQF2LiSYMgYs+SaMky553qhQAtBSoly
	GW8Umk5U5UuzrK//AG7r2lnbY4Rn6tDs57jK4Fzh2CmhMf7ifdO15N8VU4shmRAhLzOjhB8aWcK
	C+XmIKv/GTL2g39T6gNa9l7nBlAiOa5wa8ksDyXHZ6y99gnNa6xu29L+aRo1/roJRmm9rbpvL5h
	bupg6P6m64RsPBIvfLpsNMrk/2JP+6mnKk67m20rUpZU22GtL4hAhNjadXdkacJ9PKFsJRSdtqn
	gA7lLSM49Urt/wpmvzFY2OmZq5tuDFr4sISSwUMMNZpzaAHN5AUI+K/lWJeaHMSMHyDUH2xYrG8
	ALHzFZpWDutu/+ZW1HEXdjFIWTRrPFamoCBiOo4qjGU=
X-Received: by 2002:a17:90b:1a84:b0:3aa:6b5d:a00a with SMTP id 98e67ed59e1d1-3b5e069989bmr12086305a91.53.1796698216372;
        Mon, 07 Dec 2026 18:50:16 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:15 -0800 (PST)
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
Subject: [PATCH v11 2/8] crash_core: fold duplicated memblock arch hooks into the weak default
Date: Tue,  8 Dec 2026 10:49:26 +0800
Message-ID: <20261208024932.2843062-3-chenwandun1@gmail.com>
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

arm64, loongarch and riscv open-code the same memblock walk in
arch_get_system_nr_ranges() and arch_crash_populate_cmem(). Move it into
the __weak defaults in kernel/crash_core.c and delete the arch copies.

x86 is not affected as it overrides both hooks with its own
resource-tree based implementation. nr_ranges is unchanged on loongarch
too: its copy started from 2 without crashk_cma_cnt, and crashk_cma_cnt
is always 0 there since loongarch has no crashkernel CMA reservation.

No functional change.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/arm64/kernel/machine_kexec_file.c     | 29 ----------------------
 arch/loongarch/kernel/machine_kexec_file.c | 27 --------------------
 arch/riscv/kernel/machine_kexec_file.c     | 26 -------------------
 kernel/crash_core.c                        | 27 ++++++++++++++++++++
 4 files changed, 27 insertions(+), 82 deletions(-)

diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
index 14f453dd0946..18695f01043c 100644
--- a/arch/arm64/kernel/machine_kexec_file.c
+++ b/arch/arm64/kernel/machine_kexec_file.c
@@ -14,7 +14,6 @@
 #include <linux/kernel.h>
 #include <linux/kexec.h>
 #include <linux/libfdt.h>
-#include <linux/memblock.h>
 #include <linux/of.h>
 #include <linux/of_fdt.h>
 #include <linux/slab.h>
@@ -39,34 +38,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
 	return kexec_image_post_load_cleanup_default(image);
 }
 
-#ifdef CONFIG_CRASH_DUMP
-unsigned int arch_get_system_nr_ranges(void)
-{
-	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* for exclusion of crashkernel region */
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end)
-		nr_ranges++;
-
-	return nr_ranges;
-}
-
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
-		cmem->nr_ranges++;
-	}
-
-	return 0;
-}
-#endif
-
 /*
  * Tries to add the initrd and DTB to the image. If it is not possible to find
  * valid locations, this function will undo changes to the image and return non
diff --git a/arch/loongarch/kernel/machine_kexec_file.c b/arch/loongarch/kernel/machine_kexec_file.c
index 0fe60907b97f..bef459287683 100644
--- a/arch/loongarch/kernel/machine_kexec_file.c
+++ b/arch/loongarch/kernel/machine_kexec_file.c
@@ -13,7 +13,6 @@
 #include <linux/ioport.h>
 #include <linux/kernel.h>
 #include <linux/kexec.h>
-#include <linux/memblock.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/types.h>
@@ -56,32 +55,6 @@ static void cmdline_add_initrd(struct kimage *image, unsigned long *cmdline_tmpl
 }
 
 #ifdef CONFIG_CRASH_DUMP
-unsigned int arch_get_system_nr_ranges(void)
-{
-	int nr_ranges = 2; /* for exclusion of crashkernel region */
-	phys_addr_t start, end;
-	uint64_t i;
-
-	for_each_mem_range(i, &start, &end)
-		nr_ranges++;
-
-	return nr_ranges;
-}
-
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	phys_addr_t start, end;
-	uint64_t i;
-
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
-		cmem->nr_ranges++;
-	}
-
-	return 0;
-}
-
 /*
  * Add the "mem=size@start" command line parameter to command line, indicating the
  * memory region the new kernel can use to boot into.
diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/machine_kexec_file.c
index dad7f02365d3..fdc6695e8588 100644
--- a/arch/riscv/kernel/machine_kexec_file.c
+++ b/arch/riscv/kernel/machine_kexec_file.c
@@ -37,32 +37,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
 }
 
 #ifdef CONFIG_CRASH_DUMP
-unsigned int arch_get_system_nr_ranges(void)
-{
-	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* For exclusion of crashkernel region */
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end)
-		nr_ranges++;
-
-	return nr_ranges;
-}
-
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
-		cmem->nr_ranges++;
-	}
-
-	return 0;
-}
-
 static char *setup_kdump_cmdline(struct kimage *image, char *cmdline,
 				 unsigned long cmdline_len)
 {
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf899..faa0f22dbb41 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -281,8 +281,35 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 	return cmem;
 }
 
+#ifdef CONFIG_ARCH_KEEP_MEMBLOCK
+unsigned int __weak arch_get_system_nr_ranges(void)
+{
+	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
+	phys_addr_t start, end;
+	u64 i;
+
+	for_each_mem_range(i, &start, &end)
+		nr_ranges++;
+	return nr_ranges;
+}
+
+int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
+{
+	phys_addr_t start, end;
+	u64 i;
+
+	for_each_mem_range(i, &start, &end) {
+		cmem->ranges[cmem->nr_ranges].start = start;
+		cmem->ranges[cmem->nr_ranges].end = end - 1;
+		cmem->nr_ranges++;
+	}
+	return 0;
+}
+#else
 unsigned int __weak arch_get_system_nr_ranges(void) { return 0; }
 int __weak arch_crash_populate_cmem(struct crash_mem *cmem) { return -1; }
+#endif
+
 int __weak arch_crash_exclude_ranges(struct crash_mem *cmem) { return 0; }
 
 int __weak arch_crash_exclude_mem_range(struct crash_mem **mem,
-- 
2.43.0

