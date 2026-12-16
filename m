Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395135;
	b=hFUxMfcQCNRm3tCRhW/aC69ZCYKGKWytAl7gi6h7ow9+F1X8VY47RjHqPCChbknJlQ2D
	 JvNbdbBSKD8t0JtQJ5ACnFFZmtAkxM+hJ6yjB3KnSfbzxblYv3zMfUz2T6nwp8n1CQH+E
	 Ef/rXbxxSxPS1GQzv+xSxJPx7AFVZ4+KrFSLhrqn3/HKCdPz83ApdOwOlmdgB5tvzLGO2
	 Obl7hEoFKMo723e2vhLOcJ8HDAX4D+pM/ysYv9vdR1ADqRv/yfKqEfPjoqbi+sBaaflB1
	 UodvJm8+poEI/lUSZwAuYGltA1jPdx9N9jSI2u4AteaW8zoqStE3VL+7mkld5AXhgpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Reply-To:Date:
	 In-Reply-To:Mime-Version:References:X-Mailer:Message-ID:Subject:From:
	 To:Cc:Content-Type;
	bh=Zot4vCVn6EKWNV0sL6aUzGtOk4i4d7cbV1axQV0SnLE=;
	b=0wkOm3jlaWJxO27Cd8ET2+6FxasbgPyeszAlSONbc7kkEO09rKi1OT86nC3hlWoDNkaf
	 /AHzCldhyLFBrt0RXpk6NF8x5fELq+4h5xJCRt7/1Wwpr2pmC3nnVdoRzKBvRQJhSinj8
	 pEI29b065e9nkqtB0l4i3OaxKxToch7ga9ZFTCplhjWl2ladNNWv1vRM/OWlKEeLAr4LW
	 bpP7Z6M1ThdGlmV45PYt4gi7E/BBddp6Vo3an06Zfn04I8t6OfmyBZKR5/utBCTfuM73j
	 vqHbFUPiG1Un7BTDP5kai+eZH3ZLF8yHuw5ia6X0jzOsSa34PaV29D5bVFCgwGk7Rbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R2XqESQc;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57CD606A69B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E57CD606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R2XqESQc
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71e24ec7f7aso1023026eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797395134; x=1797999934; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:reply-to:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zot4vCVn6EKWNV0sL6aUzGtOk4i4d7cbV1axQV0SnLE=;
        b=R2XqESQcVIc5O7xTy2/BkDvwgDOrenj1PIXS/hrf5A2IZsYfXvmTJFe0PW5ZaLlVpf
         NuFMg3YRZ6jnYSWAyNN7/9xqYsk5HYshlbpISuFwrn/ZPLZuXlMtcaFYF5FDNEoglHAN
         bd7mQw8tSk6BYgTXNqYIbiD9XSCgv+n0CaDRipGn8XvuUFLMtrG3XXFZwkjqikAQeJX5
         X248ELvjkdIbsNsAWRh3ndnktT4DhBZF2HX7c6/8p6TqCO62ywoCeYbK9t99VbsneYG8
         qUYZG/cmm0/gtga+1+s500/MSYnjmFU/jy0OOpN3+bbNktlqqY7nzpxFwI5DP3mm+dIn
         4sJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395134; x=1797999934;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:reply-to:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zot4vCVn6EKWNV0sL6aUzGtOk4i4d7cbV1axQV0SnLE=;
        b=YnCzb49lEm1rgHPcmrsBWVZ2VeM/DVSOisHN51USNz8Ffiq89eFHPzHbkVNrAGU8DC
         LgEMxCbEn+7M+X2GDbHEFWG2VX0OCYvW9OudAr7ncaBahbIR8Bsxr1pSXyjQXGR4bEb6
         F5i4mpB0P/7fR5VbZK3Ygdw56n9JaNeIhO8GHGjGXvn7AOp3Eb+cnK1gvWz6s0tTJRhg
         nIhXrRVP4+btOgT3EqptFQXyH8KnKuXtc+3FUy7Mejiek7iVHV7Vo1eQrlirhKOthT2F
         btMmsQQdCwRLKpPzu1uKzKVo6VGa6X+F5X4EDVNf0ACTEuwC+fMOkdKOQROG503B6+iY
         Te1w==
X-Forwarded-Encrypted: i=1; AL+hErEX5fD8XHzixcACpToZJM76PwcbCHG1QOCuzVUhLSSCFeiCtBRpw7oI4rxkA0TjsbRA322TX3XpE0lbdGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFSxhTgi3AzmCthQTh5l5XqXXXoMSsIiBlyw17D+VZKCeebEkx
	sChLZ75s6Vq46shtXIA6i5bXiAhCEOOLjhXm2Rv9HEMuI8oqhV56/3TavTYm6MAWbdt0jDFBpSi
	spe6wpg==
X-Received: from jabch12.prod.google.com ([2002:a05:6638:3e8c:b0:624:431a:23ce])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a4a:e584:0:b0:71d:fc46:8b79
 with SMTP id 006d021491bc7-71ff0dcf28amr639466eaf.14.1797395133711; Tue, 15
 Dec 2026 20:25:33 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Tue, 15 Dec 2026 20:25:21 -0800
In-Reply-To: <20261216042525.65520-1-seanjc@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216042525.65520-4-seanjc@google.com>
Subject: [GIT PULL] KVM: x86: MMU changes for 7.5
From: Sean Christopherson <seanjc@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>
Content-Type: text/plain; charset="UTF-8"

Misc bug fixes, including a "fun" one from Yosry where the guest could trip the
BUG_ON() in shadow_walk_init_using_root(), though thankfully only with TDP=0.

This has a minor conflict with the 'misc' branch due to the "tree"-wide cleanup
to use WARN_ON_ONCE() instead of WARN().

diff --cc arch/x86/kvm/mmu/tdp_mmu.c
index 9169d8dbe43c,7ef5191a501e..97c9d3e6a3d0
--- arch/x86/kvm/mmu/tdp_mmu.c
+++ arch/x86/kvm/mmu/tdp_mmu.c
@@@ -43,14 -43,7 +43,7 @@@ void kvm_mmu_uninit_tdp_mmu(struct kvm
  #ifdef CONFIG_KVM_PROVE_MMU
        KVM_MMU_WARN_ON(atomic64_read(&kvm->arch.tdp_mmu_pages));
  #endif
 -      WARN_ON(!list_empty(&kvm->arch.tdp_mmu_roots));
 +      WARN_ON_ONCE(!list_empty(&kvm->arch.tdp_mmu_roots));
-
-       /*
-        * Ensure that all the outstanding RCU callbacks to free shadow pages
-        * can run before the VM is torn down.  Putting the last reference to
-        * zapped roots will create new callbacks.
-        */
-       rcu_barrier();
  }

  static void __tdp_mmu_free_sp(struct kvm_mmu_page *sp)

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://github.com/kvm-x86/linux.git tags/kvm-x86-mmu-7.5

for you to fetch changes up to 8f72243a291dbdb57a6611af8744973b8ecd05fc:

  KVM: nVMX: Drop the TODO to sync only the affected SPTEs for INVVPID (2026-12-04 12:48:50 -0800)

----------------------------------------------------------------
KVM x86 MMU changes for 7.5

 - Gracefully handle the should-be-impossible (but currently not impossible)
   scenario where KVM replaces a shadow-present SPTE with an MMIO SPTE.

 - Synchronize RCU to wait for TDP MMU pages to be fully freed only during
   module unload, so that destroying a VM doesn't need to wait on RCU.

 - Prevent hugepage recovery on non-gmem GFNs (a misbehaving userspace can
   coerce KVM into attempting recovery).

 - Don't try to sync shadow pages from previous roots when when emulating a
   TLB invalidation of some kind, as KVM assumes that previous roots were
   created for the current MMU context.

----------------------------------------------------------------
Ackerley Tng (1):
      KVM: x86/mmu: Prevent hugepage recovery on non-guest_memfd private GFNs

Qiliang Yuan (1):
      KVM: x86/mmu: Wait for freed TDP MMU pages only before destroying caches

Sean Christopherson (1):
      KVM: x86/mmu: WARN and flush TLBs if TDP MMU replaces present SPTE with MMIO SPTE

Yosry Ahmed (4):
      KVM: x86/mmu: WARN, don't BUG, when walking a cached root with a PAE MMU
      KVM: x86/mmu: Drop for_each_shadow_entry_using_root()
      KVM: x86/mmu: Don't sync cached roots created for a different MMU context
      KVM: nVMX: Drop the TODO to sync only the affected SPTEs for INVVPID

 arch/x86/kvm/mmu/mmu.c     | 89 ++++++++++++++++++++++++++++++++++------------
 arch/x86/kvm/mmu/tdp_mmu.c |  8 +----
 arch/x86/kvm/vmx/nested.c  |  2 --
 3 files changed, 67 insertions(+), 32 deletions(-)
