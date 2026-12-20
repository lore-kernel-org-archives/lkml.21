Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795644;
	b=ry4gVg96iGFqpiMUGktBgmYE/zUbBWLgtgbJR7ZER2wSQBoXL0A5hPT7Q2Aq1ao0yuiq
	 KJ6TZOq8bxuHaXeb4k6xm+OUJHZ3+io9iF2XYwmfSiN9nEia3/yxMrk2IClmUeoU0c2vv
	 w37CEJNoLyKx66N+NA+lcDYAvK2Fr2E8+k4ROwejpz4s+A07rm5S2yyDnCpuyGNDUDBWp
	 Tkyqb9gMudmGA2ewd7TpE485yesT2+8WejZPglg9Bz3k1ZQSvnzmRbNN0Qn25LNsGNV8g
	 OQPWWe9zL+/bsed80dImc+Bk133lGPFSU9Wu35Xb9ry15ooKainuj+Fde9WEv9gp6MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2oXvvAmG2pzy+uuxzM12IQ74pstAul0Z2RZVEEzIS90=;
	b=Kr2zHrHwNcJQId2YpTQkeps9CX2RfKihDdlemW0z7F6e+VO+WFHqT9Vl7pNbZNSLYAeD
	 8gwihhGm42ah3NU5ZT6e0e+ELHB8KmOK9YbsqDYCYY3VHIGeddhouQkCVs8BJx4AsKGfr
	 Sf5ZejNbooP5uL8RgSgrwvIdflYehJ+BUORiaA4moUOwn7lklhCFot6j0AsfkGNQN6+G1
	 B5h4/HDPSvRMF83JWClGFukkl2ZrIL//0c52y5v3dlP+w8h+SjEC7iRaAVMwTFXwR6Fy8
	 VTejbFBkLBuvgepoPTAicrVcpezEYc4HUT9jKdsXTFllgc6kzSmbRz1BHW6vk1Bk0pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U5Dip/IV";
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C61A6606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C61A6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5Dip/IV
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55ece5e9717so29035521cf.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795643; x=1798400443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2oXvvAmG2pzy+uuxzM12IQ74pstAul0Z2RZVEEzIS90=;
        b=U5Dip/IV999MqWeTgfiHAoKN5EPiPWJl8kEbOZ0sPRyz8dO9mB+WVnRSLqIzFdLAOr
         1wBUayFXJPufmS24dmn2vFf9+aSJ3zDYmqBIGwtVKds1oD/OXIdEVSw8f5enFFQBsHHF
         7afX1F2Z7pE5/Qps8KfqnVUwG3mOr0f7hhhH9FU7E/f78NyKRwmywl2I7oEAq9bgZUMC
         H1s62MYEE7OHdtUR9CRSC3XLON17TIoOvRnjXJKzQmhnGyokDYU2UJBgZZkCrkzAu5TO
         2LZ1DSn8n7FKVmLSCasBLASr0kED4yV0I9rA19+Q2jYeflkxF5S5s/SgaG4bJ69Lx00h
         ojcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795643; x=1798400443;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2oXvvAmG2pzy+uuxzM12IQ74pstAul0Z2RZVEEzIS90=;
        b=Kj/fkR8O1d3rGaHiwUjVyCtSGQzQaQNgi9HRkQwwBrI0Q3pySCmIQMVr5BhGw5gg3X
         v5NtxNazy7SaxsuT+Y20zUirNa2JNF7TXZWf3ZEe/Tr1UQskrKQqt1dD8BOs39K8ZnH8
         Udhv/svzEnnHzbq6LOLnhIWKrIH5l3eWugArLyojuA7v9Kb1RckfH7WdeM7d8CRXILUs
         c0JLXSS3o57spr5++3GfqtZ/da3zm3v8uEK+SAIj8zr7jhm2gNCnwFtNFN5z1tDOMeqv
         jow0TmeC4gYc8GLwvbdeVFzSWGj1knSP7LbL2rNt/6Y5/3qU5Q6S5gqlmQWS0kJQ2EO8
         Zxig==
X-Gm-Message-State: AB4q+uF0xWtRQ/PWVX625gL3CAGo7T/D571JDMAbbZ1eXA5+6jQKF875
	hg176e3Qnu5y12b2jrpwTBcbBXthijQwXkZ+Nmor484GYq0+iWzIrnI1
X-Gm-Gg: AZFdTZe/mq+UfuQBY9DmRcLck4AVCfM+va/gKUR82r11mwUhNqApTXytJQy1k5T0kDj
	syY86P0OEvzypLA09vVpUa3ayozEgY5CnbFJi0uaPLUcEUT06hVZb51wa4yNDxHoMTKhYmw8SKy
	o7gUDXAMozO/RnKRHKbIT5vaEsdgbwmSVxHqB/NWwBQ4EOz85RELgs3n6bghmleZtb+Q3e/AohH
	WrO15NGyQF0rUQo4tTdV0G6V7CYW/nFH26dMekOngbgF0m7NwA3RmPn+nl0bWeMJoY/d1Eve5m2
	vx/PsZVSYe6Gff3c4sJoIsV1mc/lu1wnc3vkW0tj4SLuNsxG1cEP8w8jy8gbF0E43L3U8K0CGUB
	bMMBVwimtyqnZujJI4Bt9STXBKtw3ZIdpXMxB80Dq9PcyCiqGSogNY012IsdlamsFKXTRCw8SaX
	HuVgEgN/GzvPqISZjTpw02TNPOSw1PyscKTVhuCeGjsSu1sPGfBcL5JUcoZ8U1Qx7A0nTEmwm6e
	j/pwf84EFC5uR4rCSbFhag+iTpSkXxoqprQNn2T4puF7GkDA2RV1unw2wD6VfTdBjMJbKy/f8ex
	aRIyf2b4ccAJhIT8ICFbFLQzNLoxo//1cPaHOXSJYnA2uulGiEfi2PkCUgPg1hpXu9pq6bW88w1
	Pf9dZxGhH812gRJM5tdPp+2QLkLk=
X-Received: by 2002:a05:622a:120a:b0:55d:360c:a4ba with SMTP id d75a77b69052e-5606a4bf46amr75876351cf.2.1797795642357;
        Sun, 20 Dec 2026 11:40:42 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm46295571cf.2.2026.12.20.11.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:41 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH v3 0/4] KVM: Report event vectoring errors on EPT misconfig/NPF
Date: Sun, 20 Dec 2026 22:40:34 +0300
Message-ID: <20261220194038.58967-1-ndokutovich@gmail.com>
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

Sending v3 shortly after v2 to address a potential regression introduced
by v2's patch 2/4 (SEV-SNP), identified during Sashiko review.

The report at
https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
shows that a guest can make KVM_RUN loop forever when an EPT misconfig
occurs while the CPU is delivering an event (e.g., the IDT lives in an
MMIO page).  handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, including
X86EMUL_UNHANDLEABLE_VECTORING added by 47ef3ef843c0, so KVM re-enters the
guest with the same event pending and takes the same exit again.

Scope and validation:
- Patch 1 (VMX): runtime-reproduced and fixed on an Intel i7-8700K host
  under QEMU/KVM, running the selftest in L1 against its /dev/kvm.
- Patch 2 (SVM NPF): the same enum-as-boolean misuse in npf_interception()
  after 01cde4eaaecaf wired up its fast-MMIO path.  Code inspection and
  compile-tested with CONFIG_KVM_AMD=y; not runtime-tested.
- Patch 3 (SVM): fix the vectoring predicate to test
  SVM_EXITINTINFO_VALID instead of SVM_EXITINTINFO_TYPE_MASK (type-zero
  external interrupts).  Compile-tested only; not separately exercised by
  this #UD selftest.
- Patch 4 (selftest): exercises the same guest on both vendors where
  supported, using a five-second timeout per KVM_RUN.  The existing
  test_mmio_during_vectoring() covers an unprimed MMIO IDT access; this
  test primes an MMIO SPTE first and checks the hardware exit info.

I don't have access to an AMD host, so independent SVM runtime testing
would be appreciated.

Changes in v3:
- Patch 2: do not set PFERR_PRIVATE_ACCESS for reserved-bit #NPFs on
  SEV-SNP.  An encrypted access (PFERR_GUEST_ENC_MASK) to a GPA with an
  MMIO SPTE installed via a shared access would otherwise reach
  KVM_BUG_ON(error_code & PFERR_PRIVATE_ACCESS) in kvm_mmu_page_fault()
  through the new fallthrough (Sashiko High review of v2).  Reserved-bit
  #NPFs are MMIO faults and emulated MMIO is shared-only; the SEV-SNP
  path remains compile-tested only (no AMD/SNP host).

Changes in v2:
- Do not report KVM_INTERNAL_ERROR_DELIVERY_EV early from
  handle_ept_misconfig() / npf_interception().  On
  X86EMUL_UNHANDLEABLE_VECTORING, skip only the KVM_FAST_MMIO_BUS shortcut
  and fall through to kvm_mmu_page_fault().  This lets
  handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first;
  active MMIO SPTEs reach x86_emulate_instruction(), which prepares the
  delivery-vectoring exit (Sashiko review).
- Selftest: reuse struct desc_ptr/set_idt(), sizeof(struct idt_entry),
  shared UD_VECTOR and TEST_ASSERT_KVM_EXIT_REASON(), accept ndata >= 4,
  report diagnostics through ksft_print_msg(), and use kselftest TAP
  wrappers (Sashiko low-severity review).  The test remains standalone
  because it needs hang detection and primed-MMIO-SPTE coverage.

v1: https://lore.kernel.org/all/20261220144818.1169-1-ndokutovich@gmail.com/
v2: https://lore.kernel.org/all/20261220171229.35156-1-ndokutovich@gmail.com/
Sashiko review (v2): https://sashiko.dev/#/patchset/20261220171229.35156-1-ndokutovich@gmail.com

Fixes and dependencies:
- Patch 1: Fixes 47ef3ef843c0 (added X86EMUL_UNHANDLEABLE_VECTORING to the
  pre-existing handle_ept_misconfig() pre-check).
- Patch 2: Fixes 01cde4eaaecaf (v7.0 fast-MMIO caller; before it
  npf_interception() did not call svm_check_emulate_instruction()).
- Patch 3: Fixes 7bd7ff99110a (v6.14 TYPE_MASK predicate).
Patches 2 and 3 both touch the SVM fast-MMIO path.  On trees carrying
01cde4eaaecaf, take patch 2 before patch 3; trees without that fast-MMIO
caller (e.g. 6.18.y) can take patch 3 independently.

Tested on base d36794e01533 with KVM and KVM_INTEL built-in, booted under
QEMU/KVM on an Intel i7-8700K host; the fixed build (d4adb5ad9b45) also
compiled with CONFIG_KVM_AMD=y.  For the VMX selftest:
- unpatched kernel: not ok 1 KVM_RUN timed out during EPT misconfig/NPF run
  (EPT misconfig/NPF vectoring loop), PROBE_RC=1
- patched kernel: # KVM_EXIT_INTERNAL_ERROR suberror=3 ndata=5
  data[1]=0x31 data[3]=0x700000060, ok 1 EPT_MISCONFIG_VECTORING_RESULT=PASS,
  PROBE_RC=0

Nikolai Dokutovich (4):
  KVM: VMX: Report event vectoring error on EPT misconfig
  KVM: SVM: Report event vectoring error on NPF
  KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
  KVM: selftests: Test EPT misconfig/NPF during event vectoring

 arch/x86/kvm/svm/svm.c                        |  17 +-
 arch/x86/kvm/vmx/vmx.c                        |  15 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 169 ++++++++++++++++++
 4 files changed, 194 insertions(+), 8 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c


base-commit: d36794e015336c3d3a3778e05a34d58dc3a0ebf6
-- 
2.43.0

