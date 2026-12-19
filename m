Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660234;
	b=jtvZKmucsKrgtsyJ8hoECuQ5jWuzEHpJ6XjhUiiIy8wd6skgLiDu/jHwPRPgtyt1UzHe
	 eymYnpFopHowYujJal4x7tP8v1dK13f+X2WlnP2Ldnh4qFjk1FWpxm+P9LsmSL+fNlubU
	 K1ltglcWT4X0Rb5sAqEZhT7YnsiQUhG3XEfzPYGl1IBbdL1b8KQcPnDIEbjNNrQtU8fai
	 yvAd8b1Qr41/4H8Ku9MaMeMHLfXoTm/oAATEbS0y4RW1XMudEFxaRtadIxsrJi1ai5lUC
	 nTJEQFJuANA4PT7PopCw1V3kylMNxdXweKIxvZPyHCLpSiZeWkTLVXUaChj3c59rSuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tcmSF8D/o0pgbH5ixV5xGElfjxnabq5jTg6uSvZPG2c=;
	b=Xbs5dx5wLNX42JXI7mXZi81NNjh1QiBDq/4qi7PmBsVoqFXNxqnnMhXZ1NWzwlksx6dq
	 XQLNILi6U5toDV0TYGBuAFSHhJ5CXYnj6adm4uuagJIrEnwA5OpZnvqonfHyZW0U+fFhq
	 /SVv3qRjnU0YVFTBdI0bcp63fSKaH6xFwV9SUTyBPO5M5LhknqaoCRpYr9xtaDf0WfoBI
	 IhDlDfJxe2rR2ubWXCXaHJwGlJODO6QbTCYtV+W1+w425FdRg7IJtQEnIYbe0XwCshSMi
	 0suFZkJ8kSNMUpq3QvWDASKUwkXwkwX3fGJtaXe+mfPOjrYs6WK3hTYHn2Kho2DU+HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIC9LHS3;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44669606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44669606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIC9LHS3
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so669539eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797660232; x=1798265032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tcmSF8D/o0pgbH5ixV5xGElfjxnabq5jTg6uSvZPG2c=;
        b=VIC9LHS3TaHMPkdgljcvflPz9oyCBonFSeiYSF/yeM4XkiVXBMBHt1mLP+uMnojiDy
         ricvW6+AqY2ydIpt1nSWAE/zVAJ5kwjypP5DvDIuA2wT9a74YQju8KbySeqJZxuD9p8s
         3C0fdDB4Gp5Za+w/nQEXGBACpCVkl3kFQyYQXkhAq+GC9xUa7hBnVMOy+kmPUo0eycni
         jRYbex6l0T8Wyfje9QjYhR+zAEcGjjK2KaBvlpYcNKZVdd24k2sKAOIYXaPzETqeAXhx
         BDrrFlLBi5z1QKFqmbBX4qTpX42Gr/MhO7+qHSZoycsTWc501L5fO1vBsc4hEK29RGKW
         +q1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660232; x=1798265032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tcmSF8D/o0pgbH5ixV5xGElfjxnabq5jTg6uSvZPG2c=;
        b=mUu7v4/nwgnoIXcAqv8kvObe88Vxtd8R83wfVfpWo2MGas0SYRtlY80JgH+AAmeSFB
         KJ67ltuwRy1fvB5nh5S0+XK/KsGJfg2fj5pUd9f2bKJa6IWuMcLlOvjC4NxHCypJoKMX
         umS16ObK2VIZ2xCAScCZIK0+TC6qeOdks8b3kfl5ucg42L/wacNMgEVlWSs8qQN7MNiK
         LFCXoQ03uoSSGbG+99zUSQQlhJ1q6GaTW0+ZgHZqmAgeZZ6MiMyW4TzgC14Z1rIjayno
         RTaeqZq3/f0kvM6KWMRZNlb0nd3VfSqBapIdkalx8lvEBw51pSIdOPIacrP4arwPSNtY
         B6Gg==
X-Forwarded-Encrypted: i=1; AL+hErG1rGEq1dOtl6rc0tB1YdnZpUca4l2ktATiSa7vCnOZmMtsZt0rX427PLmZV4njcfN+AR6EPsIhNmggPvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7Wprje/v/hq9V6ZSIBm4K5lbPIU07JvR/WNPsULynQXiYTMwf
	zNtnIHbjy8293+4xbEvZwOV3JunILJl9xQ5I8nfyEoVwigyRilRg6e4P
X-Gm-Gg: AZFdTZdeuMEwiCiVd4bmLb/V+w3njCDai3g/J4MsCl2V2Zg5rLRWNvQt5bIjasoyTrM
	I3GesaP3WxSMGo6K0G8j8afE1H+jwO9myj5zVfiAtWrlld+8vJB2zz3a0aUBOBFaGemOcPMgOAn
	Oi/VNo2PQORp/mdqTbzWAQuLnvetaBREX5MLgUgUECXc8lKZNEjfBsWogZTa1/xgHGwnriPBSMs
	NvzcLzLQNyQkP8FPJ8epSR9CQE5zU/RJQkZ4rJEpE+dv8ZgUak3tUUB4niK+6C+OCiPXKbHAF6D
	RpwM3OkimX5iKTz7WpRdNCoFB+fbLOlCWJb0YyMgI9cn2yI05Mn9fmU1dlEuJsxiXtlSNdccxIE
	ezohABieuk4IPS2rhzA5CLJkZAIOihMNyJ8iEhHVXkgGO9cAhjEnx5RbYaNywbTkMjDEVxORcTK
	CUhzlwBv3tpXeOMzLQTiOofgnP3wdYxgZ/LxTUAgGNKKC2XZh6ROldYPBgQzjDMwii8pzcHfvvH
	RY2tmK2KTF2hqBGZLkfsoTsmZQPShCZ9WgjTtZz/dP0GcNidb7H+JOEU+kNR1ybwALPQra3+Pgx
	1cqAm3SdArQx0Tbk9jevHziTeuvJqho+kMPT87o1qZwSrWrnXXgKfaGZUMUYiSkJwshGhZTSm+s
	Cq1kzIhDjbflg/1o+N40NBPHW/uhTRck+f9ne8ghV+xO/v84=
X-Received: by 2002:a05:7301:1f06:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a9a38f3d9mr1285251eec.22.1797660232089;
        Fri, 18 Dec 2026 22:03:52 -0800 (PST)
Received: from localhost.localdomain (ec2-18-183-183-32.ap-northeast-1.compute.amazonaws.com. [18.183.183.32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm2755617eec.14.2026.12.18.22.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:03:51 -0800 (PST)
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
Subject: [PATCH v2] KVM: x86/mmu: Wait for lockless SPTE walkers after Hyper-V TLB flush
Date: Sat, 19 Dec 2026 14:03:45 +0800
Message-ID: <20261219060345.7706-1-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayVkLbGe0N3z7dFs@seanjc-mac.roam.internal>
References: <ayVkLbGe0N3z7dFs@seanjc-mac.roam.internal>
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

Wait for vCPUs that are walking shadow page tables locklessly in the
Hyper-V guest-mapping flush path, before returning to the caller that may
free shadow pages.

kvm_mmu_commit_zap_page() relies on kvm_flush_remote_tlbs() to publish
its page table modifications and wait for all vCPUs that were walking
shadow page tables locklessly in READING_SHADOW_PAGE_TABLES mode before
it frees the zapped shadow pages.  On x86, kvm_flush_remote_tlbs() skips
the KVM_REQ_TLB_FLUSH request and its wait whenever
kvm_arch_flush_remote_tlbs() returns success, i.e. whenever
kvm_x86_ops.flush_remote_tlbs() reports that it performed the TLB
invalidation.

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

Fix this in the Hyper-V flush callback: after a successful flush, if the
MMU may have shadow pages (kvm_memslots_have_rmaps()), wait for vCPUs in
READING_SHADOW_PAGE_TABLES.  Do not kick vCPUs in IN_GUEST_MODE, as a
vCPU can only start a lockless walk after exiting guest mode, and
smp_store_mb() in walk_shadow_page_lockless_begin() orders the walk
against page table modifications.  If the hypercall fails, the generic
kvm_flush_remote_tlbs() fallback to KVM_REQ_TLB_FLUSH already waits for
lockless walkers.

Fixes: b08660e59dbd ("KVM: x86: Add tlb remote flush callback in kvm_x86_ops.")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 arch/x86/kvm/kvm_onhyperv.c |  5 +++++
 arch/x86/kvm/mmu.h          |  2 ++
 arch/x86/kvm/mmu/mmu.c      | 33 +++++++++++++++++++++++++++++++++
 3 files changed, 40 insertions(+)

diff --git a/arch/x86/kvm/kvm_onhyperv.c b/arch/x86/kvm/kvm_onhyperv.c
index ee53e75..d86a74d 100644
--- a/arch/x86/kvm/kvm_onhyperv.c
+++ b/arch/x86/kvm/kvm_onhyperv.c
@@ -9,6 +9,7 @@
 
 #include "hyperv.h"
 #include "kvm_onhyperv.h"
+#include "mmu.h"
 
 struct kvm_hv_tlb_range {
 	u64 start_gfn;
@@ -89,6 +90,10 @@ static int __hv_flush_remote_tlbs_range(struct kvm *kvm,
 	}
 
 	spin_unlock(&kvm_arch->hv_root_tdp_lock);
+
+	if (!ret && kvm_memslots_have_rmaps(kvm))
+		kvm_mmu_wait_for_lockless_walkers(kvm);
+
 	return ret;
 }
 
diff --git a/arch/x86/kvm/mmu.h b/arch/x86/kvm/mmu.h
index 2f0a6f2..bf7ab57 100644
--- a/arch/x86/kvm/mmu.h
+++ b/arch/x86/kvm/mmu.h
@@ -354,6 +354,8 @@ static inline bool kvm_memslots_have_rmaps(struct kvm *kvm)
 	return !tdp_mmu_enabled || kvm_shadow_root_allocated(kvm);
 }
 
+void kvm_mmu_wait_for_lockless_walkers(struct kvm *kvm);
+
 static inline gfn_t gfn_to_index(gfn_t gfn, gfn_t base_gfn, int level)
 {
 	/* KVM_HPAGE_GFN_SHIFT(PG_LEVEL_4K) must be 0. */
diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 2571dae..27aaf5b 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -603,6 +603,39 @@ static void walk_shadow_page_lockless_end(struct kvm_vcpu *vcpu)
 	}
 }
 
+static void kvm_mmu_ack_kick(void *unused)
+{
+}
+
+/*
+ * Wait for vCPUs that are reading shadow page tables locklessly.  A vCPU
+ * keeps IRQs disabled until the walk ends, so waiting for an IPI on the
+ * vCPU's current CPU waits for the walk to finish.  vCPUs in IN_GUEST_MODE
+ * only start a walk after exiting guest mode, and smp_store_mb() in
+ * walk_shadow_page_lockless_begin() orders the walk against page table
+ * modifications.
+ */
+void kvm_mmu_wait_for_lockless_walkers(struct kvm *kvm)
+{
+	struct kvm_vcpu *vcpu;
+	unsigned long i;
+
+	/* Publish page table modifications before reading vcpu->mode. */
+	smp_mb();
+
+	kvm_for_each_vcpu(i, vcpu, kvm) {
+		int cpu;
+
+		if (READ_ONCE(vcpu->mode) != READING_SHADOW_PAGE_TABLES)
+			continue;
+
+		cpu = READ_ONCE(vcpu->cpu);
+		if (cpu != -1 && cpu != raw_smp_processor_id())
+			smp_call_function_single(cpu, kvm_mmu_ack_kick, NULL,
+						 true);
+	}
+}
+
 static int mmu_topup_memory_caches(struct kvm_vcpu *vcpu, bool maybe_indirect)
 {
 	int r;
-- 
2.56.1

