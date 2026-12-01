Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090029;
	b=EbioFLVqsnECCP0z5gzhI1FXQw9t+rMwca3hFVqRfH5ZoaxS4JsYAsNNR5CZxplXAHMI
	 A1fN75GtTEDsONrjaWEtNuNp+88ghxoV38gs9VP/9n2Pd3KOnGz6yq6K6gU5VkqWdIhUp
	 wvEfiJj/LEA6kRzbW0aZZhcah3vJhbTWh4iWtvQd/6M38tnjh3KBhc/Pmueb6RnfqTj4C
	 qUcf62iylhyercQwA6dsHqsdMTPuywWQO279erf7HF2KMtCUMp75o0y0k6OYeMsII8I2A
	 +I2MsnEpkjEyO4PHl3s7zdL4b33KiX1jphw4YfWXQJK7AaQ7WY7PyrxyuktIFLLr5Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4vWf09/4CL7GBplk3tVX2ZZ56BDOnx7T79MLnGfJ/jk=;
	b=PyaiBAxxxXrylnyIt6/sM3XjDz7Te9m+qi7O9JmsaM2K1i6eLfZ/iMwnDRJoDlxQeILt
	 5VnprYQBwJcgaitOmhv8oSZZ2IcbwXoBS3b8Ph+x2ayrq9CxPsMAeFO0Tgqi1gPPyFkg7
	 xksH3/t1bFhDPnpH3vhySilDVfs8zCwMLyoNyVn9LsaXfPiWT7O0A1Co7P0oXll7+ciUU
	 uZ8i3Mem9dnaA8s8fPdOP65g362HNTII45FwxDlysSWH4hXJwteeqBbCRDPdZUlHJrH6p
	 UxmRpA0fdpfjDaCodlbRO+0WRpIkVBUM2TKt7FV0GX6gGZaGbCXyBvbcfzAKs1bbchg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XzwJ07hP;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07F7606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07F7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XzwJ07hP
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so95086425e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090027; x=1796694827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4vWf09/4CL7GBplk3tVX2ZZ56BDOnx7T79MLnGfJ/jk=;
        b=XzwJ07hPH7k1Rha0cdqoetvamsZl9GAfPMB/Kw3ixZAdBHWpcDJKVH24YYSjN+YeQK
         0WYek11zk5mewy366EDl23wU6kBkFu8XROi5Ovl8xXqQdyBmj0P/Oz+EYpauCiRJHuII
         uAs3h7xy1R+hoSUto1tfwxQkr68lIs/+wSG/NdJnogdLKICOPHudLQ8kf7wNdxxYqZTb
         Zg8804x9OerCIMwFDFNzmPl8jggDEPQj376In0hNXmPD450zjeZkoIJMWhyIxGQbD8Tc
         gaQRvsrMHIc5QSqH2VP/AD1PUtFg0vFnvKsyULa6ZnlBpkMugf4+VC849seDJvCzzXo9
         xQmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090027; x=1796694827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4vWf09/4CL7GBplk3tVX2ZZ56BDOnx7T79MLnGfJ/jk=;
        b=eoOVHm9TFNDqNSXnsuktQLDPwOaY6WiRcPcWW15TDTfRFVha2ybymN6TQKypmbE6QZ
         FmAQPEai1uEbFTzc7Iow1kC5Vc0t+UwjZeukriIzn4p1sFfbLYnlY9R4jX5LwWu4Bgm1
         KNanfMTRz04FvIUp2xR5WQXyD5UeQF8DfBtJnfJrqAt+6hj6q/lJZHS0jdAvYjJWAO8Q
         banFdbfNgaEkKYotS7C5iEzR1+QfMHd8Kmhz4RSl43u4/g5ulxbGZeCZxYYIvrqB4jGT
         TTYxjnU/MUKBEOpKzPsu7iwioTuSvCfjHU4L7nnzDL93v4Ecan4wrzhGpHsy3Hvm+rl0
         ah4g==
X-Forwarded-Encrypted: i=1; AL+hErEebgbZx62NPLO/Iu1WaOGHyXuzeR4WdGHj2hVW2hcKOkyr/F5Wqox6v+ls4osNKrsrukC893Xm3ybSFe0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TX7fUWhhDf6T5y3hXgiinpfMMlffLtRMe61hlyvxIkz6vLJow
	cxWr7F0AeraKIe8oJLiXgAbt7Mr6mW6MGF67Gs1/5p4mzKuzQ3hv3upq
X-Gm-Gg: AZFdTZeVXoAgxiyDhUCviwwfnDQPfSwSkiy1SbrKyyfXeoDHbudRQ/+AomTtCi3dRTY
	Fi0Tx8hH200lxBIXMyyhzT6JJjUMOkYQHbL3IRzxrEX546lXOpZ26wNk0pmgEdy7FsQMF9piHSV
	wPyTuFZA0SIlLMn53Su7+vcnGfLFEh4z3xlX6Uz2XQ6Z/XLr/TWDRY3ehH+RQ84D6uVjFicY4VX
	9bePr3/3TvEb5GrUO6kcsA76XyNtwMSk+hF3pHCBidTvAlHYLzawiu7S66pj4w4vzShnBwWOknU
	sRiPdwhYWnpodF1u9yGGCq2+3WZcqgr5/W1UOwQXD7wsKSCQ1FpCT3Rk84gsAqqBNiG+XgkE89I
	LBXOGkmOzvJ5XJFmBjqQBF9uakQaXJ5gpIIOgrbiCoGPJoeFq2OwJ+u3AkeDVTG7+D90CVj91ZJ
	h8CKGLS/biiZ4iwsxxSyqm+2EhTOjCGoRrPhLDJTvzEty5tZB02xiscPcm5HY8BSeeJPS+hG1nw
	B1yKy0tcBG4Lt/OtULrLpmsNreTPQDV+ag+kiGcmbPmtudJribHyYKtx9g6kuKRo17hKjSPewBP
	ZDsXIJ0NSUqZmDDLfSxKkpChv7LpUt1OG1XxcQ==
X-Received: by 2002:a05:600c:3e1a:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bb8881921cmr694373655e9.25.1796090027055;
        Mon, 30 Nov 2026 17:53:47 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:46 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Andy Lutomirski <luto@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 37/43] vdso: Lay out the data pages in VDSO_PAGE_SIZE units
Date: Tue,  1 Dec 2026 01:52:09 +0000
Message-ID: <20261201015240.1017259-38-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

The vDSO is built with CONFIG_PAGE_SHIFT, so the data page layout it
uses can differ from the runtime PAGE_SIZE when the page size is chosen
at boot. The kernel side must lay out and map the data pages exactly as
the vDSO code expects.

Add VDSO_PAGE_SHIFT and VDSO_PAGE_SIZE, defined from CONFIG_PAGE_SHIFT,
and use them for the vDSO data layout: the VDSO_ARCH_DATA_* sizes, the
vdso_u_* symbol offsets, vdso_initdata, the vvar mapping length, and the
timens page offsets in gettimeofday.c. Indexes of the vDSO data pages
are converted to PAGE_SIZE page offsets with the new VDSO_PGOFF() macro
when addressing vdso_data_pages, and vvar_fault() shifts the faulting
page offset back to a vDSO data page index. The static assertions on
the size of struct vdso_time_data and struct vdso_rng_data use
PAGE_SIZE_MIN.

For a compile-time page size VDSO_PAGE_SIZE equals PAGE_SIZE and the
layout does not change.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit a870d11aaf0fbcb9e4c7d19f8169832cc676b685)
---
 include/vdso/datapage.h | 10 +++++-----
 include/vdso/page.h     |  4 ++++
 lib/vdso/datastore.c    | 34 +++++++++++++++++++---------------
 lib/vdso/gettimeofday.c |  4 ++--
 4 files changed, 30 insertions(+), 22 deletions(-)

diff --git a/include/vdso/datapage.h b/include/vdso/datapage.h
index 09897f76ae07..d999f10032b6 100644
--- a/include/vdso/datapage.h
+++ b/include/vdso/datapage.h
@@ -164,8 +164,8 @@ extern struct vdso_time_data *vdso_k_time_data;
 extern struct vdso_rng_data *vdso_k_rng_data;
 extern struct vdso_arch_data *vdso_k_arch_data;
 
-#define VDSO_ARCH_DATA_SIZE ALIGN(sizeof(struct vdso_arch_data), PAGE_SIZE)
-#define VDSO_ARCH_DATA_PAGES (VDSO_ARCH_DATA_SIZE >> PAGE_SHIFT)
+#define VDSO_ARCH_DATA_SIZE ALIGN(sizeof(struct vdso_arch_data), VDSO_PAGE_SIZE)
+#define VDSO_ARCH_DATA_PAGES (VDSO_ARCH_DATA_SIZE >> VDSO_PAGE_SHIFT)
 
 enum vdso_pages {
 	VDSO_TIME_PAGE_OFFSET,
@@ -179,19 +179,19 @@ enum vdso_pages {
 #else /* !__ASSEMBLER__ */
 
 #ifdef CONFIG_VDSO_GETRANDOM
-#define __vdso_u_rng_data	PROVIDE(vdso_u_rng_data = vdso_u_data + 2 * PAGE_SIZE);
+#define __vdso_u_rng_data	PROVIDE(vdso_u_rng_data = vdso_u_data + 2 * VDSO_PAGE_SIZE);
 #else
 #define __vdso_u_rng_data
 #endif
 
 #ifdef CONFIG_ARCH_HAS_VDSO_ARCH_DATA
-#define __vdso_u_arch_data	PROVIDE(vdso_u_arch_data = vdso_u_data + 3 * PAGE_SIZE);
+#define __vdso_u_arch_data	PROVIDE(vdso_u_arch_data = vdso_u_data + 3 * VDSO_PAGE_SIZE);
 #else
 #define __vdso_u_arch_data
 #endif
 
 #define VDSO_VVAR_SYMS						\
-	PROVIDE(vdso_u_data = . - __VDSO_PAGES * PAGE_SIZE);	\
+	PROVIDE(vdso_u_data = . - __VDSO_PAGES * VDSO_PAGE_SIZE);\
 	PROVIDE(vdso_u_time_data = vdso_u_data);		\
 	__vdso_u_rng_data					\
 	__vdso_u_arch_data					\
diff --git a/include/vdso/page.h b/include/vdso/page.h
index bc47186c07fc..b79e1c8c8363 100644
--- a/include/vdso/page.h
+++ b/include/vdso/page.h
@@ -14,6 +14,10 @@
 
 #define PAGE_SIZE	(_AC(1,UL) << CONFIG_PAGE_SHIFT)
 
+/* Granule of the vDSO data layout; constant even with boot-time PAGE_SIZE. */
+#define VDSO_PAGE_SHIFT	CONFIG_PAGE_SHIFT
+#define VDSO_PAGE_SIZE	(_AC(1,UL) << VDSO_PAGE_SHIFT)
+
 #if !defined(CONFIG_64BIT)
 /*
  * Applies only to 32-bit architectures.
diff --git a/lib/vdso/datastore.c b/lib/vdso/datastore.c
index 1426bf4e0c12..74ad8d71f6c8 100644
--- a/lib/vdso/datastore.c
+++ b/lib/vdso/datastore.c
@@ -8,32 +8,35 @@
 #include <linux/vdso_datastore.h>
 #include <vdso/datapage.h>
 
-static u8 vdso_initdata[VDSO_NR_PAGES * PAGE_SIZE] __aligned(PAGE_SIZE) __initdata = {};
+/* Convert a vDSO data page index to a PAGE_SIZE page offset. */
+#define VDSO_PGOFF(i)	((unsigned long)(i) << (VDSO_PAGE_SHIFT - PAGE_SHIFT))
+
+static u8 vdso_initdata[VDSO_NR_PAGES * VDSO_PAGE_SIZE] __aligned(VDSO_PAGE_SIZE) __initdata = {};
 
 #ifdef CONFIG_GENERIC_GETTIMEOFDAY
 struct vdso_time_data *vdso_k_time_data __ro_after_init =
-	(void *)&vdso_initdata[VDSO_TIME_PAGE_OFFSET * PAGE_SIZE];
+	(void *)&vdso_initdata[VDSO_TIME_PAGE_OFFSET * VDSO_PAGE_SIZE];
 
-static_assert(sizeof(struct vdso_time_data) <= PAGE_SIZE);
+static_assert(sizeof(struct vdso_time_data) <= PAGE_SIZE_MIN);
 #endif /* CONFIG_GENERIC_GETTIMEOFDAY */
 
 #ifdef CONFIG_VDSO_GETRANDOM
 struct vdso_rng_data *vdso_k_rng_data __ro_after_init =
-	(void *)&vdso_initdata[VDSO_RNG_PAGE_OFFSET * PAGE_SIZE];
+	(void *)&vdso_initdata[VDSO_RNG_PAGE_OFFSET * VDSO_PAGE_SIZE];
 
-static_assert(sizeof(struct vdso_rng_data) <= PAGE_SIZE);
+static_assert(sizeof(struct vdso_rng_data) <= PAGE_SIZE_MIN);
 #endif /* CONFIG_VDSO_GETRANDOM */
 
 #ifdef CONFIG_ARCH_HAS_VDSO_ARCH_DATA
 struct vdso_arch_data *vdso_k_arch_data __ro_after_init =
-	(void *)&vdso_initdata[VDSO_ARCH_PAGES_START * PAGE_SIZE];
+	(void *)&vdso_initdata[VDSO_ARCH_PAGES_START * VDSO_PAGE_SIZE];
 #endif /* CONFIG_ARCH_HAS_VDSO_ARCH_DATA */
 
 static struct page *vdso_data_pages __ro_after_init;
 
 void __init vdso_setup_data_pages(void)
 {
-	unsigned int order = get_order(VDSO_NR_PAGES * PAGE_SIZE);
+	unsigned int order = get_order(VDSO_NR_PAGES * VDSO_PAGE_SIZE);
 
 	/*
 	 * Allocate the data pages dynamically. SPARC does not support mapping
@@ -51,16 +54,16 @@ void __init vdso_setup_data_pages(void)
 	split_page(vdso_data_pages, order);
 
 	/* Move the data already written by other subsystems to the new pages */
-	memcpy(page_address(vdso_data_pages), vdso_initdata, VDSO_NR_PAGES * PAGE_SIZE);
+	memcpy(page_address(vdso_data_pages), vdso_initdata, VDSO_NR_PAGES * VDSO_PAGE_SIZE);
 
 	if (IS_ENABLED(CONFIG_GENERIC_GETTIMEOFDAY))
-		vdso_k_time_data = page_address(vdso_data_pages + VDSO_TIME_PAGE_OFFSET);
+		vdso_k_time_data = page_address(vdso_data_pages + VDSO_PGOFF(VDSO_TIME_PAGE_OFFSET));
 
 	if (IS_ENABLED(CONFIG_VDSO_GETRANDOM))
-		vdso_k_rng_data = page_address(vdso_data_pages + VDSO_RNG_PAGE_OFFSET);
+		vdso_k_rng_data = page_address(vdso_data_pages + VDSO_PGOFF(VDSO_RNG_PAGE_OFFSET));
 
 	if (IS_ENABLED(CONFIG_ARCH_HAS_VDSO_ARCH_DATA))
-		vdso_k_arch_data = page_address(vdso_data_pages + VDSO_ARCH_PAGES_START);
+		vdso_k_arch_data = page_address(vdso_data_pages + VDSO_PGOFF(VDSO_ARCH_PAGES_START));
 }
 
 static vm_fault_t vvar_fault(const struct vm_special_mapping *sm,
@@ -74,7 +77,8 @@ static vm_fault_t vvar_fault(const struct vm_special_mapping *sm,
 	page = vdso_data_pages + vmf->pgoff;
 	timens_page = find_timens_vvar_page(vma);
 
-	switch (vmf->pgoff) {
+	/* Only the first page of each vDSO data page holds data. */
+	switch (vmf->pgoff >> (VDSO_PAGE_SHIFT - PAGE_SHIFT)) {
 	case VDSO_TIME_PAGE_OFFSET:
 		if (!IS_ENABLED(CONFIG_GENERIC_GETTIMEOFDAY) || !timens_page)
 			break;
@@ -85,7 +89,7 @@ static vm_fault_t vvar_fault(const struct vm_special_mapping *sm,
 		unsigned long addr;
 		vm_fault_t err;
 
-		addr = vmf->address + VDSO_TIMENS_PAGE_OFFSET * PAGE_SIZE;
+		addr = vmf->address + VDSO_TIMENS_PAGE_OFFSET * VDSO_PAGE_SIZE;
 		err = vmf_insert_page(vma, addr, page);
 		if (unlikely(err & VM_FAULT_ERROR))
 			return err;
@@ -101,7 +105,7 @@ static vm_fault_t vvar_fault(const struct vm_special_mapping *sm,
 		 */
 		if (!IS_ENABLED(CONFIG_TIME_NS) || !timens_page)
 			break;
-		page = vdso_data_pages + VDSO_TIME_PAGE_OFFSET;
+		page = vdso_data_pages + VDSO_PGOFF(VDSO_TIME_PAGE_OFFSET);
 		break;
 	case VDSO_RNG_PAGE_OFFSET:
 	case VDSO_ARCH_PAGES_START ... VDSO_ARCH_PAGES_END:
@@ -122,7 +126,7 @@ const struct vm_special_mapping vdso_vvar_mapping = {
 
 struct vm_area_struct *vdso_install_vvar_mapping(struct mm_struct *mm, unsigned long addr)
 {
-	return _install_special_mapping(mm, addr, VDSO_NR_PAGES * PAGE_SIZE,
+	return _install_special_mapping(mm, addr, VDSO_NR_PAGES * VDSO_PAGE_SIZE,
 					VM_READ | VM_MAYREAD | VM_DONTDUMP |
 					VM_MIXEDMAP | VM_SEALED_SYSMAP,
 					&vdso_vvar_mapping);
diff --git a/lib/vdso/gettimeofday.c b/lib/vdso/gettimeofday.c
index a324b2f2ec6c..e3ea7df41fe4 100644
--- a/lib/vdso/gettimeofday.c
+++ b/lib/vdso/gettimeofday.c
@@ -136,13 +136,13 @@ bool vdso_get_timestamp(const struct vdso_time_data *vd, const struct vdso_clock
 static __always_inline
 const struct vdso_time_data *vdso_timens_data(const struct vdso_time_data *vd)
 {
-	return (void *)vd + PAGE_SIZE;
+	return (void *)vd + VDSO_PAGE_SIZE;
 }
 
 static __always_inline
 const struct vdso_clock *vdso_timens_clock(const struct vdso_clock *vc)
 {
-	return (void *)vc + PAGE_SIZE;
+	return (void *)vc + VDSO_PAGE_SIZE;
 }
 
 static __always_inline
