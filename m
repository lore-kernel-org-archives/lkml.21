Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443621;
	b=y0I2hwIw+RxkcBKPBL2Hl9rVXpbaVv8xCuDYjyIWg4r1OxZn9u+w90r7SisyzsshA9PE
	 GHlw9S+V9cZ7Rq30e9Gx8Ue5WHhtcMCGQprtBLR83Aw4oE+l5B0u9W6NENZL2PUJ87jj2
	 ju3GChlYftupWWG60ZqQ18hTgE32uk6MpAvCLJ6e90Nf1UXaLdooLhD+rcNFisQWKpPjr
	 L7gSbGG/lt97UjoxaCmt8R7eqq4YiltkHPMFoX/PLxesIYqBqWtbREQmehgHx0tqMH3bA
	 HC7L86HxvXAH5WGb7zXnBqJoCoX7xAiS8pdzLvW76SEvNNHJeITQSN61JfcLZbVRcrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0iRrjRm4buHpXmoyk/ubXZUyC7VpGe0UbUsboLwk7OA=;
	b=SsMPuExEVGUOtxFGk9fyfjksc2NvBU15zOP0CGLzk+FGNfrcJVgbcYWSXgETuEBayo+a
	 d75rXsvELCcxFcyv0wNfMb+F1GCCYca8AXZ7FGcA71sUJfjsEXJ02YoM4DU501Jux47UL
	 UqI08+xmeFq+2eDn4aVchEZ878vWalSlsz23upJh/ACILKulRgOnakHzfuHJkCOUGj2/Q
	 KTDb1ySTgS4KNKbSb2ZJwfsK2tGUl+XFIgLtO/YImDSWnrJxxJh1dwnrbpWI1NAAfN57b
	 jnSe/nnvVK+ZYXoO/X5MKN8O/kZcfiHkup79U/104tlccohGzj93tRYcAjFiDlH4tgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xs8GwbzB;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB054606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB054606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xs8GwbzB
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3bc1c80b8b9so775477a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443620; x=1799048420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0iRrjRm4buHpXmoyk/ubXZUyC7VpGe0UbUsboLwk7OA=;
        b=xs8GwbzBJ2x5NaPi3B/1WjVYGeyNtPBOjKoW2d8JyAYs9lG4r4Gv358gFXgxN7tt8J
         JvP4XQhCsgOzYwltdbP3DFojzdCQT7LhdBCa//wHgopG9pRkfhXrMCU+uFLHoUn/oDdr
         qfaPuZTK2y1Cj9NSqhRffUf1xv7Eu3oKHHdwogcTydFBr7RHIKyBkI9Ds1A9Ip6uBaM2
         5O4pWVgZUiFCI8ZtUrLW8nBUGVeSgJ5bPiFsYOF9bxPKNEyCzA24cVoBrY1dLTN3h/uq
         IO82v9meHd5NuLreSAJpZ0AJ3alx39qqJpdi8RzYTsKRQDl9qUTyNVoK06iCBVc0u+9k
         O/ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443620; x=1799048420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0iRrjRm4buHpXmoyk/ubXZUyC7VpGe0UbUsboLwk7OA=;
        b=UcuVh9nKso+AMGEUNzfFSAlsrimHOy0BQ1oiMpfcPZ3M0wIPSI34opaRml2IbhkyGE
         ChAThZwV9jqCr10Fcbw7Tf8YlmxhfmFMAifwBkKEbGStef47CZ78+ilJ/NQapqI/Wkp1
         uZRzRtYYlxHvWCuJ82w3bQYMhOti0OXMJlMKYP3KS+KHAbG0Szykxl0UtsFm/lFsbBak
         Y0b4Y437iOitslPs/T1wYpCF2GBD6+dYE2+WomXUpVHhe3IpwLNoysu9z/WISGWM+FA9
         rfkoGBPO6AFYfFYvOL4bkSWX1pdS6in10dR6UIzmkx/0XKrgcZs7QOB7Oh4G02tFcxop
         +cPw==
X-Forwarded-Encrypted: i=1; AL+hErH4MjCYBb0zvSsCnYgWIki3wHuxwIbcdo8/OGle2QEgYWA92u1wQIbcWQRfC9OQ5syI5RBdEYjhhPZZqRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgfM11rX4aH792amwwdpKtQQz74lm9kXAfBE5jBUEt1px8EGHB
	oH3U5aos6X/+sEC+94nDxnoF6uFMRhbzIGnjtRIcwxOVJlCTQfm4o+1w6zQmLeTMICkMfqoh
X-Gm-Gg: AZFdTZfmcaC5eQBUnMvKehzrgo5GBIwAQc6CB2IFQh5OL+JLJJM2Xlp0Cy6Z+bY476C
	9pGzbSc22/kcvHdOKJOPObPyDShKBpNdcoXSQR9iBHCCx2RhRazWRzTG8XQrQmA4U8yZ1QfzDxU
	1PMUrRZ2RT99+VHMV8lgC0nq9+2WcL7JbajU+hfm72NurPU+QPXJSOj9wpldzVzxDOepefJxfTK
	U4xDOe5nqVm1kvnDn37tVoXZgmjE56gOdpEirg355/b8dHWIFvrQVhSN//MBAVnK4SuvqFpfLlf
	ORh8WVTMzCr/oZx6kSmgUN1pDTRqEuoM+4Dq/p7btjDDFAQAXOLGDxk+XvzgnS9Je9NdZTqGQ53
	QBMXDh4UwEQrQRNuzNRJL3mrwTM54En2h0Qg6MIdsJBHUnNWhhHjlpVAmYt5mMqFkHyneLWOiUW
	9YZorkAltRIkrKFes9vLbywv+5yfq3PE67WSGH3eTzhMJFYT3YlxsU471WqMCxOo8r3WcyI3QgE
	4Sa8wUN/VKqoES5yjhMLL5jEXI4l4gsICQHlDSxZurjiGXueCjIp3oTo5ZPb5Xz501hpo621+Ac
	j1W+igJ3gkBdIEkqa6QB4ElTlk1lcq6YRKhoi2Xu6HOAGYoIpxi2nock5eXgdgbrn5362JeyqZw
	HcC8og1w=
X-Received: by 2002:a17:90b:5604:b0:3bc:bb7:425 with SMTP id 98e67ed59e1d1-3bc0bb7065fmr9483861a91.26.1798443619982;
        Sun, 27 Dec 2026 23:40:19 -0800 (PST)
Received: from localhost.localdomain ([111.55.9.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm42817738a91.9.2026.12.27.23.40.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:40:19 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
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
Subject: [PATCH v8] KVM: x86/mmu: Wait for lockless SPTE walkers after Hyper-V TLB flush
Date: Mon, 28 Dec 2026 15:39:52 +0800
Message-ID: <20261228073952.32450-1-nanx95726@gmail.com>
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

Add kvm_wait_for_lockless_walkers() to batch target CPUs in the existing
per-CPU cpu_kick_mask and wait with one smp_call_function_many().  The
helper does not kick vCPUs in IN_GUEST_MODE: such vCPUs can only start a
lockless walk after exiting guest mode, and smp_store_mb() in
walk_shadow_page_lockless_begin() orders the walk against page table
modifications.

Fixes: b08660e59dbd ("KVM: x86: Add tlb remote flush callback in kvm_x86_ops.")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
v7 -> v8:
 - Move the synchronization back into __hv_flush_remote_tlbs_range() as
   requested by Sean Christopherson; keep kvm_flush_remote_tlbs() and the
   generic TLB flush path unchanged.
 - Drop kvm_flush_remote_tlbs_sync(); wait only for successful full
   flushes, since range flushes do not free shadow pages.
 - Clear the per-CPU kick mask only when a lockless walker is found.

 arch/x86/kvm/kvm_onhyperv.c |  6 ++++++
 include/linux/kvm_host.h    |  1 +
 virt/kvm/kvm_main.c         | 42 +++++++++++++++++++++++++++++++++++++
 3 files changed, 49 insertions(+)

diff --git a/arch/x86/kvm/kvm_onhyperv.c b/arch/x86/kvm/kvm_onhyperv.c
index ee53e75a60cb..efd9ceed3f88 100644
--- a/arch/x86/kvm/kvm_onhyperv.c
+++ b/arch/x86/kvm/kvm_onhyperv.c
@@ -9,6 +9,7 @@
 
 #include "hyperv.h"
 #include "kvm_onhyperv.h"
+#include "mmu.h"
 
 struct kvm_hv_tlb_range {
 	u64 start_gfn;
@@ -89,6 +90,11 @@ static int __hv_flush_remote_tlbs_range(struct kvm *kvm,
 	}
 
 	spin_unlock(&kvm_arch->hv_root_tdp_lock);
+
+	/* Wait for lockless shadow page walkers, as the arch flush does not. */
+	if (!ret && !range && kvm_memslots_have_rmaps(kvm))
+		kvm_wait_for_lockless_walkers(kvm);
+
 	return ret;
 }
 
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index fe300a22ab0f..ebbc1ac064b1 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -1604,6 +1604,7 @@ void kvm_vcpu_on_spin(struct kvm_vcpu *vcpu, bool yield_to_kernel_mode);
 
 void kvm_flush_remote_tlbs(struct kvm *kvm);
 void kvm_flush_remote_tlbs_range(struct kvm *kvm, gfn_t gfn, u64 nr_pages);
+void kvm_wait_for_lockless_walkers(struct kvm *kvm);
 void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
 				   const struct kvm_memory_slot *memslot);
 
diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index be9f4cc6e2ed..d72b58037802 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -298,6 +298,48 @@ bool kvm_make_all_cpus_request(struct kvm *kvm, unsigned int req)
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_make_all_cpus_request);
 
+/*
+ * Wait for vCPUs reading shadow page tables locklessly.  A vCPU keeps IRQs
+ * disabled during the walk, so an IPI on its current CPU waits for the walk.
+ * vCPUs in IN_GUEST_MODE can only start a walk after exiting guest mode.
+ */
+void kvm_wait_for_lockless_walkers(struct kvm *kvm)
+{
+	struct kvm_vcpu *vcpu;
+	struct cpumask *cpus;
+	unsigned long i;
+	bool found = false;
+	int me;
+
+	me = get_cpu();
+	cpus = this_cpu_cpumask_var_ptr(cpu_kick_mask);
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
+		if (!found) {
+			cpumask_clear(cpus);
+			found = true;
+		}
+
+		cpu = READ_ONCE(vcpu->cpu);
+		if (cpu >= 0 && cpu != me && cpu_online(cpu))
+			__cpumask_set_cpu(cpu, cpus);
+	}
+
+	if (found && !cpumask_empty(cpus))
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

