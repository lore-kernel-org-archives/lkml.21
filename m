Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336028;
	b=HqpaSWdc1U8m/xysrsNtBVrumThvhiEWDm28gGLdGhYJkYkvf4SX0YT532KOwZpnijNj
	 g3SFx/YTxGCAgtH6CcFBEN2V1pfU/CzkbM5oGdkdHIcRwkVm3a1+TS01ylB7cGjtuUf2T
	 f6u3ygc7MA2Qnm5qTAQ9MxZsz/JO97v4LZxHJtos2304BDHLmTtqpvHNNcXkkFg7oRpkp
	 lH6+NHm48LODjYCZ8zgt0V3a3PPVfgp6uZB1R096sqQ7s24oizj8RGYtyLLNvFzen/VAZ
	 IHqMWpZ/3YL5sTmGr1rk9MTjK8HddOluc+ursYE/RN5I+8/C1JpNZRRdgs9UwxgpxFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fEFB1QQrOlfFInMm0mqfjNklZVuiktSO+ny5Uw1Eoog=;
	b=0Pa2Ovmjeo9lyNCSgOGJTzNGkAAoHFjYlfxbH51QN5vPTaUfXqEPL/H2870Mn6Uc05P1
	 y2lGx+grpcD1EEeOup1nXuF2zlQgiN1yONTbnrF1zynvxfpceG4bXAMkJufDHKNNjYpwx
	 tQrdzZ2J/v9UGb9Mi4YgE/6QymdKaJIRQSBf/XS93bX5wA/B4ygxKoa4PnsAlKq2yLbcz
	 vGmPYj9PW5XUVQX+Sm0yOZzANGPFLceYZGihS9ZsOfzKpnD+sr62Sz9wOOWXnNsooou5o
	 yKIql8f0DXDfUmMAFQrp4IhDhklvwe+fQSjPjmaebzcYTsOA1RW5OwYS5yElfANuBTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Ag8vqHFu;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31155606A688
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31155606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Ag8vqHFu
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a9be758734so433562f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797336026; x=1797940826; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fEFB1QQrOlfFInMm0mqfjNklZVuiktSO+ny5Uw1Eoog=;
        b=Ag8vqHFu16DL8dm2pJRXa4ogrEH/RF45ZIeTPf0ThF1YtA4rt6l4scuxFXWLbmfOIW
         XETGlz8iwgGxHKRizTPg7IZaVtUk9dBbBXgPeMCwd+9v6A4O+z7ABddNgTIX3VCCCAmX
         lmYDZOCeyWQqx9byX1Uod5vN462XX1yXK4ryGYd4aI0FPb+Y+q6N0ieMLQBCAjQf/LGY
         5K3OC+i321gowOCFq5A8oU6BXyyQBMIMnrtxlfT1vk9H2ISTZtAr2kdDINAzCLW8Ucga
         1kUaVQNaJSwLnI5Q2+V9czFgTpg747vN7ejy2OeL0W/E4g2ndPYXXXCnbj2SKcSO3P2f
         FPgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336026; x=1797940826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fEFB1QQrOlfFInMm0mqfjNklZVuiktSO+ny5Uw1Eoog=;
        b=dX2mrn+uXesqRnylL6MGOdxSJ1cAzNn96q2I5nlMl/HhoG1t7qR3e8WCcfcAvOWPX7
         1m+3fEUOPvFI0DrgfoltVL9b8nyMaw4IhOERv3l7o1rFumnCx7MSi1aViumt/zw0K7ZY
         rJCn6uY3Fv8voeaUBV9x0LBMbb1p4+mrCkOu7XB8GR8XYFSTTXYqZLZv2PU9HcGqiPDx
         VX0ztfA6PHwlVXtsWtVcRKABm1p0QlTYfKNuYSJhxLH+AXL3D/vuodOP3L7e5R35ryeO
         C6EWbRCBktCIggz3WTmxStYeyuANZ7WmpDmur5tAP5hZqGaW3RNhs0ocq5wdfFHQ0sJx
         cyrQ==
X-Forwarded-Encrypted: i=1; AL+hErGWxUiHHZ2xfE4GLK0nU9fWyDtsQJ5UQ5YesaJF2NEwMvxcg4ZDOunXiKk4Th0VsHYA/VeyjpgJwUfQBLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh1ZUmlXuGAmBtas7i1jCZ5SCuqjufUGotMArAZRAu4/RdO0ik
	YR2Cq1NxgPkW9huPlHcVrrfLTIigE4rRLT2XtVdV5qSdsIy7oL4pvLRPiTkBfIUA0nQ=
X-Gm-Gg: AZFdTZex/uzRtAQcbCeNerN/pH7+HSjT+Uzd9iLEipgVTe7DrnuX9oZwUJO5v4z4emv
	SUfeyO5K9AIJ1JjxnLUvkLlsYGYTneuAULCVXYCzIR92Dy/swVathgrUFhp4qjvzYREQkR+nGMo
	SKPUYzKA29joIgpgS0L6IszbA7s/hQ4dFsLBis0d2Gx+Pb3x4fk+1eLn6avyKJ4fNjWRQ7hVlgy
	EV1V9PGa7y35/Jtxb3sYfjoKV01VhEJZ25Lto0V3kbo7R1CLhwb83E3C8aLSBMQHDdGSjXA/cif
	S/GUw4mEOnjdr/rk8tlVy5uv/QCqZy8bx5wHLyKtxOTRW5cFfOu5brE548lY0ZEQgbN0X5FPBW7
	N9+sMO3BBkMuMm7AsjejZVn68YzQuLN3m57k7/njzuqgOZ01O/1SYAIGPwj8/TtTiWN63aS7smT
	pyEMb0B25Y23y+OKt32nyU0enDST7xZ2vqhkoBvkevkwWCyMcp2I/UKjA2EY1XlYRJwV0R8OSYB
	QTeusAOhHt6w4X+nckK8EZ7TnXDprxybP5GCMit3Ss/cnX9QvMBw5+D6Deqd++QbgYBYBReXo6W
	DSniHtI2IA0kwqPEnInZGGmGXGpgMu+YE408eRRBHhSMUV6EHM/YX1F1voRcXg8=
X-Received: by 2002:a05:6000:4907:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4e924c51b39mr3517666f8f.9.1797336026269;
        Tue, 15 Dec 2026 04:00:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29684esm3439111f8f.56.2026.12.15.04.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:25 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 15 Dec 2026 15:00:14 +0300
Subject: [PATCH 1/2] KVM: arm64: nv: Make a shadow stage-2 fault retry
 after a stage-2 TLBI
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-s2-fill-race_send_v2-v1-1-0f8d4bef3e4d@pereq.eu>
References: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
In-Reply-To: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

There is a race condition between a stage-2 TLBI from the guest
hypervisor and a shadow stage-2 fault.  How these faults are supposed to
work is that when we do an unmap we increment ->mmu_invalidate_seq,
then on the fault side we try to fault some memory in, take the
kvm->mmu_lock and check if the ->mmu_invalidate_seq is the same as when
we started.

This code had two bugs.  First, on the unmap side, KVM wasn't
incrementing ->mmu_invalidate_seq when it unmaps the shadow stage-2 for a
guest hypervisor's TLBI.  To fix that, do the increment in
kvm_stage2_unmap_range().

Then on the fault side, the snapshot of ->mmu_invalidate_seq needs to
happen earlier.  It should be before the call to kvm_walk_nested_s2()
because the walk reads the guest hypervisor's stage-2.  Move the snapshot
earlier to kvm_handle_guest_abort() or __pre_fault_s2() and save it in
the kvm_s2_fault_desc struct.

The fault change affects normal KVM, but it's safe to do the snapshot
earlier.  At worst, we do another retry.  The only thing we have to
consider is the performance implications.  In normal usage it shouldn't
make a difference.  I also benchmarked it on QEMU with about 2300 MMU
notifier invalidations per second on another memslot, and faults were
5% slower.

Fixes: fd276e71d1e7 ("KVM: arm64: nv: Handle shadow stage 2 page faults")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/mmu.c | 38 +++++++++++++++++++++++++-------------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 099b9d04a217..9b593788c26e 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -406,6 +406,13 @@ void kvm_stage2_unmap_range(struct kvm_s2_mmu *mmu, phys_addr_t start,
 	lockdep_assert_held_write(&kvm->mmu_lock);
 	WARN_ON(size & ~PAGE_MASK);
 
+	/*
+	 * A parallel shadow stage-2 fault may have walked the guest
+	 * hypervisor's stage-2 before it was changed: make it retry.
+	 */
+	if (kvm_is_nested_s2_mmu(kvm, mmu))
+		kvm->mmu_invalidate_seq++;
+
 	kvm->arch.vm_s2_ops->vm_stage2_unmap_range(mmu, start, size, may_block);
 }
 
@@ -1457,6 +1464,7 @@ struct kvm_s2_fault_desc {
 	unsigned long		hva;
 	unsigned long		esr;
 	struct kvm_s2_mmu	*mmu;
+	unsigned long		mmu_seq;
 };
 
 struct kvm_s2_fault_vma_info {
@@ -1776,9 +1784,7 @@ static int gmem_abort(const struct kvm_s2_fault_desc *s2fd,
 
 	VM_WARN_ON_ONCE(write_fault && exec_fault);
 
-	s2vi.mmu_seq = kvm->mmu_invalidate_seq;
-	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
-	smp_rmb();
+	s2vi.mmu_seq = s2fd->mmu_seq;
 
 	ret = kvm_gmem_get_pfn(kvm, s2fd->memslot, canonical_gfn, &s2vi.pfn, NULL);
 	if (ret) {
@@ -1993,7 +1999,6 @@ static int kvm_s2_fault_get_vma_info(const struct kvm_s2_fault_desc *s2fd,
 				     struct kvm_s2_fault_vma_info *s2vi)
 {
 	struct vm_area_struct *vma;
-	struct kvm *kvm = s2fd->vcpu->kvm;
 
 	mmap_read_lock(current->mm);
 	vma = vma_lookup(current->mm, s2fd->hva);
@@ -2018,15 +2023,7 @@ static int kvm_s2_fault_get_vma_info(const struct kvm_s2_fault_desc *s2fd,
 
 	s2vi->is_vma_cacheable = kvm_vma_is_cacheable(vma);
 
-	/*
-	 * Read mmu_invalidate_seq so that KVM can detect if the results of
-	 * vma_lookup() or __kvm_faultin_pfn() become stale prior to
-	 * acquiring kvm->mmu_lock.
-	 *
-	 * Rely on mmap_read_unlock() for an implicit smp_rmb(), which pairs
-	 * with the smp_wmb() in kvm_mmu_invalidate_end().
-	 */
-	s2vi->mmu_seq = kvm->mmu_invalidate_seq;
+	s2vi->mmu_seq = s2fd->mmu_seq;
 	mmap_read_unlock(current->mm);
 
 	return 0;
@@ -2418,6 +2415,7 @@ int kvm_handle_guest_sea(struct kvm_vcpu *vcpu)
 int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 {
 	struct kvm_s2_trans nested_trans, *nested = NULL;
+	unsigned long mmu_seq;
 	unsigned long esr = kvm_vcpu_get_esr(vcpu);
 	struct kvm_s2_mmu *mmu = vcpu->arch.hw_mmu;
 	struct kvm *kvm = vcpu->kvm;
@@ -2474,6 +2472,15 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 
 	idx = srcu_read_lock(&kvm->srcu);
 
+	/*
+	 * Snapshot mmu_invalidate_seq so that KVM can detect if anything it
+	 * looks up from here on becomes stale before it takes kvm->mmu_lock:
+	 * the guest hypervisor's stage-2, vma_lookup() and the pfn.
+	 */
+	mmu_seq = kvm->mmu_invalidate_seq;
+	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
+	smp_rmb();
+
 	/*
 	 * We may have faulted on a shadow stage 2 page table if we are
 	 * running a nested guest.  In this case, we have to resolve the L2
@@ -2578,6 +2585,7 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 		.hva		= hva,
 		.esr		= esr,
 		.mmu		= mmu,
+		.mmu_seq	= mmu_seq,
 	};
 
 	ret = kvm->arch.vm_s2_ops->vm_mem_abort(&s2fd);
@@ -3038,10 +3046,14 @@ static long __pre_fault_s2(struct kvm_s2_mmu *mmu, struct kvm_vcpu *vcpu,
 		.hva		= hva,
 		.esr		= PRE_FAULT_ESR(level),
 		.mmu		= mmu,
+		.mmu_seq	= vcpu->kvm->mmu_invalidate_seq,
 	};
 	struct kvm_s2_fault_result result = {};
 	long ret;
 
+	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
+	smp_rmb();
+
 	if (kvm_is_error_hva(hva))
 		return -EFAULT;
 

-- 
2.53.0

