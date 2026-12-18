Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611715;
	b=YYM0mX45K0vST6nC1WEjcJmdaW0hBJeKotRw2L+DvqDPJfJNJKUZ07+goAez9e5CgEAp
	 xD/1ynJQ46wS0h2ZNLQfIBQDxpCgbJ49XaJYBWrIoBAsIHFvC3zD627fry/sj5wCJFeAM
	 6EaS9PwazIrfgS6UW1dq3frbAObyT+shwIrLVXHOrOMagDact9Cwzj/6YWkdypJ+mEc1w
	 3U/ElN3zhmnN6Uz95aUUBBHhT8Sa7ZbD1CXAHNyr2+/mXuAPLTFY1awImIx37u2F05tH+
	 gccHUVgAJP8my/j6UbaDzd7l+3R6Z3vO0E1Iu/l0tsf9brh//2C2UO5rWUnUBI60G3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2j5Do26yGVfvSdpD6ldPfStj1VnrYl2Jr9eQrdBU+6U=;
	b=xDbMuRvdaASOBE24HL/1j5erT61uSVaI96HnclQz510SLAgTH2zgM4WgOg7ceZP+zadR
	 ul24rR4AAdZNty1JO9WFcLOf7B63yR1bqfFgKQ3V05nWGKfM0faIq5Rd1F0MKlOyXqRpa
	 FF6ITivKRgRlQlsCvP1eYLAWQccfCbyk8EBxS4hUDf/wQE190a6vWiHJc2PA2MhOTPv4c
	 RvC9hPPHTR2EMEcqQ5xnc7ouP1i+qubPY3t2na2UgyBXa3y02+h/IHf/thXKuKJzS4gZ8
	 dmx/FyAUh2j69pn4HRwa33DbcI4ekLeHsV8S4JHrIq9D+BA7W+Rm/kCGMfna/84fR7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xr01x2no;
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696ED606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696ED606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xr01x2no
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce1ded15ffaso572639a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611714; x=1798216514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2j5Do26yGVfvSdpD6ldPfStj1VnrYl2Jr9eQrdBU+6U=;
        b=xr01x2nogu/hYNj4Ap4cDI/gxY/F52eOVH66vA/cA7490MiVbC+d7q/FPqMVMh6hf5
         /Q5aR6e5+RbW7SAq+2G8p7tL+mGs7zO9Fg6CwEamxBjyn7HEkVugkggpPVUVqtJvui9B
         wrITP/lSmBER4eGiQwNQjwjbpNd79FmIKCkG/6zzUI9vkAOJkggEr50WbZnfMWfrurHy
         DpIkL0yaOHM3oVh0IjSJQJW5eoj4smsdtFfWFPcLpbZ4EoHWzTOT5dZBKkXoBghHQ+uq
         ren8mCkooqPtjbQV556/dT99U2pKyJ+8iGAJVH5k6Om9A9qE8G09/tq+U99srzmlRyje
         6pEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611714; x=1798216514;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2j5Do26yGVfvSdpD6ldPfStj1VnrYl2Jr9eQrdBU+6U=;
        b=H1yn1mxhRSnEpyx05uz0VVCPNRvFUz8ccACX3l/NY8cK81UquJE6LQFLu7lpumXv2H
         Uaqg0JO3l3ewgfx30qMeEx7nT5TqiusHZ+umn6kg/6Y3mCGTrJCrtkjwG6qMRUg5S1YB
         DmsEu1sp5fE4XUQ5hiPNuyjr0lUnJEip4BV95NVM5e/hvl2LxWpKUHbRb9C73AbrIqzW
         m2gn6qiyTiElRFxo7sJLpyFvgj8yH6H1Ze9EMokWvbMPlaXd8OXg75yVfxUa11dS0viJ
         q5hXuHLSTuK4lEqLXAmOmaeV+MmszNweLYHPgzyoveoS1x/3ydzaIHBd5iXhmTEYTadI
         tRbA==
X-Forwarded-Encrypted: i=1; AL+hErENQ0nW0wKs/oott+v7yvKe+3N4dQaSbgEHlrmVy/L39nFI7bZjW8Yn+NL+gKYJ1Ye7i6NDk7DzkpPXDv0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8vbd26DCAkoYhzbJ7oqqppFUrECmW1CcGZMR3Jk+jgHAsYvhC
	eesCw988GB/g+LRPkAUu1PxBfQLPvsh1pnflbsF2C0ll1zdV4QlZTfgx
X-Gm-Gg: AZFdTZfARduQ3V8xqVBRgB/rJ6c3QunkFZRx3Utchg+nCzlu8+m4elTSE9Skjfs4+zr
	gdmPwY6HALqAAvGj57avHX3iyHTGPgA0g7UFWeekrrJWov6yJBfghaOwRj5RZU65GIn+m90cFNk
	1K9HkB7a3b/YgVQSY7VxM/ukIB5EKBX1uhzvXf6Lp+gktxLHDL9R9YYEZWAHJqTVVF2ZH9Y2Q25
	m95nsHOyV1FvTylJccxck1w1zIEhxyhTX8BIz7ieM2qJB4Rn/PUyAW+WP0kgUkcson2C0S3moEE
	d3+3UyG1OcYRmKulempNpkOIdqRNbpa9knhwJ0Z8fn/IHg8mVQ6kfcOsPrrBvFxxq+/eOM4qS2p
	gBDTiABXPdGg/e5mrPwTH4OXBUq+bkkehT8o2jF3wQiHh0Ah9WYJKTm0PyaGhsMQQae2ew71rTA
	+jXX2WAx/W8WbmtoMVANG2EaCQThQuuuArj1IWlqja4Gmg+CNQAgwBub6LlBYPLZaDVQk6Lcorm
	3chuQx5fL4gjpT7k9G9LMpbrv8f+iCtncTWby4WU8pEEgjTEXFuZzm5v/tnt/UU4mvoayWrzIbR
	unoZAS3dKf9IWH0K737bh80Ne4mS+YokriJsDBc6girCwA/20/A2kKjpWKO8frZIHHU+SkEncdp
	sEinwNg==
X-Received: by 2002:a05:6a00:4c19:b0:8e3:f2bf:2fb9 with SMTP id d2e1a72fcca58-8f21180663dmr4952037b3a.29.1797611713718;
        Fri, 18 Dec 2026 08:35:13 -0800 (PST)
Received: from localhost.localdomain ([85.211.179.18])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c9f7sm11549807b3a.7.2026.12.18.08.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:35:13 -0800 (PST)
From: nanx95726@gmail.com
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	x86@kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vkuznets@redhat.com
Subject: [PATCH] KVM: x86/mmu: Wait for lockless SPTE walkers before freeing shadow pages
Date: Sat, 19 Dec 2026 00:35:05 +0800
Message-ID: <20261218163505.93385-1-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Hang Nan <nanx95726@gmail.com>

Wait for vCPUs to leave guest mode, which includes lockless shadow page
table walkers in READING_SHADOW_PAGE_TABLES, before freeing zapped
shadow pages when an arch remote TLB flush is installed and the MMU may
use lockless walks.

kvm_mmu_commit_zap_page() relies on kvm_flush_remote_tlbs() to publish
its page table modifications and wait for all vCPUs that were walking
shadow page tables locklessly before it frees the zapped shadow pages.
On x86, kvm_flush_remote_tlbs() skips the KVM_REQ_TLB_FLUSH request and
its wait whenever kvm_arch_flush_remote_tlbs() returns success, i.e.
whenever kvm_x86_ops.flush_remote_tlbs() reports that it performed the
TLB invalidation.

The Hyper-V guest-mapping flush used by vmx when KVM runs as a Hyper-V
L1 guest with nested virtualization (HV_X64_NESTED_GUEST_MAPPING_FLUSH,
bit 18 of ms_hyperv.nested_features) is such a callback.  It invalidates
TLB entries via a hypercall, but it does not synchronize with vCPUs in
READING_SHADOW_PAGE_TABLES.  Consequently another vCPU can still be in
shadow_page_table_clear_flood() and dereference a kvm_mmu_page through
sptep_to_sp() after kvm_mmu_track_write() zapped and freed that shadow
page.  The lockless walker then writes to sp->write_flooding_count in
the freed kvm_mmu_page_header (a 4-byte write at offset 0x4c of a
184-byte slab object), i.e. a use-after-free.

Fix this by waiting via KVM_REQ_OUTSIDE_GUEST_MODE after
kvm_flush_remote_tlbs() when kvm_x86_ops.flush_remote_tlbs is installed
and kvm_mmu_may_use_lockless_walk() is true.  Check the pointer at
runtime so that any future arch TLB flush implementation gets the same
treatment, and unguard the kvm_x86_ops fields from CONFIG_HYPERV so the
check compiles and stays NULL when Hyper-V support is disabled.
KVM_REQ_OUTSIDE_GUEST_MODE has KVM_REQUEST_WAIT and no action, so it
only provides the missing synchronization without requesting a redundant
TLB flush, and it is a no-op when the generic KVM_REQ_TLB_FLUSH request
already waited.  Setups with direct TDP and no indirect shadow pages are
not affected.

Fixes: b08660e59dbd ("KVM: x86: Add tlb remote flush callback in kvm_x86_ops.")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 arch/x86/include/asm/kvm_host.h |  2 --
 arch/x86/kvm/mmu/mmu.c          | 14 ++++++++++++++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_host.h
index 0d94634..12b30eb 100644
--- a/arch/x86/include/asm/kvm_host.h
+++ b/arch/x86/include/asm/kvm_host.h
@@ -1568,11 +1568,9 @@ struct kvm_x86_ops {
 
 	void (*flush_tlb_all)(struct kvm_vcpu *vcpu);
 	void (*flush_tlb_current)(struct kvm_vcpu *vcpu);
-#if IS_ENABLED(CONFIG_HYPERV)
 	int  (*flush_remote_tlbs)(struct kvm *kvm);
 	int  (*flush_remote_tlbs_range)(struct kvm *kvm, gfn_t gfn,
 					gfn_t nr_pages);
-#endif
 
 	/*
 	 * Flush any TLB entries associated with the given GVA.
diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 2571dae..f3a067a 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -569,6 +569,16 @@ static inline bool is_tdp_mmu_active(struct kvm_vcpu *vcpu)
 	return tdp_mmu_enabled && vcpu->arch.mmu->root_role.direct;
 }
 
+/*
+ * Return true if the MMU can use vCPU-based lockless SPTE walks: all walks
+ * when the TDP MMU is disabled, plus indirect shadow roots such as nested
+ * TDP's guest_mmu.
+ */
+static bool kvm_mmu_may_use_lockless_walk(struct kvm *kvm)
+{
+	return !tdp_mmu_enabled || kvm_shadow_root_allocated(kvm);
+}
+
 static void walk_shadow_page_lockless_begin(struct kvm_vcpu *vcpu)
 {
 	if (is_tdp_mmu_active(vcpu)) {
@@ -2891,6 +2901,10 @@ static void kvm_mmu_commit_zap_page(struct kvm *kvm,
 	 */
 	kvm_flush_remote_tlbs(kvm);
 
+	/* Wait for lockless SPTE walkers, as arch TLB flushes don't. */
+	if (kvm_x86_ops.flush_remote_tlbs && kvm_mmu_may_use_lockless_walk(kvm))
+		kvm_make_all_cpus_request(kvm, KVM_REQ_OUTSIDE_GUEST_MODE);
+
 	list_for_each_entry_safe(sp, nsp, invalid_list, link) {
 		WARN_ON_ONCE(!sp->role.invalid || sp->root_count);
 		kvm_mmu_free_shadow_page(sp);
-- 
2.56.1

