Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461557;
	b=AFOf4I8QA0wTwsXS0pwzi8GShGwWf4yCNc3h1pU9T9DKrsr/fwqfTsh61z7AutSyG0It
	 wroBvocbY6mygGRrUxPrCVG5MA/4n6UIxru1tWVxs8vQDMDxvBokBcF4e56sYbDqOe/pl
	 Wizmb/jMmbD6UvjH8x5yg4MDQbxwXDuikuPww8wSmgmy4a9ouqP5m+Z1XP04VO3msgi8U
	 2t2UKW1sqf5OVC7osd6YqUSndQwKEJwurZ/nKx9589x78rls1RXRoI3698xaA39PV92Tm
	 2uzMHNmfxY79LirLSLYjqf1lr0v2U4vXvnA/jpMgDYwSzW9O3eB5Bprkg2DXMTKk8hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=2ihkxbr4MAx6B2aXYzuyDqISyyoeSX9K5aSM7PjrziQ=;
	b=hmBAWrT3mfGEdR3eiBTqiD3nDMo8Y6nkm7wGIjDLWtz2786CFV7LDMMk1jFxQ5JQWVIF
	 L8/xonGwW39l30nHll5ohHqvAQQxhfs6fc76JWj7JAfUAVyXxilhF+4usENcb0pgipPTc
	 kHnRZ8tl2JG0wtD62WAyOdau/pdAwatnESHQmv0Sq4EMXiyeBihkK6yLjSGShHPfb1TLU
	 AxBgMz9aPDzsBb1Ts9F0AmG2CdpiaKE6ABk2DfIlji0qzhfE7NTi3MLkQDPQ5trhT9zHB
	 +un5yjsDW/y8upfliJVwMu4HtOnTRfg6a28u0sgrABcp74eJ92bA+5Bo+U19QuS5Nuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jnoFFTmY;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D24606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D24606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jnoFFTmY
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4dab94dc3e7so175994b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461556; x=1798066356; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2ihkxbr4MAx6B2aXYzuyDqISyyoeSX9K5aSM7PjrziQ=;
        b=jnoFFTmYBgKEd12I9ptQ86ri5KFR00mebXgkRU5R2i1D1nUu3BfXDHoRidgs14Kn3I
         UddJP/BnWisy7zn3OPFSRIMj1Id/sVzrHb9wCon2DMEXS7O4XOEiIup8cCRG/cCrT/Zk
         AxwOyXTPlWyVYxGzpofIdgtXnYPXl0ZXoXmgoK7rHKYFnjlH3XOq6R9ZVCytVDd3YG7b
         ycvVNVnuEJOaIXCIbNv1mQXLrl7agqCWWNR5MeEC6DeuLaiecqU6IZwiLmGGD8j/721b
         BGqhhHdAZe/Qnddl/dn6mIDb21wTYDiWgr79zI5MuhSzCwERRFqTI6X5ZP6gqcKrkQmT
         fmkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461556; x=1798066356;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ihkxbr4MAx6B2aXYzuyDqISyyoeSX9K5aSM7PjrziQ=;
        b=aSBDLyE7bLNrh8iM0fXVf65smjOlnny1yq/enAR9IMsRJH/kfoyl5yb4eKVN+E5NJd
         hbk+Dr45fdSECJdSyTetps6yRbDMSP4ZwelmepkgifCn/iJRToif6Qpyfrigd8RMW2Az
         T3R0Walv+nL6ZWOzPudSMzW7xuB8fQGghYAEwIHGdatDnFPR9GlQm9nmw/rwpmq0EkkE
         PSAkz8Sz7k7RqNXkvZGZ/fQMgA/d6GGjXzDhPen9/xbyYe7X/m6rnsr/mWQI/IOKoLbg
         Q5Td2iDecFKMqdNs4VIbm3W7Dpst21l0owl4ivt5gkq8fLZ1uVX3I+hPWctyRk+f6Tjl
         9C5w==
X-Forwarded-Encrypted: i=1; AL+hErE9eToBa3+8ZRxZQNEvth+RVa6l7lKLQlkEz1Blxp1JvOK27VAMXO0aqTT8Njzv9kNVxVwOyQ7cDVvKLHM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPDkcLlan5S0YeoNfcHmiFC2PtNzzIsZXlGT8t0FJFDv/Qp7yL
	CD7kQv6wmCROqm4F55ZU5q2u4CAchWUpYLKpaQe5MJ8zTTfQv00OFsTNq+f9SWOHlVomK0AGccD
	j3PsS3Q==
X-Received: from jaf7.prod.google.com ([2002:a05:6638:c0e7:b0:624:4795:b055])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f4e:b0:57f:4406:a223
 with SMTP id 5614622812f47-58241fcb421mr2873138b6e.0.1797461555506; Wed, 16
 Dec 2026 14:52:35 -0800 (PST)
Date: Wed, 16 Dec 2026 22:52:13 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <cover.1797456751.git.avagin@google.com>
Subject: [PATCH 0/3] KVM: Preserve gfn_to_hva_cache on failed init
From: Andrei Vagin <avagin@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>
Cc: loongarch@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Andrei Vagin <avagin@google.com>, Jim Mattson <jmattson@google.com>, 
	Yosry Ahmed <yosryahmed@google.com>
Content-Type: text/plain; charset="UTF-8"

A failed kvm_gfn_to_hva_cache_init() currently leaves *ghc partially
overwritten with the new generation, memslot, and error HVA while
ghc->gpa and ghc->len still describe the previous range. Subsequent
cached accesses then fail with -EFAULT until the memslot generation
changes.

This affects both callers that rely on ghc->gpa to decide whether to
re-initialize the cache (such as nVMX's shadow_vmcs12_cache) and
callers that leave their enable/MSR/address state unchanged on error
and continue using the previously active cache (kvm_lapic_set_pv_eoi(),
kvm_pv_enable_async_pf(), and kvm_lapic_set_vapic_addr()).

Cc: Jim Mattson <jmattson@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Sean Christopherson <seanjc@google.com>
Cc: Yosry Ahmed <yosryahmed@google.com>

Andrei Vagin (3):
  LoongArch: KVM: Disable preemption while updating steal-time cache
  KVM: Don't corrupt gfn_to_hva_cache if kvm_gfn_to_hva_cache_init()
    fails
  KVM: selftests: Add test for failed kvm_gfn_to_hva_cache_init()

 arch/loongarch/kvm/vcpu.c                     |  14 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 tools/testing/selftests/kvm/include/x86/vmx.h |   7 +
 .../selftests/kvm/x86/gfn_to_hva_cache_test.c | 217 ++++++++++++++++++
 virt/kvm/kvm_main.c                           |  10 +-
 5 files changed, 246 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/gfn_to_hva_cache_test.c


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

