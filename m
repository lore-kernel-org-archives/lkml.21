Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077010;
	b=xaDmHMx08NiF18wz8hTPy0bPiX5ARymFCaf0C7ThzvsHMXrWSJiWpulSmUWCr57NN7cS
	 IYSiqKacpM89/VuubhPv59avbs//rSbwhTIasE8F+OeJ0/WTUoGlP6tDHJi5K4L8dDhug
	 Wcb5/iOlFuX5QXeUO4qfDDz2O0JcgnI+KJWsD4ofG1ArqgERxlzqDcvmd49kI2feTb5GX
	 +Enc0JsFynRYFkjgcX4zp4V1PIiNxxooWGwwgcy3zqEvAnkHF4ZVPqFe0nbVGhe7HCQf5
	 xmdjo+cBHyUB1XU/gCo1+j526EfI7+M2jE1qnNrHBNLtRw6oHP6i5OpcXekGeI5R0+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/qMJn7f4GNKXxy9p7DkUy6uRMfy150kv3I57ycUgeeU=;
	b=1WkDDdm4TgnSLe7vqJDlScSizrAMQqHPdpQjqjPC28ih38JGJRdzHnXvwps2o12OwEBd
	 TRgaokzSWdSt9FVPFfMtfZqP5lOhx4/jBI7TfD/Zu+m4mQWIoBTL/fLUr+mbUEC58elgf
	 9mfBhI1lmUmSnN8bw4kDI2yYIGYfYQDdy4GlpohSdJmX4XvFfHSw9BxLkZKdLZ5ZeKM1g
	 uc6Bswb6y/vnVQ3jbDdsi5bBYvgDU2phPvZxAPHM46xjwbbAbfID0u59zgPrET88y4XKZ
	 N66eLrwC7/EJlmcs/wJ/9gxnfFa8Ej25yVuU59As+0OtE1YgcZzkrf5p5vJwXbp/ibA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=aashishsharma.net;
	spf=pass smtp.mailfrom=aashishsharma.net;
	dkim=pass header.d=aashishsharma.net header.i=@aashishsharma.net header.a=rsa-sha256 header.s=google header.b=AVUHiERW;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DCB606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9DCB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=aashishsharma.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aashishsharma.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aashishsharma.net header.i=@aashishsharma.net header.a=rsa-sha256 header.s=google header.b=AVUHiERW
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso10527825eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aashishsharma.net; s=google; t=1796077008; x=1796681808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qMJn7f4GNKXxy9p7DkUy6uRMfy150kv3I57ycUgeeU=;
        b=AVUHiERWL6eS3BGZqDQB93OnDnfypViE6x8CBdkKjmt4nAvTaoORlVVhJ/AEL2OoD9
         cvLakqP13LAPQqgrtr3EoEIE4NffA9gpqqRXahW0YJpTuT8ADcM8AjcI0rtGqTwSqs7h
         fsDzzM0L8S4bzn3NbZMtnGBeIqOzc7AYN2N6pZvRxBRIxuNUO2fyN8Yucz336CYbgC1U
         p66ZBjg6vGX+zIWzakWeSnk5N5bJ25FcCp5BdK/SkY8eYntCCYhRMReclUZwS9kqQw9a
         0rXxkbfnfWrxPfxj/ZCqJ2Ilx9xpdxdCTcXqyNyMQAggPUyl/m/89P3xkyAwT3uZDFvR
         ywuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077008; x=1796681808;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qMJn7f4GNKXxy9p7DkUy6uRMfy150kv3I57ycUgeeU=;
        b=pvOQpfXWoYDedFRRw1/hPNtLHIZtIba3np0PQE0z/AGKQefaC56TXO8jPllRB2LYsC
         LVbZtD3/lIquMSyC6r5Kom0O8TYjmVFd6/gJjoQabsxuHLTYa00MkWDJAlPttaJeeivX
         txah6Vt9YEQcNOP31HyB8hWWUkUIJhWsY5ZZRH2w3GTfwGUF7Hyes0YTn/yF9EMPIXR3
         gYgWQtxODu/XpTk7gJQehMlam/sCs3SRyWfv7C2aaO/qW2LRjMrFwAcHZrQtUna69lre
         VecpnDUIqj/NNLeP6TsnmMMl8svPME3Lmh5O5gx98YdQJhoD0Eu+cP2zOykX/k9bUKQe
         1ihA==
X-Forwarded-Encrypted: i=1; AL+hErG6969y4LB7d1woSc3D7j1ghSPHvWE+OFVR0jRjxPbt5ZiHcF9nFFYiCsk5u1nmyb+AOhxv5QiwhS0eBFc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2IENVnMT29GTODQuf/rGxKDOv0WY8W/K1vgpfebIlGW00/rI5
	aYnefrOWRagJx5Dx+R6ws06MJrnlbyWGKDSlvTxkit1NcEiYSQ+NARUfU/oVo//zjgE=
X-Gm-Gg: AZFdTZdnIFS/JzfevNPunI8fxSJ4k6N1O8TMaCkjcgvQUT8jvs8yINtzB+oZmsQOOIS
	e4eHIrvYYcUiWpqyKY3ISxqQRVWe0JS/Obk3STL8fW4Pbjpz0I0US1OTegIwAmgEy6numeplVGW
	CD+hTTpRfr9sPEOKz98lW0QQZVOFGyUA+KsIwexsS8PJ9rZaZ07do+PmHtZoLgvGvXnB2f8klXO
	sVH3rvBxCnt96/zhL1VTs9pnq6BOK+yRDjaOddOQs8IZR1D0WfLDUtp+Rm34Nc4sQT94RI0Iv7F
	LdrBEnPN56hq4JlNyMWmUE2WvEqTvGjvljJNv8lMBMfOu6XDhHUySh2Y2T0kMiHjkZwkjhhizBd
	Vt9jS8eAdcIfpBkkssj01uVV0o9xIXHoOzXywJGGjjvTWjg9M+6nLv64c5p11lvmPlhE0PZN+Qd
	QoQV83reQ8g9G4CjGuVbwDaSlTiQ1TQmwGLbu4lEaFW8cIRJh/ohZuv84PBirdTkd794Vep1hu8
	I51AGAZQCAGQfMHYe6uQ3kyRsNi4Jx8Q3zEBLKXdtVQhLF+9TmlR4e5Fk9FOt1sqg8/VG6uYCOS
	J0djVI5mAW5s6SrGeUgjK9hIqiDrDM8gTQsTivOrpSP+sp5m8aJT4BGM+d5jPcozTboizmvbozs
	ujuw7t2sNuDY3jZ1zWg==
X-Received: by 2002:a05:7301:c089:b0:372:14fb:2573 with SMTP id 5a478bee46e88-3856fd5bf76mr33988410eec.20.1796077008177;
        Mon, 30 Nov 2026 14:16:48 -0800 (PST)
Received: from shraash.sjc.corp.google.com ([2a00:79e0:2ebe:8:f95b:a166:96e2:f1d2])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm115404203eec.24.2026.11.30.14.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:16:47 -0800 (PST)
From: Aashish Sharma <aashish@aashishsharma.net>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ricardo Koller <ricarkol@google.com>,
	Shaoqin Huang <shahuang@redhat.com>,
	Gavin Shan <gshan@redhat.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aashish Sharma <aashish@aashishsharma.net>,
	stable@vger.kernel.org
Subject: [PATCH v2] KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()
Date: Mon, 30 Nov 2026 14:16:38 -0800
Message-ID: <20261130221638.3810805-1-aashish@aashishsharma.net>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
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

kvm_arch_flush_shadow_all() is called from the MMU notifier ->release()
callback, which can run concurrently from __mmu_notifier_release() and
mmu_notifier_unregister() when the last mm and KVM fd references are
dropped at the same time. Calling kvm_uninit_stage2_mmu() there invokes
kvm_mmu_free_memory_cache() without locking, which is not thread-safe
and can double-free split_page_cache.

Remove kvm_uninit_stage2_mmu() and call kvm_free_stage2_pgd() directly
in kvm_arch_flush_shadow_all() and on the kvm_arch_init_vm() error path
(where split_page_cache is still empty). Keep freeing both the stage-2
PGD and split_page_cache in kvm_arch_destroy_vm(), which runs once after
mmu_notifier_unregister() completes and all VM references are gone (see
commit a3ca3bfd01b7 ("KVM: arm64: Destroy stage-2 page-table in
kvm_arch_destroy_vm()")).

Fixes: e7bf7a490c68 ("KVM: arm64: Split huge pages when dirty logging is enabled")
Cc: <stable@vger.kernel.org> # 6.6.x: a3ca3bfd01b7: KVM: arm64: Destroy stage-2 page-table in kvm_arch_destroy_vm()
Cc: <stable@vger.kernel.org> # 6.6.x
Suggested-by: Wei-Lin Chang <weilin.chang@arm.com>
Signed-off-by: Aashish Sharma <aashish@aashishsharma.net>
---
Changes in v2:
- Remove kvm_uninit_stage2_mmu() completely (including its prototype in
  kvm_mmu.h) and inline its remaining callers, as suggested by Wei-Lin
  Chang.
- Drop the inaccurate claim in the commit message that VM ioctls can
  race with ->release() (pointed out by Wei-Lin Chang).
- Link to v1: https://lore.kernel.org/all/20261124224959.685002-1-aashish@aashishsharma.net/

 arch/arm64/include/asm/kvm_mmu.h | 1 -
 arch/arm64/kvm/arm.c             | 5 +++--
 arch/arm64/kvm/mmu.c             | 6 ------
 arch/arm64/kvm/nested.c          | 2 +-
 4 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
index 32392abf2e21..69de28228c7f 100644
--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -189,7 +189,6 @@ void kvm_stage2_wp_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t e
 
 void stage2_unmap_vm(struct kvm *kvm);
 int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type);
-void kvm_uninit_stage2_mmu(struct kvm *kvm);
 void kvm_free_stage2_pgd(struct kvm_s2_mmu *mmu);
 int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
 			  phys_addr_t pa, unsigned long size, bool writable);
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 157bf4b81202..9dfa1a81e5c2 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -303,7 +303,7 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 	return 0;
 
 err_uninit_mmu:
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 	kvm_destroy_nested(kvm);
 err_free_cpumask:
 	free_cpumask_var(kvm->arch.supported_cpus);
@@ -354,7 +354,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
 	if (is_protected_kvm_enabled())
 		pkvm_destroy_hyp_vm(kvm);
 
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
+	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
 	kvm_destroy_mpidr_data(kvm);
 
 	kfree(kvm->arch.sysreg_masks);
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 1db10d8d6db7..8610c9d091c1 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1117,12 +1117,6 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
 	return err;
 }
 
-void kvm_uninit_stage2_mmu(struct kvm *kvm)
-{
-	kvm_free_stage2_pgd(&kvm->arch.mmu);
-	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
-}
-
 static void stage2_unmap_memslot(struct kvm *kvm,
 				 struct kvm_memory_slot *memslot)
 {
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 4d83281a7a28..2440ad9fed87 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -1472,7 +1472,7 @@ void kvm_arch_flush_shadow_all(struct kvm *kvm)
 		if (!WARN_ON(atomic_read(&mmu->refcnt)))
 			kvm_free_stage2_pgd(mmu);
 	}
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 }
 
 /*

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.911.g883d8bcb20-goog

