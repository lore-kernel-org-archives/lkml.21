Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664022;
	b=SaX4eCJlgLjF5XQ0UHNU5llvvlWa2BCAa+z2V3LMJR3PJigniqN2D50a38rFdRHyizW3
	 cPjcf/RAW9bW2hRZ9zg+SsPEEG5R3W9O28zI5tWvsVLPRuyPcWLXowNwUFfQw7ic8FGYK
	 Ffwu77T2buEkp8GN0okcdpwoSYHYW47F/Cb5syfeze+0iyHRfj2N9Rc5xG/NYh2cFBAMF
	 Uj2lMpRi9xd8FySHDqKohZ6/oxRGVr4WnUhxz839nspyif5FkDSkve3c0AD9syiPvMdvO
	 BvT4U9Zt7IKMFj2yRJtYBFaddJSIcvqcaHLkvMxrUIQxW0jXmTf7Q7gwpK7P8K7P+vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lzKP9+8uhkbcWh7szzvAdL6BuX2f/v/PbeuZuSbluLo=;
	b=nKZp8IJCqzISmaPqah749oE6fYaAuLnvfEmrBOojGkylgQwDmNpv6+0sziNji6Af3aho
	 sHscseSv8CDQTzGpyOUdUl8jlXHC3uYfZ0In4hnGS0Q0AOmmNx5lL1WOXZ/BUT7J/L/Ru
	 PN7u0KQUubTWykAe1GPZs/3mS3o6ome3iJI0kctV1a5p2Vwhx7Z5mzPNyLlU0oJFYcaBU
	 7LlsmIzQDABCycGJYHT42HvWoVnQroqqcxHE8vYX61DREHNJydp2L9FNaLUeKysRSMvTJ
	 ePeINmaKZZQONz4qI766rTxcogQfOiSse90PYBbzQRkFWldstBhcs6DOeSl7mQ5ApFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmOKnvYr;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494F2606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 494F2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmOKnvYr
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b997ce4123so753571a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664022; x=1798268822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lzKP9+8uhkbcWh7szzvAdL6BuX2f/v/PbeuZuSbluLo=;
        b=jmOKnvYryQQc8wzpqFpmYsUQF6tdaM3PUBZICQh41E29oCzND7yNSNrXtfX8Lz5fAk
         zPYHm4LZrAbpuYwNHnA9FUQ1DE4l6BlbpIAFQwybfmVxhaJ1LhzNXfmKFUyutOb+PZKQ
         py1+jM5r+eXHlLvVf8N/CoxJ1Yrvo61zlUTrTU+7Yb5VlZ5BpEuUFPYUJtFtQuqfEZI4
         cO8dJEGIsgJJA53ai7nO8NWVK5uIiqiSpyqUsuyzvWDsJSGVcR6wiQb60uwDLRp8Zsmd
         4aYrN2Z7JJ0rqWmB7fntCPysnqlVOz/NKc8HQqpFfztKYMrtpjMyj3jTqEY82TWyZM10
         642A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664022; x=1798268822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lzKP9+8uhkbcWh7szzvAdL6BuX2f/v/PbeuZuSbluLo=;
        b=e0y7PGwEEPSD3/tnoqkcgyaG2y/qBAtqf8LoKpSrHx4piSHrDhw4GZORAF02OEVc8B
         VGC6kzzFGGBT400xjjMwRNtIRDaxK/T+udXdLlj04Q0L9iPH9XSeasQB9LXtmBqc4Z16
         l6AkdyV8yQo1/5T9JqJzJbbjq5Ub1n1nGodBNSJ2p733abgnckV0uJ+IQEL6Zw2iooI8
         PGq/nN6WQY2X/uhbZR7HViVy5I6RVtQOFt/dyRgA4XuO0JGQzAhhOPROLsoAs2T28FJO
         e/u3PeqM/oZfWjcYSP9X2HDFiYU9FCjKGW/oBIvTnN6g3MTpiVoOKyoQCaF7psNCKP2E
         Ddwg==
X-Forwarded-Encrypted: i=1; AL+hErHyJAmPygT+5ekj+5tV1txtuF3On3z8GRoMgyCI/e2Y293Gu41B283XStCDx7aaW5YoSC3y5hXaX/cBISc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPheVDhEwtMbP6tK0z/nN0uvlZ2JkT5nGC47tn7jlEqgPiHW49
	9mrG2w7rIax7gb6KrSZ8Gy6iPxdSytt+d2U4Y+qh3t4jtZ7MtBQOvAgC
X-Gm-Gg: AZFdTZetoJ5/4qeqk+qlf6n12L9EvgW5F+7QoJm35ty4gs96f2EcKppskVV6sPWMD7D
	U9cMiAweGGd4PFyJOXQxyKTNRZBqPZ02QBDwv17FWcYVBJWzkDrtVGQ0KSlBbUvblNzjY8KR21N
	mJwfZar9R/YVn6db8TZP4SyyLDJ+m8ejfCm0oTkun/DPfA1UwGUxafHnF1WmWfxDuV8kM0qmhKY
	0WGMxQLfr3ckCSvHYZXTPQU8GvQwYRscul1Wp2rt63Z/UXKi1/723sZg1vIGq6+wIcZoXhINfXp
	4lWLgK+IzXn/drHQl1VVF7wJke/wethrQYGD2Dxv47MHtz5xIOleciI6qptrRo97K5PJSSSeGFa
	aLMSfrAgAt83cbwjSyZQwbmBbb9GXPUwgT4DoWItp3o/pL8/t91MRY0QBOI25piY4ev7oQzuYZk
	6lrswkzGk8vA2A87Hp5tXhfM8YvTpDTbxSWY7qLmSlIBfM70pa54ppW9wv6m8Eaii6UdeGIw+lb
	TH0iaa0NpVqAuKo+bAl9r6YNYoLN9xxEYZK0KWzXdH37fzkoUdh7dPWAGa6maNw0xeDKaOnMn95
	CKzAPe6mHCuXppLRDFWYVfO5r6GdAzXx8oUI6zm3EeeCznYuOgMAAFeMypFAD/J6
X-Received: by 2002:a17:90b:1c04:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b9b3865d63mr962839a91.3.1797664021561;
        Fri, 18 Dec 2026 23:07:01 -0800 (PST)
Received: from localhost.localdomain ([172.197.201.174])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm3938375a91.0.2026.12.18.23.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:07:00 -0800 (PST)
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
Subject: [PATCH v4] KVM: x86/mmu: Wait for lockless SPTE walkers after Hyper-V TLB flush
Date: Sat, 19 Dec 2026 15:06:52 +0800
Message-ID: <20261219070652.30546-1-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-279127@kernel.org>
References: <sashiko-outbox-279127@kernel.org>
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

Wait for vCPUs in READING_SHADOW_PAGE_TABLES after a successful Hyper-V
full-range guest-mapping flush when the MMU may have shadow pages.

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

Fix this in __hv_flush_remote_tlbs_range() by waiting for vCPUs in
READING_SHADOW_PAGE_TABLES after a successful full flush when
kvm_memslots_have_rmaps() is true.  Skip range flushes so per-SPTE
flushes and hugepage recovery do not pay this cost, and skip failed
flushes because the generic kvm_flush_remote_tlbs() fallback to
KVM_REQ_TLB_FLUSH already waits for lockless walkers.

Add a dedicated kvm_wait_for_lockless_walkers() helper in common KVM
that batches the target CPUs in the existing per-CPU cpu_kick_mask and
waits with one smp_call_function_many().  The helper does not kick vCPUs
in IN_GUEST_MODE: such vCPUs can only start a lockless walk after
exiting guest mode, and smp_store_mb() in
walk_shadow_page_lockless_begin() orders the walk against page table
modifications.

Fixes: b08660e59dbd ("KVM: x86: Add tlb remote flush callback in kvm_x86_ops.")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 arch/x86/kvm/kvm_onhyperv.c |  5 +++++
 include/linux/kvm_host.h    |  1 +
 virt/kvm/kvm_main.c         | 40 +++++++++++++++++++++++++++++++++++++
 3 files changed, 46 insertions(+)

diff --git a/arch/x86/kvm/kvm_onhyperv.c b/arch/x86/kvm/kvm_onhyperv.c
index ee53e75..f77a3e1 100644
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
+	if (!ret && !range && kvm_memslots_have_rmaps(kvm))
+		kvm_wait_for_lockless_walkers(kvm);
+
 	return ret;
 }
 
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index 0e1cf5c..1bd38be 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -1622,6 +1622,7 @@ void kvm_vcpu_on_spin(struct kvm_vcpu *vcpu, bool yield_to_kernel_mode);
 
 void kvm_flush_remote_tlbs(struct kvm *kvm);
 void kvm_flush_remote_tlbs_range(struct kvm *kvm, gfn_t gfn, u64 nr_pages);
+void kvm_wait_for_lockless_walkers(struct kvm *kvm);
 void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
 				   const struct kvm_memory_slot *memslot);
 
diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 88a131b..722cc2f 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -317,6 +317,46 @@ bool kvm_make_all_cpus_request(struct kvm *kvm, unsigned int req)
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_make_all_cpus_request);
 
+/*
+ * Wait for vCPUs that are reading shadow page tables locklessly.  A vCPU
+ * keeps IRQs disabled until the walk ends, so waiting for an IPI on the
+ * vCPU's current CPU waits for the walk to finish.  vCPUs in IN_GUEST_MODE
+ * only start a walk after exiting guest mode, and smp_store_mb() in
+ * walk_shadow_page_lockless_begin() orders the walk against page table
+ * modifications.
+ */
+void kvm_wait_for_lockless_walkers(struct kvm *kvm)
+{
+	struct kvm_vcpu *vcpu;
+	struct cpumask *cpus;
+	unsigned long i;
+	int me;
+
+	me = get_cpu();
+	cpus = this_cpu_cpumask_var_ptr(cpu_kick_mask);
+	cpumask_clear(cpus);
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
+		if (cpu >= 0 && cpu != me && cpu_online(cpu))
+			__cpumask_set_cpu(cpu, cpus);
+	}
+
+	if (!cpumask_empty(cpus))
+		smp_call_function_many(cpus, ack_kick, NULL, true);
+
+	put_cpu();
+}
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_wait_for_lockless_walkers);
+
 void kvm_flush_remote_tlbs(struct kvm *kvm)
 {
 	++kvm->stat.generic.remote_tlb_flush_requests;
-- 
2.56.1

