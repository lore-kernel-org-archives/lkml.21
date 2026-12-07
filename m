Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657780;
	b=IwPDmuUN8buOiroJnfi/UO4KzUj+HWQo88wrUzf9DgIcB0/9d+CHkTI8rN1tj/oNK7xV
	 5xvu5NZb9AqgM5ZqvYLBP4gQ7zoARmX4AOS/UcCWltmfpJ8DX4nXUAHKS4qoqmRQVizRa
	 jlY+zgJhmUWgL/TX8240TDTS5oHhg4PzHxwB3/hk2y4fiY2Elwh3Eo6HcTzg2nqS6G4k2
	 YJ/OL7m9k1iZEN7BpYUDl+einSFqRftTiZSVgPTK2hdbgrdyi1sgoabADVWx6cFxFliVz
	 QBVUHc5j0RuJOEKAPIlpCfgWT3i9+KEA3xowwrjcJRc2htaAoyTapoiLZ6FEPVSf3lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=HXKWbcGW8cxu7jobE+T0ASMHgmVkWazgM30QPox+OQk=;
	b=cK16qGGnd7dAcx5WvxTLQAa/mKpIU2k+tRuJEgdqYsNC9IASz+2WL13T1qyfKDW2WfwP
	 FfnWSoa3lQuOdpNoTRDFbvhUWiwGIkjDn0TAH0WmAAg2NmCXwylbiVHBMGwUQyqJNn3Yl
	 +NfQDMJzxLU8Hj5VIbPDuA2hImaPvTSVAp18tMwciSxCmr/q7E1rCa1h80I8xRsQ76c72
	 OJJbRWkJKmb3uhUbZFt2VsK8yyhweUflnq6U13ZRtyDCNwCBJt/6ecOBuT7SoT5C/fnJo
	 ATeWtOZJW2dllcuAaooRZtHisEb1bQM5sqNZjGQSaTjMomgPh6O8alwTlwj8zSV4e0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=kk0yS9Vw;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31CC606A68B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31CC606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=kk0yS9Vw
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so27502345e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796657777; x=1797262577; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXKWbcGW8cxu7jobE+T0ASMHgmVkWazgM30QPox+OQk=;
        b=kk0yS9VwfaZNva7sENeiUiQRZ4e60YPt4y1phtpcBLsEfg95lP4fp2jdbAVU/mJyE7
         91/I58sRx7K9lRDiyLRyYWZ6ijuHN8P7c2DiUSz03DfMEF0L1/HmAQvlZlKnFrYoXXR5
         THFphzQ+1ssKr4HIZlWNjfCP5gXxWi+xB/4N2AnUMk8XmemlTXPtbhZenGYUbpvYpDAd
         B97Q3k0dEksjM1ihNFkAtvDyc6qUfGGDH85Z7Eya44PJAz9dmFaJs13vx8u9UNg6/OKk
         lWszoynQdClETZc0aucm8ntJL2iFUFxbANWIBAthP6DchSl7hT3+RD1oYKTh2AYLrwGx
         KMmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657777; x=1797262577;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXKWbcGW8cxu7jobE+T0ASMHgmVkWazgM30QPox+OQk=;
        b=VOcYQcdObTSUvDZFYa92kTpypUMVaeTqMr1+eNRLzvfv+3kvTWaLJ7UDnAECDN28fI
         LQtR9ku1q7j/T/LCLcN1zTemxd80ny77FC7RUKnvh+Au3ZKGSUf5pYxQU7zjP7sia3Uu
         FdllPcuCffwS93DIed7StCCKlYDPXRU/zzIHgcUzMoBxO2044FXEW6oWfGfpsdYJPKny
         ZG8IzuZJCernpQqJrUPAYpJo//FTo30KcgvmiNfYtJQusOzgfK9QI+i6k0Shgus1tR6q
         tmDBApSG5x1IY8Zn5tNHSYBPFUI2eMQfdXfjtVQqhZnuRxGhcOoiODg+WixamafXiH94
         +Pkg==
X-Forwarded-Encrypted: i=1; AL+hErEAmWE7c5Ff6Pb+n5KX9YxOwbtMXCjw/sj9Lcdmf/kZIUySrHX6weZ8n7myqhEdxzv//WEo5TVF0Te1RXM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YB69BmOP4PXGp7KxmYHlZ4BljJWRcS9Hdc27s5yfJtD6dBZ7w
	1EInxmCT28hbiMlYFLCH1hlotqTWslV1UQt3bJwhqnJq3ey4JVEwBK0YeqZroSNXn7Q=
X-Gm-Gg: AZFdTZcRNeFd29E/UMKNjDyqSxHYwLtw+4d8DeSek7feWaTQZmnxZAsYq9Axeokcrv1
	TZ+75C/e5k0bCMOBnzWokzqS9jk9yA7gWRSA64ig6gv5PELmyytst50wTvFd00P29KZMEAHQVNG
	zVkQ41VJPvSpLa3YtVhBCOU7fV6AUHwQld5FNFXGWRCcXbcgq+V/Inka64qCbVlcUdGe92kNo/v
	Fyebq/Z2TX41FyxD9r+ODzRRV/SI2y6hArWiS6ipS0v11VBux9wq5MgDMAarlWzhQQsWyXwkBZ1
	qdBScwfudOWbwODO9WPSO9dX+xkGZRuY9L8Sn4rtr1+HUZYsywqY55/s7VhLLUk9LOXAfTM545f
	HDtsZWCsQNdD4invstafJJYIJYHTCPH7bAravBBEnhhZaML1A6ccrSg1LUiMirTS0pV7ST3FiZ8
	fnDWQ6krY76ujIBcREMZbt5YDmt2GcWpKP9O6xfhvLaRmj3pJJkqZ0LE5LFFFsSfo4kTxr+cmRB
	bOK3Zgboh6MD992zPOqXsRC+nTF3QpruCKCqrqYDKpDMENHWENRuHK3zN8ry7vKFZp2SK/671dy
	NBFKPJ71WYMGYM/TRuPPgcoHfU4zx54tSKIB2DtTdnn2ujH0F9BXUki4+gbatLEj4aCOPQCR4JW
	OJZ/w8Zjy
X-Received: by 2002:a05:600c:354f:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bbeb8cafc3mr235244135e9.12.1796657777112;
        Mon, 07 Dec 2026 07:36:17 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17ee1fbsm127814355e9.4.2026.12.07.07.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:16 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Date: Mon, 07 Dec 2026 17:35:52 +0200
Subject: [PATCH v2 2/2] kho: allow disabling KHO at runtime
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
In-Reply-To: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796657768; l=10732;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=LIj1UmW1BrmpS2toanAUlaApxoC9gffVxJ7jOpb2lDA=;
 b=bZO91i13bkO165s3uuV3OoVWXc7mDGoPYou0LZVut8CBUUM+zZ2qpivoPfPRkAbjhU2J20++e
 5ZJeJFaQ+CwDTcrkVp8i0HuR6zQynJyKLs3M0O/dOp9Tvqw8vMiM/O9
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=

From: Avi Kivity <avi@scylladb.com>

When KHO is enabled, its bootmem areas are released to the page allocator
as MIGRATE_CMA, so only movable allocations can use them. This shrinks the
memory available to unmovable kernel allocations, which hurts workloads
that mlock() most of memory, even when kexec handover is never used.

Add /sys/kernel/kho/enabled. Reading it reports whether KHO is enabled;
writing 0 disables KHO and converts the bootmem areas to MIGRATE_MOVABLE
with release_cma_pageblocks(). KHO cannot be enabled again afterwards,
since unmovable allocations may now land in the former bootmem areas.

Disabling is refused with -EBUSY while a kexec image is loaded, since its
segments may live in bootmem with checksum verification skipped, and when
live update is enabled, since it relies on KHO to carry its state. The
kexec lock is held while switching KHO off to serialize against
kexec_file_load(), which consults kho_is_enabled() when placing segments
and deciding whether to verify checksums. It is dropped before releasing
the bootmem areas, so crash kexec and crash hotplug updates are not
blocked by the scan.

Disabling is refused with -EOPNOTSUPP after a KHO boot: the bootmem
pageblocks are then made MIGRATE_CMA without being accounted in
zone->cma_pages, and early CMA areas managed by mm/cma.c may have been
placed inside bootmem, so they cannot be released blindly.

After disabling, kho_bootmem_cnt is cleared so the former bootmem areas
are no longer special-cased by kho_bootmem_overlap(), e.g. for hotplugged
memory or new preservations. Readers of kho_bootmem_cnt snapshot it with
READ_ONCE(). kho_enable is no longer __ro_after_init and is accessed with
READ_ONCE()/WRITE_ONCE().

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 Documentation/ABI/testing/sysfs-kernel-kho      |  13 +++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kexec_handover.c              | 144 +++++++++++++++++++++++-
 kernel/liveupdate/kexec_handover_debugfs.c      |   8 +-
 5 files changed, 162 insertions(+), 6 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
new file mode 100644
index 0000000000000..994333c284d76
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -0,0 +1,13 @@
+What:		/sys/kernel/kho/enabled
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	linux-mm@kvack.org
+Description:
+		Reads 1 if Kexec HandOver (KHO) is enabled, 0 otherwise.
+
+		Writing 0 disables KHO and returns its bootmem areas, which
+		are otherwise restricted to movable allocations, to general
+		use. This fails with -EBUSY while a kexec image is loaded or
+		live update is enabled, and with -EOPNOTSUPP if the kernel
+		was booted via KHO. Once disabled, KHO cannot be enabled
+		again until the next boot; writing 1 then fails with -EINVAL.
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae980..587e926d5ca27 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3021,10 +3021,12 @@ Kernel parameters
 	kho=		[KEXEC,EARLY]
 			Format: { "0" | "1" | "off" | "on" | "y" | "n" }
 			Enables or disables Kexec HandOver.
 			"0" | "off" | "n" - kexec handover is disabled
 			"1" | "on" | "y" - kexec handover is enabled
+			KHO can later be disabled at runtime, releasing its
+			bootmem reservation, via /sys/kernel/kho/enabled.
 
 	kho_bootmem=	[KEXEC,EARLY]
 			Format: ll[KMG],mm[KMG],nn[KMG] | nn%
 
 			Defines the size of the KHO boot memory region. The
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c498..713a4b7693fe3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14788,10 +14788,11 @@ M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-kho
 F:	Documentation/admin-guide/mm/kho.rst
 F:	Documentation/core-api/kho/*
 F:	include/asm-generic/kexec_handover.h
 F:	include/linux/kexec_handover.h
 F:	include/linux/kho/
diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 42c6609a1766a..c972c764aa8b3 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -17,10 +17,13 @@
 #include <linux/count_zeros.h>
 #include <linux/kasan.h>
 #include <linux/kexec.h>
 #include <linux/kexec_handover.h>
 #include <linux/kho_radix_tree.h>
+#include <linux/kobject.h>
+#include <linux/liveupdate.h>
+#include <linux/sysfs.h>
 #include <linux/utsname.h>
 #include <linux/kho/abi/kexec_handover.h>
 #include <linux/kho/abi/kexec_metadata.h>
 #include <linux/libfdt.h>
 #include <linux/list.h>
@@ -65,15 +68,15 @@ union kho_page_info {
 	};
 };
 
 static_assert(sizeof(union kho_page_info) == sizeof(((struct page *)0)->private));
 
-static bool kho_enable __ro_after_init = IS_ENABLED(CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT);
+static bool kho_enable __read_mostly = IS_ENABLED(CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT);
 
 bool kho_is_enabled(void)
 {
-	return kho_enable;
+	return READ_ONCE(kho_enable);
 }
 EXPORT_SYMBOL_GPL(kho_is_enabled);
 
 static int __init kho_parse_enable(char *p)
 {
@@ -804,14 +807,14 @@ static phys_addr_t __init bootmem_size_node(int nid)
 	return round_up(size, BOOTMEM_ALIGNMENT_BYTES);
 }
 
 bool kho_bootmem_overlap(phys_addr_t phys, size_t size)
 {
+	unsigned int i, cnt = READ_ONCE(kho_bootmem_cnt);
 	phys_addr_t bootmem_start, bootmem_end;
-	unsigned int i;
 
-	for (i = 0; i < kho_bootmem_cnt; i++) {
+	for (i = 0; i < cnt; i++) {
 		bootmem_start = kho_bootmem[i].addr;
 		bootmem_end = kho_bootmem[i].addr + kho_bootmem[i].size;
 
 		if (phys < bootmem_end && (phys + size) > bootmem_start)
 			return true;
@@ -2112,5 +2115,138 @@ int kho_locate_mem_hole(struct kexec_buf *kbuf,
 
 	ret = kho_walk_bootmem(kbuf, func);
 
 	return ret == 1 ? 0 : -EADDRNOTAVAIL;
 }
+
+/**
+ * kho_disable - Disable KHO at runtime and release the bootmem areas
+ *
+ * The bootmem areas are kept as MIGRATE_CMA so that they can only hold
+ * movable allocations, which leaves less memory for unmovable kernel
+ * allocations. This hurts workloads that mlock() most of memory. Users that
+ * do not need kexec handover can give that memory back to general use here.
+ *
+ * KHO cannot be re-enabled afterwards, since unmovable allocations may land
+ * in the former bootmem areas.
+ *
+ * Return: 0 on success, -EBUSY if a kexec image is loaded or live update is
+ * enabled, -EOPNOTSUPP if the kernel was booted via KHO.
+ */
+static int kho_disable(void)
+{
+	unsigned int i, cnt;
+	int err = 0;
+
+	/*
+	 * Holding the kexec lock serializes against kexec_file_load(), which
+	 * places segments into bootmem and skips checksum verification based
+	 * on kho_is_enabled().
+	 */
+	if (!kexec_trylock())
+		return -EBUSY;
+
+	if (!kho_enable)
+		goto out_unlock;
+
+	/*
+	 * After a KHO boot, the bootmem pageblocks were made MIGRATE_CMA
+	 * without being accounted in zone->cma_pages, and early boot CMA
+	 * areas managed by mm/cma.c may have been placed inside bootmem.
+	 */
+	if (is_kho_boot()) {
+		err = -EOPNOTSUPP;
+		goto out_unlock;
+	}
+
+	/*
+	 * A loaded image may have segments in bootmem and no checksums, and
+	 * live update relies on KHO to carry its state over.
+	 */
+	if (kexec_image || liveupdate_enabled()) {
+		err = -EBUSY;
+		goto out_unlock;
+	}
+
+	WRITE_ONCE(kho_enable, false);
+
+	/*
+	 * Stop treating the former bootmem areas specially: preservations
+	 * there are now allowed and hotplugged memory is not made CMA.
+	 */
+	cnt = kho_bootmem_cnt;
+	WRITE_ONCE(kho_bootmem_cnt, 0);
+
+	/*
+	 * kexec_file_load() now sees KHO disabled, so drop the kexec lock
+	 * rather than hold it across memory hotplug locking and the long
+	 * bootmem scan below, where it would make crash kexec and crash
+	 * hotplug updates fail their trylock.
+	 */
+	kexec_unlock();
+
+	for (i = 0; i < cnt; i++) {
+		unsigned long start = PHYS_PFN(kho_bootmem[i].addr);
+		unsigned long end = start + PHYS_PFN(kho_bootmem[i].size);
+
+		release_cma_pageblocks(start, end);
+	}
+
+	pr_info("disabled, released %u bootmem areas\n", cnt);
+	return 0;
+
+out_unlock:
+	kexec_unlock();
+	return err;
+}
+
+static ssize_t enabled_show(struct kobject *kobj, struct kobj_attribute *attr,
+			    char *buf)
+{
+	return sysfs_emit(buf, "%d\n", kho_is_enabled());
+}
+
+static ssize_t enabled_store(struct kobject *kobj, struct kobj_attribute *attr,
+			     const char *buf, size_t count)
+{
+	bool enable;
+	int err;
+
+	err = kstrtobool(buf, &enable);
+	if (err)
+		return err;
+
+	if (enable)
+		return kho_is_enabled() ? count : -EINVAL;
+
+	err = kho_disable();
+
+	return err ? err : count;
+}
+
+static struct kobj_attribute kho_enabled_attr = __ATTR_RW_MODE(enabled, 0600);
+
+static struct attribute *kho_attrs[] = {
+	&kho_enabled_attr.attr,
+	NULL,
+};
+
+static const struct attribute_group kho_attr_group = {
+	.attrs = kho_attrs,
+};
+
+static int __init kho_sysfs_init(void)
+{
+	struct kobject *kobj;
+	int err;
+
+	kobj = kobject_create_and_add("kho", kernel_kobj);
+	if (!kobj)
+		return -ENOMEM;
+
+	err = sysfs_create_group(kobj, &kho_attr_group);
+	if (err)
+		kobject_put(kobj);
+
+	return err;
+}
+late_initcall(kho_sysfs_init);
diff --git a/kernel/liveupdate/kexec_handover_debugfs.c b/kernel/liveupdate/kexec_handover_debugfs.c
index 3a91c47ad7a6d..4d2c04aaae04d 100644
--- a/kernel/liveupdate/kexec_handover_debugfs.c
+++ b/kernel/liveupdate/kexec_handover_debugfs.c
@@ -76,20 +76,24 @@ void kho_debugfs_blob_remove(struct kho_debugfs *dbg, void *blob)
 	}
 }
 
 static int bootmem_phys_show(struct seq_file *m, void *v)
 {
-	for (int i = 0; i < kho_bootmem_cnt; i++)
+	unsigned int cnt = READ_ONCE(kho_bootmem_cnt);
+
+	for (int i = 0; i < cnt; i++)
 		seq_printf(m, "0x%llx\n", kho_bootmem[i].addr);
 
 	return 0;
 }
 DEFINE_SHOW_ATTRIBUTE(bootmem_phys);
 
 static int bootmem_len_show(struct seq_file *m, void *v)
 {
-	for (int i = 0; i < kho_bootmem_cnt; i++)
+	unsigned int cnt = READ_ONCE(kho_bootmem_cnt);
+
+	for (int i = 0; i < cnt; i++)
 		seq_printf(m, "0x%llx\n", kho_bootmem[i].size);
 
 	return 0;
 }
 DEFINE_SHOW_ATTRIBUTE(bootmem_len);

-- 
2.56.1

