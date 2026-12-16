Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461559;
	b=j58v/vH9KCm8KhrG9wjj0hYYGui+QGzFFjueMGc7UWNcmdQ/Qo4gOqRXKIzA2fozgEWa
	 RBdbTlFAMsno6p9XUVtbuJdG7wNuxbHw1l3hBW8elboO6/rKnGgx3bM4PykWL/bGdzsLp
	 fVnetfWQySH3H7PQPHvAHMhwHB6zL/jgtayf5Uzb86f9p+ALi706OygkwSdN8q6u/CiTv
	 7LL4n9yQjjPTOuiY0LE5nc5bSrH+OYCJ63cdD8jCrWdZnUO3S+Q2yY/SPoQx5nLACD/lC
	 JiAYnptQOaLPUby+qITEcvEjG0gDoQDPbbQQ9zbVlvh4/bqX8okyp6de6ZOOmy4EfnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uhzht3EkbOch2C5w76H4wur3uouXd2sl9TpEYvGLnEo=;
	b=i6llPmJcD8475vl92YTCuv1mvpt4Ks0Hg3cZJgUk192ESsYodR8G7gHvOrAAt5QZoPYc
	 KzXR3/EzhHJkDZ8u/aV2O53e/3kpKM5WKAGQZUMJJ+iNNc8/A2oKgkWf6ZMumnHugpr+B
	 uWq+l1pEcuIOS7eELF8etuUXqphk910xkWRBsgMSdnFvFgGCNhOy8dDJXATEjY+6WnTTE
	 yO9NcKfjvaZm8NBNuH+55Q5etI778dnn6bWxDzPgbacP9Y2s5ayAp/blkQDrysq+zGz7F
	 sZJkJkOUmt2gXzyG9Kpx7bmSUrSNzIGGOLY3kO4LeO0uS5c38pvJ5WUr7GIBETCCLwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L1CzHAG2;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525C4606A690
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 525C4606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L1CzHAG2
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4dc57e2a3f2so204460b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461558; x=1798066358; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uhzht3EkbOch2C5w76H4wur3uouXd2sl9TpEYvGLnEo=;
        b=L1CzHAG2ZOThEK6qX+HUFg5ALoASu96/JjVQiJpbp1y8U1NzJCMG2gg72+n/75HS31
         U3vc5tUyBXGuAssQ3140fA4Lm1W6+YhIETa0kf8/PMMCMHcJWs+hdkpxdVjiwsW5qz7a
         2lRi+AisxJF9IqJya3Q5kdFdKxznp7WBrHYQ5PYeKobkgPvlbOS855ESutTk4fVu7qoS
         XEcN4x2o04+pV47ZG/h73ZXMSUc1OuOEXgr7Lv/5RVZuHCggdAegqFkLr2rA4GvIE7bJ
         i42TNWoHNED+BI7D6jBHq/p9p+tweggS+JF8hUsYjCSh6p6tH5yzATcgq1L4VC2qOadf
         W85Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461558; x=1798066358;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uhzht3EkbOch2C5w76H4wur3uouXd2sl9TpEYvGLnEo=;
        b=LpljXsh/z4COpN3PMykDTjug53bt4D3pVWMpKh9t2iMKfJV2d8ffNwtEnBkRRlP3L3
         6jNGgs9vsHThUFdmnsDPuKH9rkxb2EcLTAFNcaYkeFBTgvVl8OYdhBnjMvKwWJKCb8C2
         ujsk8kebSYttnelxV6TIr6e+5BWLZURBSQMYEG+nqhuEjpETBplABt/Gf1kAOiQ0QkGe
         zeI0n25CJx0pPTfXmYRrji58xJc1tq8/RNsjZV5qjwBAa6QNdChR7nPZv969NCYg8l6Z
         jhPRH7JxlKPYNvpHUATkUjAcQuRVrUXWs24EK535YRf72oIZNfxYwGytnhT40vVIpqPT
         B7Mg==
X-Forwarded-Encrypted: i=1; AL+hErEHb8UqcHIfK9Cr6xmj3dQHJIw91nOoarGSaJ2M3Alc3sr3tz0fJBbY8lz2499H4xOg3+mrBvSRm9L0T+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP0iUXQ1tMo4c+e7xExDFNn9UBd65G/mMxtbcpZCcOlyhdZIVj
	oPYD5SceKgmKJ7o9ZcW1lb/yi2Hph0+OFJG9GRX/Xqs2ejMPJ8wdPvpMrIfmh/yEEs/av4+ynm0
	APxH37Q==
X-Received: from ilbej12-n2.prod.google.com ([2002:a05:6e02:4e0c:20b0:54f:e34c:ecb])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f4e:b0:55c:856:8216
 with SMTP id 5614622812f47-582426743e4mr2947871b6e.37.1797461558101; Wed, 16
 Dec 2026 14:52:38 -0800 (PST)
Date: Wed, 16 Dec 2026 22:52:16 +0000
In-Reply-To: <cover.1797456751.git.avagin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797456751.git.avagin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216225235.1537849-3-avagin@google.com>
Subject: [PATCH 3/3] KVM: selftests: Add test for failed kvm_gfn_to_hva_cache_init()
From: Andrei Vagin <avagin@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>
Cc: loongarch@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Andrei Vagin <avagin@google.com>, Jim Mattson <jmattson@google.com>, 
	Yosry Ahmed <yosryahmed@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a KVM x86 selftest verifying that a failed
kvm_gfn_to_hva_cache_init() leaves an already-initialized
gfn_to_hva_cache intact:

- gfn_to_hva_cache.vapic: verifies that after a valid
  KVM_SET_VAPIC_ADDR and a subsequent failed KVM_SET_VAPIC_ADDR with an
  unbacked GPA, both sync_to_vapic() and sync_from_vapic() continue to
  work against the original VAPIC page.
- gfn_to_hva_cache.vmx_link_ptr: verifies that after launching L2 with
  a valid VMCS_LINK_POINTER and failing a resume with an unbacked
  VMCS_LINK_POINTER (ENTRY_FAIL_VMCS_LINK_PTR), restoring the original
  VMCS_LINK_POINTER succeeds instead of failing due to a corrupted
  shadow_vmcs12_cache.

Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 tools/testing/selftests/kvm/include/x86/vmx.h |   7 +
 .../selftests/kvm/x86/gfn_to_hva_cache_test.c | 217 ++++++++++++++++++
 3 files changed, 225 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/gfn_to_hva_cache_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d7649c..49c17c3fa618 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -83,6 +83,7 @@ TEST_GEN_PROGS_x86 += x86/evmcs_smm_controls_test
 TEST_GEN_PROGS_x86 += x86/exit_on_emulation_failure_test
 TEST_GEN_PROGS_x86 += x86/fastops_test
 TEST_GEN_PROGS_x86 += x86/fix_hypercall_test
+TEST_GEN_PROGS_x86 += x86/gfn_to_hva_cache_test
 TEST_GEN_PROGS_x86 += x86/hwcr_msr_test
 TEST_GEN_PROGS_x86 += x86/hyperv_clock
 TEST_GEN_PROGS_x86 += x86/hyperv_cpuid
diff --git a/tools/testing/selftests/kvm/include/x86/vmx.h b/tools/testing/selftests/kvm/include/x86/vmx.h
index 8fd97434eee5..ff2c7e7312d0 100644
--- a/tools/testing/selftests/kvm/include/x86/vmx.h
+++ b/tools/testing/selftests/kvm/include/x86/vmx.h
@@ -101,6 +101,13 @@
 
 #define EXIT_REASON_FAILED_VMENTRY	0x80000000
 
+enum vm_entry_failure_code {
+	ENTRY_FAIL_DEFAULT		= 0,
+	ENTRY_FAIL_PDPTE		= 2,
+	ENTRY_FAIL_NMI			= 3,
+	ENTRY_FAIL_VMCS_LINK_PTR	= 4,
+};
+
 enum vmcs_field {
 	VIRTUAL_PROCESSOR_ID		= 0x00000000,
 	POSTED_INTR_NV			= 0x00000002,
diff --git a/tools/testing/selftests/kvm/x86/gfn_to_hva_cache_test.c b/tools/testing/selftests/kvm/x86/gfn_to_hva_cache_test.c
new file mode 100644
index 000000000000..81aa6477ae55
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/gfn_to_hva_cache_test.c
@@ -0,0 +1,217 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026, Google LLC.
+ *
+ * Verify that a failed kvm_gfn_to_hva_cache_init() leaves the previously
+ * initialized cache intact.
+ */
+#include <errno.h>
+#include <linux/kvm.h>
+
+#include "apic.h"
+#include "kvm_test_harness.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "test_util.h"
+#include "vmx.h"
+
+#define VAPIC_TPR_INITIAL	0x50
+#define VAPIC_TPR_UPDATED	0x60
+#define VAPIC_TPR_FROM_GUEST	0x80
+
+static void vapic_guest_code(u32 *vapic_gva)
+{
+	cli();
+	xapic_enable();
+	GUEST_SYNC(1);
+
+	/* Verify initial sync_to_vapic() populated the guest VAPIC word. */
+	GUEST_ASSERT_EQ(READ_ONCE(*vapic_gva), VAPIC_TPR_INITIAL);
+	GUEST_SYNC(2);
+
+	/*
+	 * After a failed KVM_SET_VAPIC_ADDR, the old vapic_cache must still
+	 * work in both directions (sync_to_vapic and sync_from_vapic).
+	 */
+	GUEST_ASSERT_EQ(READ_ONCE(*vapic_gva), VAPIC_TPR_UPDATED);
+	WRITE_ONCE(*vapic_gva, VAPIC_TPR_FROM_GUEST);
+	GUEST_DONE();
+}
+
+static void vcpu_set_lapic_tpr(struct kvm_vcpu *vcpu, u32 tpr)
+{
+	struct kvm_lapic_state lapic;
+
+	vcpu_ioctl(vcpu, KVM_GET_LAPIC, &lapic);
+	*((u32 *)&lapic.regs[APIC_TASKPRI]) = tpr;
+	vcpu_ioctl(vcpu, KVM_SET_LAPIC, &lapic);
+}
+
+static u32 vcpu_get_lapic_tpr(struct kvm_vcpu *vcpu)
+{
+	struct kvm_lapic_state lapic;
+
+	vcpu_ioctl(vcpu, KVM_GET_LAPIC, &lapic);
+	return *((u32 *)&lapic.regs[APIC_TASKPRI]);
+}
+
+static void run_until_sync(struct kvm_vcpu *vcpu, uint64_t expected_stage)
+{
+	struct ucall uc;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+	case UCALL_SYNC:
+		TEST_ASSERT_EQ(uc.args[1], expected_stage);
+		return;
+	default:
+		TEST_FAIL("Unexpected ucall %lu (expected UCALL_SYNC %lu)",
+			  uc.cmd, expected_stage);
+	}
+}
+
+static void run_until_done(struct kvm_vcpu *vcpu)
+{
+	struct ucall uc;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+	case UCALL_DONE:
+		return;
+	default:
+		TEST_FAIL("Unexpected ucall %lu (expected UCALL_DONE)", uc.cmd);
+	}
+}
+
+static void l2_vmx_guest_code(void)
+{
+	vmcall();
+	vmcall();
+}
+
+static void l1_vmx_guest_code(struct vmx_pages *vmx_pages, gpa_t unbacked_gpa)
+{
+	prepare_for_vmx_operation(vmx_pages);
+	load_vmcs(vmx_pages);
+	prepare_vmcs(vmx_pages, l2_vmx_guest_code);
+
+	/*
+	 * load_vmcs() marks shadow_vmcs as a shadow VMCS (bit 31), which is
+	 * only accepted when SECONDARY_EXEC_SHADOW_VMCS is enabled. Clear
+	 * bit 31 so shadow_vmcs_gpa is a valid VMCS link pointer on any VMX
+	 * host regardless of shadow VMCS support.
+	 */
+	*(u32 *)vmx_pages->shadow_vmcs = vmcs_revision();
+	vmwrite(VMCS_LINK_POINTER, vmx_pages->shadow_vmcs_gpa);
+
+	/* Populate shadow_vmcs12_cache with the valid VMCS link pointer. */
+	vmlaunch();
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_REASON), EXIT_REASON_VMCALL);
+	vmwrite(GUEST_RIP, vmread(GUEST_RIP) + vmread(VM_EXIT_INSTRUCTION_LEN));
+
+	/*
+	 * Try to resume L2 with an unbacked VMCS link pointer. This fails
+	 * kvm_gfn_to_hva_cache_init() in nested_vmx_check_vmcs_link_ptr().
+	 */
+	vmwrite(VMCS_LINK_POINTER, unbacked_gpa);
+	vmresume();
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_REASON),
+			EXIT_REASON_FAILED_VMENTRY | EXIT_REASON_INVALID_STATE);
+	GUEST_ASSERT_EQ(vmread(EXIT_QUALIFICATION), ENTRY_FAIL_VMCS_LINK_PTR);
+
+	/*
+	 * Restore the original valid VMCS link pointer. Because ghc->gpa
+	 * still equals shadow_vmcs_gpa, nested_vmx_check_vmcs_link_ptr() will
+	 * skip re-init and fail if the failed init corrupted the cache.
+	 */
+	vmwrite(VMCS_LINK_POINTER, vmx_pages->shadow_vmcs_gpa);
+	vmresume();
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_REASON), EXIT_REASON_VMCALL);
+
+	GUEST_DONE();
+}
+
+KVM_ONE_VCPU_TEST_SUITE(gfn_to_hva_cache);
+
+TEST_F(gfn_to_hva_cache, vapic)
+{
+	struct kvm_vcpu *vcpu = self->vcpu;
+	struct kvm_vm *vm = vcpu->vm;
+	struct kvm_vapic_addr va = {};
+	gva_t vapic_gva;
+	gpa_t unbacked_gpa;
+	u32 *vapic_hva;
+	int ret;
+
+	if (!kvm_has_cap(KVM_CAP_VAPIC))
+		SKIP(return, "KVM_CAP_VAPIC not supported");
+
+	vcpu_arch_set_entry_point(vcpu, vapic_guest_code);
+	virt_pg_map(vm, APIC_DEFAULT_GPA, APIC_DEFAULT_GPA);
+
+	vapic_gva = vm_alloc_page(vm);
+	vapic_hva = addr_gva2hva(vm, vapic_gva);
+	*vapic_hva = 0;
+
+	unbacked_gpa = (vm->max_gfn - 1) << vm->page_shift;
+	vcpu_args_set(vcpu, 1, vapic_gva);
+
+	/* Let the guest enable xAPIC so kvm_lapic_enabled() is true. */
+	run_until_sync(vcpu, 1);
+
+	va.vapic_addr = addr_gva2gpa(vm, vapic_gva);
+	vcpu_ioctl(vcpu, KVM_SET_VAPIC_ADDR, &va);
+	vcpu_set_lapic_tpr(vcpu, VAPIC_TPR_INITIAL);
+
+	/* Baseline: verify VAPIC sync works before the failed re-init. */
+	run_until_sync(vcpu, 2);
+
+	/* Attempt to re-init vapic_cache with an unbacked GPA; must fail. */
+	va.vapic_addr = unbacked_gpa;
+	ret = __vcpu_ioctl(vcpu, KVM_SET_VAPIC_ADDR, &va);
+	TEST_ASSERT(ret == -1 && errno == EINVAL,
+		    "KVM_SET_VAPIC_ADDR with unbacked GPA returned %d (errno %d)",
+		    ret, errno);
+
+	/*
+	 * Clear the guest word, change TPR, and re-enter the guest. If the
+	 * failed re-init corrupted vapic_cache, sync_to_vapic() will fail and
+	 * the guest will still observe 0 instead of VAPIC_TPR_UPDATED.
+	 */
+	*vapic_hva = 0;
+	vcpu_set_lapic_tpr(vcpu, VAPIC_TPR_UPDATED);
+	run_until_done(vcpu);
+
+	TEST_ASSERT_EQ(vcpu_get_lapic_tpr(vcpu), VAPIC_TPR_FROM_GUEST);
+}
+
+TEST_F(gfn_to_hva_cache, vmx_link_ptr)
+{
+	struct kvm_vcpu *vcpu = self->vcpu;
+	struct kvm_vm *vm = vcpu->vm;
+	gva_t vmx_pages_gva;
+	gpa_t unbacked_gpa;
+
+	if (!kvm_cpu_has(X86_FEATURE_VMX))
+		SKIP(return, "VMX not supported");
+
+	vcpu_arch_set_entry_point(vcpu, l1_vmx_guest_code);
+	vcpu_alloc_vmx(vm, &vmx_pages_gva);
+	unbacked_gpa = (vm->max_gfn - 1) << vm->page_shift;
+	vcpu_args_set(vcpu, 2, vmx_pages_gva, unbacked_gpa);
+
+	run_until_done(vcpu);
+}
+
+int main(int argc, char *argv[])
+{
+	return test_harness_run(argc, argv);
+}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

