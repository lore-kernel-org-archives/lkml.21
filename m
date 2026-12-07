Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633701;
	b=3bDaigahq/lVQKany7won6i9HPtWwwVmltSIwMprOtBVFF0/6R+BMGIFrjvZ/9Y9EVGV
	 LaDT2NWFkOfZYMtYWvglswtPxSswaxaxHsNAEJOcf0p4ks7CzPRVP7P1WcCZxtpQYhtX1
	 IZzojtxQnsSSByBIR0JdfMVRUUm+hJpIV9O54deiGZix7vRq32i70uUsgZa/xBoBU3VN9
	 0yCbqF92NJXMs4GaNb2dcG9UIzqYgwNiblTCo/OdoKccpRIyrFswKlk0W0aufgfzT/ZXg
	 NB/m7vj3yg8GN1ozBNvl4O8zhqtygrXYiEdV0rLfQ6JhBmMlB50+C0aJAjL7oBZfCvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633701;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xs/7cheoHUndEhYYYmAFT6cd+ss7/3GDMjvRXXtxmjM=;
	b=F20g17mgxcwFO67hDYMAEhcMkncZwOPJJ7eLL9wvzAX1AUaT1qPSIYylc9jopLnT7NTU
	 y7b+w/oxHSPFKgkiJHnhol9KCGa18hInaG05o6xNCM/62xnC4rsHY4NWCdq6qb/Z4HufL
	 x5ZxNdJY6jkofOF+wPIp3SOGKqPM0Q8vITw5cRDxaRmhHFIzOfsiNTgvZwnvTW3QAZZu8
	 0Ai18Cvo+0DiqM6hEhs4gSYSTT8PKa0gFZ64QA2Lb29b6bMpAelQZNsStIkZWD50WeI0Q
	 XcAgHfxl0gT2r9PyXbp/O+Bd5ngpvVA/MtN28AyYpoc1S3BLw+mBbnqlxaNx8vNlfLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FsaLHil7;
	arc=none smtp.remote-ip=95.215.58.40
Received: from mta1.migadu.com (out-40.mta1.migadu.com [95.215.58.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7109C606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7109C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FsaLHil7
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=y2qu9GCsJIrUxdYzqp2sHqrzhWVH8eCKbU9E+0i8U0k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633698; v=1; x=1797238498;
 b=FsaLHil7IQIJ2Db8bn/VjMr3ZiuiP5Xvs9OKTuClfBPjtvA3708fCkg+XypkQP5ZcOUK69no
 latEpHViF7NTHANbjRX4omsNV4ZKaAeHKGaA1j2mZhti+d85dcf4EAUDpn04zhrKNM3WpyXzbgg
 vKOzcuWj9a21uSaDhJLx/VQ0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9bc3842a7ec2c5df;
	Mon, 07 Dec 2026 08:54:58 +0000
X-Mizu-Trace-ID: 9bc3842a7ec2c5df
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/3] KVM: arm64: Remove map_donated_memory_noclear()
Date: Mon,  7 Dec 2026 08:54:55 +0000
Message-ID: <20261207085456.3756860-3-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207085456.3756860-1-fuad.tabba@linux.dev>
References: <20261207085456.3756860-1-fuad.tabba@linux.dev>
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

map_donated_memory_noclear() translates and donates the PGD for
__pkvm_init_vm(), its only caller. Its page-alignment test is covered
by the PGD alignment check that runs before it.

Remove it. Translate pgd_hva first, so that the alignment check tests
the translated pointer rather than cast a __kern one, and donate the
PGD from __pkvm_init_vm() itself. A failed donation now returns the
error from __pkvm_host_donate_hyp() rather than -ENOMEM.

Suggested-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/hyp/nvhe/pkvm.c | 25 +++++--------------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
index 03e530e15b4a2..4d2b9b4c678a4 100644
--- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
+++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
@@ -748,20 +748,6 @@ static size_t pkvm_get_hyp_vm_size(unsigned int nr_vcpus)
 		size_mul(sizeof(struct pkvm_hyp_vcpu *), nr_vcpus));
 }
 
-static void *map_donated_memory_noclear(void __kern *host_va, size_t size)
-{
-	void *va = kern_hyp_va_host(host_va);
-
-	if (!PAGE_ALIGNED(va))
-		return NULL;
-
-	if (__pkvm_host_donate_hyp(hyp_virt_to_pfn(va),
-				   PAGE_ALIGN(size) >> PAGE_SHIFT))
-		return NULL;
-
-	return va;
-}
-
 static void __unmap_donated_memory(void *va, size_t size)
 {
 	kvm_flush_dcache_to_poc(va, size);
@@ -903,7 +889,7 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
 	size_t vm_size, pgd_size;
 	unsigned int nr_vcpus;
 	pkvm_handle_t handle;
-	void *pgd = NULL;
+	void *pgd;
 	int ret;
 
 	ret = hyp_pin_shared_mem(host_kvm, host_kvm + 1);
@@ -924,7 +910,8 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
 
 	vm_size = pkvm_get_hyp_vm_size(nr_vcpus);
 	pgd_size = kvm_pgtable_stage2_pgd_size(host_mmu.arch.mmu.vtcr);
-	if (!IS_ALIGNED((unsigned long)pgd_hva, pgd_size)) {
+	pgd = kern_hyp_va_host(pgd_hva);
+	if (!IS_ALIGNED((unsigned long)pgd, pgd_size)) {
 		ret = -EINVAL;
 		goto err_unpin_kvm;
 	}
@@ -935,10 +922,8 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
 		goto err_unpin_kvm;
 	}
 
-	ret = -ENOMEM;
-
-	pgd = map_donated_memory_noclear(pgd_hva, pgd_size);
-	if (!pgd)
+	ret = __pkvm_host_donate_hyp(hyp_virt_to_pfn(pgd), pgd_size >> PAGE_SHIFT);
+	if (ret)
 		goto err_free_hyp_vm;
 
 	init_pkvm_hyp_vm(host_kvm, hyp_vm, nr_vcpus, handle);
-- 
2.47.3

