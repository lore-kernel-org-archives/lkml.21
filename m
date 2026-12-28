Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798434358;
	b=B8HH2k5O9/ZWNwGg519zU+EIuVy35QU+reQaE1AIyGij48MFt+JamZJUjdvDQMRREIBY
	 TnR7H0uBby29/KXzf0tYHcumqtJuyr4hvfYRYtBJm7L97eA1bWB7i/cAPpSGKY9O97DK6
	 3fwoIiO4M33CxvjhLDSX7kH7t7GKjy7WT4hjbrqL1exON5rpHul1ctaXZAjdXSLGQ95Ll
	 Nl2f4YdeTGLpE8SSROA7jUHaqQEjIfzoD/aSNH/R8Z7XHpkUDq/2403GhnDg/VfhZVC7O
	 f0coweYcECyvb829KM5klS4PHf7YaiA3eN+2yDiUY4IaLrX2zxUUuTN1e0XGi3Zw7Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798434358;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dr3rtTvI4KYS89gVOcU8kbBr9MuRqWRkfyEPO18yyXo=;
	b=ooLw6G962ezrPNs/ARrQeCvS5bAOwRdM+t7m3nF5zdcaANTy6ZTOPf5mOtTs8NfYaSL7
	 83JxeulmPP4E0Ohwx4SyifSAThcePlQuq01pB0dVmZeQv+Gey9GciycUL0qYToxKTo1Pi
	 4jGEh1OcthJ2t8i2r/deG+hwWvbdiZhlkMhoRT9ibkEkpp/7YAeb/NU+Fj7oMm3i8dOvu
	 mT+5BS8myS01CK5Hiq88Xc5vpuMu1vnkerplFEzliUbqcQcZ6z285BcVVEjP9abJnIp0i
	 EPzNb8R5v6G+by1HG1cRAfva9olNFwieaN9IYC/D6URPEF0ivaAUt5nUfOSl9qiX8+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	arc=none smtp.remote-ip=109.224.244.26
Received: from mail-24426.protonmail.ch (mail-24426.protonmail.ch [109.224.244.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A543D606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A543D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=a63xwmgwsve53dnnu2omwj5poq.protonmail2; t=1798434354;
	x=1798693554; bh=dr3rtTvI4KYS89gVOcU8kbBr9MuRqWRkfyEPO18yyXo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=RhdPgbEkxL6UOsrTIobgMfa4MHTm/fDT2UJ1cg9+A0MGOYx5v+EtpIzxGPZ2VFJ9S
	 a2BdsynEoxG6inPo/G6SegrM4WQ26UBWiaqZ/0dZEtY4SP+Dze2codUZFWrOWSjXaf
	 l6En5iX4NkLbym+hWuGpqSz+pfLsIWIWKK3/7fajTrSsNajwpY1FLsPN7qUK+9kINX
	 3IusrkxHcgc20KxK8pUNm0ia+UOAEj0s1eLyWVtce6W89VBSJl6tCs4V7DPcfbBA7Q
	 sLfwuLBZoqhVWBctMBh5bLHt4T5zHRlzcWEBMYTJeF03vA2uxCfq3xtwkxPMKi3J1V
	 95ECwNvfswQzg==
Date: Mon, 28 Dec 2026 05:05:48 +0000
To: "seanjc@google.com" <seanjc@google.com>, "pbonzini@redhat.com" <pbonzini@redhat.com>
From: Yuma Kurogome <yuma.kurogome@proton.me>
Cc: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] KVM: x86/mmu: Don't eagerly split huge pages that are being invalidated
Message-ID: <40x2LAZjIf4hFW2_cA5cB-ZzdnnT6a8Oy6ueB43WQCn97L0HiLdpE30IacCR2fS2W3aBmb0NNOkmBGA5kY-cZBfL4Odq-93-IEoutzZyyfw=@proton.me>
Feedback-ID: 204489101:user:proton
X-Pm-Message-ID: 88b3e69bebdcb52830074d500936666efa319935
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Skip huge pages that overlap an in-progress mmu_notifier invalidation when
splitting huge pages in the shadow MMU.

kvm_unmap_gfn_range() walks the rmaps from 4KiB up to the largest level,
and may drop mmu_lock along the way.  If a huge page is split after its
4KiB rmaps have been processed, the invalidation sees neither the new 4KiB
SPTEs nor the huge SPTE that they replaced.  The SPTEs then outlive the
invalidation.

Splitting is best effort, and huge SPTEs that weren't split are
write-protected afterwards.

Fixes: 548f87f667a3 ("KVM: x86/mmu: Honor NEED_RESCHED when zapping rmaps a=
nd blocking is allowed")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yuma Kurogome <yuma.kurogome@proton.me>
---
 arch/x86/kvm/mmu/mmu.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 9a5c13e67536c..37f9bdc88cffc 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -7505,6 +7505,7 @@ static bool shadow_mmu_try_split_huge_pages(struct kv=
m *kvm,
 =09struct rmap_iterator iter;
 =09struct kvm_mmu_page *sp;
 =09u64 *huge_sptep;
+=09gfn_t gfn;
 =09int r;
=20
 restart:
@@ -7527,6 +7528,21 @@ restart:
 =09=09if (sp->role.invalid)
 =09=09=09continue;
=20
+=09=09/*
+=09=09 * Don't split huge pages that are being invalidated.  The
+=09=09 * invalidation walks rmaps from 4KiB up to the largest level
+=09=09 * and may drop mmu_lock along the way, i.e. it may have already
+=09=09 * processed the 4KiB rmaps and so would never see, and never
+=09=09 * zap, the new SPTEs.  Splitting is best effort, skipping a
+=09=09 * huge page is ok as it is still write-protected afterwards.
+=09=09 */
+=09=09gfn =3D kvm_mmu_page_get_gfn(sp, spte_index(huge_sptep));
+=09=09if (kvm->mmu_invalidate_in_progress &&
+=09=09    gfn < kvm->mmu_invalidate_range_end &&
+=09=09    gfn + KVM_PAGES_PER_HPAGE(sp->role.level) >
+=09=09    kvm->mmu_invalidate_range_start)
+=09=09=09continue;
+
 =09=09r =3D shadow_mmu_try_split_huge_page(kvm, slot, huge_sptep);
=20
 =09=09/*

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
--=20
2.34.1


