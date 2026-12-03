Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306663;
	b=M1mffVDvFCIZZR3pSWCY92Rzyr0ZQ4MGmig5rSjSq5dXcXCr7gqUiZIirJwh65h5ZLLL
	 EeHqfvPNzXRfR04ODsE5W8auZ01LrYOO3CtM6+1bDHC+B/pEPgu/P8MXPhDypqiInw6BP
	 IJCDZQ759hxzzM5JA9sGo5EESHpUP/6v1yFZeMqaYwuHzY7+cKhAcQ+JPZtl4+LrNUaYI
	 juWlug2t++vn1MPzC6NIcbM9nPzHfSRy71czWjCMNa5uaL7+KdadOfsr3Z3DVIYZSbObk
	 x8XePzb9kPmbtMzh+CLAkDRGLvCGlXsqlSjdmq7dKZFvJrz15xWAfc7q+RLZkD9im7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3e3Mcsi+3XFHsa1DMZwb6SdtvsFfh0tlFSZFPudF3gY=;
	b=H4y8/V+6ZGLwR2sktAeRCTdRC1AKOC3A98ybAY3Zx1o05uXczR5L66+hYntaLIOfWbhd
	 6P6+PMUduQEfDI/af+k6imRPaNyybyx39gCsUtW6BixNNxcub0B3SJlEuBdVdVl5gke4Y
	 eWytbrc4Yd3gKayBqoUb3sOjKS1MESUpU1XvX8y8NarxGwo1XmOtZ6vibL1AH3QQHoLz/
	 PEP3RCT47cZu8tIRTTpwtA1y0n7G5LSjvhRuVWudwa81zdG20pPfQgaNM0GwR9Qyfo2ku
	 HQkljbohDrfCaIB3tdTA+OcSqoVApBXpVWF0CpMa3lSC70mE5LY+yIewDovtDmxy12g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ObtSTv/p";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008F4606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 008F4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObtSTv/p
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so8156159a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796306662; x=1796911462; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3e3Mcsi+3XFHsa1DMZwb6SdtvsFfh0tlFSZFPudF3gY=;
        b=ObtSTv/pXX8ddkgrPQIFrTWasSj4jxy0+T6JX87y7FBgnkAtVjegAIODKm6itbbDkM
         Fx9xiGMliZX/nSD4E/BhN1aZe7PfjpQ0ZZUomRJxs0dGvFw1oolU8L79o3FgfC18TL3e
         EeAq15Pkz4Pri6VeAkSc5QpbZV45UmACzb9HxpqVFvtzM/OpS0xDVS4ILqb3tKmHCVEF
         z8PQPvWFUBjDlLyoM315cl9KvZ3Vu48v4aXUtxtpQqrzsv3ZunloY+gzHdyx9Zq6jM4I
         Zc4KodPkx5+hUAMKrMUJaA9RMm6qmAVu7AJD2hbIs6w8O4MSwu4yVbxaYhseLDmUrIei
         Vf5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306662; x=1796911462;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3e3Mcsi+3XFHsa1DMZwb6SdtvsFfh0tlFSZFPudF3gY=;
        b=SN2j0DldUdlUshCaA+9rvXm+mMXKpLwO9s06UevnS/iLIsQGlTORKnY3TT15SZmKXE
         sKfE8QuzMpwMrFGjfxX5cvJD1ycDBk8t0vyEJZqUfaZHriKhqP6cy9qd/CLprEWL0YwN
         lSs1xIqSiFeUM1o2F0JhBwl6BYbSi1WcSzkcSq425pPsp+6JXxV5hO3Cf/hih5enAfTd
         /IYXusv8UQ82CjKuf0V+YHKHcxvnQxiSDcVZm1v98WATCsbedL1MpZlrZ2013JVOnhbO
         Vhg9toPycXGGNu+gxhD/8tpubzFFiQNo1EVRTchGh1Z1NVv+U9HdgVJbgpIscCYbPoQ0
         VyGQ==
X-Forwarded-Encrypted: i=1; AL+hErFGVHwLvYLBiPbhT4nq71pGzUfQvgeN8Zt/cXwDDL9kBtKqwqcMc3dVq8XjgLfLqzYU/zd2haYhw3NEveo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zJRdTZ/h1I+I7Vh90dCPtUQvQB3C6VyCmWM3bAHA58UY+P4ee
	b9pkGEqcyVYzTcROCEQZKDcAaVYIJCTHm3olw7bJ/3xncvTiIHOj7IEnTAsGkt+ciIM=
X-Gm-Gg: AZFdTZcS/PFF5V7uGgft0s3x4ofYxWaYCKCjLm1OGJeM0MaAeuxovkAAGbJ0uEqzb96
	2g2LTjCl8m6PcHUblDouoOkEh6Bt1/yEECVmYVKQHgmWJ757yIWtaIxPDoKbxx8pBRZbnCMwA0q
	nezNw+GWf28k5sh9gtO1lJYA4gzQLk7YN5EGF2aQO1I3+YFs/qGLZ72h6XsDLX7yXAIe/YNlECr
	u4d6I5b30qLbvgKNqRTjsvLRwi43Z/33/8Im2a9xMGp05f0alrfq67DajKLRMQBJWBMZVevZDl1
	H7mYY+5adjvm0JQpXtEBllWDcDdmie++CTo6eJsN+nqTESnlvV5udJh1zGl0e9pdq54I/dxrcl8
	BkzZKnQa9PP5J/q18nSG8GXTDrDglqhTYlwDpjLCp6UkPQof6VdUOyohDcHxX5i19nAj5PHTttx
	NR/E2uSJUrgSYzErkLD4d5pKXH3FuSytSeIUKtcxIS3ZDI2URtildahFM6AunVcu8zzTIbkOvIZ
	uJKA2FqcHJ4ZEF7TqSMG+VfYtdsNFetllhl+70w76OLTji/QvY5q8lWANQDRD27w4Na6JKJXrYS
	wruzyJbtCgoQGq+2wzrnvVU+9EpGJjna6737WC9gA/4dIPtxL2DxTGACwaozm0S/eR195naPmyd
	bkrkp2p2wvD9bwrrPwKci5KqsgCjF9cpBQJ400dTwA2pWjNYSFA==
X-Received: by 2002:a17:90b:39a7:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b41c9b2d4fmr44182420a91.19.1796306661987;
        Thu, 03 Dec 2026 06:04:21 -0800 (PST)
Received: from [127.0.1.1] (M106072044160.v4.enabler.ne.jp. [106.72.44.160])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce0ea3d3402sm7873077a12.14.2026.12.03.06.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:04:21 -0800 (PST)
From: Krzysztof =?utf-8?q?Wo=C5=9B?= <krzysztof.wos@gmail.com>
To:
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] KVM: x86/mmu: Zap collapsible SPTEs on ranges with active
 invalidations
Date: Thu, 03 Dec 2026 13:51:59 +0000
Message-ID: <179630591906.459399.8619305795048760319@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Fall back to zapping a collapsible non-leaf TDP MMU SPTE in
recover_huge_pages_range() instead of promoting it in place when an
in-progress mmu_notifier invalidation overlaps the candidate hugepage
range [iter.gfn, iter.gfn + KVM_PAGES_PER_HPAGE(iter.level)).

Under host_pfn_mapping_level()'s documented contract in
arch/x86/kvm/mmu/mmu.c, installing a new mapping from the returned host
mapping level requires holding mmu_lock and ensuring no mmu_notifier
invalidation is in progress for the target range (or already holding a
valid mapping covering the entire range).  By contrast, using the host
mapping level solely to decide whether to zap an entry is safe even
during an invalidation.

Because tdp_mmu_make_huge_spte() synthesizes a huge SPTE as soon as any
single child leaf SPTE in the range is shadow-present, having a present
non-leaf parent SPTE does not guarantee the absence of an active
sub-range invalidation on sibling GFNs within that hugepage.  If
kvm_mmu_notifier_invalidate_range_start() zapped a 4 KiB sub-range and
released mmu_lock while mmu_invalidate_in_progress remains elevated and
before the primary MMU updates or splits the host mapping, in-place
promotion can transiently reinstall a huge SPTE over the invalidated
sub-range.  For non-THP huge mappings where no subsequent full-PMD
invalidation fires from __split_huge_pmd(), that stale mapping is not
re-zapped before invalidate_range_end().

Factor the locked [start, end) invalidation-overlap check out of
mmu_invalidate_retry_gfn() into kvm_mmu_invalidate_range_in_progress()
in include/linux/kvm_host.h.  When an active invalidation overlaps
[iter.gfn, iter.gfn + KVM_PAGES_PER_HPAGE(iter.level)) in
recover_huge_pages_range(), fall back to zapping the collapsible
non-leaf SPTE (SHADOW_NONPRESENT_VALUE) instead of promoting in place so
host_pfn_mapping_level()'s contract is honored without leaving pages
permanently fragmented at 4 KiB after the one-shot dirty-log disable
pass.

Fixes: 13e2e4f62a4b ("KVM: x86/mmu: Recover TDP MMU huge page mappings in-place instead of zapping")
Signed-off-by: Krzysztof Woś <krzysztof.wos@gmail.com>
---
Changes in v2:
- Fall back to zapping the collapsible non-leaf SPTE instead of skipping
  with continue when an invalidation overlaps the hugepage range,
  avoiding leaving unaffected pages in a merged invalidation bounding
  box fragmented at 4 KiB.
- Factor kvm_mmu_invalidate_range_in_progress() into
  include/linux/kvm_host.h and reuse it in mmu_invalidate_retry_gfn().
- Clarify commit message regarding __split_huge_pmd()'s nested full-PMD
  invalidation on THPs versus transient re-installation and non-THP
  sub-range invalidations.
- Link to v1: https://lore.kernel.org/kvm/179628525375.378593.18062933948337352088@gmail.com/

Build-tested on x86_64 (GCC 15.2.0) with W=1, CONFIG_WERROR=y,
CONFIG_KVM_WERROR=y, CONFIG_KVM_INTEL=m, CONFIG_KVM_AMD=m,
CONFIG_KVM_SMM=y, CONFIG_KVM_XEN=y, and CONFIG_PROVE_LOCKING=y.

Base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

 arch/x86/kvm/mmu/tdp_mmu.c | 18 ++++++++++++++++++
 include/linux/kvm_host.h   | 23 ++++++++++++++++-------
 2 files changed, 34 insertions(+), 7 deletions(-)

diff --git a/arch/x86/kvm/mmu/tdp_mmu.c b/arch/x86/kvm/mmu/tdp_mmu.c
index 44dad106f..af05a91b6 100644
--- a/arch/x86/kvm/mmu/tdp_mmu.c
+++ b/arch/x86/kvm/mmu/tdp_mmu.c
@@ -1800,6 +1800,24 @@ static void recover_huge_pages_range(struct kvm *kvm,
 		if (max_mapping_level < iter.level)
 			continue;
 
+		/*
+		 * If an in-progress mmu_notifier invalidation overlaps the
+		 * hugepage range, a subset of child SPTEs may have been zapped
+		 * while the host mapping is still huge, making in-place
+		 * promotion unsafe.  Fall back to zapping the collapsible
+		 * non-leaf SPTE, which obeys host_pfn_mapping_level()'s
+		 * contract and lets subsequent faults rebuild a huge SPTE once
+		 * the invalidation completes.
+		 */
+		if (kvm_mmu_invalidate_range_in_progress(kvm, iter.gfn,
+				iter.gfn + KVM_PAGES_PER_HPAGE(iter.level))) {
+			if (tdp_mmu_set_spte_atomic(kvm, &iter, SHADOW_NONPRESENT_VALUE))
+				goto retry;
+
+			flush = true;
+			continue;
+		}
+
 		r = tdp_mmu_make_huge_spte(kvm, &iter, &huge_spte);
 		if (r == -EAGAIN)
 			goto retry;
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index fe300a22a..e41136ae1 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -2196,9 +2196,8 @@ static inline int mmu_invalidate_retry(struct kvm *kvm, unsigned long mmu_seq)
 	return 0;
 }
 
-static inline int mmu_invalidate_retry_gfn(struct kvm *kvm,
-					   unsigned long mmu_seq,
-					   gfn_t gfn)
+static inline bool kvm_mmu_invalidate_range_in_progress(struct kvm *kvm,
+							gfn_t start, gfn_t end)
 {
 	lockdep_assert_held(&kvm->mmu_lock);
 	/*
@@ -2214,13 +2213,23 @@ static inline int mmu_invalidate_retry_gfn(struct kvm *kvm,
 		 */
 		if (WARN_ON_ONCE(kvm->mmu_invalidate_range_start == INVALID_GPA ||
 				 kvm->mmu_invalidate_range_end == INVALID_GPA))
-			return 1;
+			return true;
 
-		if (gfn >= kvm->mmu_invalidate_range_start &&
-		    gfn < kvm->mmu_invalidate_range_end)
-			return 1;
+		if (start < kvm->mmu_invalidate_range_end &&
+		    end > kvm->mmu_invalidate_range_start)
+			return true;
 	}
 
+	return false;
+}
+
+static inline int mmu_invalidate_retry_gfn(struct kvm *kvm,
+					   unsigned long mmu_seq,
+					   gfn_t gfn)
+{
+	if (kvm_mmu_invalidate_range_in_progress(kvm, gfn, gfn + 1))
+		return 1;
+
 	if (kvm->mmu_invalidate_seq != mmu_seq)
 		return 1;
 	return 0;
