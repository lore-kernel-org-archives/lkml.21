Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055995;
	b=iq79DQVOU7kBmuPPnVDrScPkZ4x12mKpfTRsjG0ecSvpr1hf5AwFDkByYNSYfLgXGqtW
	 H34LrQhr0Hec2Z0rQRJuCmFpZXsR+qy7O3bSyfVXctBq1Q2mqsAkBL9XYdSHF6PxoWsf4
	 iUWSCDFKQKU2rbDGKGMRHJedoGAKHidG8y1RuOkDdNFAUvjXrxTrb+w0QgF5PjJdVeyKc
	 h9apRtWSf0TJ0/Q1LI3lV2eGzX2WFlZZoX8IfMO8QF4/E9XLk005eDZRto90hdRJdhxm7
	 rAbBSTYppKbpyjxzcYJ6FxP5OB6OiuNmCk5DRDkSmEtwqN+dO8RojBw75Nc1iH8KbIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1S7nCT8hVoZkOmGe06YTW/beVOwSChcxiFOguRjVmD0=;
	b=1ofxQehkUBP1qrmFtNBLz82kO1w9qVYV4ePikX9Mn0k93YlqWSjWN8FWfJjDa51z9sRa
	 zwkX6SgJg5FT1+pCEJWgm0nmv/SQlgGOU9i/O6evrM2aCVodJnYZewUej5YWmeANCpt2U
	 GWH9hJRsZM05PWwuX6xqVanZmX1vG1waLmOn3FtmlOAD32pdIUhj6IpgntjVl6soCRQOw
	 nXUjj1AJBOfwJX4qtq+K0fIg1g5jx/iX3L34Z4zCpS0s/x3ouBPRWsWASwQuDWdqjjOxH
	 X+H9Zg53VOT+DlRO5VmAYe19Q35BcpSn62Ak7B4+Iyxic6oQfSnaotUZMYeNxxsBWbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvCDf1+c;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9286C606A685
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9286C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvCDf1+c
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-139b659a45eso334262c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797055994; x=1797660794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1S7nCT8hVoZkOmGe06YTW/beVOwSChcxiFOguRjVmD0=;
        b=nvCDf1+cQ/9Fr4iF1khGzJUQusFG4SznIaUP27wtNfXcifVhimF0jth7ZS0enTDWZm
         S1J2BmV2VEDgAC0rTnA/+ZoQdBd/nYLR41espbbAgL4CJvawhhanbRYNluIxJCOyVoxt
         uhcZUeMcMwSB0ZdDm6IzjXndwf1v0OQmcWIjhOSKyqX/jwwEmbNW1reb/CXrc504271C
         k/Y/5d5nyKWfH0VSCBVOSOlQ8nTdgYf8QsyTGu2eojSkVs1Ae1uAuV7gneqk3njBxFPi
         iaEGcDidnNMqHp1uy7fkMHNG34s5zfucp7jKnNt9gJvA8KzWlyHCViHiGGBzi8vrvL+1
         0+Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055994; x=1797660794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1S7nCT8hVoZkOmGe06YTW/beVOwSChcxiFOguRjVmD0=;
        b=B3b/1X6ccag8K3eKR4zoMDfdO3n+OqGTD9/HdIP/t6QZbKQ+SfpcJGaOAXT80U6k6Z
         +YOAJ3lsDjG+b0XwsXwU8bnoj020VwKgkCxJ3GLJMnxMLMRj6G1YvAT23qE+mHL99Uq2
         KWWREA5+RIeOxqiF297GlWz3IgP3ZNrJpWnJSIvc7D+nBpX+YgMsu5Qo7aNjRYSguscB
         /TQFlSWWNmxVnB0nPgWf9RbOsqNyZnejn6TyECK6l/D3yM9LcDPyUB5cPcCP6uOEjabT
         gOU4A8c+C+Nvt7mGDkmoMQK5k3NROaqiO722VnmyVYC40TjvbsCs83MloUWbJN2uJL1u
         h2xg==
X-Forwarded-Encrypted: i=1; AL+hErEUPqiXOml/l0Ix3YJaXVtUlY71gcR5fX1YGR0Ssl0GVSlU64ZCwLxglZu4toYGnpUNxk8nN6aGxYnGL5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeUVnzU3wPN8Xo38wATKNU8WwNLlBuobVlUsUPyBmhsye5n1km
	Cled9BWPVeqhUPr71zizUA5sTiVeDkhfGYW2NO9bb3HBL24K0XZbQgqi
X-Gm-Gg: AZFdTZes3peVgiwDDPnOcJ0CW+bh7PyUK0LaBdaKTTrN0ELGxYTtpJS4muqriHVi0Yn
	pi9aHECVKLr6L+X1fYoGH2gHY1oUTBfTIXvi4Y2Lb11vDzg9DVOLRxozXWsDidALR4Oc1wI0tSJ
	8BSjaYXYzDiBjmWfclxNsMQrfuExtLt5LRYIVkkg4skoRLWPloQ2lrQF2g3Wb+IeS3HRUalJEN7
	U/u5i5eCyuTQDHpyTou5dw7KFaSfJzS7fDiT0EuZPEcq9ZqlBsWclvgPATcQ506tZSf7Hm488Sm
	c2r/x3h+co1RcZaKtZf0tYkf0OJM44yvzTapf8c3wo+6ZNjRTE/fSzQ+F+kTVNnT6KoGBwVW9Wd
	LgUhdqprPzwgQ1NoIPVhBd4jjunG4oYKVicNMBOjeHKCECrDkqd67VJGHMWJyLUFZR9Q/xnS7m5
	m5VgwLBBJKYNbx5C30VZ5XUOhECRIhgjntUfZWWLj3p5vIKKpREZQ/MCkxypKlTJUaPGsUjBhNT
	H04PNN5KmqcjzEtlsKKVD/Pfu1+JX2cdC2jfNmkFWvKkZ44VqZ7YsxIVc3F2fdxhO2kUxBeCYdw
	qP9gVSK1d7vfx2uhEO2FVKa8E7hiF0XW0S1Yi94FivJlEnCfmOIuSdrGpCk/vguv2k6+TL52QRY
	25Z9b6e93Hx3kJbrrQgGxFyAuRkRH
X-Received: by 2002:a05:7300:238e:b0:387:3248:15d4 with SMTP id 5a478bee46e88-389f61e2cf6mr998193eec.4.1797055993607;
        Fri, 11 Dec 2026 22:13:13 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm2853207c88.15.2026.12.11.22.13.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:13:13 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/4] KVM: selftests: Test non-canonical values of IA32_S_CET and IA32_U_CET
Date: Sat, 12 Dec 2026 06:13:01 +0000
Message-ID: <20261212061303.3478504-3-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212061303.3478504-1-youzih27@gmail.com>
References: <20261212061303.3478504-1-youzih27@gmail.com>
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

Add msrs_test cases that write a non-canonical value, BIT_ULL(63), to
IA32_S_CET and IA32_U_CET with IBT enumerated, and expect #GP on the
guest's WRMSR.

KVM passes both MSRs through when the guest has IBT or SHSTK, so the
guest's write is checked by hardware. Also verify that KVM_SET_MSRS
rejects the value, which is checked by kvm_is_valid_u_s_cet().

Suggested-by: Chao Gao <chao.gao@intel.com>
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 tools/testing/selftests/kvm/x86/msrs_test.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/tools/testing/selftests/kvm/x86/msrs_test.c b/tools/testing/selftests/kvm/x86/msrs_test.c
index f7e39bf887ad..103ec7eff703 100644
--- a/tools/testing/selftests/kvm/x86/msrs_test.c
+++ b/tools/testing/selftests/kvm/x86/msrs_test.c
@@ -57,6 +57,12 @@ static const u64 canonical_val = 0x123456789000ull;
  */
 static const u64 u64_val = 0xaaaa5555aaaa5555ull;
 
+/*
+ * Non-canonical with both 4-level and 5-level paging, with bits 13:0 clear so
+ * that only the address makes a write of {S,U}_CET invalid.
+ */
+static const u64 cet_noncanonical_val = BIT_ULL(63);
+
 #define MSR_TEST_CANONICAL(msr, feat)					\
 	__MSR_TEST(msr, #msr, canonical_val, NONCANONICAL, 0, feat)
 
@@ -307,6 +313,17 @@ static void host_test_msr(struct kvm_vcpu *vcpu, u64 guest_val)
 	TEST_ASSERT(val == reset_val, "Wanted 0x%lx from get_msr(0x%x), got 0x%lx",
 		    reset_val, msr, val);
 
+	/*
+	 * Hardware checks the guest's writes of {S,U}_CET when the MSRs are
+	 * passed through, so verify that KVM rejects a non-canonical value
+	 * from userspace.
+	 */
+	if ((msr == MSR_IA32_S_CET || msr == MSR_IA32_U_CET) &&
+	    vcpu_cpuid_has(vcpu, msrs[idx].feature))
+		TEST_ASSERT(!_vcpu_set_msr(vcpu, msr, cet_noncanonical_val),
+			    "Expected failure on set_msr(0x%x, 0x%lx)",
+			    msr, cet_noncanonical_val);
+
 	if (!has_one_reg)
 		return;
 
@@ -388,6 +405,8 @@ static void test_msrs(void)
 		MSR_TEST2(MSR_IA32_S_CET, CET_ENDBR_EN, CET_RESERVED, IBT, SHSTK),
 		MSR_TEST2(MSR_IA32_U_CET, CET_SHSTK_EN, CET_RESERVED, SHSTK, IBT),
 		MSR_TEST2(MSR_IA32_U_CET, CET_ENDBR_EN, CET_RESERVED, IBT, SHSTK),
+		MSR_TEST2(MSR_IA32_S_CET, CET_ENDBR_EN, cet_noncanonical_val, IBT, SHSTK),
+		MSR_TEST2(MSR_IA32_U_CET, CET_ENDBR_EN, cet_noncanonical_val, IBT, SHSTK),
 		MSR_TEST_CANONICAL(MSR_IA32_PL0_SSP, SHSTK),
 		MSR_TEST(MSR_IA32_PL0_SSP, canonical_val, canonical_val | 1, SHSTK),
 		MSR_TEST_CANONICAL(MSR_IA32_PL1_SSP, SHSTK),
-- 
2.43.0

