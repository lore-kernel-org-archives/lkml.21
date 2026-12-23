Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063272;
	b=Ym5rjeowGGFamzb4R1oo1m6yQElS9J2oBqoriMpX0fMUXnpYMMd4YE+T35Tjf3BSNQhh
	 CX98M48yEWwvcEdZfyjH3W/rZh9waAE52F+clJ2C9IL2jSwBXpikYA1fzg0hPtEYONXS3
	 I/tXaHYYrWj/LOlfIV6eU9dBZ/RdCXLWXsNAIlDUUpU6MmeoQI2L/sAjclOb2pO2OWLHQ
	 MQOV84viyfyspQE387Op9vTqfjXhlc6WUtmlm7m0eWcVXgR5K9wEOUmha7t4cz4JB6Dne
	 Rxuz8HpYYMs9XZpBQMfOe68g2z7loggXDl7t0yfwrzt/xjfPuWDeD7z/kd7OsNAhuGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IIU6VdsGw+7h9pfNpCR8vH84i7HLSjhG9a8kN3DV1E0=;
	b=HQUtzhB4IKe0OLtFR0w38ZRNqcwtMikvYG/ZqXfVs2HEag31voGKbvfPyyxehstbD+wl
	 jAwvqScIEVgcg1GHAHUJnhx7EHWJcre8j6lGSpdtyXcbWTBgLCoJT3rdFatAwI7P5mvhX
	 MV68EoAH6lDU1NerD5Xi0X3K9iG7llxbbbw34Uan6DWcm0EBAfmmUF1wY3NWCJMNO0Wsu
	 EZlaytCZ0FUb7s6UlY1xI921Kn8pBujfivEneSmJltFkRliq7xAhH694HjArorvOYuq9r
	 FxXXO+SGE6R7nQjW2GivzAivbp0cbCCAa9NTo4JOulU4EcIZpoWloTT4tTZI9fnl8JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=snoTu1lx;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C3160A2601
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5C3160A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=snoTu1lx
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5607be82928so29541751cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063271; x=1798668071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IIU6VdsGw+7h9pfNpCR8vH84i7HLSjhG9a8kN3DV1E0=;
        b=snoTu1lx+ADRgB8rER2NmgOwr0zokYINq3V4nj/FJRjPJ4mNRtWADb3Djt13bgGDYQ
         GDgNEY4Ri/mV6iEjyy2DMD0EIOOAagqjcEkFJ+ms3k7Tr6xmDZ/PBNKwaHwUYCHPmuH1
         e7JLMC8J0AU2tNKhnyln0lSinZH7EwT1Hp2tiOPFl4n0th5mwTA8Sb/5HkXm05j//9Tq
         lusinp60YutlRv+q1gZArcKy1vufQttzPiCsAbp0iE+Cr7anjldKZcusvnz9kK+08T+i
         1xSmSHg9KBpBjvWXE+oizXQIO14vq8D0/Fc0UKyis7tXpkZBMgQSim0ZVM+Zx10exCng
         UcJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063271; x=1798668071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IIU6VdsGw+7h9pfNpCR8vH84i7HLSjhG9a8kN3DV1E0=;
        b=sb4IyboDRV+0RqjoNdO87zCHnRUMukh82I/m6kRBJU1F5Y/FAXLBfQ6q2r0SbVC/Wj
         6gMROOgDYgArHULzNKXc7+eOiPhP1uWwY+qm2I1m75bVr6K6fEtN0xZM/mvN1Ow8/LP8
         XErXOr+lpyz88Neg7Eacl5P2rz6m8xe/+mIABgTcTAHixRLcVmSiaRHnjrc0J6xmWM9R
         K/KQZBge/ikSZqqMQxTuVZrrFlm/lV2lbqtAwGZVQtFLLfEwTuix7geRGnCe7mjsj7Do
         EnUZnN0uExAl5vtJ7XBquMF5FlNiiZYRBeYVASiw56UUw1mhpFJ2qgfsMcDme6DPw5AW
         1h5w==
X-Gm-Message-State: AB4q+uGsewProeMIPhaCSCXbePNmtpqcLmdWV7nKOKiWp0ny+zV+iF1v
	JweBtdeGWighhc6zjo8PvJKg65HwIgRK9S5qsyqwMGbkdtTsECYGeK0G
X-Gm-Gg: AZFdTZc3c7yWN4ZpHhS9Z0qW0Io4gd6wCfm1AHkZ4Wvr+hAiZL/JtIlQZSZGSiIXRFV
	9SuHp7oWmXsprcWFUZFzEKamcGxGQ6DzZasU0Kec5EPNoTFzqTf3qT8cwUmqdxPaJJDZRxiLboR
	TUWwS5uwtXv+yKzy+dWlbSUNFRxnEXuFOya2NiceFuwDFuDm/z2Osi4aeYK2yp7Yacq1/Vxcss0
	KPUgfm2jBYrYl36Zo/FtO0CfG0iLmpCDtfcoSVDtbby5uxzsQqivafRCQTSS9oYRdnWN6eqMzKN
	Mi2Nxo2k4o2wXyM1ZYAd0Rh6Hs7Zzco8c+3vvqaHekf5XjufSrgTNsil2wpxYIkCRbi7WKEI98C
	wTSxksMUHtqZ8c+zckoK7MxFDSyT2IjStHIeItc+GF6yLM2iIekEYyzKwowvnUbe8xI6RJTClsY
	qOarpV9sK9vxZjD32OQY4ZaR/+MifuOmMAP5G7zufxHkfOKio+8qRKEnP6LXQY0UK+Jo28u48DX
	/78/l27WpgbDZrGnScyXK3DroTIQ6zgW+qX0tLWymwb1e+oJ16diEMkWG3pK5qCi8vrR3SwdnAH
	Ee+aOLYEU9JP/ivFnmlI2opj/bFTzy8yl6LRk4gA0KAnLOu6XCLK2EqBnPSqsJJO67WJJR3L7Pd
	NpPfFH9ErzP8T4NGTHdYX8vmDpjzDWNFuCL0Ex2okPotUjTs=
X-Received: by 2002:a05:622a:446:b0:55d:3721:8732 with SMTP id d75a77b69052e-5608f4d81c5mr132394361cf.35.1798063270640;
        Wed, 23 Dec 2026 14:01:10 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f49fsm119410256d6.25.2026.12.23.14.01.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:10 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 4/4] KVM: selftests: Test EPT misconfig/NPF during event vectoring
Date: Thu, 24 Dec 2026 01:00:56 +0300
Message-ID: <20261223220056.58-5-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223220056.58-1-ndokutovich@gmail.com>
References: <20261223220056.58-1-ndokutovich@gmail.com>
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

Add a selftest that maps the guest IDT in an MMIO page, triggers a
single one-byte MMIO exit to install an MMIO SPTE, then executes UD2 so
the #UD delivery reads the IDT from MMIO and triggers EPT misconfig (VMX)
or NPF (SVM) with valid IDT-vectoring information.  The existing
test_mmio_during_vectoring() test covers an unprimed MMIO IDT access;
this test primes the MMIO SPTE first.

Also add a second subcase for an external interrupt: the guest points the
IDT at the MMIO page, enables the local APIC and sends a self-IPI, then
enables interrupts.  This exercises the SVM EXITINTINFO type-0 predicate
used by patch 3.

Require TDP and MMIO caching and assert that KVM exits with
KVM_INTERNAL_ERROR_DELIVERY_EV, ndata >= 4 and the IDT gate GPA in
data[3] instead of looping in KVM_RUN.  Print the remaining data fields
for diagnostics without asserting non-ABI vendor-specific slots.  Reuse
shared descriptor and exit helpers and report results through the
kselftest TAP wrappers.  The timeout uses immediate_exit with SIGALRM
blocked around userspace phases so no pending signal can time out the
next run.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 191 ++++++++++++++++++
 2 files changed, 192 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d7649c..ada26150151a 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -79,6 +79,7 @@ TEST_GEN_PROGS_x86 += x86/cpuid_test
 TEST_GEN_PROGS_x86 += x86/cr4_cpuid_sync_test
 TEST_GEN_PROGS_x86 += x86/dirty_log_page_splitting_test
 TEST_GEN_PROGS_x86 += x86/feature_msrs_test
+TEST_GEN_PROGS_x86 += x86/ept_misconfig_vectoring_test
 TEST_GEN_PROGS_x86 += x86/evmcs_smm_controls_test
 TEST_GEN_PROGS_x86 += x86/exit_on_emulation_failure_test
 TEST_GEN_PROGS_x86 += x86/fastops_test
diff --git a/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
new file mode 100644
index 000000000000..eca96b63ecef
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
@@ -0,0 +1,191 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test that an EPT misconfig/NPF raised while the guest is delivering an
+ * event (with the IDT in an MMIO page) exits to userspace with
+ * KVM_INTERNAL_ERROR_DELIVERY_EV instead of looping in KVM_RUN.
+ *
+ * Two events are covered: a hardware exception (#UD from UD2) and an
+ * external interrupt (raised by a guest xAPIC self-IPI).  The latter
+ * exercises the SVM EXITINTINFO type-0 predicate fix.
+ */
+#include <errno.h>
+#include <signal.h>
+#include <unistd.h>
+
+#include "apic.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "test_util.h"
+#include "kselftest.h"
+
+#define MMIO_GPA	0x700000000ULL
+#define MMIO_GVA	MMIO_GPA
+#define IDT_LIMIT	(256 * sizeof(struct idt_entry) - 1)
+#define EXT_IRQ_VECTOR	0x20
+#define TIMEOUT_SECS	5
+#define TIMEOUT_MSG	"KVM_RUN timed out during %s (EPT misconfig/NPF vectoring loop)\n"
+
+static volatile sig_atomic_t timed_out;
+static struct kvm_run *run;
+
+static void alarm_handler(int sig)
+{
+	timed_out = 1;
+	run->immediate_exit = 1;
+}
+
+static void prime_mmio(void)
+{
+	u8 dummy;
+
+	/* Trigger a single one-byte MMIO exit so KVM installs an MMIO SPTE. */
+	asm volatile("movb (%1), %0" : "=q"(dummy) : "r"((u64)MMIO_GVA)
+		     : "memory");
+	(void)dummy;
+}
+
+static void guest_code_ud(void)
+{
+	const struct desc_ptr idt_desc = {
+		.address = MMIO_GVA,
+		.size = IDT_LIMIT,
+	};
+
+	prime_mmio();
+	set_idt(&idt_desc);
+	asm volatile("ud2");
+}
+
+static void guest_code_ext_irq(void)
+{
+	const struct desc_ptr idt_desc = {
+		.address = MMIO_GVA,
+		.size = IDT_LIMIT,
+	};
+
+	xapic_enable();
+	prime_mmio();
+	set_idt(&idt_desc);
+	xapic_write_reg(APIC_ICR, APIC_DEST_SELF | APIC_DM_FIXED | EXT_IRQ_VECTOR);
+	asm volatile("sti" ::: "memory");
+	for (;;)
+		asm volatile("pause");
+}
+
+static int vcpu_run_with_timeout(struct kvm_vcpu *vcpu, sigset_t *alarm_set)
+{
+	int rc, saved_errno;
+
+	timed_out = 0;
+	vcpu->run->immediate_exit = 0;
+	alarm(TIMEOUT_SECS);
+	sigprocmask(SIG_UNBLOCK, alarm_set, NULL);
+	rc = __vcpu_run(vcpu);
+	saved_errno = errno;
+	alarm(0);
+	sigprocmask(SIG_BLOCK, alarm_set, NULL);
+	errno = saved_errno;
+
+	if (rc == -1 && errno == EINTR && timed_out)
+		return -ETIMEDOUT;
+	return rc;
+}
+
+static void check_delivery_ev(struct kvm_vcpu *vcpu, gpa_t expected_gpa)
+{
+	struct kvm_run *r = vcpu->run;
+	u32 ndata;
+
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_INTERNAL_ERROR);
+	ndata = r->internal.ndata;
+	TEST_ASSERT(ndata >= 4, "unexpected ndata %u", ndata);
+	TEST_ASSERT_EQ(r->internal.suberror, KVM_INTERNAL_ERROR_DELIVERY_EV);
+	TEST_ASSERT_EQ(r->internal.data[3], expected_gpa);
+	ksft_print_msg("suberror=%u ndata=%u data[0..3]=%llx/%llx/%llx/%llx\n",
+		       r->internal.suberror, ndata,
+		       (unsigned long long)r->internal.data[0],
+		       (unsigned long long)r->internal.data[1],
+		       (unsigned long long)r->internal.data[2],
+		       (unsigned long long)r->internal.data[3]);
+}
+
+static void run_case(bool ext_irq)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	sigset_t alarm_set;
+	gpa_t expected_gpa;
+	unsigned int nr_mmio = 0;
+	const char *phase;
+	int rc;
+
+	expected_gpa = MMIO_GPA +
+		(ext_irq ? EXT_IRQ_VECTOR : UD_VECTOR) * sizeof(struct idt_entry);
+
+	sigemptyset(&alarm_set);
+	sigaddset(&alarm_set, SIGALRM);
+	sigprocmask(SIG_BLOCK, &alarm_set, NULL);
+
+	vm = vm_create_with_one_vcpu(&vcpu,
+		ext_irq ? guest_code_ext_irq : guest_code_ud);
+	virt_map(vm, MMIO_GVA, MMIO_GPA, 1);
+	if (ext_irq)
+		virt_pg_map(vm, APIC_DEFAULT_GPA,
+			    APIC_DEFAULT_GPA);
+	run = vcpu->run;
+
+	phase = ext_irq ? "external interrupt: MMIO priming run" :
+			  "#UD: MMIO priming run";
+	for (;;) {
+		rc = vcpu_run_with_timeout(vcpu, &alarm_set);
+		if (rc == -ETIMEDOUT) {
+			ksft_test_result_fail(TIMEOUT_MSG, phase);
+			kvm_vm_free(vm);
+			return;
+		}
+		if (rc == -1 && errno == EINTR)
+			continue;
+		TEST_ASSERT(!rc, "KVM_RUN failed rc=%d errno=%d", rc, errno);
+
+		if (run->exit_reason == KVM_EXIT_MMIO) {
+			TEST_ASSERT_EQ(nr_mmio, 0);
+			TEST_ASSERT(!run->mmio.is_write, "expected MMIO read");
+			TEST_ASSERT_EQ(run->mmio.len, 1);
+			TEST_ASSERT_EQ(run->mmio.phys_addr, MMIO_GPA);
+			run->mmio.data[0] = 0;
+			nr_mmio++;
+			phase = ext_irq ? "external interrupt: self-IPI/vectoring run" :
+					  "#UD: EPT misconfig/NPF run";
+			continue;
+		}
+
+		TEST_ASSERT_EQ(nr_mmio, 1);
+		check_delivery_ev(vcpu, expected_gpa);
+		ksft_test_result_pass("%s\n",
+			ext_irq ? "EPT_MISCONFIG_VECTORING_EXT_IRQ_RESULT=PASS" :
+				  "EPT_MISCONFIG_VECTORING_RESULT=PASS");
+		kvm_vm_free(vm);
+		return;
+	}
+}
+
+int main(void)
+{
+	struct sigaction sa = {};
+
+	TEST_REQUIRE(host_cpu_is_intel_compatible || host_cpu_is_amd_compatible);
+	TEST_REQUIRE(kvm_is_tdp_enabled());
+	TEST_REQUIRE(get_kvm_param_bool("mmio_caching"));
+
+	sa.sa_handler = alarm_handler;
+	sigemptyset(&sa.sa_mask);
+	TEST_ASSERT(!sigaction(SIGALRM, &sa, NULL), "sigaction failed");
+
+	ksft_print_header();
+	ksft_set_plan(2);
+
+	run_case(false);
+	run_case(true);
+
+	ksft_finished();
+}
-- 
2.43.0

