Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303211;
	b=zSN0YjjTVLCotI2U9DJyk3i6IIyS+yx0mcpaJn/cD9znOsTeo7p4cACtN4JGsEXilFdO
	 EVYq7RsDWdoQS4pO9kF9toQZ8jm/EyerlwKVxUcYlgCEtinRbXuml9cIe3tnvHEMugFC1
	 cDBFN651PsbccQ1gjJrI8VVQavw7WQ90PFttwqMUMJFKx2Iu9I1g4A9aprbZDezF59i1q
	 sJesM7h0kwUwec6duTJZJqtw/vZTMPYUJBNRIoG9QSutRH+9j/rJpCzSUN7roy6/uULci
	 cEMwGx2neTYmStYxG7J31K8yFc2Ae+gqqTAcUy4RO4zTQK2crtBNXzynZAvFOgkCWiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s974i1Uq6/5rly8vhlVHchMvHzXaSCpg26woqXTyvD0=;
	b=B3rsFAdH3QXEduSp/YBPEXDIvYFiwM6YK0+/htgLIZf6az4MGAGDlDYbn2XSI3xgZv+z
	 MemEzuv1x+XTIPXoAWySJ8TCN2UvwhrGUw0fxTqyJRdpRoJR27NgbICpzX7szlT/IMNY0
	 XlL39cMVQ6PVlOoY8gdjPK44FcDA5b7XVo1oVTsOY8wM/yVlOA9vYw0NGCyxhSKybvVPH
	 rsk7iLTZDA0EDgKOfXtMy5/6wGqGVPApeN0zwO2sn2djpfs/Q1UqSuO7pBurj3SKik+Km
	 LfVhzFrFIho5+okoprmaxWAMLKOupi8vl1NaLGYdpgujpBs/gDyG303N6vWFn9MDB1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LG1VA7om;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD8F606A329
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD8F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LG1VA7om
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f7349faabeso27917605ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303211; x=1798908011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s974i1Uq6/5rly8vhlVHchMvHzXaSCpg26woqXTyvD0=;
        b=LG1VA7omzsNcBdfJet2K6jpakXJ3v2LU669dEhYXyWLqsbYU+awBIUprBDjnj4OP9U
         E/KMcOvlGOhqDE/86qofwUAGULptVMRcT2LgAgwzycwjqEeRiYdrcitc3j4TwO+lzs9g
         D/lB2G2QKiqZyrLuHN5rWFxGFxfvpqsI4Wea9EqZHkaPMTrQ7If9qFbK6LMaCWToqUjB
         VMVnanwRuNpe7JJsO32jVvbQH7cCbtXZrXVoiP6WnrQSafDQnJEUB6bz4Rmiri2tgDPb
         xMOtBVd1UQ0P7I8Nr0XypefRLqRKMt+NTb65y9vf+Mv+gU5qcRPZV9uKY7CYyQ4HTVT+
         9cbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303211; x=1798908011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s974i1Uq6/5rly8vhlVHchMvHzXaSCpg26woqXTyvD0=;
        b=fqLX88OC9LcK8dSKnEQw4FEQQaRofRI/dXaOI2WA/5BLkjkXgRnDXdsFcTC9gvQMKE
         7BUm3UHpvs/9kNaA2q31yJJpdT1aNYE6IheN81XZRJR2EhlZpi6mCYgD75rRQQriYEhH
         2GwRw+joRZTPrIkzRJ5AoBhEZOCwgrpV++stLU+GwcSmAr4OpM9Gxvw6oewWXTxY+wX7
         wveApWudW+I6tqly14GGa+GFGHnaXOW/jgGegW57ueJkPJ/t+Vqp9FKv79DR2hAYfem1
         zTBOF4bkIUh/Qk4VoU6gORi0m7kCCj28lmQSaqJGldHplq7bkLk7HbLGGY1gCQgFOB6u
         BzMw==
X-Forwarded-Encrypted: i=1; AL+hErE4xSs4rlGPorHWQfNHmwDrrAuwSRF19qqFKQgkB8VydOyD9v/ugFpg9IC6whtBoMNOOzDz93LaYgzTeGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8pgATJCCHdyBCb5pKleefY/LJb1Wr6Zw1xd0Wev6wQhv8nGal
	B+uUItOabMxgUmgVIHtxY+VXkRrkfFnwhOMsrEbzLTIYJvYFFe5xsg7N
X-Gm-Gg: AZFdTZfgqD8p9WSdE9JfFkl1UcqkPCgMqn96HqzFjFhxvYs05yn/5COLcM/RjVGglOL
	FU56QrafqDj7KlOTbCMYLcyjGMz35IoM4VlZzeWUUi0vMEUEwaLumZzdHK3M0e+3GI2Ngd1vGXd
	Ut5Nh9olzfSmvcahF1v9qQJuB7GOKmO7Sw/a0Qgz8ZtRvlgBF3IAwYAgMWoSEYu/eXjWk+DRoA5
	q8N8bteQH7h6xrUxOKvCV19zt8e8qGPow0tu6GUpBB29n8AXOpppG9PdDUn8sQNqj/nLiRVDJYj
	/e6PKsTj3hVd8ve26YtEi6B/CmfslGw/O5OeI+jD3grIoLSYOStODXhPVBuX1kByon8ti6g8L+3
	5eKN8o8t677XQW0Dvdr1LDm5/+p9IjwPP7/jdKNkZAzmlaurqgU4Hvgub8mvAKNEjwBtIGbdo3H
	XsFSSRngeO3UWO2gE0l05+p2sfmNuwCs7DPgbXYO4kraU5MvxsCvnZEGZEc+afV2gLhfjmNINGz
	dB1BWYg4SS/t+YZmyF6YcO9IXoXzWwsWPLJEUppr4LoJhfnUcmS73ThJuuyqBVOn1EnX/xMf7Vo
	BqPqJWUHFOXVGkW/9BX5WMkIYTKljEdnnQU/Su8lSCQSRkCCfKmDESYJcdAwjglHlr/NP+VMXgQ
	vh+pEFjlmCjMYHQLSe1U1xQJl2n1T
X-Received: by 2002:a17:902:e5c4:b0:2f0:39c6:8ec8 with SMTP id d9443c01a7336-2f771d4aa5amr136073415ad.2.1798303210519;
        Sat, 26 Dec 2026 08:40:10 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm16719448b3a.53.2026.12.26.08.40.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:40:10 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/5] KVM: selftests: Test reserved and non-canonical MSR values from the host
Date: Sat, 26 Dec 2026 16:39:57 +0000
Message-ID: <20261226164000.766825-4-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226164000.766825-1-youzih27@gmail.com>
References: <20261226164000.766825-1-youzih27@gmail.com>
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

Add msrs_test cases that write a non-canonical value to IA32_S_CET and
IA32_U_CET with IBT enumerated, and expect #GP on the guest's WRMSR.

KVM passes both MSRs through when the guest has IBT or SHSTK, so the
guest's write is checked by hardware. To test KVM's own checks, also
write the reserved value of each MSR in the table from the host, and
expect KVM_SET_MSRS to reject it.

There are two exceptions. The reserved value of MISC_ENABLE clears
read-only bits, which KVM allows for host-initiated writes, so skip it.
TSC_AUX on AMD drops bits 63:32, so expect a truncated value there, as
for the guest's write.

Suggested-by: Chao Gao <chao.gao@intel.com>
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 tools/testing/selftests/kvm/x86/msrs_test.c | 46 +++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/tools/testing/selftests/kvm/x86/msrs_test.c b/tools/testing/selftests/kvm/x86/msrs_test.c
index f7e39bf887ad..2a962b7c0eb7 100644
--- a/tools/testing/selftests/kvm/x86/msrs_test.c
+++ b/tools/testing/selftests/kvm/x86/msrs_test.c
@@ -57,6 +57,12 @@ static const u64 canonical_val = 0x123456789000ull;
  */
 static const u64 u64_val = 0xaaaa5555aaaa5555ull;
 
+/*
+ * Note, clear bits 11:0, as otherwise a write to {S,U}_CET would be rejected
+ * due to reserved bits being set instead of the value being non-canonical.
+ */
+static const u64 cet_noncanonical_val = NONCANONICAL & GENMASK_ULL(63, 12);
+
 #define MSR_TEST_CANONICAL(msr, feat)					\
 	__MSR_TEST(msr, #msr, canonical_val, NONCANONICAL, 0, feat)
 
@@ -315,6 +321,41 @@ static void host_test_msr(struct kvm_vcpu *vcpu, u64 guest_val)
 		    reset_val, msr, val);
 }
 
+static void host_test_reserved_val(struct kvm_vcpu *vcpu)
+{
+	bool is_supported = kvm_cpu_has(msrs[idx].feature) ||
+			    kvm_cpu_has(msrs[idx].feature2);
+	u64 rsvd_val = msrs[idx].rsvd_val;
+	u32 msr = msrs[idx].index;
+	u64 want, val;
+	int r;
+
+	/* Skip the checks if ignore_msrs is enabled, same as in the guest. */
+	if (!rsvd_val || ignore_unsupported_msrs)
+		return;
+
+	/* KVM lets the host change the read-only bits of MISC_ENABLE. */
+	if (msr == MSR_IA32_MISC_ENABLE)
+		return;
+
+	r = _vcpu_set_msr(vcpu, msr, rsvd_val);
+
+	want = fixup_rdmsr_val(msr, rsvd_val);
+	if (!is_supported || rsvd_val == want) {
+		TEST_ASSERT(!r, "Expected failure on set_msr(0x%x, 0x%lx)",
+			    msr, rsvd_val);
+		return;
+	}
+
+	/* The value is truncated, not rejected, e.g. TSC_AUX on AMD. */
+	TEST_ASSERT(r == 1, "Unexpected failure on set_msr(0x%x, 0x%lx)",
+		    msr, rsvd_val);
+	val = vcpu_get_msr(vcpu, msr);
+	TEST_ASSERT(val == want, "Wanted 0x%lx from get_msr(0x%x), got 0x%lx",
+		    want, msr, val);
+	vcpu_set_msr(vcpu, msr, msrs[idx].reset_val);
+}
+
 static void do_vcpu_run(struct kvm_vcpu *vcpu)
 {
 	struct ucall uc;
@@ -388,6 +429,8 @@ static void test_msrs(void)
 		MSR_TEST2(MSR_IA32_S_CET, CET_ENDBR_EN, CET_RESERVED, IBT, SHSTK),
 		MSR_TEST2(MSR_IA32_U_CET, CET_SHSTK_EN, CET_RESERVED, SHSTK, IBT),
 		MSR_TEST2(MSR_IA32_U_CET, CET_ENDBR_EN, CET_RESERVED, IBT, SHSTK),
+		MSR_TEST2(MSR_IA32_S_CET, CET_ENDBR_EN, cet_noncanonical_val, IBT, SHSTK),
+		MSR_TEST2(MSR_IA32_U_CET, CET_ENDBR_EN, cet_noncanonical_val, IBT, SHSTK),
 		MSR_TEST_CANONICAL(MSR_IA32_PL0_SSP, SHSTK),
 		MSR_TEST(MSR_IA32_PL0_SSP, canonical_val, canonical_val | 1, SHSTK),
 		MSR_TEST_CANONICAL(MSR_IA32_PL1_SSP, SHSTK),
@@ -471,6 +514,9 @@ static void test_msrs(void)
 
 		vcpus_run(vcpus, NR_VCPUS);
 		vcpus_run(vcpus, NR_VCPUS);
+
+		for (i = 0; i < NR_VCPUS; i++)
+			host_test_reserved_val(vcpus[i]);
 	}
 
 	kvm_vm_free(vm);
-- 
2.43.0

