Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795656;
	b=0ohPdZ861gyb9ILIzR8PPfY90u+x7zFlYW0WH7qOlcDFzlqDvbqyM4DnzzX1lfTS3S0X
	 zZtEQpsNWrOOKLHDyTzXdSevmC8rqlMmEc9Pw3Z0i2DzlxfsyH+Uzvv4IsR/j/RU22TA+
	 mc96S+B7l7bkxkux/dN1HYdmfOyL6LFilpwmosusfTHH4NZ+ySqK1js/bLgAsRIDwdfyv
	 DfmvFgqqB2CJPvFzAQy8m0E5mtTYVP7KdrbR+fhFB8X0w0PlRCzqCcGzis7xMJfa2xXhn
	 IXaAVtMbca31j4WPTtXsE4m/VUOdwUXp9tbnSxweBCbKu/1vu+zAHJ0x4L9xJCS8OEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tC0kU+dCght37i017t26gXvwySEIR7dsUhIT+S4xRHc=;
	b=Dt8eghoXceqOmMkrOux4p7zIJp0qR6eFs36dPiHePQ5gK7hlfjBuxDJCs1k41hnZBjph
	 bkF61i/DmTNamg2Yoy+xVWfYJMVYKeibKeDHkJWt2OojhWPtjId6QvrBr5O+3xQI5W6/E
	 l5uirqbOaT1lD/EMVkQ5M2P4VQEgrUVnEOp5meH6W/NVJ+A3+s+TaWerSFWIQd9ofjYUm
	 R8nQ2Ub0JQg5wQqRCJP13aR1obq0V1HGi2IC6g522MOigANSjmbeNVjh4ZYYHOvH6hbAU
	 O+1O27K5fV7lZLdFzV7nDJiEqgp4V5lR0kJbAyi4NwAuEqt+k2MuXU+T7SK76zi0fWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyHbcl20;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929A4606A33C
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 929A4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyHbcl20
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56073d44e65so6304991cf.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795655; x=1798400455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tC0kU+dCght37i017t26gXvwySEIR7dsUhIT+S4xRHc=;
        b=DyHbcl20LyQKBs5k6522MBYxnjrKgZGotr/Y8pEC94PPyo0YVqNpIdE3Gm25XrXPZp
         52xcYek3cCmWAfhs2c8JswXMKsvhHeFBW2515nsdkpw0W6eHf712dkQB9Bw9762yWQXC
         K2YSXFjQgRwkbjPWrSM+R0ryUoR7xam86ZtGi1jGZEgM69GHMAUmiRdRTZusCj9ycffE
         MB45kbQkkdZuir1PzRimbRyFb1SXA4Qw4tChTrwBmStUNZ84YOSdQn3wojDibmwfy+ST
         uYx+k1O4EsmMOZG57vZXP/y9set1dgfDX2KRInzdnJsqwHju/ZQSDWMZIiE3z6gQvVVZ
         lIFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795655; x=1798400455;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tC0kU+dCght37i017t26gXvwySEIR7dsUhIT+S4xRHc=;
        b=VWOq461/tP+26QJLBoVTm2yWtUJMewdiOx6Gq+LtrBh0rezqQYCzVqI5W4y4ZTHpZO
         jKOEKARSsCKp3xsLjT2SFftZO0HTOTpvEBmvp49a7DOXH3mfzYNSdQ34P6kScGWIhaFU
         1Pz5Aq8AVSg7lXfXEy6szn+DVtUkkB1lcYAksydFWDvZogSoLN8al4v51Iqhrvb56KIv
         8LiT1zw/P+1S7i1J/x3OeP2kE3RGHvsFLMl2zW+LXlEQHAU6/7Yd+mvc8etTOofCFuP/
         Kp9+ieniRztuD6VMyN0dK7P6Me0gTw7AmyobTOzf71iAZ4IfBBJLKWMVfHxsVFenV7Ex
         Nucg==
X-Gm-Message-State: AB4q+uFsmjdFsBTPHODNsaVt37dvrON+FRO6aW52mJSu3oiIoaLZcI/y
	7VfxTXJsi/CTZ1xfKPd8Q1zxzA0jmR+fJS0+fPoHW8RZdgXh5NQtF92O
X-Gm-Gg: AZFdTZclIwOwb+8GvWtXWrsOM855TkoNpD8nUvhhHW2HkfiYe3cn/Ee1FwCrhBexeQE
	AerQw/1wnX65lg8+SEiG+V54HIjpy9IYVUzxTCAuO60ftbuzAeMM2Z723YzXeYlWONcEtdpHr0e
	KTVxhQ1o6i+IXpOm9nEXNjDeK1ffN4VhukuW/LlpmqPT0x62InjaRf5B8eAjG3Z16wNHdECY4Rd
	Y2kNvjO48FdTQQnXatJoU8c2KrDnsQ74aUfDU9C6hSmVgi/uynoy9Yn0DjHSsyq7vILTptVD26q
	NqhZvs6dRoSE/0CJIHd+d8o0Pzn+lfWMFPnzl4COUKOcnBAIPhjWKhbONsQEIF9VutEJjePZJMI
	jTYsnNr7rIYV2B6dnM7MPjJsD6iTxHbia5G0bm1n1+BnA/CLGj7GYVP+I7dPuWUGxvD7lsyxT72
	GmZwQGCRkZhZQOflmsx+kE1apz+2D/vYOPI7UsqAYH6zVeEQhuLApoNUVJARGaK3XYFuuJ+wXFv
	StL8mSK0NZPFcb5oRChJCK4ZFeb+lOo6tHzdoyYbogdNi7l2sWfqwKukWcNcWf2GRUz+yvNB3At
	vHliwSlyX6YTo8c5yh4yky6Fnj3nHZiNuy3TDUbXS75VvGG2rtNtBR5bZkkU/8X91LLiE0gNFxt
	JZd4F9tyfzW76mYNFrT9bbQBHXQ==
X-Received: by 2002:ac8:5a05:0:b0:560:7938:dd6a with SMTP id d75a77b69052e-5607938de83mr39011811cf.11.1797795654591;
        Sun, 20 Dec 2026 11:40:54 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm31318881cf.22.2026.12.20.11.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:54 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH v3 4/4] KVM: selftests: Test EPT misconfig/NPF during event vectoring
Date: Sun, 20 Dec 2026 22:40:38 +0300
Message-ID: <20261220194038.58967-5-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220194038.58967-1-ndokutovich@gmail.com>
References: <20261220194038.58967-1-ndokutovich@gmail.com>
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

Require TDP and MMIO caching, validate the hardware exit reason and, on
VMX, the IDT-vectoring word, and assert that KVM exits with
KVM_INTERNAL_ERROR_DELIVERY_EV and the IDT gate GPA in data[3] instead of
looping in KVM_RUN.  On SVM, verify that EXITINFO1 has PFERR_RSVD_MASK
set.  Reuse shared descriptor and exit helpers, check ndata >= 4, and
report results through the kselftest TAP wrappers.  The timeout uses
immediate_exit with SIGALRM blocked around userspace phases so no pending
signal can time out the next run.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 169 ++++++++++++++++++
 2 files changed, 170 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d7649c..59f8c571fd22 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -81,6 +81,7 @@ TEST_GEN_PROGS_x86 += x86/dirty_log_page_splitting_test
 TEST_GEN_PROGS_x86 += x86/feature_msrs_test
 TEST_GEN_PROGS_x86 += x86/evmcs_smm_controls_test
 TEST_GEN_PROGS_x86 += x86/exit_on_emulation_failure_test
+TEST_GEN_PROGS_x86 += x86/ept_misconfig_vectoring_test
 TEST_GEN_PROGS_x86 += x86/fastops_test
 TEST_GEN_PROGS_x86 += x86/fix_hypercall_test
 TEST_GEN_PROGS_x86 += x86/hwcr_msr_test
diff --git a/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
new file mode 100644
index 000000000000..9c20b84791e6
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
@@ -0,0 +1,169 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test that an EPT misconfig/NPF raised while the guest is delivering an
+ * event (here, #UD from UD2 with the IDT in an MMIO page) exits to userspace
+ * with KVM_INTERNAL_ERROR_DELIVERY_EV instead of looping in KVM_RUN.
+ */
+#include <errno.h>
+#include <signal.h>
+#include <string.h>
+#include <unistd.h>
+
+#include "kvm_util.h"
+#include "processor.h"
+#include "svm_util.h"
+#include "test_util.h"
+#include "vmx.h"
+#include "kselftest.h"
+
+#define MMIO_GPA	0x700000000ULL
+#define MMIO_GVA	MMIO_GPA
+#define IDT_LIMIT	(256 * sizeof(struct idt_entry) - 1)
+#define TIMEOUT_SECS	5
+#define TIMEOUT_MSG	"KVM_RUN timed out during %s (EPT misconfig/NPF vectoring loop)\n"
+
+/* VMX VM-EXIT INTR INFO / IDT-vectoring info fields (private asm/vmx.h). */
+#define VMX_VECTORING_VALID		(1ULL << 31)
+#define VMX_VECTORING_VECTOR_MASK	0xff
+#define VMX_VECTORING_TYPE_MASK		0x700
+#define VMX_INTR_TYPE_HARD_EXCEPTION	(3ULL << 8)
+
+static volatile sig_atomic_t timed_out;
+static struct kvm_run *run;
+static bool is_vmx;
+
+static void alarm_handler(int sig)
+{
+	timed_out = 1;
+	run->immediate_exit = 1;
+}
+
+static void guest_code(void)
+{
+	const struct desc_ptr idt_desc = {
+		.address = MMIO_GVA,
+		.size = IDT_LIMIT,
+	};
+	u8 dummy;
+
+	/* Trigger a single one-byte MMIO exit so KVM installs an MMIO SPTE. */
+	asm volatile("movb (%1), %0" : "=q"(dummy) : "r"((u64)MMIO_GVA)
+		     : "memory");
+	(void)dummy;
+
+	set_idt(&idt_desc);
+	asm volatile("ud2");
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
+	struct kvm_run *run = vcpu->run;
+	u32 ndata;
+
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_INTERNAL_ERROR);
+	ndata = run->internal.ndata;
+	TEST_ASSERT(ndata >= 4, "unexpected ndata %u", ndata);
+	TEST_ASSERT_EQ(run->internal.suberror, KVM_INTERNAL_ERROR_DELIVERY_EV);
+	TEST_ASSERT_EQ(run->internal.data[3], expected_gpa);
+	if (is_vmx) {
+		TEST_ASSERT_EQ(run->internal.data[1] & 0xffff,
+			       EXIT_REASON_EPT_MISCONFIG);
+		TEST_ASSERT(run->internal.data[0] & VMX_VECTORING_VALID,
+			    "missing VMX vectoring info: 0x%llx",
+			    run->internal.data[0]);
+		TEST_ASSERT_EQ(run->internal.data[0] & VMX_VECTORING_VECTOR_MASK,
+			       UD_VECTOR);
+		TEST_ASSERT_EQ(run->internal.data[0] & VMX_VECTORING_TYPE_MASK,
+			       VMX_INTR_TYPE_HARD_EXCEPTION);
+	} else {
+		TEST_ASSERT_EQ(run->internal.data[1], SVM_EXIT_NPF);
+		TEST_ASSERT(run->internal.data[2] & PFERR_RSVD_MASK,
+			    "NPF error code 0x%llx lacks RSVD",
+			    (unsigned long long)run->internal.data[2]);
+		TEST_ASSERT_EQ(run->internal.data[0], expected_gpa);
+	}
+	ksft_print_msg("KVM_EXIT_INTERNAL_ERROR suberror=%u ndata=%u data[1]=0x%llx data[3]=0x%llx\n",
+		       run->internal.suberror, ndata,
+		       (unsigned long long)run->internal.data[1],
+		       (unsigned long long)run->internal.data[3]);
+}
+
+int main(void)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct sigaction sa = {};
+	sigset_t alarm_set;
+	gpa_t expected_gpa = MMIO_GPA + UD_VECTOR * sizeof(struct idt_entry);
+	unsigned int nr_mmio = 0;
+	const char *phase;
+	int rc;
+
+	TEST_REQUIRE(host_cpu_is_intel_compatible || host_cpu_is_amd_compatible);
+	TEST_REQUIRE(kvm_is_tdp_enabled());
+	TEST_REQUIRE(get_kvm_param_bool("mmio_caching"));
+	is_vmx = host_cpu_is_intel_compatible;
+
+	sigemptyset(&alarm_set);
+	sigaddset(&alarm_set, SIGALRM);
+	sigprocmask(SIG_BLOCK, &alarm_set, NULL);
+	sa.sa_handler = alarm_handler;
+	sigemptyset(&sa.sa_mask);
+	TEST_ASSERT(!sigaction(SIGALRM, &sa, NULL), "sigaction failed");
+
+	ksft_print_header();
+	ksft_set_plan(1);
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	virt_map(vm, MMIO_GVA, MMIO_GPA, 1);
+	run = vcpu->run;
+
+	phase = "MMIO priming run";
+	for (;;) {
+		rc = vcpu_run_with_timeout(vcpu, &alarm_set);
+		if (rc == -ETIMEDOUT) {
+			ksft_test_result_fail(TIMEOUT_MSG, phase);
+			kvm_vm_free(vm);
+			ksft_finished();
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
+			phase = "EPT misconfig/NPF run";
+			continue;
+		}
+
+		TEST_ASSERT_EQ(nr_mmio, 1);
+		check_delivery_ev(vcpu, expected_gpa);
+		ksft_test_result_pass("EPT_MISCONFIG_VECTORING_RESULT=PASS\n");
+		kvm_vm_free(vm);
+		ksft_finished();
+	}
+}
-- 
2.43.0

