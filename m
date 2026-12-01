Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136609;
	b=qlE5suyxY00BZx4Y5fcX/y6LvuUiWG7qnD7Qu4WBgSdKauRKgBgsW9ssAYIJEccJq0si
	 Io4F1PCLu4lr30FZ6mfwFifGV0ExyJk3tT/CWvFZIasCnYSDLgwG5TxkL2iyvIM8beBsB
	 NK/bnMxzOvn0qdTUFcfDCxTRLbJI8ZUwhFsO+liUmB6P9OQsZ97XBGWCI9Z4DYqJpC97L
	 U5Bu5HcnqVxJY8ImhKqKO554pdedYo4wAmjYXw/GPu3hkcMOQnj0dPhCnskpGCeR2TtGx
	 1QxUGxcpbnfHLMPIjZyI/KVmxOfrshDP48B+FoyNWnHZKPp0JZcZhZZaKS43xnZuKdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7A3xrvBUk+SYpxbw0pyX4x8tZZfeUeczaBQGrRPE04Y=;
	b=t8waGlJUu9PiVAiu7ZfuZERGSMGsmvsWZg2sV8Zxh0HUMzEWB49BbsPKgbkETAjKAhHU
	 XsmsXbPIRQmtkKbbjLXX7HhXFP3MNNsO25GgzcmVPe+G/d3OKox0EdYo9Ax3ZWgCLLYLi
	 UW9qBJl+I1AhaOfvYRuYKnpaA1fvTeASiRCmqysh/A6DWwUtvGAGg12SPhYrNcZJV9XdV
	 F2+V6aFQmaZs0+ot1UdyQ9t+vEWE9L947YXtkVwcawMv06GDFV4DtilM4Z0FkWlY9Z7U6
	 UOzRwezT99OJ8L+rvldr8dtyJPv38IPkJg6IfG0iqaB/1CTzvpGpLIkkOQSwbhpLdeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KQnY63ze;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EB0606A69D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3EB0606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KQnY63ze
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c4d288b67ccso195903966b.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136607; x=1796741407; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7A3xrvBUk+SYpxbw0pyX4x8tZZfeUeczaBQGrRPE04Y=;
        b=KQnY63zeb/9ytbePe4foPmdso1/6iCynz6BIBWIHs2msUMfM/Q7Y5QyhsXUcUcsoD3
         rYU+t/a2rORS6tZZ7Lw772Dq0Y1OxJQxjhOQuIXdZXSW0wwVAYo7MbitxUTWaUsbzUSI
         biuu5utOSL+bp4D7Hcnvbe/wky82kCakxQwWuJcoU/aHDuXHiguY7nUbgqX870qyh0Xi
         KZYZdbSevX9MrIXhROOnN2zedeUoQMUTKeFTC9h63S8ewbKJZlI2XQ+I9hwmw1BtW5v6
         tWgNpcwhVmHdn3FWku+Te3lj3p0ojKqR63yxGIzK0BNhgawkUrXx36NTs4S5VUn/cIPN
         L3cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136607; x=1796741407;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7A3xrvBUk+SYpxbw0pyX4x8tZZfeUeczaBQGrRPE04Y=;
        b=errn7D1Ev+ojTn/Fxl27JLn9V28HFXML//Y1r/5u+F3so3Y1woHFqrQA4GgiANKWG/
         8DTqCUsAxp9jBI2C2r1xy8oeHuMRJCOVoJItpgmSuHCtEl4x8Ao+ZV0rMApbrxWzNES4
         hsB0aE8jgUI6ZPTu2rgjiK2+hDz11Wupwx0Qavodfn0jlcOdkKRPGtazDO3K9gQrxWtT
         LVYjiUmL4tp+Tyt6ixHxBW6qTnuibSqv2L2s9ik7sAK1ZmrVawlDyrBHOUQTcqxFA9nS
         WkTazUeNcJ0pVGpelaY/dv+9OMCF6KgkVmLrsaseIy2T7HDIVz3Oyk2OYsNmhUs5mvlj
         6ABQ==
X-Forwarded-Encrypted: i=1; AL+hErG4yP6ZpDrCoS7WDwzJarSD5V1GKLXnU/kkHPfpXJ0RbhPNkvj8S7p9wVYZbHbCMa5xt7D+XdSfXVwsIA0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/s8bA9eE5j070nGP2ifSQZf9LS1VZJXgWIA5Rjnhf9joNdA1Jm
	7pXikDbdCNlGMYPH+Fvn24PwsfakrW5AhGkJAz3uOf8taljsnF+66ek9lvZ417yY3GEL5IN7aiw
	O+A==
X-Received: from ejis5.prod.google.com ([2002:a17:906:2ec5:b0:c4d:1fbc:e718])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:9693:b0:c52:1f8a:6597
 with SMTP id a640c23a62f3a-c521f8a67c1mr321449766b.4.1796136606542; Tue, 01
 Dec 2026 06:50:06 -0800 (PST)
Date: Tue, 01 Dec 2026 15:49:20 +0100
In-Reply-To: <20261201-mte-page-api-v1-0-5e38d19462ea@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-mte-page-api-v1-0-5e38d19462ea@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-api-v1-4-5e38d19462ea@google.com>
Subject: [PATCH 4/4] arm64: Introduce mte_[tag_]clear_page[s]()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The MTE ISA provides two fundamental categories of bulk operations:

  1. setting allocation tags (DC GVA, STGM, ST2G) and
  2. setting allocation tags while zeroing data (DC GZVA, STZGM, STZ2G)

such that it is natural to have 2 core C primitives, one for each.

Introduce the latter, with support for arbitrary tags and multi-page
ranges, implemented through the reworked mte_zero_clear_page_tags() asm
routine, with a C wrapper for argument prepping.

Provide a single-page variant, mte_tag_clear_page(), for convenience.

Since these functions have the combined effects of mte_tag_page[s]() and
clear_page[s](), name them mte_tag_clear_page[s](). This aligns with
the arch-agnostic tag_clear_highpages() and keeps the term "clear" for
data (instead of "zero"), similarly to common kernel mm APIs such as
clear_page[s](), clear_highpage(), clear_user_page(), etc.

Provide concise and convenient "clear-all" helpers: mte_clear_page[s]().

In total, this results in the following API and effects:

                      function                 data       tags
       --------------------------------      ------     ------
               clear_page[s](p[, n])           0          -
           mte_clear_page[s](p[, n])           0          0
       mte_tag_clear_page[s](p[, n], t)        0          t
             mte_tag_page[s](p[, n], 0)        -          0
             mte_tag_page[s](p[, n], t)        -          t

Define a temporary compatibility wrapper for mte_zero_clear_page_tags().

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h | 28 ++++++++++++++++++++++++++++
 arch/arm64/include/asm/mte.h         |  4 ----
 arch/arm64/lib/mte.S                 | 11 ++++-------
 arch/arm64/mm/proc.S                 |  8 ++++----
 4 files changed, 36 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index f66e606969c8..f491682ba418 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -24,16 +24,44 @@ static __always_inline void mte_tag_pages(void *addr, u=
nsigned long npages,
 	} while (--npages);
 }
=20
+void __mte_tag_clear_page(void *p);
+static __always_inline void mte_tag_clear_pages(void *addr,
+						unsigned long npages, u8 tag)
+{
+	addr =3D mte_tagged(addr, tag);
+	do {
+		__mte_tag_clear_page(addr);
+		addr +=3D PAGE_SIZE;
+	} while (--npages);
+}
+
 #else /* CONFIG_ARM64_MTE */
=20
 static inline void mte_tag_pages(void *addr, unsigned long n, u8 tag) { }
+static inline void mte_tag_clear_pages(void *addr, unsigned long n, u8 tag=
) { }
=20
 #endif /* CONFIG_ARM64_MTE */
=20
+static __always_inline void mte_clear_pages(void *addr, unsigned long npag=
es)
+{
+	mte_tag_clear_pages(addr, npages, 0);
+}
+
 #define mte_clear_page_tags(p)		mte_tag_page(p, 0)
 static __always_inline void mte_tag_page(void *addr, u8 tag)
 {
 	mte_tag_pages(addr, 1, tag);
 }
=20
+static __always_inline void mte_tag_clear_page(void *addr, u8 tag)
+{
+	mte_tag_clear_pages(addr, 1, tag);
+}
+
+#define mte_zero_clear_page_tags(p)	mte_clear_page(p)
+static __always_inline void mte_clear_page(void *addr)
+{
+	mte_clear_pages(addr, 1);
+}
+
 #endif /* __ASM_MTE_TAGGING_H */
diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
index 3d98d5b8768f..d84f12f20277 100644
--- a/arch/arm64/include/asm/mte.h
+++ b/arch/arm64/include/asm/mte.h
@@ -92,7 +92,6 @@ static inline bool try_page_mte_tagging(struct page *page=
)
 	return false;
 }
=20
-void mte_zero_clear_page_tags(void *addr);
 void mte_clear_folio_tags(struct folio *folio);
 void mte_sync_tags(pte_t pte, unsigned int nr_pages);
 void mte_copy_page_tags(void *kto, const void *kfrom);
@@ -123,9 +122,6 @@ static inline bool try_page_mte_tagging(struct page *pa=
ge)
 {
 	return false;
 }
-static inline void mte_zero_clear_page_tags(void *addr)
-{
-}
 static inline void mte_clear_folio_tags(struct folio *folio)
 {
 }
diff --git a/arch/arm64/lib/mte.S b/arch/arm64/lib/mte.S
index 2bd59b877ab6..012577641b6b 100644
--- a/arch/arm64/lib/mte.S
+++ b/arch/arm64/lib/mte.S
@@ -38,13 +38,10 @@ SYM_FUNC_START(__mte_tag_page)
 SYM_FUNC_END(__mte_tag_page)
=20
 /*
- * Zero the page and tags at the same time
- *
- * Parameters:
- *	x0 - address to the beginning of the page
+ * Tag a page and clear its data.
+ *	x0 - page address (pre-tagged)
  */
-SYM_FUNC_START(mte_zero_clear_page_tags)
-	and	x0, x0, #(1 << MTE_TAG_SHIFT) - 1	// clear the tag
+SYM_FUNC_START(__mte_tag_clear_page)
 	mrs	x1, dczid_el0
 	tbnz	x1, #4, 2f	// Branch if DC GZVA is prohibited
 	and	w1, w1, #0xf
@@ -61,7 +58,7 @@ SYM_FUNC_START(mte_zero_clear_page_tags)
 	tst	x0, #(PAGE_SIZE - 1)
 	b.ne	2b
 	ret
-SYM_FUNC_END(mte_zero_clear_page_tags)
+SYM_FUNC_END(__mte_tag_clear_page)
=20
 /*
  * Copy the tags from the source page to the destination one
diff --git a/arch/arm64/mm/proc.S b/arch/arm64/mm/proc.S
index 12aacc74f764..85b8be719a1e 100644
--- a/arch/arm64/mm/proc.S
+++ b/arch/arm64/mm/proc.S
@@ -50,10 +50,10 @@
=20
 #ifdef CONFIG_ARM64_MTE
 /*
- * The mte_zero_clear_page_tags() implementation uses DC GZVA, which relie=
s on
- * TBI being enabled at EL1.  TCMA1 is needed to treat accesses with the
- * match-all tag (0xF) as Tag Unchecked, irrespective of the SCTLR_EL1.TCF
- * setting.
+ * MTE tagging routines pass tagged kernel addresses to DC G(Z)VA, which w=
ould
+ * trigger TTBR1 level 0 translation faults unless we set TBI1. TCMA1 is n=
eeded
+ * to treat accesses with the match-all tag (0xF) as Tag Unchecked, irresp=
ective
+ * of the SCTLR_EL1.TCF setting.
  */
 #define TCR_MTE_FLAGS TCR_EL1_TCMA1 | TCR_EL1_TBI1 | TCR_EL1_TBID1
 #else

--=20
2.56.1.839.g22a8290db9-goog

