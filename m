Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063260;
	b=sfAeWPRigB4hpr2rvQYPOtwi0wv0e4R7rNqD+aYRV129V71oYjnkvbJNUEm1cVDpXllO
	 MHRZFXhtInIca8YQeVPIsHPg+cboTlQG3hIgivuiMWRJYlKKd8K7e3w2D5zdM1NIwoI72
	 CPME34x0H7ihqeFzYuU+MrudvrmR9j3CLP/0Pq5dur2nLEDAiK+/VMMSjkkdqXXdfxgu/
	 xQKuOlP7mL37jyKWetFYdotSuMGGOs2CjTXzLb3W4XNQHyBaEjJeYqkzFW8i+mySStMiv
	 e13DrJhlAutHxnaJcL2wiDB+YqirHcLG8wDtQA363TLrHMJXp0R/xyEO+igamJwp5dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ng8VOe9PD7mqcWBLE95I8TWw+PwRrkgiIcVlxk1Xa0I=;
	b=TvQIlhBs4WrtMaoZ+ROKAXAntKpITz0IswW7G4co05mdbFfFbxQWsdPK4KZFNKOY9dwR
	 Eco4JZFdbcPpv2OPaPGD4q8lSL3VxAL6Tq0soUqlqJpGVlCXlEOut/L15Ns33AxUmEbjm
	 wryYIPy4lDcs8vKcIHcu6M+Hyv81Puj1BkoYg3EZ4imwC6ruyFJA6PYW9tm8/13dIEXtg
	 Gb5WqpG9fvL11Ru+L82d0vH9JCIgStbauRSqCvzhLGHGRxTE1rD5DvUKzbCEuSPCNNpqD
	 YRLYBs538rLNsnhQbF2LrVUnMTkhSfikmptqGbg1rZ7XUXoOvP9aSIadRk4NQuZHyAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0vA/aMzV";
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714B9606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 714B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0vA/aMzV
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9525216ba0bso309265285a.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063259; x=1798668059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ng8VOe9PD7mqcWBLE95I8TWw+PwRrkgiIcVlxk1Xa0I=;
        b=0vA/aMzVHFVLbv665lQPDL0XbaflEyE72pxnK33VmS3KR7J0gQ6EY2OKS4yx8OczRr
         lmfNEJ3BX74oSpR46F4ZS6L73hL71qN6583ZD1aPQJIqTLulhH0oEbOOSkElJyeLxii/
         1zPOUqzaw1wWsP/x4qhUCD+B2NPY5OhQgO+41faLGDAU2lnN2YCLD3AX24sTLt99tVYU
         ZyI+ZO/VxOcg35h8GtBNDd53qjzWyBZD/nsBaR4KB8CvQ9d+G9WP0GkMoZSrC+YKh7qA
         yDvZ3o60w6aipweFDcOrEiuyDtE+q9Ss9ixJeaHNdlPYcfrC4jT5J94cFdRt8W4e5Lf/
         eAwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063259; x=1798668059;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ng8VOe9PD7mqcWBLE95I8TWw+PwRrkgiIcVlxk1Xa0I=;
        b=j796Xl5Pyt+qJPXB4fTvG71ywn1S4bry7Eu8/AmDhYP7RS4kxEA/MrAgToCQRnnWlW
         HeR4uc86lHvo2RFwyjKlbrnKs3+VBV1fAqb7HFkvfaZxQc88PyfQqVYxWAZ4ZrgoqB3E
         n864Sxbek1hQ5kjmz8UFGVYUzSgwvCQcyDqhJ73x0ZyubASgP759cv0UmrYXQhbp6VAT
         tBwtj2fIdMC5VxbiCXasAUVHnyBp6Cpgte1y/FAMFwxxo9ym7/9md4jQGqSu5Al4JluF
         PjENTFhtE2P9JxDy62yUhg9p2Ayh+MTTCJzfZPjzTPccekT3tFfiKv7rYTtjsZgUqM0G
         6PcQ==
X-Gm-Message-State: AB4q+uFBPwc625z0V6TMufkJhNfoKi2thZW3olQ0Fx8XN0n0axW6DLvC
	zagKzeDZLCsFSCaN2mE4XepOFsyfmkGyGFFXCYeVDn41zzlvJhZlVpjg
X-Gm-Gg: AZFdTZdgmyF6nyvwxZLf1C7bjac5Za+WhVgRWx6U0Iz862NUJbbXlk/X0ssMFy3G7HC
	pHn1Pw9n7jD0IcXMEgI1j8WEJgnlUjtvMRGOnxEI5xUQcH4fLQSgepVE1DPf+ua4nVZK4wC3cgP
	xTZm2BEHlStU4HzjUeWPSWelfvc1WY/bo/cuk5AbTTLaQJKmdeyDSGzbvHAn3LjepnTaDJXNtVz
	t1R9yt6He4xfB7CipfVKDLA7RdDoSS2YxENufAfiWwoxGWefGrVRPTZjneMajeAswBY70+eHoym
	cpCcMN4aAz+wgi/BUkOCNFqeoSsns0HcWpDjnj/mB6V7IcvbTX7Jfli4esqSNrvOyNv5SI0aBGe
	Mzk7k1kZC3VwslobS8mllknWmUGAZbrxE2pPWDW/8yN05WrHPcogNV8PSTd9sdyTVAPZL2XHX9D
	09mdq5ar059Pj+Mrhh5e4gk1KcmMVjnrVV5aAzZK/r5SaFs/mn3+8rlj820PTM3BW5ZotHJSu+P
	krSZaZnZdQ0xeDzvvv1Xa15LQfqzOmubP041YogDbmSL7c+hXU/MihiLMMV2r83FJMjN6r0jM6V
	jZXSxyGhx0qvw0274AfMHwywKOGYBXjIO6OnjVnL3/sUuZNLE8PuvJ6cSvsfGvwAZWlEiK5Favz
	Ot2Z/V5gijzhGLIN1Uee4RYsKeg==
X-Received: by 2002:a05:620a:172a:b0:951:54a0:1915 with SMTP id af79cd13be357-9562b842e88mr1217531485a.19.1798063259142;
        Wed, 23 Dec 2026 14:00:59 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95262f128dasm1105382785a.31.2026.12.23.14.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:00:58 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 0/4] KVM: Report event vectoring errors on EPT misconfig/NPF
Date: Thu, 24 Dec 2026 01:00:52 +0300
Message-ID: <20261223220056.58-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The report at
https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
shows that a guest can make KVM_RUN loop forever when an EPT misconfig
occurs while the CPU is delivering an event (e.g., the IDT lives in an
MMIO page).  handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, including
X86EMUL_UNHANDLEABLE_VECTORING added by 47ef3ef843c0, so KVM re-enters the
guest with the same event pending and takes the same exit again.

Handle X86EMUL_UNHANDLEABLE_VECTORING directly in handle_ept_misconfig()
and npf_interception(): prepare KVM_INTERNAL_ERROR_DELIVERY_EV with
kvm_prepare_event_vectoring_exit() using the fault GPA and return 0,
matching what x86_emulate_instruction() does when it reaches that check.
Other non-zero results keep returning 1.

Scope and validation:
- Patch 1 (VMX): runtime-reproduced and fixed on an Intel i7-8700K host
  under QEMU/KVM, running the selftest in L1 against its /dev/kvm.
- Patch 2 (SVM NPF): the same misuse in npf_interception() after
  commit 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to
  the fast MMIO bus") wired up its fast-MMIO path.  Runtime-tested on AMD
  Ryzen 5 7600 bare-metal host with the patched kernel (b1ac9a6291fd
  #26): the #UD subcase exits with KVM_INTERNAL_ERROR_DELIVERY_EV,
  suberror=3, data[0..3]=0x700000060/0x400/0x10000000d/0x700000060
  (SVM_EXIT_NPF) and passes.
- Patch 3 (SVM): fix the vectoring predicate to test
  SVM_EXITINTINFO_VALID instead of SVM_EXITINTINFO_TYPE_MASK (type-zero
  external interrupts).  The selftest's external-interrupt subcase
  (guest xAPIC self-IPI) exercises this path and passes on the same AMD
  host: data[0..3]=0x700000200/0x400/0x10000000d/0x700000200.
- Patch 4 (selftest): exercises the guest on both vendors where
  supported, using a five-second timeout per KVM_RUN.  The existing
  test_mmio_during_vectoring() covers an unprimed MMIO IDT access; this
  test primes an MMIO SPTE first and checks DELIVERY_EV, ndata >= 4 and
  data[3] (other fields are diagnostics).  It covers both a hardware
  exception (#UD) and an external interrupt.
- SEV/SEV-ES/SEV-SNP paths are compile-tested only; no SEV-SNP host
  was available.

Changes in v4:
- Patches 1 and 2: on X86EMUL_UNHANDLEABLE_VECTORING, call
  kvm_prepare_event_vectoring_exit(vcpu, gpa) and return 0 directly
  instead of falling through to kvm_mmu_page_fault().  This restores the
  pre-commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in
  check_emulate_instruction()") VMX behavior and keeps vectoring faults
  away from the MMIO/stale-SPTE paths; patch 2 no longer falls through to
  kvm_mmu_page_fault() and drops the v3 SEV-SNP PFERR_PRIVATE_ACCESS
  guard.
- Patches 1-3: drop Cc: stable per review feedback (not stable
  material).  Drop the patch 3 backport note.
- Patch 4: add an external-interrupt subcase using guest xAPIC self-IPI
  and drop vendor-specific data[0..2] assertions (Sashiko low review).

Changes in v3:
- Patch 2: do not set PFERR_PRIVATE_ACCESS for reserved-bit #NPFs on
  SEV-SNP.  An encrypted access (PFERR_GUEST_ENC_MASK) to a GPA with an
  MMIO SPTE installed via a shared access would otherwise reach
  KVM_BUG_ON(error_code & PFERR_PRIVATE_ACCESS) in kvm_mmu_page_fault()
  through the fallthrough (Sashiko High review of v2).

Changes in v2:
- Do not report KVM_INTERNAL_ERROR_DELIVERY_EV early from
  handle_ept_misconfig() / npf_interception().  On
  X86EMUL_UNHANDLEABLE_VECTORING, skip only the KVM_FAST_MMIO_BUS shortcut
  and fall through to kvm_mmu_page_fault(); active MMIO SPTEs reach the
  emulator, which prepares the delivery-vectoring exit (Sashiko review).
- Selftest: reuse struct desc_ptr/set_idt(), sizeof(struct idt_entry),
  shared UD_VECTOR and TEST_ASSERT_KVM_EXIT_REASON(), accept ndata >= 4,
  report diagnostics through ksft_print_msg(), and use kselftest TAP
  wrappers (Sashiko low-severity review).  The test remains standalone
  because it needs hang detection and primed-MMIO-SPTE coverage.

Link: https://lore.kernel.org/all/20261220144818.1169-1-ndokutovich@gmail.com/
Link: https://lore.kernel.org/all/20261220171229.35156-1-ndokutovich@gmail.com/
Link: https://lore.kernel.org/all/20261220194038.58967-1-ndokutovich@gmail.com/
Link: https://sashiko.dev/#/patchset/20261220194038.58967-1-ndokutovich@gmail.com

Fixes and dependencies:
- Patch 1: Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring
  error in check_emulate_instruction()")
  (added X86EMUL_UNHANDLEABLE_VECTORING to the pre-existing
  handle_ept_misconfig() pre-check).
- Patch 2: Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited
  writes to the fast MMIO bus")
  (v7.0 fast-MMIO caller; before it npf_interception() did not call
  svm_check_emulate_instruction()).
- Patch 3: Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring
  error in check_emulate_instruction()")
  (v6.14 TYPE_MASK predicate).
Patch 3 fixes the SVM predicate used by patch 2's vectoring check; take
patch 2 before patch 3.

Tested on base d36794e01533.  The Intel VMX logs below are from the
earlier commit 8bf5614ff01b ("KVM: selftests: Test EPT misconfig/NPF
during event vectoring") #15 build with the original 1-case selftest:
- unpatched kernel: not ok 1 KVM_RUN timed out during EPT misconfig/NPF run
  (EPT misconfig/NPF vectoring loop), PROBE_RC=1
- patched kernel: # KVM_EXIT_INTERNAL_ERROR suberror=3 ndata=5
  data[1]=0x31 data[3]=0x700000060,
  ok 1 EPT_MISCONFIG_VECTORING_RESULT=PASS, PROBE_RC=0

Runtime-tested on an AMD Ryzen 5 7600 bare-metal host with the patched
commit b1ac9a6291fd ("KVM: selftests: Test EPT misconfig/NPF during
event vectoring") #26 and the 2-case selftest (KVM_AMD built-in):
- #UD: suberror=3 ndata=5 data[0..3]=0x700000060/0x400/0x10000000d/
  0x700000060, ok 1 EPT_MISCONFIG_VECTORING_RESULT=PASS
- external interrupt: suberror=3 ndata=5 data[0..3]=0x700000200/0x400/
  0x10000000d/0x700000200, ok 2
  EPT_MISCONFIG_VECTORING_EXT_IRQ_RESULT=PASS, EXIT=0
- SEV/SEV-ES/SEV-SNP remain compile-tested only (no SEV-SNP host).

Nikolai Dokutovich (4):
  KVM: VMX: Report event vectoring error on EPT misconfig
  KVM: SVM: Report event vectoring error on NPF
  KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
  KVM: selftests: Test EPT misconfig/NPF during event vectoring

 arch/x86/kvm/svm/svm.c                        |  10 +-
 arch/x86/kvm/vmx/vmx.c                        |  11 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 191 ++++++++++++++++++
 4 files changed, 208 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c


base-commit: d36794e015336c3d3a3778e05a34d58dc3a0ebf6
-- 
2.43.0

