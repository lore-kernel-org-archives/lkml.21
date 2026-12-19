Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665334;
	b=lGrWGV6XueNnrNTcNVzcSyXu2sM6OYkZ5MyjkYQbowtViyjm5c0/IcuFujj/b0jXFEtk
	 p+UkH6HDxuwR+VoTPc6juOZkfI84RLYMGv0W9HnV9Ava+t4IW/Nb3+/FEcnMKrF1e0DoE
	 /IjZxJZ3Sf7Womv1OV2znagEL2nUp+autUWF8sg8mmMZ+6az7DoR71AMVmfEIS/eiCirT
	 vxa7OG0N5xkvxSoQuGRdObK0XRe3HpXyNc4pooJ2qDdulgtYKMf5DPZ6W7Bw1QiWzv3MN
	 75M1XXSCsKKd6FcLFAq3BiN9eWGEZ4D6Na0cOm6eaGFjyrA+vTmEXoHQKcSSFIeaEXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vrpo+pr4YaZODoweMiIa4msdPdzN3hjwmZh5ZuJ+Zrc=;
	b=PDvaKM056DMS1sWtPQkFcgi6TNz4h+ZqF7RbyRzh5jGSmbcxXVgQHe1k9Rkpoq4i+GAA
	 qK2gSvGaOM+KWtTt4nMhdrrirHyhdZt4/Y3nk0cmheXyGUbjEiAJtmDD//nU/UfW/IOkg
	 QNItmlGjhj0Tww2o3Gjrq8lxqh0S7sj0gV+Y0Tq9VnHN6O/TvoLzEYhOBFaKN6xETBDXo
	 bJwQRFDKh/bilMIm3PziZM5ZVcVbW8P91f/DxpO6+Th5kkXIIAQkgwugy86rco3Vjv3rV
	 hsvsI5WFjX6DUY6zYr4W3L/JQAraNUh0nMrwGqjUVFEbC08SGATJl/lvZNkkDRZkvYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HErU8Kcl;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0BD606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0BD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HErU8Kcl
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso2196258c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665333; x=1798270133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vrpo+pr4YaZODoweMiIa4msdPdzN3hjwmZh5ZuJ+Zrc=;
        b=HErU8KclDGIkUDaGbXlsxjN1YTPiWkuoNF5XBgVno5+4GiN5u2zw9mM9wIvh47DF66
         69CBY9J24RxNo4dySLumRxPPgVlJCV5M7TobJooYtAJaLmt8LteDbSyQQnV6TGkeOrQB
         l9FMWWAe2Kdl2cHA3PY0OoW83UhIoF3jeM/gye3Sls/rOvtZzyS/3NiK3KCLNjzUjqFj
         17hoQ7TF83Nj3mbNI4HtrfdlfoJl87Pz0uY00Nlx6AbgNdd7jQRW23UFRbsJYwKCHVHq
         afTW0KMuI+X19uIhG5w/mFGWqkGVQb8/K/VAeahThCGZRMSmR6qga/nXCqlxoyG7w4my
         IJBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665333; x=1798270133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vrpo+pr4YaZODoweMiIa4msdPdzN3hjwmZh5ZuJ+Zrc=;
        b=O4/scVsYJ2CD6ufP2E9I6QRzrDdDsG5Mfmczz7b+/g/gghv0pQ5LXUvUgwvh681ZN0
         bwBdCwqU5jFIFhYKeR35ThXaEBbmRy/rGJgmEvLTuQUjd9hJ/hhq9TAplRct+tj8J2Tk
         nH9K2s20pQNmi/F6K2ICVxbJxdyME8hUOQJfpgnqPWyktvLpkkDS/fRV1PrKa/QkluNQ
         uS/Q4BPPPet2TO3FHQC/jXdAD4EVGZbRa66hhAKKMCAHfITeFF3hANts2dcoFDEnHVj0
         TynwGTj7wh6j1Ha/Nu9qjeMuO43AtJI7nK7080wu0ZjF7CuUHtdLMM628vGkk+GRuYrU
         lZKQ==
X-Forwarded-Encrypted: i=1; AL+hErHjsOWwyy2S1UPOgtAcbWlEZD8WE2+YvP+gWAmfoLbM8yAk09k/YXR8tlCEK6URIBWf0NQo5GU9J//80BE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDV0oHd8jcVyHwI6yZ0RRFTkojKJsa1mAMBKc0dWSj42OQqqqA
	BZUbMh3a9uMe6GNXwvttxic4sIXMj1VzqpgxQBZxjXQgoYdfaVJ9Pf95
X-Gm-Gg: AZFdTZdQvq5N49XdSLHW7cWPoRYSUgHaMNaNDQmkaBYZquijfG57PzhW0KeUl05qGqj
	NKCBEFh2vdGvUluTaJ60cGqck0wBsTHxy0BRH8cH4e5YvkX72hX1hdowYKmFenLVDsFz1ceG79h
	I6ONfWkBYjdc10Nx5DpRTvOYAQ+HWy8jvbCBMzKOONg1Jr+hk7PP26y4XeTBnt6JmyyRdSgY0JV
	iFajDrgBPcWR8HzJu/vcDnaUVqEc/YU/giJTmLU4gvHQJ0YHGa2X1f3VkhvMsnJeV5ctUoSh4OT
	Fsxaoyg1ZmQWRd6aJTFufJYCJigom3bep9rfoJaGN7pfKleL7VZVasGDCrVBmqZgGP880wLOgr+
	QndeSf0Uq14rqYGPuaviBAoTAZ5ZgExM3XPBwVWm5pCp3qM1Og5SyZZxDmyxVGlJpJ7wGtI+Qxg
	4o8D3Yb5wUMHCUpX7POSRtvBCsL8C3TWisyA7yGDGM1ap87v20aw+qIBp3hG2Pf3QTOWWAr4nnH
	PBp5WUYlShF2QlB/pIc6MBUEC09AmHJm2s9WN459LPqStl5M25AT0umEofUEkWZXdvvBlDBLAx+
	VRdfrOPxJ1t6kwLEvjbpY3nXmu3vnFUXz06Cy04VuWq4ttrgEiJ0szipBv+Co+iCr8YxP0B7xXT
	un0d4ax1Ps+p8jzKMbqltaU5i9BZjmmuBusFMa5a4R6CM
X-Received: by 2002:a05:701a:cbcd:20b0:1b7:7f4e:7fd2 with SMTP id a92af1059eb24-1c1508a4aa1mr1347713c88.32.1797665333263;
        Fri, 18 Dec 2026 23:28:53 -0800 (PST)
Received: from localhost.localdomain (ec2-18-182-14-88.ap-northeast-1.compute.amazonaws.com. [18.182.14.88])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm3886155c88.0.2026.12.18.23.28.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:28:52 -0800 (PST)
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
Subject: [PATCH v5] KVM: x86/mmu: Wait for lockless SPTE walkers before freeing shadow pages
Date: Sat, 19 Dec 2026 15:28:45 +0800
Message-ID: <20261219072845.33122-1-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-279158@kernel.org>
References: <sashiko-outbox-279158@kernel.org>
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

Wait for vCPUs in READING_SHADOW_PAGE_TABLES before freeing zapped
shadow pages when an arch remote TLB flush handles the flush without
waiting for lockless shadow page table walkers.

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

Add kvm_flush_remote_tlbs_sync() for callers that need the arch remote
TLB flush path to synchronize with lockless shadow page table walkers.
When the architecture handles the flush, it waits for vCPUs in
READING_SHADOW_PAGE_TABLES using the existing per-CPU cpu_kick_mask and
a single smp_call_function_many() wait; otherwise the existing
KVM_REQ_TLB_FLUSH wait is used.  Use the new helper only in
kvm_mmu_commit_zap_page(), so full flushes and range/per-SPTE flushes
that do not free shadow pages do not pay this cost.  Do not kick vCPUs
in IN_GUEST_MODE: such vCPUs can only start a lockless walk after
exiting guest mode, and smp_store_mb() in
walk_shadow_page_lockless_begin() orders the walk against page table
modifications.

Fixes: b08660e59dbd ("KVM: x86: Add tlb remote flush callback in kvm_x86_ops.")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 arch/x86/kvm/mmu/mmu.c   | 13 +++-----
 include/linux/kvm_host.h |  1 +
 virt/kvm/kvm_main.c      | 71 ++++++++++++++++++++++++++++++++++++++--
 3 files changed, 74 insertions(+), 11 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 2571dae..5f2ec8f 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -2881,15 +2881,12 @@ static void kvm_mmu_commit_zap_page(struct kvm *kvm,
 		return;
 
 	/*
-	 * We need to make sure everyone sees our modifications to
-	 * the page tables and see changes to vcpu->mode here. The barrier
-	 * in the kvm_flush_remote_tlbs() achieves this. This pairs
-	 * with vcpu_enter_guest and walk_shadow_page_lockless_begin/end.
-	 *
-	 * In addition, kvm_flush_remote_tlbs waits for all vcpus to exit
-	 * guest mode and/or lockless shadow page table walks.
+	 * Publish page table modifications and wait for vCPUs that were
+	 * reading shadow page tables locklessly before freeing the pages.
+	 * kvm_flush_remote_tlbs_sync() waits when it falls back to a request
+	 * and also waits for lockless walkers after an arch remote TLB flush.
 	 */
-	kvm_flush_remote_tlbs(kvm);
+	kvm_flush_remote_tlbs_sync(kvm);
 
 	list_for_each_entry_safe(sp, nsp, invalid_list, link) {
 		WARN_ON_ONCE(!sp->role.invalid || sp->root_count);
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index 0e1cf5c..1168584 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -1621,6 +1621,7 @@ int kvm_vcpu_yield_to(struct kvm_vcpu *target);
 void kvm_vcpu_on_spin(struct kvm_vcpu *vcpu, bool yield_to_kernel_mode);
 
 void kvm_flush_remote_tlbs(struct kvm *kvm);
+void kvm_flush_remote_tlbs_sync(struct kvm *kvm);
 void kvm_flush_remote_tlbs_range(struct kvm *kvm, gfn_t gfn, u64 nr_pages);
 void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
 				   const struct kvm_memory_slot *memslot);
diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 88a131b..882beec 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -317,7 +317,7 @@ bool kvm_make_all_cpus_request(struct kvm *kvm, unsigned int req)
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_make_all_cpus_request);
 
-void kvm_flush_remote_tlbs(struct kvm *kvm)
+static bool __kvm_flush_remote_tlbs(struct kvm *kvm)
 {
 	++kvm->stat.generic.remote_tlb_flush_requests;
 
@@ -332,12 +332,77 @@ void kvm_flush_remote_tlbs(struct kvm *kvm)
 	 * kvm_make_all_cpus_request() reads vcpu->mode. We reuse that
 	 * barrier here.
 	 */
-	if (!kvm_arch_flush_remote_tlbs(kvm)
-	    || kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
+	if (!kvm_arch_flush_remote_tlbs(kvm)) {
+		++kvm->stat.generic.remote_tlb_flush;
+		return true;
+	}
+	return false;
+}
+
+void kvm_flush_remote_tlbs(struct kvm *kvm)
+{
+	if (!__kvm_flush_remote_tlbs(kvm) &&
+	    kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
 		++kvm->stat.generic.remote_tlb_flush;
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_flush_remote_tlbs);
 
+/*
+ * Wait for vCPUs that are reading shadow page tables locklessly.  A vCPU
+ * keeps IRQs disabled until the walk ends, so waiting for an IPI on the
+ * vCPU's current CPU waits for the walk to finish.  vCPUs in IN_GUEST_MODE
+ * only start a walk after exiting guest mode, and smp_store_mb() in
+ * walk_shadow_page_lockless_begin() orders the walk against page table
+ * modifications.
+ */
+static void kvm_wait_for_lockless_walkers(struct kvm *kvm)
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
+
+/*
+ * Flush remote TLBs and wait for vCPUs that were walking shadow page tables
+ * locklessly before returning.
+ */
+void kvm_flush_remote_tlbs_sync(struct kvm *kvm)
+{
+	if (__kvm_flush_remote_tlbs(kvm))
+		kvm_wait_for_lockless_walkers(kvm);
+	else if (kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
+		++kvm->stat.generic.remote_tlb_flush;
+}
+
 void kvm_flush_remote_tlbs_range(struct kvm *kvm, gfn_t gfn, u64 nr_pages)
 {
 	if (!kvm_arch_flush_remote_tlbs_range(kvm, gfn, nr_pages))
-- 
2.56.1

