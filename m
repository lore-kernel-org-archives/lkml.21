Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136607;
	b=Ng5BXi3EEcJ9IkJJ2hIDKXiUCGSUvZZL3jJV0l0Esp1frqNUiKROZN7mYcHCPtsbEMwb
	 Pr0/bdYs1zRnj4bd3XuE0O3hfIOuzuQQd/ppGzdvVYqPKdV19ua16EcXCJ28Wwc5LyVTO
	 pSR4nZ8fDPfxkHZ/KzkWTA2UTUY/6EwBwCsr7jTy8uOVxtKeuWbeMCR7HR/D0w6c3ee2/
	 hzsT2aUECYkG50LAtFZ6/SFo5c2l8h4EdMiZ63ES0rFvKC593duRsSc1zc2O910FvFPrP
	 dKtDjU3Z/yLRdfa/oJ6pPNm5bERKjRTrQNVKHIwsNkiUU7LYjNbbLL0Bz+XNjd9Wk0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=6f0cNShyzn1ZLMvyng56fxFzctqWgfbfU7fnYIQfIYw=;
	b=OPpuvdk+/WRw4S/Qhn/sg1SDtL1uzZ1B5AFM1UDNsERlQJRTAHV9Anphava+YzCCndb0
	 s6KaqS0Z4m19oF7eLUy9cUQVZ6T7e6qPJ2KNgNFvH6kNxrfAPjGSNUevuFd3TkxApzA59
	 x/RMUKQ/oKzTnxGdkWZDFRbt6ai2dx0D+xA4YgjJPrXYktadmgh60LAPhyOXp3ikpCtkt
	 tXMdTKBw+tq/K8FVLrNjfGRMw8y+FGgQsdf478c6GRRCLZbVyzu0eSi4AFUaBrgoVlYYt
	 dfmGXT6v6VHJLtmzB210C149oSFxvw8ksvoQGvpa7WelJbu3Lt9LfrMJ4eryzRTkwQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7rvgGa0;
	arc=none smtp.remote-ip=209.85.208.71
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806A3606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 806A3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7rvgGa0
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6bb082d3146so4826072a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136606; x=1796741406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6f0cNShyzn1ZLMvyng56fxFzctqWgfbfU7fnYIQfIYw=;
        b=g7rvgGa0fmZAQ9pqjG240Qj8K8IPmpGDU9jKpzKJ78KjzqWS/tZyy5iOXvLWQWIvpT
         5818SqGmPFaSZ+Hxr/Oew4HDglMziPn+WRmtc7WF2I8/bB0kiwS7Qspcawa90GR5mVOc
         2o0XBHQCJIgEbQoUkf/g3EBXedHOfBPPyQ0QapdCk/VaQnolXfnrwnCM5AMsKkLi0tNJ
         /dDOhmM0W75mJAxPlVsXs1VozKLljRudF0PP9Pb2kUErb2iW1vYwc2lzzA3qIOxSL7GY
         27cfdeRXovaK7tbTBdJou1W86DDKo8Ut3Ri6nPiLYpc3o2m6TYgU+YoR0E0BZ+uccqH9
         lg+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136606; x=1796741406;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6f0cNShyzn1ZLMvyng56fxFzctqWgfbfU7fnYIQfIYw=;
        b=KwVZlyleaaOdViyqG4uOAClwgc6PGAQ/bnRL3iaqnQrP83brMDQzjRTv+z5RWl1D7O
         nNHUyZ0EZrNkoiZbXEjHt72JI7LSdTEhya0NF/0676iJTucb4whJO/8WR9SQ8FuMAXmB
         Ox8RErXYqJf3qNxa4Va1WSS1jLujv3V7pd39PIQVjouP4XcOO/Zo9Y+Pd7fjCyR1QrWk
         SjNpDYOgxfFmi98SgB3wTOX0NbccxHxa59yTH2FcawbT8615c7Vi04Wgh/O2AEv2C0tT
         peA5zP1Q8yPK7sp7SjkB39BREEaz4NYOe/6DyIdMfmjNDwjgOngyWeCdSzsteg46saxK
         iVRA==
X-Forwarded-Encrypted: i=1; AL+hErET/2MgKKUfzzqSg79Xq4M5QQ5zon8jI/rS2npE45XE3J0FhJ5QGU44vl56y/PP0r0G0J0uYwdIzbAubZ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MppuI8YeGUOJyAKLX9FyIewD77arZfdm4OqbGBogBgl0LQPgf
	2Cm5BOt0N76HqfV8cwCCivlKXBJIbUj3o5MokVToLTA9txW55yXmRT7FjPBPVmt3tUSI7kqFI1e
	V3w==
X-Received: from edev2-n1.prod.google.com ([2002:a05:6402:a2c2:10b0:6bb:ea25:c0b])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:51cd:b0:6ba:447c:5b72
 with SMTP id 4fb4d7f45d1cf-6ba447c66f8mr28669264a12.38.1796136605528; Tue, 01
 Dec 2026 06:50:05 -0800 (PST)
Date: Tue, 01 Dec 2026 15:49:19 +0100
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
Message-ID: <20261201-mte-page-api-v1-3-5e38d19462ea@google.com>
Subject: [PATCH 3/4] arm64: Introduce mte_tag_page[s]()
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

Introduce the former, with support for arbitrary tags and multi-page
ranges, implemented through the reworked mte_clear_page_tags() asm
routine, with a C wrapper for argument prepping.

Provide a single-page variant, mte_tag_page(), for convenience.

Define a temporary compatibility wrapper for mte_clear_page_tags().
Note that the new name is now more consistent with PG_mte_tagged and
related helpers set_page_mte_tagged() or folio_set_hugetlb_mte_tagged().

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h | 26 ++++++++++++++++++++++++++
 arch/arm64/include/asm/mte.h         |  1 -
 arch/arm64/lib/mte.S                 | 15 ++++++++-------
 3 files changed, 34 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index 5da9c6433fb8..f66e606969c8 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -10,4 +10,30 @@
=20
 #include <asm/mte.h>
=20
+#ifdef CONFIG_ARM64_MTE
+
+void __mte_tag_page(void *p, u64 t);
+static __always_inline void mte_tag_pages(void *addr, unsigned long npages=
,
+					  u8 tag)
+{
+	u64 tags =3D 0x1111111111111111ULL * tag;
+
+	do {
+		__mte_tag_page(addr, tags);
+		addr +=3D PAGE_SIZE;
+	} while (--npages);
+}
+
+#else /* CONFIG_ARM64_MTE */
+
+static inline void mte_tag_pages(void *addr, unsigned long n, u8 tag) { }
+
+#endif /* CONFIG_ARM64_MTE */
+
+#define mte_clear_page_tags(p)		mte_tag_page(p, 0)
+static __always_inline void mte_tag_page(void *addr, u8 tag)
+{
+	mte_tag_pages(addr, 1, tag);
+}
+
 #endif /* __ASM_MTE_TAGGING_H */
diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
index ff3d78329be0..3d98d5b8768f 100644
--- a/arch/arm64/include/asm/mte.h
+++ b/arch/arm64/include/asm/mte.h
@@ -18,7 +18,6 @@
=20
 #include <asm/pgtable-types.h>
=20
-void mte_clear_page_tags(void *addr);
 unsigned long mte_copy_tags_from_user(void *to, const void __user *from,
 				      unsigned long n);
 unsigned long mte_copy_tags_to_user(void __user *to, void *from,
diff --git a/arch/arm64/lib/mte.S b/arch/arm64/lib/mte.S
index 5018ac03b6bf..2bd59b877ab6 100644
--- a/arch/arm64/lib/mte.S
+++ b/arch/arm64/lib/mte.S
@@ -24,17 +24,18 @@
 	.endm
=20
 /*
- * Clear the tags in a page
- *   x0 - address of the page to be cleared
+ * Tag a page.
+ *	x0 - page address
+ *	x1 - tags (pre-populated for every granule in a GMID_EL1.BS block)
  */
-SYM_FUNC_START(mte_clear_page_tags)
-	multitag_transfer_size x1, x2
-1:	stgm	xzr, [x0]
-	add	x0, x0, x1
+SYM_FUNC_START(__mte_tag_page)
+	multitag_transfer_size x2, x3
+1:	stgm	x1, [x0]
+	add	x0, x0, x2
 	tst	x0, #(PAGE_SIZE - 1)
 	b.ne	1b
 	ret
-SYM_FUNC_END(mte_clear_page_tags)
+SYM_FUNC_END(__mte_tag_page)
=20
 /*
  * Zero the page and tags at the same time

--=20
2.56.1.839.g22a8290db9-goog

