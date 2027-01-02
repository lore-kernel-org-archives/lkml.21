Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875352;
	b=FDgoWNShWHWunFXdEL9ypJPf8WQWegeknbC/1NmOzCGPSV6JFYf4x5lMlaRheB936S53
	 rn3cxrEcKSQOesqYdPyhkleCJv7vkkCdplOYkyIrTZ40DsQ2ZB2dtnouMBFPUjPeInBF4
	 nFDQ4oDnauZnBeG/vXpTAMtR9lmUKWB5ZPItJ2mtVPF2uHqiE2liCRszEwidlk4HaOUaz
	 4uIT8yNpPBmR/EwvG4uzvH7rbIwvOz3hn2Pjb6HQe1kAhj184GRO4PPS17dZu5aI87C1j
	 qJwDrnoGsI61kBlVhuy+L6+q0iSjyd7QaaEAqKklbmyfWlDkTd6Z1RBqaZiUJiUVzAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QfYhAI+j+eo69YkKwuzXpsTyx19RqKQt9y4tiFQcKDk=;
	b=i022T5hSdqnyq77q+t7bweNNhglmKyPkh6MQ+64B98phdcCbrARt6cOrvRWeBYEB3sLN
	 aD96AUCJv5wSW+gST2RmZ1QCIYUwNMR7qWp1AlCs7D98/6X5NF2wd8fbdfr9kaXiGu86f
	 eOkzJ2zVvTUBkDkXdUoJC1mNoVXaltgoQvgP7PnpIJzv2TXjECY5i13Sbqvm4nP6jGi2V
	 VqoRzV1bEX47dbf/uoLq7RsGtXAmlFhgAJIuuqh1JLNBFVCUcIfHChcs6qP1sG4meTHoB
	 yenSy5dKA4w27Fp3rV1g1C7D8EzeTFYpdgUzrcA2szeyEtIftC2aVPd2R1rW2HWpH3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=UisE+OVw;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D0A606A689
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 07:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D0A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=UisE+OVw
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d03109f4cso1101897eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 23:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798875351; x=1799480151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QfYhAI+j+eo69YkKwuzXpsTyx19RqKQt9y4tiFQcKDk=;
        b=UisE+OVwvAC1ylO8PVNLeRqtPVHQoP3U3CCRzI6o8a9tIF7rmTz30UQ0Gxmptqe4Se
         fxKfYemYgrbO2jcB8PktBZOsLeNjNH7xv68fIWLDaqPbyfidX86okOne1RU+XqIRtiFJ
         7FrsL70hv0/AFuqlCPAL0MLAUkkP+i2Li7Z+ZQOj5yhsqqLSBk//3jfteKT2aY7PsWYC
         ZHT0E3x+CUx+M1KdARYHljyRAnP2rgPCQBuv+mw8HFx4kM2oUguCvHA6IdIgW+YQ1T55
         8I9bzwpeIOav6/3I4Kc7KL7JQH76KUkWlqiwd1Elytd75QQZQWwICNVVmaR35Vu8bZRS
         Q9Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875351; x=1799480151;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QfYhAI+j+eo69YkKwuzXpsTyx19RqKQt9y4tiFQcKDk=;
        b=DAmyZb+3pTaWaBb0iORjA2JcgQaOeOxPyGUVKi1+924Ex8027pAz+uhrZ5G0y1tEUR
         3gaEJy2VQ7CL4hwY6h44QT3pUn45xnvYA3bkZ6yg8d3DvJC52DwIbNI+qXH/KOSjHUPr
         H0nkuXwj4aSVEbP4mvSu8R+EGeVYgWlMndEcLItzm/r8RPB/ySalkThV02H+pjgLJVLc
         PG6+PzeX1Nh+I5Qqfqk/jDhlRITpSg6xaPnbyT+X9I5ftFuwgDsFuZt3lYRqwyymYkvs
         yArIjvbA/yDgJA5hYZEFZ9DkJmUHdy8wClfQ/IwNXczywhnhcAS0ijmsqsCNbRqg+6z5
         tGUQ==
X-Forwarded-Encrypted: i=1; AL+hErH+Lhjht3L7tcumQ1B59g7wVQUJvogY9sjJjCITVbog8G6ApzADSyhe5rE6qzPu02gtE5HR99a0PyT244A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYKUOPEcLLTHh3TWz/6dJJPJ2UhyPanJYfo732QuaT9jF8nfCv
	E4vYeSryaHZnAZqhED377m1B5tDkcFdOt638xe6NwvGGEYHRo0iIUUP1HYvIQK0uiIA=
X-Gm-Gg: AZFdTZeUSwn7irQ7G4EFwk1ZvLO7kp0aWnyhrp2v/eJxspLct+tE9LITYiV2LLgMZw4
	vWspQKt5zUajEq4O+81WU2oTRSu/gkuix9dyR8/fhiQbncUYjI7gU/sU/I7eQ97NxymI41XTSou
	m4BiRAHuN1yxZBFnKmM+khQzNguWX4CeU41abw+BuUOErz+muKHC0clzVH1n3B95EN/b0NG3Egt
	GKRRRD8gRFCAKL/FfssWGwBL7Fljk5DMTtaX7AQxfN5DofdvA4PZjgPz68fftFGk+SCuFM6ufDn
	mSks/QmQnGOQel1OQIXjVAwq7362UfNPr0lv8J/3OWlSHfD3UwGkrHr9hBIOC7YeYXuUJAgSIQ+
	kb4/o3acxyq3VD16l2P1KLJSuUpe8s2ofSVfOZMFIWTMK9iEW9DoTKe7shb30PMNGOCXCeUEtlF
	gWNLL5EUpKyILjPMCBLwPzKWr4fdetMdOz+q4VSp9J4MllJjWkgmpJ5YjxfM36rnC/M5VxGnJE1
	eWsoWlWWD8ivcA9VCD2y8r/wR7Qc/i63u1RznmYejHwo3oziJuD1fo1hJjAY1PHX/Ko2/mJWtis
	tCT+b02lmPi+XHST1JANfcEmGxLnn/MsIVl9xayusyVCeywIInkeb2qA8QvM37yAdamD9BgbDxt
	ICSIxLOMiMW44UdeDbQh+2oJJJC1rYbMbk6YCj8cV6CFwsLnEQQu6i+8a5Khx7UZ6+Mz23tMLdI
	Paxydu+86nMKELHAY=
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr47398855eec.23.1798875351142;
        Fri, 01 Jan 2027 23:35:51 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-20fc-6b41-4b2f-ea98.sta.dodo.net.au. [2403:4800:34cf:9200:20fc:6b41:4b2f:ea98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm90123891eec.8.2027.01.01.23.35.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 23:35:50 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	linux-pm@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 2/2] powerpc/64s: Tell the hibernation snapshot which pages KFENCE has unmapped
Date: Sat,  2 Jan 2027 18:35:26 +1100
Message-ID: <20270102073526.32191-3-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20270102073526.32191-1-8@tle.id.au>
References: <20270102073526.32191-1-8@tle.id.au>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KFENCE takes pages out of the linear mapping: the guard pages of its pool
for good, and the page of an object from the moment the object is freed.
The hibernation snapshot asks kernel_page_present() before it reads a
page, but that is a stub which returns true, so creating a hibernation
image reads every protected page of the pool. Each read faults, and
KFENCE reports it and gives up the protection of that page:

  BUG: KFENCE: invalid read in copy_data_pages.constprop.0+0x2a0/0x340

  Invalid read at 0x00000000f847fac1:
   copy_data_pages.constprop.0+0x2a0/0x340
   copy_data_pages.constprop.0+0x2e4/0x340
   swsusp_save+0x1ec/0x2d0
   swsusp_arch_suspend+0x98/0xb0
   create_image+0x1b0/0x4f0
   hibernation_snapshot+0x1a0/0x340
   hibernate+0x38c/0x7cc
   state_store+0x84/0x90

With the default pool of 255 objects that is one report for each of its
257 guard pages and one for each freed object that has not been used
again, about 290 for one image in QEMU and 488 on a machine, printed
with interrupts off and one CPU online. Each of them taints the kernel,
and with panic_on_warn the first one is a panic.

Provide kernel_page_present() on 64-bit Book3S. Under radix it walks the
kernel page table. Under hash the linear mapping is not in the Linux
page table, so it reads the slot array that KFENCE already keeps.

The pool is reserved memory, and the snapshot leaves out a reserved page
that is not present, so the protected pages of the pool no longer go
into the image, and nothing has to map them for the copy.

From reading the code, the same now holds under radix for reserved
memory that is not in the linear mapping at all, such as a "no-map"
region, which the snapshot would have read through an address that is
not mapped before; I have not tested that. Under hash such a page is
still reported as present.

debug_pagealloc also takes pages out of the linear mapping, but powerpc
does not allow it together with hibernation, which is the only user of
this function.

32-bit Book3S and 8xx have KFENCE and hibernation too and are left as
they are, with the reports: I have no hibernation test for them.

This is not done in the snapshot code or in KFENCE for all
architectures. Those that select ARCH_HAS_SET_DIRECT_MAP answer the
question from their page tables already. 32-bit ARM has KFENCE and
hibernation without it as well, and so presumably the same reports; I
cannot test it, and a hook in KFENCE for the snapshot to ask would do
for both if that is preferred.

The kernel that loads an image has a pool of its own at the same
address, as far as I can see, and where it copies the image back through
the linear mapping, which is under hash, and under radix without the
series below, a page that the image has and that it has protected
itself would fault there. That is not new, and less likely with this,
since the pages that are protected in the image are no longer copied.
The radix runs below copy in real mode and say nothing about it.

Tested in QEMU (TCG) with KFENCE at its defaults, one hibernation and
resume per kernel, on top of PowerNV hibernation patches that are not
posted yet and the series "powerpc/swsusp: Resume from hibernation in a
radix pseries guest" (20261222230445.35663-1-8@tle.id.au), the kernel
without and with this built from the same tree and configuration.
KFENCE reports while the image is made, without and with:

- pseries guest, radix: 286 and 0
- powernv9, radix: 291 and 0
- powernv9, hash: 294 and 0
- pseries guest, hash: 293 and 0

The first three resume with both kernels, with their devices working.
The hash pseries guest does not resume with either: the kernel that
loads the image reports the same KFENCE address without end. That is
another problem, which this does not address.

On a Blackbird (POWER9, radix, 160 GB), with v7.4 and those patches,
counted on the console: 488 reports for one image without this (211
invalid, 46 out-of-bounds and 231 use-after-free reads), none with it
in four hibernations with a resume in place and three with the machine
powered off. All resume.

arch/powerpc/mm, kernel/power and mm/vmalloc.o build from
ppc64le_defconfig with KFENCE and hibernation each on and off, and with
4K pages, and a kernel without the hash MMU and without hibernation
links. The runs in QEMU were made before find_init_mm_pte() was given
NULL for the size that it is not asked for here.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/include/asm/set_memory.h |  9 +++++++++
 arch/powerpc/mm/book3s64/hash_utils.c | 24 ++++++++++++++++++++++++
 arch/powerpc/mm/mmu_decl.h            |  1 +
 arch/powerpc/mm/pageattr.c            | 20 ++++++++++++++++++++
 4 files changed, 54 insertions(+)

diff --git a/arch/powerpc/include/asm/set_memory.h b/arch/powerpc/include/asm/set_memory.h
index 9c8d5747755d..c7ca35a836e4 100644
--- a/arch/powerpc/include/asm/set_memory.h
+++ b/arch/powerpc/include/asm/set_memory.h
@@ -2,6 +2,8 @@
 #ifndef _ASM_POWERPC_SET_MEMORY_H
 #define _ASM_POWERPC_SET_MEMORY_H
 
+#include <linux/types.h>
+
 #define SET_MEMORY_RO	0
 #define SET_MEMORY_RW	1
 #define SET_MEMORY_NX	2
@@ -48,4 +50,11 @@ static inline int __must_check set_memory_rox(unsigned long addr, int numpages)
 }
 #define set_memory_rox set_memory_rox
 
+#ifdef CONFIG_PPC_BOOK3S_64
+struct page;
+
+bool kernel_page_present(struct page *page);
+#define kernel_page_present kernel_page_present
+#endif
+
 #endif
diff --git a/arch/powerpc/mm/book3s64/hash_utils.c b/arch/powerpc/mm/book3s64/hash_utils.c
index 555d79ba18cc..2146794c518e 100644
--- a/arch/powerpc/mm/book3s64/hash_utils.c
+++ b/arch/powerpc/mm/book3s64/hash_utils.c
@@ -507,7 +507,19 @@ static int hash_kfence_map_pages(struct page *page, int numpages, int enable)
 	local_irq_restore(flags);
 	return 0;
 }
+
+static bool hash_kfence_page_present(struct page *page)
+{
+	unsigned long vaddr = (unsigned long)page_address(page);
+	unsigned long lmi = (vaddr - (unsigned long)__kfence_pool) >> PAGE_SHIFT;
+
+	if (lmi >= linear_map_kf_hash_count)
+		return true;
+
+	return linear_map_kf_hash_slots[lmi] & 0x80;
+}
 #else
+static inline bool hash_kfence_page_present(struct page *page) { return true; }
 static inline void hash_kfence_alloc_pool(void) {}
 static inline void hash_kfence_map_pool(void) {}
 static inline void hash_kfence_add_slot(phys_addr_t paddr, int slot) {}
@@ -518,6 +530,18 @@ hash_kfence_map_pages(struct page *page, int numpages, int enable)
 }
 #endif
 
+/*
+ * Is the page mapped in the linear mapping? This is for the hibernation
+ * snapshot, and with hibernation only KFENCE takes pages out of it.
+ */
+bool hash__kernel_page_present(struct page *page)
+{
+	if (is_kfence_address(page_address(page)))
+		return hash_kfence_page_present(page);
+
+	return true;
+}
+
 #if defined(CONFIG_DEBUG_PAGEALLOC) || defined(CONFIG_KFENCE)
 int hash__kernel_map_pages(struct page *page, int numpages, int enable)
 {
diff --git a/arch/powerpc/mm/mmu_decl.h b/arch/powerpc/mm/mmu_decl.h
index b2d1eea09761..4a8e9445b3cb 100644
--- a/arch/powerpc/mm/mmu_decl.h
+++ b/arch/powerpc/mm/mmu_decl.h
@@ -182,3 +182,4 @@ int create_section_mapping(unsigned long start, unsigned long end,
 #endif
 
 int hash__kernel_map_pages(struct page *page, int numpages, int enable);
+bool hash__kernel_page_present(struct page *page);
diff --git a/arch/powerpc/mm/pageattr.c b/arch/powerpc/mm/pageattr.c
index ac22bf28086f..79e72f19ff9c 100644
--- a/arch/powerpc/mm/pageattr.c
+++ b/arch/powerpc/mm/pageattr.c
@@ -13,6 +13,7 @@
 #include <asm/mmu.h>
 #include <asm/page.h>
 #include <asm/pgtable.h>
+#include <asm/pte-walk.h>
 
 #include <mm/mmu_decl.h>
 
@@ -125,3 +126,22 @@ void __kernel_map_pages(struct page *page, int numpages, int enable)
 }
 #endif
 #endif
+
+#ifdef CONFIG_PPC_BOOK3S_64
+/*
+ * Is the page mapped in the linear mapping? The hibernation snapshot asks
+ * before it reads a page.
+ */
+bool kernel_page_present(struct page *page)
+{
+	unsigned long addr = (unsigned long)page_address(page);
+	pte_t *ptep;
+
+	if (!radix_enabled())
+		return hash__kernel_page_present(page);
+
+	ptep = find_init_mm_pte(addr, NULL);
+
+	return ptep && pte_present(ptep_get(ptep));
+}
+#endif
-- 
2.98.0

