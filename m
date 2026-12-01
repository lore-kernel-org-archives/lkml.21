Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089970;
	b=pkSD7LhLhCwawoYrCdIG4cK+ggU8YxozfyFRDFc2kuJrxvC+i6H+uRiaIpSK1WjoWeaZ
	 akfPBheJbDm1JFPoDS0YB8nqjNvmQVvxf66RmjXq9OtdGaSg8nKlRlnSvOSuHyfADoyt9
	 MhjfVWo49vWtq0EQICw3BtO1puN02mTy8HCSKMTX5SFvnmXP2pmUiYJDn+NKymnffVuPh
	 eXspTqNG/UyPZecDSKrHsuhSTJgn6GTPu5nMZjmjMN3EOGk4JI0Fbe30jvTY6MgcOu5xE
	 ehH1WewbIK+RniaPGwonAZysjVX8nXuqtv+5mrjH95Stq6Q+E8Ui9JcsDKP1314i6SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5ioGfBK54xBAj7Vv4y+RvkMO+OM2JYQg34I2E7sMDLQ=;
	b=5EKnumC4elvqL/VrKAjmjROBb9wAch14lpGgg9sieVzbwvKREGc87Ct5IZzeXK0Do3Ib
	 jFV6arFy6NWPnwZI2Wy9j+Bk1m+Y2/UMArogQ2YSMzxdZzEjQROITPIUctSF0b3oIE0Cn
	 /AWVRYRgkVLpjUbTTFFknvwFhfpO4u0A5mN2DbeSerPcPIgk7oFtsbY3jiTid5bV2vpSO
	 CQtkupZE9n51BE6CqUefpwjdFdZsWSvuy7IeD3w9vBwHAB2ZPS+cDkrUQzUQ+spu3kh7f
	 bDT34hkHgmGIGUdIzVtxWzQNboXezxLLoT+Ol1VngjAFXw1CROXzY0F+JNkRbQlmWPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3iG7O0u;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD98E606A330
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD98E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3iG7O0u
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so86910615e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089968; x=1796694768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ioGfBK54xBAj7Vv4y+RvkMO+OM2JYQg34I2E7sMDLQ=;
        b=s3iG7O0uk60/nIUEFWeO9LnVRIFe9LG4JQ6dYwV62Dltd/LBuYaVJ6EHOdHg2gvYYa
         EmU6YIZN4Jh0Q3Ku3Oi+TlNQuQ+7CLeS46FFVkehqBWSJVuESvlIRN1TGRYv1EpCutGj
         DjzE9GKA+neXGzelx5vmrTVffBq8glfeHYO+BGWO5nXFLuax9nkkM/auiR63KYkL7qQK
         65mhBjtxsv/4fv1Aiq55DXe3PC5tJha8NGtQzqusPjVQd4wXkGzXIVxl2WUIAzsSn4x4
         BePbw48JBZ5rLob9s0UMdGaqImr7STEWX627kk29abG6xGa4J1Y3p7wvJenT0/WTlm9K
         ZB5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089968; x=1796694768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ioGfBK54xBAj7Vv4y+RvkMO+OM2JYQg34I2E7sMDLQ=;
        b=cyiyJw004Z9VX5pr+E9iS0zUFjHlPsWFWSRTNW+/Gy+dpq/rBEkHPhhaqMUkIAlL8m
         ZFknKCshFUcdgb9dVg3wgcm4kkK9lrSjwd32NyNPHhBKQpHwzSHhuydvzUN4dH/k+wQH
         uJ55TsVD045tto0moEYmttxHutQhlWK2tSVIm8mrr+urDvwTRgSRkyNsqO0rCmKCFSW6
         R5qWCRqrRFN/QK+ASuCa0pdqagX3kdhSi2eYwojf5LLWpL/tu/4SuBiMhMm8B28l3nMB
         7zQFhi9BJ4doOL4mxtrlhXIJunu37XIMUfRgnt3HjemFSI8Vr9899MGRZ25ueWHq8mRQ
         TjdA==
X-Forwarded-Encrypted: i=1; AL+hErFo9xOcSDOKc8yj9cfIfYbRg9ziXmb+AADrawMhw87WMvzyGK3vBVDFPoFVHiegoE4FJeVxfgS5gLncQhA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/M9PLPpW0MfFGGqb8aCrWHZ9iKbxLHVXu91JnTC1ml1ucxgMDq
	tcWEnFvjSpqV4rIdr2F18mhutY+JcyAsZRtqGitCX5+hyNvisNVL+GWG
X-Gm-Gg: AZFdTZdWq2M0GZNJwyOL9nAb9pQCYAHZVnI0VV8him3trJD5AGwOnD0u57VDs5XT7cR
	L6g4vYiOwbbPZlvQZ6PckTtMRrJS5CorjHZvlvc/c/VSx9Pd9t7zXpn4yqqX/YnKKsd0I2WsGbf
	sS4VhIoFE0gGo3sULlyxZgFwwtRfKesbJ64G1/BV8EVoGoqTN0JOwku9ZtzGE3d9WyutFEek9yO
	JVTai0PWqREQv+v0285wVWptDXl+FYQuhsxN8aYfF32vQLAg/XpfpA3Mjlw2Le9jMMYNjzBrFYQ
	/ScSsy0RqNmpaXJwgu2QpKtbR12qvihxMVAs0bfJMeM6XnlzIsZ7k19wtHX658EdBd/fXrEGS0H
	2vt4pktiH4wgKg1ZbKa3iSs7wWRpid1jArlWo+n0OCgXXGgfoVbBb98FJ4Nx96NyGmuhuSXJfBs
	fBaaf/Nes4oSBXH0mocMOHERC3PpZ6yzQTGK2u7hc1iapyxRSKM/okVg+nN0qrTTKcV2odOs6P8
	+QWQ0Q8Ff0n7Ax7kRPB4vyA/2IpciNCcMwGql+rB3u//mDZVQBiwuFcW8G2s6t4OmGr8Et9nqzc
	rtd3PwgUCqdhipKQRg4z6Y+EphdGJQxjl3eJpA==
X-Received: by 2002:a05:600c:1911:b0:4ba:38a9:85e3 with SMTP id 5b1f17b1804b1-4bb8880eecbmr743857985e9.12.1796089968076;
        Mon, 30 Nov 2026 17:52:48 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:47 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 02/43] vmlinux.lds: Align page-aligned sections to PAGE_SIZE_MAX
Date: Tue,  1 Dec 2026 01:51:34 +0000
Message-ID: <20261201015240.1017259-3-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

Data that must be page aligned is laid out at build time, so it cannot
be aligned to a PAGE_SIZE that is only known at boot.

Use PAGE_SIZE_MAX for the alignment in vmlinux.lds.h (init text, rodata,
nosave, BTF, bss, percpu and the other page-aligned sections), in
__page_aligned_data and __page_aligned_bss, and in
DECLARE/DEFINE_PER_CPU_PAGE_ALIGNED(). This keeps the data aligned for
whichever page size is selected at boot.

PAGE_SIZE_MAX equals PAGE_SIZE when the page size is fixed, so there is
no change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit bb504904abc5ead0ce74f9e9c7d868f4f13c3815)
---
 include/asm-generic/vmlinux.lds.h | 38 +++++++++++++++----------------
 include/linux/linkage.h           |  4 ++--
 include/linux/percpu-defs.h       |  4 ++--
 3 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index 3eb732942d69..2a86599cb620 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -13,7 +13,7 @@
  *	. = START;
  *	__init_begin = .;
  *	HEAD_TEXT_SECTION
- *	INIT_TEXT_SECTION(PAGE_SIZE)
+ *	INIT_TEXT_SECTION(PAGE_SIZE_MAX)
  *	INIT_DATA_SECTION(...)
  *	PERCPU_SECTION(CACHELINE_SIZE)
  *	__init_end = .;
@@ -23,7 +23,7 @@
  *	_etext = .;
  *
  *      _sdata = .;
- *	RO_DATA(PAGE_SIZE)
+ *	RO_DATA(PAGE_SIZE_MAX)
  *	RW_DATA(...)
  *	_edata = .;
  *
@@ -397,10 +397,10 @@
  * Data section helpers
  */
 #define NOSAVE_DATA							\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	__nosave_begin = .;						\
 	*(.data..nosave)						\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	__nosave_end = .;
 
 #define CACHE_HOT_DATA(align)						\
@@ -603,7 +603,7 @@
 		*(.text.unknown .text.unknown.*)			\
 		TEXT_SPLIT						\
 		TEXT_UNLIKELY						\
-		. = ALIGN(PAGE_SIZE);					\
+		. = ALIGN(PAGE_SIZE_MAX);				\
 		TEXT_HOT						\
 		*(TEXT_MAIN .text.fixup)				\
 		NOINSTR_TEXT						\
@@ -677,7 +677,7 @@
  */
 #ifdef CONFIG_DEBUG_INFO_BTF_INLINE
 #define BTF_INLINE							\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.BTF.inline : AT(ADDR(.BTF.inline) - LOAD_OFFSET) {		\
 		BOUNDED_SECTION_BY(.BTF.inline, _BTF_inline)		\
 	}
@@ -693,7 +693,7 @@
 #define BTF_LINK_SIZE	(64 - 4 + 32 + 4)
 #endif
 #define BTF_INLINE_LINK						\
-	. = ALIGN(PAGE_SIZE);					\
+	. = ALIGN(PAGE_SIZE_MAX);				\
 	.BTF.inline.link : AT(ADDR(.BTF.inline.link) - LOAD_OFFSET) { \
 		__start_BTF_inline_link = .;				\
 		BYTE(0)						\
@@ -706,13 +706,13 @@
 
 #ifdef CONFIG_DEBUG_INFO_BTF
 #define BTF								\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.BTF : AT(ADDR(.BTF) - LOAD_OFFSET) {				\
 		BOUNDED_SECTION_BY(.BTF, _BTF)				\
 	}								\
 	BTF_INLINE							\
 	BTF_INLINE_LINK						\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.BTF_ids : AT(ADDR(.BTF_ids) - LOAD_OFFSET) {			\
 		*(.BTF_ids)						\
 	}
@@ -807,9 +807,9 @@
 	. = ALIGN(bss_align);						\
 	.bss : AT(ADDR(.bss) - LOAD_OFFSET) {				\
 		BSS_FIRST_SECTIONS					\
-		. = ALIGN(PAGE_SIZE);					\
+		. = ALIGN(PAGE_SIZE_MAX);				\
 		*(.bss..page_aligned)					\
-		. = ALIGN(PAGE_SIZE);					\
+		. = ALIGN(PAGE_SIZE_MAX);				\
 		*(.dynbss)						\
 		*(BSS_MAIN)						\
 		*(COMMON)						\
@@ -1046,9 +1046,9 @@
  */
 #ifdef CONFIG_AMD_MEM_ENCRYPT
 #define PERCPU_DECRYPTED_SECTION					\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	*(.data..percpu..decrypted)					\
-	. = ALIGN(PAGE_SIZE);
+	. = ALIGN(PAGE_SIZE_MAX);
 #else
 #define PERCPU_DECRYPTED_SECTION
 #endif
@@ -1132,7 +1132,7 @@
  */
 #define PERCPU_INPUT(cacheline)						\
 	__per_cpu_start = .;						\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	*(.data..percpu..page_aligned)					\
 	. = ALIGN(cacheline);						\
 	__per_cpu_hot_start = .;					\
@@ -1156,7 +1156,7 @@
  * sharing between subsections for different purposes.
  */
 #define PERCPU_SECTION(cacheline)					\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.data..percpu	: AT(ADDR(.data..percpu) - LOAD_OFFSET) {	\
 		PERCPU_INPUT(cacheline)					\
 	}
@@ -1173,15 +1173,15 @@
  * All sections are combined in a single .data section.
  * The sections following CONSTRUCTORS are arranged so their
  * typical alignment matches.
- * A cacheline is typical/always less than a PAGE_SIZE so
+ * A cacheline is typical/always less than a PAGE_SIZE_MAX so
  * the sections that has this restriction (or similar)
- * is located before the ones requiring PAGE_SIZE alignment.
- * NOSAVE_DATA starts and ends with a PAGE_SIZE alignment which
+ * is located before the ones requiring PAGE_SIZE_MAX alignment.
+ * NOSAVE_DATA starts and ends with a PAGE_SIZE_MAX alignment which
  * matches the requirement of PAGE_ALIGNED_DATA.
  *
  * use 0 as page_align if page_aligned data is not used */
 #define RW_DATA(cacheline, pagealigned, inittask)			\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.data : AT(ADDR(.data) - LOAD_OFFSET) {				\
 		INIT_TASK_DATA(inittask)				\
 		NOSAVE_DATA						\
diff --git a/include/linux/linkage.h b/include/linux/linkage.h
index 53fe1f48fd28..3673440789c3 100644
--- a/include/linux/linkage.h
+++ b/include/linux/linkage.h
@@ -36,8 +36,8 @@
 		  __stringify(name))
 #endif
 
-#define __page_aligned_data	__section(".data..page_aligned") __aligned(PAGE_SIZE)
-#define __page_aligned_bss	__section(".bss..page_aligned") __aligned(PAGE_SIZE)
+#define __page_aligned_data	__section(".data..page_aligned") __aligned(PAGE_SIZE_MAX)
+#define __page_aligned_bss	__section(".bss..page_aligned") __aligned(PAGE_SIZE_MAX)
 
 #ifndef __bss_pgtbl
 #define __bss_pgtbl		__page_aligned_bss
diff --git a/include/linux/percpu-defs.h b/include/linux/percpu-defs.h
index dbe3267a0a13..9e15c10ca6a5 100644
--- a/include/linux/percpu-defs.h
+++ b/include/linux/percpu-defs.h
@@ -153,11 +153,11 @@
  */
 #define DECLARE_PER_CPU_PAGE_ALIGNED(type, name)			\
 	DECLARE_PER_CPU_SECTION(type, name, "..page_aligned")		\
-	__aligned(PAGE_SIZE)
+	__aligned(PAGE_SIZE_MAX)
 
 #define DEFINE_PER_CPU_PAGE_ALIGNED(type, name)				\
 	DEFINE_PER_CPU_SECTION(type, name, "..page_aligned")		\
-	__aligned(PAGE_SIZE)
+	__aligned(PAGE_SIZE_MAX)
 
 /*
  * Declaration/definition used for per-CPU variables that must be read mostly.
