Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049053;
	b=zSwxVami0gH4KQkHr6DNUAiNwJ9Yd0eU0qIgEqsi8vLWp+cUu+pbLT5l2RVPdhm5Dncr
	 LfAFVrKkInnkClSuC9wCGU6g6tEyNow1VoNkvOnigTuWHRqayNIGCFYCrWHQhD8l6Acv0
	 LdKskV1eSVyyk2R+Ic9t3hr1czChlwH8GluyFzSXEqL+9bZDHQjETrOyBW0+87mBHVq30
	 qcxJwiaAE5ikVVu/Rz8drcoWRkDtKlxj5geZt979pZhXm3jCFINncJCfC2K4pCsWjR+lk
	 OCYdJRb2uDcymSE99X3rv+cafkhE5YtoH3ih5AZESCb3BhLlmSuWZORzFquTmlKao2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049053;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+TfIaXXstIp3AqBvE34fYtIJZylPoWuxLaBq6CWofpw=;
	b=vmfsWvRIwWilPz3O8Rboi4uxK3p9tdgFj1RYxUIZXoAwnphxSXnGquE62fhHzEvKgvjg
	 tCBXckurxILeo21Tt7sYhqYxp07WGZbHGE/cgbIGr/h2Dvs/4xgrbJSm7OUaD57rwRWlR
	 g10na78exfWhP2UkF7H9AnMsbB4/LAqBi+9QGX+8NEoaLy0sesTiMAX6oV14tt4m9KRT3
	 qLREM1XpH6hk8ZsYUXEq4jiVYXJrFVFzMy9mFSBrip4RHn5Hpete1ywRf2mHhmWY4TD07
	 VKTsx+vkzV1JtrHHqGx1YZwt1EOaLhzezyOrIBggLM8AJnhpSTSKqUak2BdQ+/Q2zeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="e/R1BGWH";
	arc=none smtp.remote-ip=91.218.175.154
Received: from mta0.migadu.com (out-154.mta0.migadu.com [91.218.175.154])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40962606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40962606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e/R1BGWH
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6WMgm9aAfDPZtJF9dJpctELJ5VdIiIiDkLePYxTUmi0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796049051; v=1; x=1796653851;
 b=e/R1BGWHt9q0+bGbRHbW9mbsDAeUAkfKdGoHyl7fr9jVdgPwG+1+KyYaIEh2tAGciXiNRsMw
 iPhKEBFqmJHjWdBD/Bogxb1gkI6C16ZiMkMKU1j9bp5jIIYU9wZR/NmpZ4/yAUOST/QuAAyQjkQ
 taAU4HqJFR6aryb6T6l3RENM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id f03428641b39d119;
	Mon, 30 Nov 2026 14:30:47 +0000
X-Mizu-Trace-ID: f03428641b39d119
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: ljs@kernel.org,
	leo.bras@arm.com,
	maz@kernel.org,
	oupton@kernel.org,
	fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH v2] KVM: arm64: Size the stage-2 memcache from kvm_mmu_cache_min_pages()
Date: Mon, 30 Nov 2026 06:30:39 -0800
Message-ID: <20261130143039.867874-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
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

When fewer than kvm_mmu_cache_min_pages() pages are left, a stage-2
fault that may need new tables refills the vCPU's memcache to
KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE, 40 on arm64. A map allocates at most
one table per level below the preallocated root, which is
kvm_mmu_cache_min_pages() and at most 3 pages. Only vCPU destruction
frees the memcache, so whatever a refill leaves unused stays allocated:
up to 2.5 MiB per vCPU with 64 KiB pages. On a 64 KiB host running 101
VMs with 4 vCPUs and 1 GiB each, the memcaches held 986 MiB, against
25 MiB of stage-2 tables in use.

Size the memcache at twice the largest kvm_mmu_cache_min_pages() of the
VM's stage-2s instead, so that each refill covers at least two
worst-case maps. With NV, the vCPU's memcache also feeds the shadow
stage-2s, and a memcache's capacity can't change once used, so record
the largest value as each stage-2 is initialised. The VM's stage-2 is
set up at VM creation and the first shadow stage-2s by the first
KVM_ARM_VCPU_INIT, before any vCPU can fault, and later shadow stage-2s
have the same size. kvm_phys_addr_ioremap()'s temporary memcache uses
the same capacity, so arm64 no longer uses the value of
KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE.

With a 48-bit IPA, the capacity is 4 pages with 16 KiB and 64 KiB pages
and 6 with 4 KiB pages; with the default 40-bit IPA, 2 and 4. On the
host above and on a production host also running 101 VMs with 4 vCPUs
each, both with 64 KiB pages and 48-bit IPA VMs:

                     memcaches                saved
                     before      after
  host above         986 MiB     81 MiB       905 MiB
  production host    869 MiB     <= 101 MiB   >= 768 MiB

A memcache now refills at most once every two tables, as a capacity of
4 does with 4 KiB pages and a 48-bit IPA. Measured that way, per fault
for the median vCPU, one VM at a time:

                                        40           4
  2M blocks split under dirty logging   4.9-5.1 us   4.9-5.0 us
  1G block split, then refaulted        2.7-2.8 us   2.8 us
  every fault allocating a table        4.0-4.1 us   3.7-4.1 us

Suggested-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 arch/arm64/include/asm/kvm_host.h |  2 ++
 arch/arm64/kvm/mmu.c              | 19 +++++++++++++++----
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 97332ffcb1300e..e96c6208686240 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -413,6 +413,8 @@ enum kvm_arm_vm_flavor {
 
 struct kvm_arch {
 	struct kvm_s2_mmu mmu;
+	/* Capacity of the vCPU stage-2 memcaches */
+	int mmu_page_cache_capacity;
 	const struct kvm_vm_s2_ops *vm_s2_ops;
 
 	enum kvm_arm_vm_flavor vm_flavor;
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 042dc53267cb36..cd0605cce45d2a 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1045,7 +1045,7 @@ static void kvm_stage2_destroy(struct kvm_pgtable *pgt)
  */
 int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type)
 {
-	int cpu, err;
+	int cpu, err, capacity;
 	struct kvm_pgtable *pgt;
 
 	/* Initialize the VM ops for the VM instance for the first time */
@@ -1086,6 +1086,15 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
 		goto out_free_pgtable;
 
 	mmu->pgt = pgt;
+
+	/*
+	 * The vCPU memcaches serve all of the VM's stage-2s and can't be
+	 * resized once used, so make them cover two maps on the deepest one.
+	 */
+	capacity = 2 * kvm_mmu_cache_min_pages(mmu);
+	if (capacity > kvm->arch.mmu_page_cache_capacity)
+		kvm->arch.mmu_page_cache_capacity = capacity;
+
 	if (is_protected_kvm_enabled())
 		return 0;
 
@@ -1317,8 +1326,9 @@ int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
 	guest_ipa &= PAGE_MASK;
 
 	for (addr = guest_ipa; addr < guest_ipa + size; addr += PAGE_SIZE) {
-		ret = kvm_mmu_topup_memory_cache(&cache,
-						 kvm_mmu_cache_min_pages(mmu));
+		ret = __kvm_mmu_topup_memory_cache(&cache,
+						   kvm->arch.mmu_page_cache_capacity,
+						   kvm_mmu_cache_min_pages(mmu));
 		if (ret)
 			break;
 
@@ -1669,10 +1679,11 @@ static void *get_mmu_memcache(struct kvm_vcpu *vcpu)
 
 static int topup_mmu_memcache(struct kvm_s2_mmu *mmu, void *memcache)
 {
+	int capacity = kvm_s2_mmu_to_kvm(mmu)->arch.mmu_page_cache_capacity;
 	int min_pages = kvm_mmu_cache_min_pages(mmu);
 
 	if (!is_protected_kvm_enabled())
-		return kvm_mmu_topup_memory_cache(memcache, min_pages);
+		return __kvm_mmu_topup_memory_cache(memcache, capacity, min_pages);
 
 	return topup_hyp_memcache(memcache, min_pages);
 }
-- 
2.53.1-Meta

