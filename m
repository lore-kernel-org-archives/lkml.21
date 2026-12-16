Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405201;
	b=GjdRLkgBwsSI0IJFfY14EJcoCiy10boFkoxn0G3801v89Zhd1QmHuJqYnLtxo3xqs6X/
	 YuxtyXGsaWQmRjKMRmbAtKPF8qXfEmZy3TXTDl8WjQk0u756BR77MU7i1XeBaf6R1ALUo
	 S743rX0d2di1q3z6JazstBDwgfymBWzSW5ysjU0epphDyBFyqq98KblLPh5qta+AhkQpE
	 BusFSLQkzip+Xab7dknP2CuAfnah4JAzc1q4KaD0wemDG8aHYMRsm4aqogacZXjQa2jSK
	 Z5mZVMIkxeM9GlbKFY9XcEHnwJfw3ylc+sC87vPl/NFhYQBE9jFhQKO+ClscjU5MnJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jk+Vtw4c4mhCujHLLSvu7jRxShYsuHJLTSh4kcELXcw=;
	b=Unh95R5p4o0rm9HqBXSi6byEQWdT13+kEJmmO82daBfGo3HFXfuzeprO1KJ+m6C6OGD2
	 PjS5KO5p6JRu7V1ELw5y20jWEdhUfh1XqyeUzO0rdfsENJZhCrk0BjHoWgHJKwRVeQPY3
	 SZORFHVYI9AJb0RhABJPKsUtJNh3ZjaB+0F43BuEzpQPboHp/x3TRnFf1k955VQ4aiozD
	 73V66aCeCnd1IpYngtYxwHFt4k+kcD5NhOyom6QSXRx+A0Mt1pX104JuUjOaO9Ibb2CyU
	 n7bjDijpBlCcjrtRo8hn1lExMRl6t/nt9n+/73qy44O0LUb7IPGmULpg5qcQCNQXvMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=XRorO2AR;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A44D606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A44D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=XRorO2AR
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so8010645e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797405199; x=1798009999; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jk+Vtw4c4mhCujHLLSvu7jRxShYsuHJLTSh4kcELXcw=;
        b=XRorO2ARY+r3L5+RxfNzPnAqQANA2NA7/7S5AArn8qEEPZXPzUH/PRUA9KxxdVqWd5
         1idqjFNEHLUQ6RQGRIr+UQ12eP/H5Pok02QcKZpbUA+yeP9SmcAgmnNH7AeYTVLUBApi
         xhT1sDxOVj+sCLMcnqaA+a7o1AD9ssoXXGKNaqVLZ0ayX4BERXyXLH4wGBesLV7dIpkW
         gJfLDuJ8uAw3pOPo9af1cgWO8Z/qirfupuoKOrpsQBSWsvQ9Jrio1j2UcBZYBV9Krw3n
         uppL9tMf26ppTW8YsmKRmr2lMPAJdq7dH5m1BbtSR1QDHfgeIMPf2esh0xdMToTRZ+KZ
         ac/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405199; x=1798009999;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jk+Vtw4c4mhCujHLLSvu7jRxShYsuHJLTSh4kcELXcw=;
        b=gVcI8ra6R7DZYnC+aajV5I9NO8NhjpVtFcQR3kfzErIGrzg8S56httZIgl3qAMPRzF
         ldzcvKQyi5gpYJsQsq938hv12dzk/Dg3RNcWo43v74Xu8kGmdFhocV+dwKefkDdt2VE5
         BIHcsunExP1psCZS40RKdwjVhcZSa9yTcznKfWlGVo1gdUJ1Qz4GWonfXpeIt00oxe5G
         tASohjHkXAwY+fCcxVllfo1fGWWX2itPJcAJMHyxQU+QPHBrUyY3PM0QSCYgKohwRXqt
         abfkejv20qQ41Nb/ck+JkA8x/f5S1kRcac1p8JPa2qlEMOFrgtyJHYjQhLn+zLyAv3Aa
         /IzQ==
X-Forwarded-Encrypted: i=1; AL+hErEztoJLkDLEMsSs1uJA7G2z5uxNhPmrFOOztbDBPMrq8I0YYNuKb+wHkwaHbA33BktHDItN7I3bqEEgi+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uESZYh8gnhZxW/g7L4o5NftaPfqo7RDdRkm8mXHTBGRhvRY/H3o
	KHTtN0hGBX7jYW+jMilYr0Ha4anAMf1B3HeRXYjwzAH1+pIEWyusUiaNas6DbOKXU/g=
X-Gm-Gg: AZFdTZeIKuxZ2r9N9Q3orD0DVs9aKPe9Vqgp4igzdecU71X0whwqyTow8WKbadEmgs6
	4VRX4fDEqQfXaVM+hn4fy9lfwkOD5n5qZZrbLOgJqjWpOCtNYe1xrJ7J5EvHZTsngKsqSqb/1/Q
	KnTDnvbsZMfPnWpGST8U6IPG0JFOLvBbEugetbWT8YY2giITPsK+RU7tQ2rDoovQqZnyU3VO0RL
	D7wViAQCBoQICuRCeGVsf13A7WIuLj8Kzd+tPPn8i6Il6JHB9gcpjxWi8jIGlNLLu/H2HAnCgwz
	3pkkhXsdSnA9swCjoTZZzqzUvXk9ARIz1bT2vdQyQZPQvc48TnfxUbSQTXBYGwEE+5s7qzuNrAu
	xwrRGsjs/kt/S3AP1uAYQhFtcHuJQlfp6HfifnYSpaYTJK3FYNed7VxM/kOhZKyz57RNr9nihar
	/MQBudyB1Y2slf0SUFI0E0V/Hbs9Z7MfRB+NuMRRFHL1FOCdfl67vscMLHrIbO2CEcbmPpQgGUU
	V9tYzVnHRzLcYkiw4jM2B67QdfjNrle0v+ZYTenpraIPeEgNUVvsxk+0aTj/NqMMbqaFAZGK/6C
	KU6GFwYXLonoU/LgfwEmX9guv8mNxSjtDdDiho80Ag==
X-Received: by 2002:a05:600c:350e:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bd92e614eemr28872705e9.26.1797405199013;
        Tue, 15 Dec 2026 23:13:19 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5ce08sm3597529f8f.21.2026.12.15.23.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:13:18 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 16 Dec 2026 10:13:10 +0300
Subject: [PATCH 1/3] KVM: arm64: nv: Make non-shareable range TLBIs UNDEF
 if not advertised
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-nv-selftests-v1-1-edf9df930080@pereq.eu>
References: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
In-Reply-To: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

CPUs which support nested virtualization also support range TLBIs.
However, a VMM can turn this feature off by clearing ID_AA64ISAR0_EL1.TLB,
so we test for that in kvm_supported_tlbi_ipas2_op().  The problem is that
non-shareable range TLBIs weren't checked.

	if (CRm == TLBI_CRm_IPAONS && (Op2 == 3 || Op2 == 7)

The "ONS" in "TLBI_CRm_IPAONS" stands for "Outer and Non-Shareable".  The
Op2 values are RIPAS2E1OS (3) and RIPAS2LE1OS (7) which end in "OS" and
are outer-shareable.  Add RIPAS2E1 (2) and RIPAS2LE1 (6), which are
non-shareable, as well.  (The inner-shareable Op2 values were tested
earlier in the function).

This probably does not have a large impact in the real world.  However,
I need it to make my new selftest pass.

Fixes: 5d476ca57d7d ("KVM: arm64: nv: Add handling of range-based TLBI operations")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/sys_regs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index c84182e2d569..ba0a56f6550d 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -4110,7 +4110,7 @@ static bool kvm_supported_tlbi_ipas2_op(struct kvm_vcpu *vpcu, u32 instr)
 	    !kvm_has_feat(kvm, ID_AA64ISAR0_EL1, TLB, OS))
 		return false;
 
-	if (CRm == TLBI_CRm_IPAONS && (Op2 == 3 || Op2 == 7) &&
+	if (CRm == TLBI_CRm_IPAONS && (Op2 == 2 || Op2 == 3 || Op2 == 6 || Op2 == 7) &&
 	    !kvm_has_feat(kvm, ID_AA64ISAR0_EL1, TLB, RANGE))
 		return false;
 

-- 
2.53.0

