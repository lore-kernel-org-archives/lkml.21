Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136999;
	b=5P37s8anRO/lfblIZL49kKPvEqJk8phQfGz5Rq+GyPq9UhTQsx/febQwaLdAIRGP6b0s
	 auTY59ULbTmlfVtPWywQpKUHULn4plaLPopq+4Wv/PboFYiwZkZ0hCS+NT8+0+N8EwUdv
	 bs0XkII9AiEoKxCcZuyA5TPZMtm/13fFu50TAHKY+JZMinH5KH3KIEDw5qZdgSgWtLXiz
	 oCuhO9rB1vxfgfNyuMdHitTGfCcYb5p/p0uD4fIMQHMBUeAlZFRGXih84j1a2Cyh2C/yz
	 vUDu4NHnh80m1ZsH8fBNYZJukCn7JX07wO2p6+31yZ4XXrT96NWMuqJ9nCKApaO0THw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=xNkCqIy9lFIld/v3JCeJp689DCWLRUyxuB6QlQmVCdA=;
	b=uDvdjVjKtF/Z8yK6T/9fZvTQLZtznX5QxeklEEcYzQMj0L+zYI2EvooMS08RVLhp/3Al
	 MDKGbu/gxaqWpwJsaoXCbl/Qqe75iBQN9BaaGhYIXeHjXRa+R504TMgjTs5/amCowtz16
	 Z/UuJdRO7QZY2Xk5FeA402PySZ1HjicUZRuy4asYdSVsd5Dbp53mIlqkFnFp1t3m5HEWl
	 e4n5NcqZRN4g4NUk2uO89rpDMFPskmAsaHQ5lHcFb3pHc2Dxk1EB7bUeeElEXpk29y6G0
	 SlswMzTxE7nWRaNm+rZoznGoE663PikT0D1LtcP+19qJqnhMe/pC42FRPgOcIQas6jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NT1uPBdL;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F8C606A337
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F8C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NT1uPBdL
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c50e035a2d5so1097367566b.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136998; x=1796741798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xNkCqIy9lFIld/v3JCeJp689DCWLRUyxuB6QlQmVCdA=;
        b=NT1uPBdLEsoWZP4f6vdpcAfwt/PIWO9s+nTvzf5MVa8mVHvZDlBhDbcpkBAu1PyjR7
         cDvA1l4GZd+GUFwsP3lb2QZhGPefqvv5g45vgFS3+3mr3fNOVGdzIEl9k/9amJK8AUA9
         XoZSvQ7hGS9XPd/DwK5q8yGw7xaLzu3NuhgolqR7EpwYnc4oTscNMHy9WKO4FpzOUvl+
         2tJLm0ic+6p3mOjmeslfCNCI+r8cFtITHvBU8SPqZCs+P8bSZu9tB/ILuqS7uTE9rIrG
         33UBtQla8p/BASAAlWDtk8VSGzgg3pA8mcdaoFrHdsCDBussedpyQkObyMrc8WByzTkl
         IGHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136998; x=1796741798;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xNkCqIy9lFIld/v3JCeJp689DCWLRUyxuB6QlQmVCdA=;
        b=CWg8/ZA+W8TcL1y5GD3thakh5uQYbgGit/iDUjOaOt7sxgM5R5DwV2tdvh+7C9NZ3O
         MFwQEWIUaT+s88yH43F8EyiGiYYSnjVNn06tU7l8+ecg9nMO/mM710VT3ZOd1LChSj6I
         KDWQ+nYqaCcSzjrFNnzyZ+Gj0SVULY5AY1tGJ2wF2Nd12I2xLevBEXR1MuSwf+6PxyAf
         W9Vz5k5tIiJ6HMoZgSljPwZ8IBotwlTDquQjP+HvEhNH7hpAK2RvxmF0attcrnAACQ56
         t5g82sKoBvuvM4PYCQcMA5unDmCP0dghTcwIvW8dj+dYwr9rslolU++2BZGAP5WhnSoI
         jBkA==
X-Forwarded-Encrypted: i=1; AL+hErGpKZLhslOaGi3HjX8NbgaXE2iMjROt//8i76yFf4MbnaxpR0WBTYtPsmMlHfOkciVzWMPGQivMhJzB+qQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/C7NPRqAN3gar2rsfKL0lZ/boJhrgVkAHr7befnjAtiNnzhTOa
	r2zBmlN/OtZQqTdNwwNcXB199QV1Yh7o3uXE99mCwvCuEQN5Gk8w9M9sf6Yw7LtCsokL8ml6dbG
	acQ==
X-Received: from ejcfz40.prod.google.com ([2002:a17:907:95a8:b0:c50:519f:2852])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:96a0:b0:c51:3cf8:7d07
 with SMTP id a640c23a62f3a-c513cf87f18mr2816586766b.29.1796136997476; Tue, 01
 Dec 2026 06:56:37 -0800 (PST)
Date: Tue, 01 Dec 2026 15:56:24 +0100
In-Reply-To: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-helpers-v1-2-5aab4a7a7ebc@google.com>
Subject: [PATCH 2/3] arm64: Introduce mte_tag_[clear_]folio()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Will Deacon <will@kernel.org>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	Marc Zyngier <maz@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, kvmarm@lists.linux.dev, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Add mte_tag_[clear_]page[s]() wrappers for struct folio *. This should
prevent issues like what commit cbf47fe57a56 ("KVM: arm64: Clear the
whole hugetlb folio when sanitising MTE tags") had to fix.

Use this API in place of the other ones where beneficial.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h | 15 +++++++++++++++
 arch/arm64/include/asm/mte.h         |  4 ----
 arch/arm64/kernel/mte.c              |  7 +------
 arch/arm64/kvm/guest.c               |  2 +-
 arch/arm64/kvm/mmu.c                 |  2 +-
 5 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index 112ee5f3fe86..0b429f8104f7 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -67,6 +67,21 @@ static __always_inline void mte_clear_highpages(struct p=
age *page,
 	mte_clear_pages(page_address(page), npages);
 }
=20
+static __always_inline void mte_tag_folio(struct folio *folio, u8 tag)
+{
+	mte_tag_pages(folio_address(folio), folio_nr_pages(folio), tag);
+}
+
+static __always_inline void mte_tag_clear_folio(struct folio *folio, u8 ta=
g)
+{
+	mte_tag_clear_pages(folio_address(folio), folio_nr_pages(folio), tag);
+}
+
+static __always_inline void mte_clear_folio(struct folio *folio)
+{
+	mte_clear_pages(folio_address(folio), folio_nr_pages(folio));
+}
+
 #define mte_clear_page_tags(p)		mte_tag_page(p, 0)
 static __always_inline void mte_tag_page(void *addr, u8 tag)
 {
diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
index d84f12f20277..c63a077f50ca 100644
--- a/arch/arm64/include/asm/mte.h
+++ b/arch/arm64/include/asm/mte.h
@@ -92,7 +92,6 @@ static inline bool try_page_mte_tagging(struct page *page=
)
 	return false;
 }
=20
-void mte_clear_folio_tags(struct folio *folio);
 void mte_sync_tags(pte_t pte, unsigned int nr_pages);
 void mte_copy_page_tags(void *kto, const void *kfrom);
 void mte_thread_init_user(void);
@@ -122,9 +121,6 @@ static inline bool try_page_mte_tagging(struct page *pa=
ge)
 {
 	return false;
 }
-static inline void mte_clear_folio_tags(struct folio *folio)
-{
-}
 static inline void mte_sync_tags(pte_t pte, unsigned int nr_pages)
 {
 }
diff --git a/arch/arm64/kernel/mte.c b/arch/arm64/kernel/mte.c
index f39f1025a5e9..fef26b574106 100644
--- a/arch/arm64/kernel/mte.c
+++ b/arch/arm64/kernel/mte.c
@@ -37,11 +37,6 @@ DEFINE_STATIC_KEY_FALSE(mte_async_or_asymm_mode);
 EXPORT_SYMBOL_GPL(mte_async_or_asymm_mode);
 #endif
=20
-void mte_clear_folio_tags(struct folio *folio)
-{
-	mte_tag_highpages(folio_page(folio, 0), folio_nr_pages(folio), 0);
-}
-
 void mte_sync_tags(pte_t pte, unsigned int nr_pages)
 {
 	struct page *page =3D pte_page(pte);
@@ -51,7 +46,7 @@ void mte_sync_tags(pte_t pte, unsigned int nr_pages)
 	if (folio_test_hugetlb(folio)) {
 		/* A hugetlb folio is marked tagged as a whole, so clear every page */
 		if (folio_try_hugetlb_mte_tagging(folio)) {
-			mte_clear_folio_tags(folio);
+			mte_tag_folio(folio, 0);
 			folio_set_hugetlb_mte_tagged(folio);
 		}
=20
diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index fc6d067b97ef..78020e1abaa8 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -1065,7 +1065,7 @@ int kvm_vm_ioctl_mte_copy_tags(struct kvm *kvm,
 			 */
 			if (folio_test_hugetlb(folio)) {
 				if (folio_try_hugetlb_mte_tagging(folio))
-					mte_clear_folio_tags(folio);
+					mte_tag_folio(folio, 0);
 			} else {
 				try_page_mte_tagging(page);
 			}
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index e532ddb03963..f5e758d28b89 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1620,7 +1620,7 @@ static void sanitise_mte_tags(struct kvm *kvm, kvm_pf=
n_t pfn,
 	if (folio_test_hugetlb(folio)) {
 		/* A hugetlb folio is marked tagged as a whole, so clear every page */
 		if (folio_try_hugetlb_mte_tagging(folio)) {
-			mte_clear_folio_tags(folio);
+			mte_tag_folio(folio, 0);
 			folio_set_hugetlb_mte_tagged(folio);
 		}
 		return;

--=20
2.56.1.839.g22a8290db9-goog

