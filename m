Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561603;
	b=m/kVnwp5r+hHPbHJrol7+l1UncN41JJZOql3SuKFsmU1V7pGRGhCNXHmWcmrYEBwjsxD
	 nnqvVS11YJIZFAykL45cLVjNuHV4i0htT0IUsp150stprgLKmTXyF3TmJSt6J9s5MNoz/
	 2szqNx1XEar7/KGJtpYC2rxPiNBbsH/d4rGD/WDFx06hUgY8RcPVfnM03FNWau5FvxslA
	 f29EfLhhhKItWQPuY6kUuB5ii865u7rEA9kNkU6WAGKtsQzuTg2aCIhJ0tp6q8tWEqnhb
	 L30EcnGz302wfXSTC1PQTZnzVuTz2baOPo0XvlylpbClk36Lxrdo43ZcwNKD6LOvBGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=27iKiRa58nbfPYdgCxI/mwcyYoeGGaX5diKoP/8Y844=;
	b=zl/dTW1q3a0MlxH/KhwL5EQ6uaTcJ5vUn4Qo1e8yLiNqTAlfGuXcnAV2okJkaFfFgrZB
	 B7MpkU258lZOSOAdLJxa/VPuPMa3WvfQRazFTNiQQN64QqOXq3iLeEB/FBQlbozyPIOtJ
	 SEQ4e9Gn9ZrcST9vhCTZZiXIrHvAs7UXKKflKKw0c9GHhOcdCHm0xiKFSmxZ/jKcDXVg0
	 NZkwBm5zGq5u/rSqikLKRAAhqEfm0J59+597Q4kB6roQ6XbSgTP7Cw+7Qs//Vjk+9XcIP
	 BHESfDMNdnTFBnMLe8j8FVVGsTyH3ETFw9XrD/61ckUrN3glRYSrtnm+EegLXSMF7ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gGf7as0M;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A94606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A94606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gGf7as0M
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b7839816d1so8532416c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561602; x=1799166402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=27iKiRa58nbfPYdgCxI/mwcyYoeGGaX5diKoP/8Y844=;
        b=gGf7as0MFUgHv+M478J13aCqBbe6yze9n2qOo/CF661Wp1j0N712EbrXxORzs1nuF9
         rnnfWMLkfD2HFCVA6kE54RdI34MEXCqpYPWICH+70p3JrQJwTr2j2lIyPIPqYsPGwA84
         mOF49D4OxcvL5pRD09DfWj1Wy1ifQEEQgHOTKssJXJH199W1IYhwOYZ2Kj5ZhQiGoHv4
         f3s2BilaHM4D+HXhOY4ELZrxi//oWYMrMmduHuWM6yu9l+cqhzHVCL272m0n4aeiC1QN
         QPuP2TjIaRFB5XkBI0WksVeHDJgVfh4SB0poDE2SdclzUCqn9fvkidUcWl9hKVM504t0
         LsJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561602; x=1799166402;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=27iKiRa58nbfPYdgCxI/mwcyYoeGGaX5diKoP/8Y844=;
        b=1fNVHr82iud+cQn0WMPMvBYc/WE59ErVHBNx4T8xXFBgo+Hdln33bOish9tAGjXAHM
         t1zHNoLBX+JMh1OntbwvXeQCk5aqEC3ejzCa8kMpQmTzLLwVPfChVORBocBggCAF3pgE
         HIKUFeV07Z+SK0qDQbjUXqgUjM+PTMprKauOLIQnORj4I8lusNHx3kFzmFHBC8mYIXfL
         8h4hP/LXvrVi/+9xliiGN2W10byTTiwHyg+CCvl+sEsSroJbTpKNhNfPM3AksyTNF9Cv
         hrMBRTUgyUprI4Qj0RMT4HdQlK9/TbMJizZcuhFSbxMHAbw2tTcIta691Qr+KWSZI2qN
         W6+Q==
X-Forwarded-Encrypted: i=1; AL+hErGArP8OqhIoWJjFV35z4gNKynSxfMQZs8WdKkMI0ir6EXCEOSRspq4zwcSaCZFKhwjOfVygIjtzw7LUKY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEArLy737lKrvsKE3BtXhV5guklGDtQGU14yCJsjpstmGNY6RTd
	IBaRFeksbJjOxjiCrAlIb0oZrSXCgtw9zUAp21tdJBwZ/BVMHG0Ud3Gr
X-Gm-Gg: AZFdTZd7SLw76MNSYJTUyOoNHIOpUBZCPi35F+QdMVjRFX6f3eDQBtBfdwd9uEs7GQa
	jd38h6Bqczz0SRDbUCOmVXZUl8zKC23fXLL7z0yZLsXgKtTTccnGlGqX7hMKxanvCx4GFJBgd1v
	XI+ecrnRZAcAKgdmZP4AJgX6HdXsRRkY/rBlmi7amG0n8QRg4rvQT+U1Y7Tl6YtpPYN8mhYGjKW
	hWbpsUZu/yla+pvEsTEypnonOWpzDJeJdzQQxI7X2C6LRUG9DY8/Jlami+xxgHzGUGdQ8iab5EG
	EcOKuyjbZofnWnRyGfX3uubvxxzCH8FpXUm1DY3NcgQW/fBrC5yLqq8wFFs+RrYQanvKxVmM3Ue
	pkZN4U9+wlh0ipyhOkKIVetztuBaQYGNcLkxS8F/TmAej9b13xPVpN/cQE/IIw5rkul26JdTWW+
	g539dKP295JQTHKntKEaz7aDARe/lYB2d8hylPvNNvHNAKCk3CZRMo/HAtXjlmqg89yi3nH1S6t
	/tmnMdAeZfbL6rRoQxvKOzSqWtE+11HujfFx5QeuWs4wPDJh+h4LnTYlZL/KZT+cTKDtIkxNOLw
	x2FEWSvbUS6vDUGNfYep8KCbAJ2RB2Vu96BM5aee2o1wbTnqP+OT3eYpOzL067jlDT/bvvKUD05
	QGvN1TdbjW4xtDnqkWMU27upVjjU=
X-Received: by 2002:a05:693c:88c2:20b0:38d:539e:c21b with SMTP id 5a478bee46e88-38d539eca03mr8153304eec.7.1798561601696;
        Tue, 29 Dec 2026 08:26:41 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm74965021eec.0.2026.12.29.08.26.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 08:26:39 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: David Hildenbrand <david@kernel.org>,
	Ackerley Tng <ackerleytng@google.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: guest_memfd: Invalidate shared and private GFNs for gmem-only slots
Date: Wed, 30 Dec 2026 00:26:29 +0800
Message-Id: <20261229162629.60049-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

Invalidate both shared and private mappings in
kvm_gmem_get_all_gfns_filter() whenever a guest_memfd inode is the sole
backing store for the associated memslots, i.e. when
gmem_in_place_conversion is enabled or GUEST_MEMFD_FLAG_MMAP is set.
Factor the shared predicate into kvm_gmem_is_sole_backing() and use the
helper in both kvm_gmem_get_all_gfns_filter() and
kvm_gmem_prepare_memory_region() so invalidation filtering cannot drift
from KVM_MEMSLOT_GMEM_ONLY.

When gmem_in_place_conversion is disabled (CONFIG_KVM_PRIVATE_MEMATTR_VM=y
default), kvm_gmem_get_supported_flags() still allows GUEST_MEMFD_FLAG_MMAP
without GUEST_MEMFD_FLAG_INIT_SHARED on VMs with private memory such as
TDX.  Binding such a guest_memfd sets KVM_MEMSLOT_GMEM_ONLY on the
memslot, so shared guest faults (matching the per-VM attribute default of
shared) are serviced from guest_memfd via kvm_gmem_get_pfn() and installed
into the shared/direct TDP root (KVM_DIRECT_ROOTS).

However, kvm_gmem_get_all_gfns_filter() previously checked only
gmem_in_place_conversion and GUEST_MEMFD_FLAG_INIT_SHARED, returning
KVM_FILTER_PRIVATE for a GUEST_MEMFD_FLAG_MMAP-only inode.  On VMs with
mirrored TDP (TDX), kvm_gfn_range_filter_to_root_types() translates
KVM_FILTER_PRIVATE to KVM_MIRROR_ROOTS only and skips KVM_DIRECT_ROOTS.
Consequently:

 - kvm_gmem_punch_hole() can leave live shared SPTEs pointing at
   physical pages that have been freed (use-after-free).
 - kvm_gmem_release() leaves shared SPTEs intact for the closing file's
   bindings before final inode teardown frees the backing pages.
 - kvm_gmem_error_folio() leaves shared SPTEs mapped to hwpoisoned pages.

For GUEST_MEMFD_FLAG_MMAP | GUEST_MEMFD_FLAG_INIT_SHARED with in-place
conversion disabled, widen the filter from KVM_FILTER_SHARED to
KVM_FILTER_SHARED | KVM_FILTER_PRIVATE; VM configurations that currently
allow that combination ignore attr_filter during unmap, and zapping both
is safe because KVM_MEMSLOT_GMEM_ONLY guarantees the memslot's shared
mappings belong to the guest_memfd inode rather than a separate VMA.

Fixes: 44c6cb9fe988 ("KVM: guest_memfd: Allow mmap() on guest_memfd for x86 VMs with private memory")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Testing:
- Built arch/x86/kvm/ with W=1 and CONFIG_KVM_WERROR=y using GCC 15.2.0
  and Clang 21.1.8 across 5 configs (KVM=m/y, KVM_INTEL=m/y, KVM_AMD=m/y,
  KVM_INTEL_TDX=y, KVM_AMD_SEV=y, KVM_SMM=y, KVM_XEN=y, PROVE_LOCKING=y,
  and both CONFIG_KVM_PRIVATE_MEMATTR_VM=y and =n): 0 warnings.
- Ran KVM selftest guest_memfd_test in QEMU on the patched kernel with
  kvm.gmem_in_place_conversion=0, kvm.gmem_in_place_conversion=1, and
  kvm.tdp_mmu=0: all passed.  KVM-unit-tests was not run (not packaged
  in the nested L1 QEMU test initramfs).
- No Intel TDX host hardware is available locally.  A local
  kvm_has_mirrored_tdp() test mock reported stale shared reads in 3/3
  runs before the fix and 0/3 after the fix with -smp 1.  The mock
  triggers the expected warning at arch/x86/kvm/mmu/mmu.c:6097 (unset
  mirror_root_level) in both kernels.

Notes:
- Per Documentation/process/security-bugs.rst, this issue was identified
  with AI assistance and is posted publicly without an accompanying
  reproducer; a minimal mock-based reproducer is available privately to
  maintainers upon request.
- For backports to trees predating in-place conversion, return both
  filter bits when kvm_gmem_supports_mmap() is true.
- Keeping KVM_MEMSLOT_GMEM_ONLY tied to GUEST_MEMFD_FLAG_MMAP preserves
  the documented ABI in Documentation/virt/kvm/api.rst and arm64's
  memslot check; whether CoCo VMs with !gmem_in_place_conversion should
  revisit KVM_MEMSLOT_GMEM_ONLY or kvm_arch_gmem_make_private() handling
  is left separate.

 virt/kvm/guest_memfd.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
index 3e02acf88..52f28b713 100644
--- a/virt/kvm/guest_memfd.c
+++ b/virt/kvm/guest_memfd.c
@@ -158,9 +158,20 @@ static struct folio *kvm_gmem_get_folio(struct inode *inode, pgoff_t index)
 	return folio;
 }
 
+static bool kvm_gmem_supports_mmap(struct inode *inode)
+{
+	return GMEM_I(inode)->flags & GUEST_MEMFD_FLAG_MMAP;
+}
+
+static bool kvm_gmem_is_sole_backing(struct inode *inode)
+{
+	return gmem_in_place_conversion || kvm_gmem_supports_mmap(inode);
+}
+
 static enum kvm_gfn_range_filter kvm_gmem_get_all_gfns_filter(struct inode *inode)
 {
-	if (gmem_in_place_conversion)
+	/* Invalidate shared GFNs too; gmem-only slots back shared faults. */
+	if (kvm_gmem_is_sole_backing(inode))
 		return KVM_FILTER_SHARED | KVM_FILTER_PRIVATE;
 
 	if (GMEM_I(inode)->flags & GUEST_MEMFD_FLAG_INIT_SHARED)
@@ -437,11 +448,6 @@ static inline struct file *kvm_gmem_get_file(struct kvm_memory_slot *slot)
 DEFINE_CLASS(gmem_get_file, struct file *, if (_T) fput(_T),
 	     kvm_gmem_get_file(slot), struct kvm_memory_slot *slot);
 
-static bool kvm_gmem_supports_mmap(struct inode *inode)
-{
-	return GMEM_I(inode)->flags & GUEST_MEMFD_FLAG_MMAP;
-}
-
 static vm_fault_t kvm_gmem_fault_user_mapping(struct vm_fault *vmf)
 {
 	struct inode *inode = file_inode(vmf->vma->vm_file);
@@ -1051,7 +1057,7 @@ int kvm_gmem_prepare_memory_region(struct kvm *kvm, struct kvm_memory_slot *slot
 	 */
 	slot->gmem.file = file;
 	slot->gmem.pgoff = offset >> PAGE_SHIFT;
-	if (gmem_in_place_conversion || kvm_gmem_supports_mmap(inode))
+	if (kvm_gmem_is_sole_backing(inode))
 		slot->flags |= KVM_MEMSLOT_GMEM_ONLY;
 
 	/*

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.53.0

