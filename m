Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431152;
	b=lLwCFOFvFB+PbQiz9B7K08GoSknDmp1yjW6F2AACswCez4uI1Im9IrnOFJH672vKK7a+
	 kWjp5cAXVuOUV93HXyvi8WbrWR36m1oFXynrGMDTfet9o675dkx0fbc2yUW6bErSwPp73
	 KT/YowlOcYXeSmsxRER+N8thXDRpKJQ/pnX7o+NUo5WrmdfSgWukDWsJ2S39G4uYNGevy
	 R6EVmjuo+aJjCZD/xk+gJkiYCTN0LPVOUuZ5N9CThzgsWbKJNuvxBYymEjpd4PkN6Noqx
	 VLItH8PezzijzC1hp4qDnciQsaxYhvCpZwmUbQhu2sk19qlYV0oIHeIJfZ1pJ+joaow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Cd5O6tyCwNOFOutsxU99NFlu7EEebRpzLbprMK29z5o=;
	b=spr6pTXUc98LckCgCO0AMPHkCEfDiCqLJg3l06tudZbCVyd2J20T0lKQoDivRpaNrBb5
	 C8BHslEgc7/GsPK5DxFgrQFBO7UQ/D+Y44p8IUJT+xk/LL00H6JgmeEEQtYhREU5R80El
	 1WFtuKu2o3BrCi5zVKHgCrdHbLzaCepbwjKdroyKpJqmUGkyGZtXlxg5qiLA0xufL0OfX
	 A9QwIreknGFE3FwOIn1yCtyQ/PyfM09eOkkgfvWuNfczr6JAoD4Kq2FCamsQ9QZCbZ+lN
	 LJCmsdlmiTUVadisAvK+z4f48rgwHmCAKrLjC30n47aUPJ9bomSixnwdC1Ymo6YyIrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IjoRXMnT;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBDB606A690
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDBDB606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IjoRXMnT
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f14314e32eso10919015ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 16:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431151; x=1797035951; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cd5O6tyCwNOFOutsxU99NFlu7EEebRpzLbprMK29z5o=;
        b=IjoRXMnTNlY0hlZsKDtivErZ4jGWi5WjHC+SvG7kJ6srJqxvBxQUNWHabiYLktVl1X
         HOZANO3cA+NwIyYxDikvcNVLGY5eN/zcbsBMsVnw5pvNuCJLIWAioEgR/KrSg5TMKh0h
         Tpw4jX2GgkWaCdO0+NsNxZD/Gojg9vu37vz1EH2acPVZcJKIhCtKeAfAo/CRnhlvUDTq
         XdxgzCqTu9LJ2BdHnBzMC2m/sQu/f0TexrJ5WSwXBcDA2ttAluXoJ2f/emkqj8aQ+0zs
         KL0XHHFyLgidBLMZzK/zKAlOoy4efHwNKebnmRgTWeT2ZN/Lb+Otj2bGlZUp+P0hs3Dm
         9ecw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431151; x=1797035951;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cd5O6tyCwNOFOutsxU99NFlu7EEebRpzLbprMK29z5o=;
        b=WRh1HD1GGHE4BaEJdE09AQRJb8A0ixH3bWRXjn3AVc8Qn5x4tYd6Fv00fq1OSq5X7m
         d+VA+jmnU4/Sh2/4PjzfNscbDGNswY4bsDXGRj49lI+MWQ7vcGdCUNHXavPlfbU2XWbD
         QiXN0s+vu/23C/XCFzj5EjLc3SMaLn4X3dmSFeAUrQshPrkW9oDIizzpUOrC6UqBE15V
         EgMG2omkEuqiwh1cxQMtrqIuv+a5lJyDfw9B5Zu8a2N7XNfbhCxuPLDAhc/RahUStLkL
         jnQICQWwLzVURL57umD6pIcnDDUcrNZRQ9qZnaiBX+Hsm9kUUVjz1uqHUps4j8xCEg+Z
         uLJA==
X-Forwarded-Encrypted: i=1; AL+hErHPnQoZWJqQjSZ6EE+Hk40e0Agqh1t71L/wIvq7EwuS6p0ckN1CKbcrcnt5yn4bB/5oBEOW+RyTz+EPkeQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxYiEswefXjo4LZyCkZ7P76HipBQtLxqTYiG3Y43E4mCbQfStu
	J+l8x2ottSCsB3leb2xmM60ktLqt9zTFj6kh+wa6+SgfxCgchjynA1K7PhiY5JqpP1RetW9Gbmx
	FoS6Bkg==
X-Received: from plrf5.prod.google.com ([2002:a17:902:ab85:b0:2f0:424a:82c6])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:cec2:b0:2f0:2361:6da1
 with SMTP id d9443c01a7336-2f1b9d19fe6mr36337345ad.0.1796431150830; Fri, 04
 Dec 2026 16:39:10 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:37 +0000
In-Reply-To: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
X-Developer-Key: i=wyihan@google.com; a=ed25519; pk=cRi0fKzS5BMxlHyHY2pJv3w/1zcgfYKr6EYGYppdMYc=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=3083;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=Qy0Tn7rGNn5s9zBqavlq1/HvLjXz7g22BublE+xiRJ8=; b=IYrR7aO7bnSeLe34Ti+LxYXcNXPHlCen2t+ezjgSLVvXe/IvwIh7LflXllqh7FkhRPGS9zcw4
 igzRMoakk/aDM9Oan4CIAqUeT0XQHM7A25hWMnbM93VfJrY9Jq1+q3p
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-2-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 2/9] KVM: selftests: TDX: Add TDX IO writes test
From: Lisa Wang <wyihan@google.com>
To: Ackerley Tng <ackerleytng@google.com>, Binbin Wu <binbin.wu@linux.intel.com>, 
	Chao Gao <chao.gao@intel.com>, Chenyi Qiang <chenyi.qiang@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Ira Weiny <iweiny@kernel.org>, Isaku Yamahata <isaku.yamahata@intel.com>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-kselftest@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
	"Pratik R. Sampat" <pratikrajesh.sampat@amd.com>, Reinette Chatre <reinette.chatre@intel.com>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Roger Wang <runanwang@google.com>, 
	Ryan Afranji <afranji@google.com>, Sagi Shahar <sagis@google.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, Xiaoyao Li <xiaoyao.li@intel.com>, 
	Andrew Jones <andrew.jones@linux.dev>
Cc: Jeremiah McReynolds <jmcrey@google.com>, kvm@vger.kernel.org, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, x86@kernel.org, Lisa Wang <wyihan@google.com>
Content-Type: text/plain; charset="utf-8"

From: Sagi Shahar <sagis@google.com>

The test verifies legal and illegal IO writes from the guest to the
host.

Signed-off-by: Sagi Shahar <sagis@google.com>
Co-developed-by: Lisa Wang <wyihan@google.com>
Signed-off-by: Lisa Wang <wyihan@google.com>
---
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h | 12 +++++++++
 tools/testing/selftests/kvm/x86/tdx_vm_test.c     | 33 +++++++++++++++++++++++
 2 files changed, 45 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
index 9982aaaba885..f99f4f63407a 100644
--- a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
+++ b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
@@ -5,12 +5,24 @@
 #include <linux/types.h>
 
 /* TDX hypercall Leaf IDs */
+#define TDVMCALL_IO				30
 #define TDVMCALL_GET_TD_VM_CALL_INFO		0x10000
 #define TDVMCALL_MAP_GPA			0x10001
 #define TDVMCALL_GET_QUOTE			0x10002
 #define TDVMCALL_REPORT_FATAL_ERROR		0x10003
 #define TDVMCALL_SETUP_EVENT_NOTIFY_INTERRUPT	0x10004
 
+/* TDX hypercall Status Codes (returned in R10) */
+#define TDVMCALL_STATUS_INVALID_OPERAND		0x8000000000000000ULL
+
+/* TDX hypercall direction arguments */
+#define TDVMCALL_IO_WRITE			1
+
 u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15);
 
+static inline u64 tdx_io_write(u16 port, u32 size, u64 data)
+{
+	return __tdvmcall(TDVMCALL_IO, size, TDVMCALL_IO_WRITE, port, data);
+}
+
 #endif /* SELFTEST_KVM_TDX_TDX_H */
diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
index 6ab8ad52bd4e..07bfaad422fe 100644
--- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
+++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
@@ -3,6 +3,7 @@
 #include "processor.h"
 #include "kvm_util.h"
 #include "tdx/tdx_util.h"
+#include "tdx/tdx.h"
 #include "ucall_common.h"
 #include "kselftest_harness.h"
 
@@ -33,6 +34,38 @@ TDX_TEST(verify_td_lifecycle, guest_code_lifecycle)
 	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
 }
 
+#define TEST_IO_PORT		0x50
+#define TEST_IO_DATA_VALUE	0xABCDBABA
+
+static void guest_io_write(void)
+{
+	u64 ret;
+
+	ret = tdx_io_write(TEST_IO_PORT, sizeof(TEST_IO_DATA_VALUE),
+			   TEST_IO_DATA_VALUE);
+	GUEST_ASSERT(!ret);
+	ret = tdx_io_write(TEST_IO_PORT, 8, TEST_IO_DATA_VALUE);
+	GUEST_ASSERT_EQ(ret, TDVMCALL_STATUS_INVALID_OPERAND);
+	GUEST_DONE();
+}
+
+TDX_TEST(verify_td_io_write, guest_io_write)
+{
+	struct ucall uc;
+	u32 port_data;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(vcpu->run->exit_reason, KVM_EXIT_IO);
+	TEST_ASSERT_EQ(vcpu->run->io.port, TEST_IO_PORT);
+	TEST_ASSERT_EQ(vcpu->run->io.size, sizeof(TEST_IO_DATA_VALUE));
+	TEST_ASSERT_EQ(vcpu->run->io.direction, TDVMCALL_IO_WRITE);
+	port_data = *(u32 *)((void *)vcpu->run + vcpu->run->io.data_offset);
+	TEST_ASSERT_EQ(port_data, TEST_IO_DATA_VALUE);
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
+}
+
 int main(int argc, char **argv)
 {
 	TEST_REQUIRE(is_tdx_supported());

-- 
2.56.1.915.g69d5ec7298-goog

