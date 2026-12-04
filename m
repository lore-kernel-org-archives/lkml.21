Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390874;
	b=Eofszoc+MkUeAMjfko+oLLV1KG7ECLFjIfbCna3P5cKQVf+BbTetJWCXH5OuIj2W3Ev4
	 q6oXvtF56I0FichSZviIr1N++PCqJ4gr2pYJbeaNPVlTp7zx3Pv/s5CgEfHQaBNQcqRnA
	 GKgxt54itb8A2muMkzg42b7i+Dk5b7oTX0CKW/yhEamNKIqfJlIqOHrDgqhkKijQDdCvr
	 9dc6BQGABbQgQbFpoqvWHuZY8gQ4zh/2xCeM2t1xoq6JZ5E+5Zn6h3E4T6zjEOshPMzG9
	 oUlhMr+ef+DepMxf/8ifqScHzzCsbrw1YZo4Kx2HHe7DIquaT+UJarMvxDSCgCYpfKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5YRcCiHcntJw2A59NVwOgM1R76sQcTBZ6b4BoWU+5RM=;
	b=xghLkxsjSZpqO6Fkbyn84LpCVis/3/g3wtV+capbQPPjlHeXgUHpNjofbBJROSDT7cD2
	 GCqgpZ6BJoVKc/BKzgRuhhG6o32S7AumI2cJDHG0BgJj5zR/FKQlTfsOMtWL6GrxTXPgO
	 de4bf/IKsQGF3bBXWS0qxAKEqmOn87/K5RqMowmspRaVYgKDgFLZ9VFeWbc8Ts1VRnj1I
	 M4S/GtWuZADM/JCLixR/CHYbS8sBXIfixbEVL1qG3sb/UsWgFb7mABaI80c3Frq1nzx6E
	 xnXveDP09bBSGfp+h0aePjlmeorzaT8khnG6fwgA5WqqDn8pgDXqadQkfZI53zhtGsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rXh1z/4x";
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2111606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2111606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXh1z/4x
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b3fa8df5c4so424094a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390873; x=1796995673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5YRcCiHcntJw2A59NVwOgM1R76sQcTBZ6b4BoWU+5RM=;
        b=rXh1z/4xBFEu8xY6Y3sz6/+Sch48bjosQzBvzq+L+6rJO4V5vhzi16PizE6q46OV4n
         bP0y3LpqBqqoum5arQgOd8RKIllBf23XEh5uzIVHAyvv0ysmENXfE11E9HBpkSOP1cgF
         2sgFG8njFRtuSuc/SLaY8hOMi+CrPuPi8dofzHX661YA5NKMSvyRq080sR0BaQAAX5ob
         bYMRCb4CE68W77pLE4QVBQ/gF/aDiX7TQXSmUQpBFLJo5g8onKig3dTBnOjIHA5Lk63y
         M+QcKz8laXwy/K6I7Pcx3lFXra1QsBcWD8agkeHv6Ch/iWuHvlbMa7NP0ZsTerLz/wAf
         9ZqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390873; x=1796995673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5YRcCiHcntJw2A59NVwOgM1R76sQcTBZ6b4BoWU+5RM=;
        b=xyXdShz2QIZ4M29Rd+gYavqLo9PPXsTpRdut+SwlQYjN6nhkmYW/4dDRnOGYT59YnF
         3s841Q+pouyg5GanvshgELQl5n8JYZkwvcpkva/MKX9ZnM/aHUIpQ4XHY9p/0iTFoDm2
         pRRt9JZB4qKvAiGvUYzBJJfoai0dxilJBcn3DveXS6FVRGDlMWjiA67R9g8VLB433AVR
         5zLIjoCKQO9Vzz5gqZfO2VP94W5Ul1dquu3owsg9NRycQj7TPUpAJjBejE3sglY2i4LF
         jKHbjGCx4ytxSu6Cl1f+cD4QECLLEMnaKwkLV9Ewb2jTF6UvYvYPkkthOY8wc7a/Gvdn
         RSWQ==
X-Forwarded-Encrypted: i=1; AL+hErHQmoE/KDEUvPgzQqwFiHBOb+aDpVJKXEsf4mUHxdVk4iTZ8dLSRdtII+uW69Xgy9wUUdmp7Pnuqu/flW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWYYKEDIrk0KhVRV3WhvirbtskbjVBfmLOtjFfQFBcPIO0hXoS
	WqRL6r/X3hsIFTjw7cNeq+27Jm5CalU2KbzqJajHwyPL9of0GVlp+aan
X-Gm-Gg: AZFdTZcZtFlwO58cR4kd/rqRrE0R6ArQcjW9YoEH9tTwmNyHkUyOZofcv18EU6gm8g1
	N3F+85KhMPduYSvMpPY8RCI+oKNw24rCtSkOiBFZ63iD6vMqs+E34UpVyhn7WgXk3OFD9gmSzo4
	0FTvq1xDYHJqtvn1xmeNQWcc3BgfyofZnSHPS6Pp/fg78oL4bcGE2Il42KioArfvtE+QgenBg/r
	9AYfFpxkuItQX+7HDyXnQbIpZiY16RUZPOg8mUq3Z8+gYUDo+7ZbWaaKuEDZNmLj768F/zLC6v+
	KYCiTkKAaAgGuRIC/u1wZWpHwD7LKImMS7Uk5YR/apLd5ORw89H/VhvHcDuwlnUrjfIOh1zUyq5
	igQXHzOe1kVH49p+6mKlVCTv/MygHn8dnljG9XSZhQrIh2WGjBv754Q8y0ihQZT9IlPW6u5AJn8
	i+RXagDWJz8bZ1uLGyBvzANsD7EYM5CYmKxXEFupqCRARdTNKWZPn7OKDChjV/6dTaXXpYN3vWN
	2qtAihGGP0yMswXr+r1j35oBvh1Kl6eE+ALoOf2qmtwEkta+33M0fzHkU7+w8lx9x3HZP9+/4BC
	fvwIVPLWd6Swojx6YcbyT9HWVMebwFK/Mw==
X-Received: by 2002:a17:90b:580b:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b5e0695f7emr1816217a91.44.1796390872969;
        Fri, 04 Dec 2026 05:27:52 -0800 (PST)
Received: from [127.0.1.1] ([2401:c080:1400:1cd5:5400:7ff:fe1a:9a4c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm3991646a91.11.2026.12.04.05.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:27:52 -0800 (PST)
From: "Bingyu.Xian" <shanbeeyoo@gmail.com>
To: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>
Cc: Andrew Jones <andrew.jones@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Shuah Khan <shuah@kernel.org>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	"Bingyu . Xian" <shanbeeyoo@gmail.com>,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] KVM: selftests: riscv: Add G-stage binary stats test
Date: Fri,  4 Dec 2026 21:26:51 +0800
Message-Id: <20261204132651.413976-3-shanbeeyoo@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204132651.413976-1-shanbeeyoo@gmail.com>
References: <20261204132651.413976-1-shanbeeyoo@gmail.com>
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

Add a RISC-V KVM selftest exercising the per-VM G-stage binary stats
counters (pgtable_pages, pages_4k, pages_2m, pages_1g) across initial
VM creation, 4K pre-faulting, dirty-log write-protection, 2M THP eager
splitting when enabled and backed by transparent huge pages, and
memslot removal.

Assisted-by: YuanSheng: deepseek-v4-pro
Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Bingyu.Xian <shanbeeyoo@gmail.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/riscv/gstage_stats_test.c   | 158 ++++++++++++++++++
 2 files changed, 159 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/riscv/gstage_stats_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d76..878384476 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -236,6 +236,7 @@ TEST_GEN_PROGS_s390 += s390/irq_injection
 TEST_GEN_PROGS_riscv = $(TEST_GEN_PROGS_COMMON)
 TEST_GEN_PROGS_riscv += riscv/sbi_pmu_test
 TEST_GEN_PROGS_riscv += riscv/ebreak_test
+TEST_GEN_PROGS_riscv += riscv/gstage_stats_test
 TEST_GEN_PROGS_riscv += access_tracking_perf_test
 TEST_GEN_PROGS_riscv += arch_timer
 TEST_GEN_PROGS_riscv += coalesced_io_test
diff --git a/tools/testing/selftests/kvm/riscv/gstage_stats_test.c b/tools/testing/selftests/kvm/riscv/gstage_stats_test.c
new file mode 100644
index 000000000..1b74edd50
--- /dev/null
+++ b/tools/testing/selftests/kvm/riscv/gstage_stats_test.c
@@ -0,0 +1,158 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * RISC-V KVM G-stage binary stats test.
+ *
+ * Verify that per-VM G-stage page table and leaf mapping statistics
+ * (pgtable_pages, pages_4k, pages_2m, pages_1g) stay accurate across
+ * 4K mapping, write-protection, huge-page splitting, and memslot removal.
+ */
+#include <stdint.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <unistd.h>
+
+#include "kvm_util.h"
+#include "kselftest.h"
+#include "test_util.h"
+
+#define TEST_SLOT		1
+#define TEST_GPA		0x10000000ULL
+#define TEST_NR_4K_PAGES	16
+
+#define TEST_HUGE_SLOT		2
+#define TEST_HUGE_GPA		0x20000000ULL
+#define SZ_2M			(2ULL * 1024 * 1024)
+#define TEST_NR_2M_PAGES	(SZ_2M / 4096)
+
+static void pre_fault_range(struct kvm_vcpu *vcpu, u64 gpa, u64 size)
+{
+	struct kvm_pre_fault_memory range = {
+		.gpa = gpa,
+		.size = size,
+		.flags = 0,
+	};
+
+	while (range.size) {
+		int ret = __vcpu_ioctl(vcpu, KVM_PRE_FAULT_MEMORY, &range);
+
+		TEST_ASSERT(!ret, "KVM_PRE_FAULT_MEMORY failed: %d (gpa=0x%llx, rem=0x%llx)",
+			    ret, (unsigned long long)range.gpa,
+			    (unsigned long long)range.size);
+	}
+}
+
+static void test_4k_lifecycle(void)
+{
+	struct kvm_vm *vm;
+	struct kvm_vcpu *vcpu;
+	u64 pgtable_init, pgtable_mapped;
+	u64 expected_root_pages = 16384 / getpagesize();
+	void *hva;
+
+	vm = vm_create_barebones();
+	vcpu = __vm_vcpu_add(vm, 0);
+
+	pgtable_init = vm_get_stat(vm, pgtable_pages);
+	TEST_ASSERT_EQ(pgtable_init, expected_root_pages);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), 0);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_2m), 0);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_1g), 0);
+
+	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, TEST_GPA,
+				    TEST_SLOT, TEST_NR_4K_PAGES, 0);
+	hva = addr_gpa2hva(vm, TEST_GPA);
+	memset(hva, 0x5a, TEST_NR_4K_PAGES * 4096);
+
+	pre_fault_range(vcpu, TEST_GPA, TEST_NR_4K_PAGES * 4096);
+
+	pgtable_mapped = vm_get_stat(vm, pgtable_pages);
+	TEST_ASSERT(pgtable_mapped > pgtable_init,
+		    "Expected pgtable_pages (%llu) > initial (%llu)",
+		    (unsigned long long)pgtable_mapped,
+		    (unsigned long long)pgtable_init);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), TEST_NR_4K_PAGES);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_2m), 0);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_1g), 0);
+
+	/* Re-faulting and write-protecting must not drift leaf counts. */
+	pre_fault_range(vcpu, TEST_GPA, TEST_NR_4K_PAGES * 4096);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), TEST_NR_4K_PAGES);
+
+	vm_mem_region_set_flags(vm, TEST_SLOT, KVM_MEM_LOG_DIRTY_PAGES);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), TEST_NR_4K_PAGES);
+
+	pre_fault_range(vcpu, TEST_GPA, TEST_NR_4K_PAGES * 4096);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), TEST_NR_4K_PAGES);
+
+	vm_mem_region_delete(vm, TEST_SLOT);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), 0);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_2m), 0);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_1g), 0);
+
+	kvm_vm_free(vm);
+	ksft_test_result_pass("4k_mapping_and_unmap\n");
+}
+
+static void test_2m_split_lifecycle(void)
+{
+	struct kvm_vm *vm;
+	struct kvm_vcpu *vcpu;
+	u64 pgtable_before_split, pages_2m_mapped, pages_4k_mapped;
+	void *hva;
+
+	vm = vm_create_barebones();
+	vcpu = __vm_vcpu_add(vm, 0);
+
+	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS_THP, TEST_HUGE_GPA,
+				    TEST_HUGE_SLOT, TEST_NR_2M_PAGES, 0);
+	hva = addr_gpa2hva(vm, TEST_HUGE_GPA);
+	madvise(hva, SZ_2M, MADV_HUGEPAGE);
+	memset(hva, 0xa5, SZ_2M);
+
+	pre_fault_range(vcpu, TEST_HUGE_GPA, SZ_2M);
+
+	pages_2m_mapped = vm_get_stat(vm, pages_2m);
+	pages_4k_mapped = vm_get_stat(vm, pages_4k);
+	pgtable_before_split = vm_get_stat(vm, pgtable_pages);
+
+	if (pages_2m_mapped == 1) {
+		TEST_ASSERT_EQ(pages_4k_mapped, 0);
+
+		if (get_kvm_param_bool("eager_page_split")) {
+			/* Enabling dirty logging eagerly splits the 2M leaf into 512 4K leaves. */
+			vm_mem_region_set_flags(vm, TEST_HUGE_SLOT, KVM_MEM_LOG_DIRTY_PAGES);
+			TEST_ASSERT_EQ(vm_get_stat(vm, pages_2m), 0);
+			TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), TEST_NR_2M_PAGES);
+			TEST_ASSERT_EQ(vm_get_stat(vm, pgtable_pages), pgtable_before_split + 1);
+		}
+
+		vm_mem_region_delete(vm, TEST_HUGE_SLOT);
+		TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), 0);
+		TEST_ASSERT_EQ(vm_get_stat(vm, pages_2m), 0);
+		ksft_test_result_pass("2m_thp_and_dirty_log_split\n");
+	} else {
+		TEST_ASSERT_EQ(pages_2m_mapped, 0);
+		TEST_ASSERT_EQ(pages_4k_mapped, TEST_NR_2M_PAGES);
+
+		vm_mem_region_delete(vm, TEST_HUGE_SLOT);
+		TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), 0);
+		ksft_test_result_pass("2m_slot_4k_fallback_and_unmap\n");
+	}
+
+	kvm_vm_free(vm);
+}
+
+int main(void)
+{
+	ksft_print_header();
+
+	TEST_REQUIRE(kvm_has_cap(KVM_CAP_BINARY_STATS_FD));
+	TEST_REQUIRE(kvm_has_cap(KVM_CAP_PRE_FAULT_MEMORY));
+
+	ksft_set_plan(2);
+
+	test_4k_lifecycle();
+	test_2m_split_lifecycle();
+
+	ksft_finished();
+}
-- 
2.34.1


