Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431154;
	b=HgtE1KLAqlxSQAKIDuBUf6/MNWAme/T3rgHOPKr6Mvpsv3BDPUXKfk3eYc+0Tjie1+Cp
	 w48ZVb0qhMrjBqpg0ldrKUdH25ZFIFn1eIdKT3GyZcDoq+sv9ccHnZTT7ncO3DmEzH+cl
	 2ruPS+BY6F9f/ctJFQOri6As+v5VVV17Vc+QNdcWt4+cfzPIw2BR82Nv7I+JoKwAodzRy
	 O0daTDEX8vsefrWM58diph2vyfgM3lL4EtIcEBXPI8djW3nV08ymYbLp57xJHIIbT+OdA
	 SnvwAzOMkal62G/oKwkPKf7YOSDGtQLjt10GH+o/akJc3J+WirFWDF6NECU4jwhQmbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=E9OFxyqn6XfqD9JywF+FkipmsmHracMEwUNq4jfRaB8=;
	b=WYTYVHnBYCEk/mqQLF+oxOvs4frgFV0VsSFs/lLtsYRk35/UpDLrdfM22vMYgzN6rTJt
	 HmDG668633fXinyiD1eXLbobWZB5fSF/oK/r0qdPSGWDjtXqGFfJcpFTeipp0+12Os8F4
	 Tu4i+LBBZAk9Xvf+oSK700mETffq/TFDogFNbclXqxODBVrOAIwvt4OjKN08uC0ZCu+to
	 7EdCk2rYOicyI3MWtk4dmTJv9rm5K4V0r/KG6lT8THNAogEnpkh4WN8DcpWECwD0uICr/
	 TNX+gDvCRh9133R9Y9SGsOV5VBEBtGJHwpz9ihnfGPFlHsfxKZ4tsAJwb7XL+R56sew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mr1yJxDb;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3328860A2615
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3328860A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mr1yJxDb
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f08196b148so14262515ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 16:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431153; x=1797035953; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E9OFxyqn6XfqD9JywF+FkipmsmHracMEwUNq4jfRaB8=;
        b=Mr1yJxDbF48LsnKBDqi771yYdT76zqlzFUcukYIy7ZMHa7G+YA8tmnHvVysbw7HHiU
         /TgbmULX7R8G3ebmIusDJekWcbEOKyDyPQdBW6Frqwtt+9wsEZPas3/KX7iPHdqR2uoU
         uwZKZXpgB+3gwid1Y28c+L/79FFpriTyph4HH1OrUTmRpIPNdoYHpibb2J9NiKxVFOUm
         OtjUizo+MlKtzsWdJI0nbqP/ehfyqj6Y7btukkUsJE0u/pxUtZ3dMxI3qYTr9qHCRU1s
         azzZpx0DbA6Hd7Kqntk/+zVmETyZR5OjDeCRrTFvAPMSQ40l8n6qVj3kas02+pUEfnwq
         Tl8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431153; x=1797035953;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E9OFxyqn6XfqD9JywF+FkipmsmHracMEwUNq4jfRaB8=;
        b=0vBXkJHnEW2TIuYbKl6icwMNuzrrXRXNVOajwpUyzX85D+BxYDmKWipSDXYjE2xvRY
         Q1WEVViBg+ggI9vGCpUf2utrr4pmtcmHt3KXbeTuqyDUiy74n4NfsDlAKaX9MzmrsTGR
         MOoGEZ/k4wWzQEI1w+LWArXA5q9Q7UUW68Gc1mUmZGdEAVdEJro8R5IdxhYRsCqrvZu3
         QroBTXyPstOvhGfGhaD46gQUVRDuJo1g3siPnsA0nN7O+nvk/Fh7SD6NIxtz2DIGw4oN
         DIIDyLpyQMTLl1drgX1DfZY+f5jVaCMewpVT8qtCZjOGxnfwxyIQ/Y5QL/+OlRhKzbmj
         +u0Q==
X-Forwarded-Encrypted: i=1; AL+hErELzyouwgKAVqLPmA8X85MKCzzZtN2WFvwoycj0kghyiUoRMVvAM63VNhP6EdONDZLSulxTIk9TMqZzMqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdsZ+4FbO3uzL/dITrNQlIFD9B1SAph87XOdXXf8Wocw+0Xrva
	c/xEMCEivtmzBJBwWUc/zYLcgmn+QZT+2nGhtyIrbpgxdBpO8n4MhkAuVXppSA8h7JnGPD8s24j
	fsbETOw==
X-Received: from plly20.prod.google.com ([2002:a17:902:7c94:b0:2e8:4252:d40c])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e847:b0:2e2:e3aa:7a35
 with SMTP id d9443c01a7336-2f1ba1a87e2mr38052475ad.36.1796431153153; Fri, 04
 Dec 2026 16:39:13 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:40 +0000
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=3726;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=8XADu/u/bSreCB5xZgtx/yvL8iD7DqhlJ6IeTx74ld8=; b=Dhl28yNlSmnaL4nwQCQjTj71jbgWfmpD8zCbanhVAEsX9YlreDUFDMijDVG8Qkw7Qj3SlGTz9
 XiP0aur2fiDDMOhbxhdc0Iy1nmJoU5YDhJVYlnn/kZc1GDsSYFzK0x9
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-5-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 5/9] KVM: selftests: TDX: Add TDX MSR writes test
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

Add selftests to verify MSR writes are handled properly in the TDX
environment.

To simplify the selftest without a #VE handler, issue the TDVMCALL
directly to emulate WRMSR.

Configure KVM_X86_SET_MSR_FILTER with KVM_MSR_FILTER_DEFAULT_DENY to
allow writes to MSR_IA32_POWER_CTL and deny writes to
MSR_IA32_MISC_ENABLE. Verify that KVM parses the requested MSR index
and 64-bit payload to update its shadow state for allowed writes, and
returns TDVMCALL_STATUS_INVALID_OPERAND without modifying state for
denied writes.

Signed-off-by: Sagi Shahar <sagis@google.com>
Co-developed-by: Lisa Wang <wyihan@google.com>
Signed-off-by: Lisa Wang <wyihan@google.com>
---
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h |  6 +++
 tools/testing/selftests/kvm/x86/tdx_vm_test.c     | 59 +++++++++++++++++++++++
 2 files changed, 65 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
index 1419c457c719..1dd18f1411c1 100644
--- a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
+++ b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
@@ -6,6 +6,7 @@
 
 /* TDX hypercall Leaf IDs */
 #define TDVMCALL_IO				30
+#define TDVMCALL_WRMSR				32
 #define TDVMCALL_GET_TD_VM_CALL_INFO		0x10000
 #define TDVMCALL_MAP_GPA			0x10001
 #define TDVMCALL_GET_QUOTE			0x10002
@@ -33,4 +34,9 @@ static inline u64 tdx_io_read(u16 port, u32 size, u64 *data_out)
 			  data_out);
 }
 
+static inline u64 tdx_msr_write(u32 index, u64 data)
+{
+	return __tdvmcall(TDVMCALL_WRMSR, index, data, 0, 0, NULL);
+}
+
 #endif /* SELFTEST_KVM_TDX_TDX_H */
diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
index 02b317371f61..5e043f1fd62c 100644
--- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
+++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
@@ -93,6 +93,65 @@ TDX_TEST(verify_td_io_read, guest_io_read)
 	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
 }
 
+static u64 tdx_msr_test_allow_bits = ~0ULL;
+static struct kvm_msr_filter tdx_msr_test_filter = {
+	.flags = KVM_MSR_FILTER_DEFAULT_DENY,
+	.ranges = {
+		{
+			.flags = KVM_MSR_FILTER_READ,
+			.nmsrs = 1,
+			.base = MSR_IA32_MISC_ENABLE,
+			.bitmap = (u8 *)&tdx_msr_test_allow_bits,
+		}, {
+			.flags = KVM_MSR_FILTER_WRITE,
+			.nmsrs = 1,
+			.base = MSR_IA32_POWER_CTL,
+			.bitmap = (u8 *)&tdx_msr_test_allow_bits,
+		},
+	},
+};
+
+static void apply_tdx_msr_test_filter(struct kvm_vm *vm)
+{
+	int ret;
+
+	ret = kvm_check_cap(KVM_CAP_X86_MSR_FILTER);
+	TEST_ASSERT(ret, "KVM_CAP_X86_MSR_FILTER is unavailable");
+	ret = ioctl(vm->fd, KVM_X86_SET_MSR_FILTER, &tdx_msr_test_filter);
+	TEST_ASSERT(ret == 0, "KVM_X86_SET_MSR_FILTER failed");
+}
+
+#define TEST_MSR_DATA_VALUE	0x1234567800007892ULL
+
+static void guest_msr_write(void)
+{
+	u64 ret;
+
+	ret = tdx_msr_write(MSR_IA32_MISC_ENABLE, TEST_MSR_DATA_VALUE);
+	GUEST_ASSERT_EQ(ret, TDVMCALL_STATUS_INVALID_OPERAND);
+
+	ret = tdx_msr_write(MSR_IA32_POWER_CTL, TEST_MSR_DATA_VALUE);
+	GUEST_ASSERT(!ret);
+
+	GUEST_DONE();
+}
+
+TDX_TEST(verify_td_msr_write, guest_msr_write)
+{
+	u64 ia32_misc_enable_val;
+	struct ucall uc;
+
+	apply_tdx_msr_test_filter(vm);
+
+	ia32_misc_enable_val = vcpu_get_msr(vcpu, MSR_IA32_MISC_ENABLE);
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
+
+	TEST_ASSERT_EQ(vcpu_get_msr(vcpu, MSR_IA32_MISC_ENABLE), ia32_misc_enable_val);
+	TEST_ASSERT_EQ(vcpu_get_msr(vcpu, MSR_IA32_POWER_CTL), TEST_MSR_DATA_VALUE);
+}
+
 int main(int argc, char **argv)
 {
 	TEST_REQUIRE(is_tdx_supported());

-- 
2.56.1.915.g69d5ec7298-goog

