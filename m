Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798750647;
	b=OJdGVCBYJJUxWfdX1UjvPQz85jXMH5ZYyw4eCRGbj1U+75QSE5RQfqbQMJFhlj0CizwF
	 tNyHf1kNCp4dBhViZSEOTW1TD0G17E8UPIaUxUMF23Ix/CRUFOMuppgBNBoNQoAykHS2F
	 kEREgSNX3RwSb2ps5eQVh/NRQpnVhZk3mpZdXKmrqAVJcPzCPmP4mVobOIEN/6vLeudLj
	 XIZqaFpx1ZXqyp8voIpIrpDSfEcMtqSZKXmxPkuIUptAxvrekdH605vssRAmo807sqxyO
	 yhnUtf01OzDho3pPuWBaYnee8+MONgDOIxaCkCWMLLExjBbvX728NdfNsnkLR1+8q7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qokEvV7ARPxX91iQ8/mPMLkdDM0MtnBi0RIguZ70Dug=;
	b=RapilOCjPHZt75NTjDvltJqZxbFJB4RU5L+gSPQAAO6JrRFMzIlNby4Wyi4mlqIvQD0x
	 eD1rB6brKn/Nl1mcDVQSaK3cS8ypd7kSgpveOH6Itf+WO1CvdEHHN3E5qWEVfEZD6Xi9f
	 UC5Av9aeD5Bt9cavh+pb7fF1X+Gff1cNBBiwnT2HQ5v6E7un3mbxNJjBTCWPNgx6xvn0s
	 6XpXGy97VHME4y9Slk2yh32eC6kVJz4Mkx/whYuPYCd20N0l1Stj0EATzHSa/efhVXqp3
	 Rw2qiCOK6cYQrfXoMI4nWBmAmvYXUADjKs1dbVeFf8MwfyalvJ4oxwFO7QaK8uPwbSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmNr+aAR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AEE606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7AEE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmNr+aAR
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-68253fd6136so2967334d50.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:57:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798750645; cv=none;
        d=google.com; s=arc-20260327;
        b=RPYQ7mzi+FaXSAZ5nYUyGd4vyShARff09wG0FqE1dkwDNPCAQeW2XuGbQPZmZod7Xs
         ByQeBjHb0Ftib/dJ3+0wk1eLGv5kogUmFLlfKj+9+FfVb/GeT/Fj8TT261OyImKroKmt
         ea8zjdB5IUJARjhrYUDsDv+2x0jIjjq1tNtzA5DmUda92nhRvaFXGbmJcC2ZO/dh5UYc
         x2T6hInSBTrtbdMAeAZMEQZNX78pEILYZD140dVLZGfkdRFPQMNnfVBp4HL4BV1/sNH6
         jdo92+XWG9XIBGQ+J6fEGFA8sKQKLV52PNLZEB1hkpil2vnwofENcBbMWXDrG/M04ZC/
         Df6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=qokEvV7ARPxX91iQ8/mPMLkdDM0MtnBi0RIguZ70Dug=;
        fh=MNzgHbTWayROaa0VctAYYoWvqKH0mEF4m2n2zVYEqNk=;
        b=Li7Bp46x038lzkqNNxkDy37XJtsvSzemquBAQDcPx0L3aXMVmjOVr1htKWa50i2VUD
         DK8exJHw06H5Cb0pQxba+cvSu1UjpBf9tMhGy8RKpQ1+z1PFHAlNMJ4MpgoBnBG61C0i
         UQl5vPWb43KjGyNYFEQq0iKDmLcxJaHMJZ8l+Pfhgt2Gw3crdzdeG1yo5Fse7hNn8sp6
         EYObALmRwhDLMYO+Eaze29PuKS/pK+d3vQ8HV/ATManUhO8kdWCy33+JeoImUu1dHsPW
         LXtJ2RhTWln6uG40EKLdXMi3JoXrK4lyFhwhUxpD8idtcjozbcznOFwAumsmrxT2G6b7
         xL6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750645; x=1799355445; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qokEvV7ARPxX91iQ8/mPMLkdDM0MtnBi0RIguZ70Dug=;
        b=PmNr+aARSUh4unrVI5RQFEwqYYV3tNB65NbZVjoKz0QWJdEX7JZ33qQPDnPg8m/PQm
         kLkhq4NEJ5sX59kuJfkk4yQC/yvOKIApPXILq5hhGmuhycY7fE9jUkdR4OJ1aG2iNQm5
         2dqJFTK9yyj6TJ77PXwu/9KXd5mBnzR1HO1K0NiRMaD8fMXgHlOtUO0fzMYf6IA4HWD7
         FmANpdKaXC/stGP1uSp+51h+pTfON8yZwxftJPAHDKBMR5Qd1gaPNt3oVGPxTomBO0la
         tj4uQFApEtrrKTsXK42LBbwAG5uLZyeLlXc6Q/iwvJGnRHPZ3J8ppaNJ67aaCZ79yeuu
         7Wpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750645; x=1799355445;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qokEvV7ARPxX91iQ8/mPMLkdDM0MtnBi0RIguZ70Dug=;
        b=ERxQ49jeSzA2CwenAfF/YyLQ5IfJYwKcpJQPB+gdCCHYHho3E05JfxvjXiLWBlDBf3
         bNv/m27xfehCcxphSXYYYwpH9fm4I4VvOw9TcyWi3WIcfpJ4p9l3A/XfxBRtPJDI0dlP
         OMOzes6bXaSZNIlzzExRhn5soiTvkFw0mUOOUfKY3sbd++Qgdg3EE9J0qShj6e0xPkA3
         BLpQy792EPnK9tGSbE1giLF0wQ9fcwKwq6+6vJ2AQo2gGYq8Y9IB+7VLHgIcfL1XE/7h
         rQxtGEr9eL5GBrkW1zaQzSmca22c31EWhCtUTXlB5TgvziW5qUbtesq7zUaPn4jspabl
         WHew==
X-Forwarded-Encrypted: i=1; AL+hErEKtW3+R+Y5GN2gwj4UKzXPmVEbNAVKFpbJm/K9usGcDI3pwJRUz6FI6jywHwSGEAibmCIQDCQOzoCaXmw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5T58cyD7LsCCiPrzLC+Gi5rP4Zlxe02b1Jx4zvdnGpq02wNbY
	qWsxaSMOP/LruKP5vKok+BmVssZN52ZXCLLJwP8k3fvXtt8Z+Kfix55AFbro3/iZaeWSA1F3+4R
	EmZv9mm9xcLiitI3R/q99M+NVlFGNgvE=
X-Gm-Gg: AZFdTZdge08L1uItTIGzWn7TalK+XRNCrBtQ9zT7tVfmRMdwjILoDIIecowUdY2rQtX
	zvNjdRjj0DbeFrD8RWvHnkXmzJGyGec7myXZRNgqQ7PyqRykJOoJV/rk0aDu8tuOxC8MVFTpEym
	g1JLM8doKyWITKbtG6niPMz6yAgic5+s1nfXsFjJWltp6GmWij1Bg4ckqNtPER1K811/MS1x3gQ
	duMu8rM1tL53zmMMId1DW/Y+kY6IkwT7lihAdOVLBBJOh42hbhJ818eHI3/mXn3eSxMT5Vb3LcK
	GF9P7Xxwg05Iuydgm+V1vpCpL4l7fJyRAU2sZaO1qqCKoRWpE7zlctMSagik4f4FGThO6QbvM8o
	WwUJ17/0YEvwHvYnADtmY2fo9n/NolfZ4eCpZdeltgiz00HbfwsOyJf+HR/oJlaKvDVwfNS+PiT
	azNSWOnxa7c9w+CUfeCOHgTzqN3Zjsd90c5GJQTnq/dZk5RigqEF3Qjcp2JqcpQGBhqTNg3IOvU
	GkdD3WRx/rLyE8P3Z1gvWTjH2nPGSZs6JM=
X-Received: by 2002:a05:690e:80f:20b0:67c:1268:ca92 with SMTP id
 956f58d0204a3-6820e9a15cbmr4551918d50.2.1798750644825; Thu, 31 Dec 2026
 12:57:24 -0800 (PST)
Received: from 797543243927 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 14:57:23 -0600
From: EJ Campbell <ej.campbell@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CABXAF11EZz-DpuSU1Va5ZcSMVAWO+VT1MkeQsabvPV+5qEnWkg@mail.gmail.com>
References: <CABXAF11EZz-DpuSU1Va5ZcSMVAWO+VT1MkeQsabvPV+5qEnWkg@mail.gmail.com>
Date: Thu, 31 Dec 2026 14:57:23 -0600
X-Gm-Features: Aa3M54qTThKmy22g09pKodj_DcArFVHJLx5wm_GMMxpJTs4--cgZbc_pBUYrwVc
Message-ID: <CABXAF11ewUhLkPQtzJ4WQGH99ZJSPANvju0NX6q9FQ4cKnEAiw@mail.gmail.com>
Subject: [PATCH 2/2] KVM: selftests: Test that a PV kick survives an async page-ready
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, x86@kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Jim Mattson <jmattson@google.com>, Shuah Khan <shuah@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Kick a vCPU while a page it touched is missing in the host, and then
provide the page. The vCPU then executes HLT with interrupts disabled,
and the kick must keep that HLT from blocking.

The bug only shows if KVM handles the completion before the vCPU executes
HLT, so the test tries 100 pages to hit that order.

Without the previous patch, the vCPU stays halted at the first or second
page in each of ten runs on an Intel Xeon Platinum 8259CL. With it, all ten
runs pass.

Signed-off-by: EJ Campbell <ej.campbell@gmail.com>
---
Claude wrote this test. I reviewed all of it.

 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/x86/pv_kick_async_pf_test.c | 165 ++++++++++++++++++
 2 files changed, 166 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/pv_kick_async_pf_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm
b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6cdc43..29bc4f935520 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -121,6 +121,7 @@ TEST_GEN_PROGS_x86 += x86/pmu_counters_test
 TEST_GEN_PROGS_x86 += x86/pmu_event_filter_test
 TEST_GEN_PROGS_x86 += x86/private_mem_conversions_test
 TEST_GEN_PROGS_x86 += x86/private_mem_kvm_exits_test
+TEST_GEN_PROGS_x86 += x86/pv_kick_async_pf_test
 TEST_GEN_PROGS_x86 += x86/save_restore_pf_stress_test
 TEST_GEN_PROGS_x86 += x86/set_boot_cpu_id
 TEST_GEN_PROGS_x86 += x86/set_sregs_test
diff --git a/tools/testing/selftests/kvm/x86/pv_kick_async_pf_test.c
b/tools/testing/selftests/kvm/x86/pv_kick_async_pf_test.c
new file mode 100644
index 000000000000..8755e643babf
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/pv_kick_async_pf_test.c
@@ -0,0 +1,165 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Completing an async page fault must not clear a pending PV kick.
+ *
+ * The waiter touches a page that is missing in the host, and the kicker kicks
+ * it before the page arrives.  The waiter then halts with interrupts disabled,
+ * and the kick must keep that HLT from blocking.
+ *
+ * The waiter can also reach HLT before KVM handles the completion.  That HLT
+ * consumes the kick and nothing is lost, so try with many pages.
+ */
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/kvm_para.h>
+#include <linux/userfaultfd.h>
+#include <pthread.h>
+#include <semaphore.h>
+#include <sys/ioctl.h>
+#include <sys/syscall.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "kvm_syscalls.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "test_util.h"
+#include "ucall_common.h"
+#include "userfaultfd_util.h"
+
+#define MISSING_GPA		0xc0000000ul
+#define MISSING_SLOT		1
+#define NR_PAGES		100
+#define TIMEOUT_SEC		30
+
+static sem_t fault_pending, kicked, waiter_done;
+
+static void guest_waiter(void)
+{
+	int i;
+
+	for (i = 0; i < NR_PAGES; i++) {
+		/* KVM only does async page faults if interrupts are enabled. */
+		sti_nop();
+		READ_ONCE(*(u64 *)(MISSING_GPA + i * PAGE_SIZE));
+		cli();
+		asm volatile("hlt");
+	}
+	GUEST_DONE();
+}
+
+static void guest_kicker(u64 apic_id)
+{
+	for (;;) {
+		GUEST_ASSERT_EQ(kvm_hypercall(KVM_HC_KICK_CPU, 0, apic_id, 0, 0), 0);
+		GUEST_SYNC(0);
+	}
+}
+
+static int provide_page_after_kick(int uffd_mode, int uffd, struct
uffd_msg *msg)
+{
+	static char page[PAGE_SIZE] __aligned(PAGE_SIZE);
+	struct uffdio_copy copy = {
+		.dst = msg->arg.pagefault.address,
+		.src = (unsigned long)page,
+		.len = PAGE_SIZE,
+	};
+
+	sem_post(&fault_pending);
+	while (sem_wait(&kicked))
+		TEST_ASSERT(errno == EINTR, "sem_wait() failed, errno = %d", errno);
+	TEST_ASSERT(!ioctl(uffd, UFFDIO_COPY, &copy), "UFFDIO_COPY failed,
errno = %d", errno);
+	return 0;
+}
+
+static void run_to_ucall(struct kvm_vcpu *vcpu, u64 expected)
+{
+	struct ucall uc;
+	u64 cmd;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+	cmd = get_ucall(vcpu, &uc);
+	if (cmd == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_EQ(cmd, expected);
+}
+
+static void *waiter_thread(void *vcpu)
+{
+	run_to_ucall(vcpu, UCALL_DONE);
+	sem_post(&waiter_done);
+	return NULL;
+}
+
+/* Wait for something that the waiter only does if its last HLT returned. */
+static void wait_for_waiter(sem_t *sem, int nr_halts)
+{
+	struct timespec deadline;
+	int r;
+
+	clock_gettime(CLOCK_REALTIME, &deadline);
+	deadline.tv_sec += TIMEOUT_SEC;
+	do {
+		r = sem_timedwait(sem, &deadline);
+	} while (r && errno == EINTR);
+
+	TEST_ASSERT(!r || errno == ETIMEDOUT, "sem_timedwait() failed, errno
= %d", errno);
+	TEST_ASSERT(!r || nr_halts, "No fault on the first page after %d s",
TIMEOUT_SEC);
+	TEST_ASSERT(!r, "No progress after kick %d for %d s",
+		    nr_halts, TIMEOUT_SEC);
+}
+
+/* KVM resolves async page faults in a worker, so user mode only
isn't enough. */
+static void require_uffd_for_kernel_faults(void)
+{
+	int uffd = syscall(__NR_userfaultfd, O_CLOEXEC | O_NONBLOCK);
+
+	__TEST_REQUIRE(uffd >= 0 || (errno != EPERM && errno != ENOSYS),
+		       "userfaultfd isn't available for kernel faults, errno = %d", errno);
+	if (uffd >= 0)
+		close(uffd);
+}
+
+int main(void)
+{
+	struct kvm_vcpu *vcpus[2], *waiter, *kicker;
+	struct uffd_desc *uffd;
+	pthread_t thread;
+	struct kvm_vm *vm;
+	int i;
+
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_KVM_PV_UNHALT));
+	require_uffd_for_kernel_faults();
+
+	vm = vm_create_with_vcpus(2, guest_waiter, vcpus);
+	waiter = vcpus[0];
+	kicker = vcpus[1];
+	vcpu_arch_set_entry_point(kicker, guest_kicker);
+	vcpu_args_set(kicker, 1, (u64)waiter->id);
+
+	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, MISSING_GPA,
+				    MISSING_SLOT, NR_PAGES, 0);
+	virt_map(vm, MISSING_GPA, MISSING_GPA, NR_PAGES);
+
+	sem_init(&fault_pending, 0, 0);
+	sem_init(&kicked, 0, 0);
+	sem_init(&waiter_done, 0, 0);
+	uffd = uffd_setup_demand_paging(UFFDIO_REGISTER_MODE_MISSING, 0,
+					addr_gpa2hva(vm, MISSING_GPA),
+					NR_PAGES * PAGE_SIZE, 1,
+					provide_page_after_kick);
+
+	kvm_pthread_create(&thread, NULL, waiter_thread, waiter);
+	for (i = 0; i < NR_PAGES; i++) {
+		wait_for_waiter(&fault_pending, i);
+		run_to_ucall(kicker, UCALL_SYNC);
+		sem_post(&kicked);
+	}
+	wait_for_waiter(&waiter_done, NR_PAGES);
+
+	kvm_pthread_join(thread, NULL);
+	uffd_stop_demand_paging(uffd);
+	kvm_vm_free(vm);
+	return 0;
+}
-- 
2.43.0
