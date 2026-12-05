Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431155;
	b=12d8QbHhnpv9R8Kl4xzyfCA2o/EpshImT84h1OmYd2jT+saugn3X6UgEv+tHXMG5b/ID
	 aJHyQhNmTdBhXuI0kRXKAJyR425GX35hts4lWvh3/+XLS1HGRDmz5FTiETFWX6nZ9Y+EK
	 mOmqrLZTM8WI5I9ydElPJhdeDa69x0zBDqAOfwjYq6HRv8bNDNxSigu1YEO2ONgLJCKKE
	 EznkyBJUzFWPYl81bla5Xn/GIQ9DB4nhC6obnVOHMDA03UtK13pc99UvYdcLRfaH8ZoQ0
	 pa9Duu+GSt4ZK/wRm6LTXPe5sYVwXgPybyZirMrh0n8WA6dPW+1kL/IAua+6BKbARfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uA8ltNsY2U1SgjdZ8LE4KBCDZXwAUhscYarJrlPOh6c=;
	b=Qw0e2Isqx6APT89v0GaKsD4+NZq2oKCaCU22U4sJ8Jri+haijXm5DQOvlqrsz0ruUyd5
	 Yt+3Il1lhn+n/fUsCc/OgGQHm/WRW12ABfDLNRKfZiOXzgY+Do9Ll4qeeaLB/vNH8p0Z5
	 8escvUjwVhAQWzACEDAjvhL2dlmdBhUPn67HHFsKkWOKF6CjTQNsDcU9OwwwIu8HdYeUq
	 cpugspq2k2taraDRPAUZGdnz3s+8I10x1u9zRwhmRTwR2CLPL83z4P8QLG0+r722WR2g+
	 38gEejl2OIymQR4kyupi6p8hFT0wvr8LEaetVVEy4IMCXqRsDUnEbRfvpUFC6F0G8dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eAc2WTgt;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D086E60A2627
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D086E60A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eAc2WTgt
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3f3e256e8so1435117a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 16:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431154; x=1797035954; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uA8ltNsY2U1SgjdZ8LE4KBCDZXwAUhscYarJrlPOh6c=;
        b=eAc2WTgt+9JPcKhvsX+7fVNODgSflWDJgbr52Znz7PONU7fLro7e9t4dtPx3qqbwDl
         A43L9qedVxRWPGPe2UTAAtpu5dflHxFkzI9sxkQGjN6bFcDb7utc2P1sKwtqLdEIsYI0
         ADb60E/80u86+Cml5tnem5KvOQUAZ4o8N+93LxMIuqm5l+9H6pADQyAeVJWl1iJQA+LI
         zbaW1p/g5FnwBgkw9U3boSykB73VWNmxKWK7Iga0WEyXVu/2pcbCnx4DRLhe/SFHZktb
         b8qeihPxYA+dTM7zQhWjf9M6UL6C8buBO+QkyHYnO4EeUztnrBqdl98NB4K1Psh1bQT/
         IoMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431154; x=1797035954;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uA8ltNsY2U1SgjdZ8LE4KBCDZXwAUhscYarJrlPOh6c=;
        b=BPGXZLY1cd5Jr7k4eoBWX8TxmTXaocYkthCmJ+m5Ni4X0cqHukhF3lfrMeTVPZYSqr
         cyM493RaCdYBqTlzw5UVzdWEdy2kUmD7NBZcb2NRaj2uWlXKSZAcJcxcFOsVGcPShhyT
         7NJhS5ax8mD+mmJ6f8Fe+6+5HWpSUS0CUYuV5d03JLbOZtmvbrLhOPKJYh30dF8ZtacE
         zyMdOJbLLfv6CIdQppXkM9q8tIyUqPT0UVgWkqWRIZ4z5WVyxLGeipautIlPuaiBseAN
         UbyIR2LH/clRNEi5ift8OFj0T72u8IpQqxH5uCRQWf+eTq/wCx9c8Ae9txG/08mWlkOv
         mEnA==
X-Forwarded-Encrypted: i=1; AL+hErG0oOwq5yZ6yI9JtpqVLYo2D9O8zgO5p+ne8JYsgnMdi9G684Eb9ChNNDdlzfryzxaATi/YUqDatVXwNSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKZERjH7ylmb/lUNXwjrYkQttLymGMvBRx98ILVNt9iisQdUiz
	eOC1wFlfsrbG8GdGIwVemwMmKBl2zDmmswD2KMGtwkUi0or6jsb9wBXNbZ459MvCHxbuTf70KXT
	XWASN1A==
X-Received: from pjbnr5.prod.google.com ([2002:a17:90b:2405:b0:3b5:ec72:8a6c])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:5848:b0:3b3:ab75:c94f
 with SMTP id 98e67ed59e1d1-3b5e060703bmr3100448a91.31.1796431153981; Fri, 04
 Dec 2026 16:39:13 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:41 +0000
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=2798;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=8/G1hdJgjt89glbJ6q1Vdy5gVXot6GScGMN5ABOBztM=; b=AETVwILWnFkx0yOIKF1AwzgwnyRfvCAp0WyNcEEBszpEmVMoe1fbu9QMtBCw1g+v9/SSgxddK
 5XJyeHsni7mDqE0lSvO5q76KMa4YL1dnbXXTFSEmnAdUo7T4SJecsGC
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-6-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 6/9] KVM: selftests: TDX: Add TDX MSR reads test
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

Following the previous patch that verified TDX MSR writes, add
selftests to verify MSR reads in the TDX environment using the same
MSR filter (allowing reads of MSR_IA32_MISC_ENABLE and denying reads
of MSR_IA32_POWER_CTL).

This selftest verifies KVM's TDX RDMSR handling:
- Allowed read: KVM parses the requested MSR index, fetches the 64-bit
  value from its shadow state, and returns it in the guest's %r11.
- Denied read: KVM blocks MSR reads denied by KVM_X86_SET_MSR_FILTER
  and returns TDVMCALL_STATUS_INVALID_OPERAND to the guest.

Signed-off-by: Sagi Shahar <sagis@google.com>
Co-developed-by: Lisa Wang <wyihan@google.com>
Signed-off-by: Lisa Wang <wyihan@google.com>
---
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h |  6 ++++++
 tools/testing/selftests/kvm/x86/tdx_vm_test.c     | 26 +++++++++++++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
index 1dd18f1411c1..e0916d9bce4b 100644
--- a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
+++ b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
@@ -6,6 +6,7 @@
 
 /* TDX hypercall Leaf IDs */
 #define TDVMCALL_IO				30
+#define TDVMCALL_RDMSR				31
 #define TDVMCALL_WRMSR				32
 #define TDVMCALL_GET_TD_VM_CALL_INFO		0x10000
 #define TDVMCALL_MAP_GPA			0x10001
@@ -39,4 +40,9 @@ static inline u64 tdx_msr_write(u32 index, u64 data)
 	return __tdvmcall(TDVMCALL_WRMSR, index, data, 0, 0, NULL);
 }
 
+static inline u64 tdx_msr_read(u32 index, u64 *data_out)
+{
+	return __tdvmcall(TDVMCALL_RDMSR, index, 0, 0, 0, data_out);
+}
+
 #endif /* SELFTEST_KVM_TDX_TDX_H */
diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
index 5e043f1fd62c..935d9463fd3f 100644
--- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
+++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
@@ -152,6 +152,32 @@ TDX_TEST(verify_td_msr_write, guest_msr_write)
 	TEST_ASSERT_EQ(vcpu_get_msr(vcpu, MSR_IA32_POWER_CTL), TEST_MSR_DATA_VALUE);
 }
 
+static void guest_msr_read(void)
+{
+	u64 data = 0, ret;
+
+	ret = tdx_msr_read(MSR_IA32_MISC_ENABLE, &data);
+	GUEST_ASSERT(!ret);
+	GUEST_ASSERT_EQ(data, TEST_MSR_DATA_VALUE);
+
+	ret = tdx_msr_read(MSR_IA32_POWER_CTL, &data);
+	GUEST_ASSERT_EQ(ret, TDVMCALL_STATUS_INVALID_OPERAND);
+
+	GUEST_DONE();
+}
+
+TDX_TEST(verify_td_msr_read, guest_msr_read)
+{
+	struct ucall uc;
+
+	apply_tdx_msr_test_filter(vm);
+
+	vcpu_set_msr(vcpu, MSR_IA32_MISC_ENABLE, TEST_MSR_DATA_VALUE);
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

