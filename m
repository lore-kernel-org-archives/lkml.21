Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013362;
	b=GeuqX2G1ijxSOZxTBMzuezSmSp4jOj1sfIEhTnZFXuC4VM3Fa4XnT1k6BTb6YBeVX7jh
	 V/Z0sdVsRPn1LnDyFaDT1Oj9RUGduECey2D212FeyLroKVapQGlJAavvHIEy+kaeOqZOA
	 UnSYxHeY788eZRnlR5dLB33NW9bM7hzn0ARWBf5SOO0F15q0rNlrPE1yIy8/ZqLGUCO6v
	 KovZpB2qGACC7ocL8SNND49dfRrkCApr4HbctxVNNzK6pjk8fOFsbtFLREpNL73QFBTGV
	 ujvRs5qSylgfchlqD4hmqzb4LuxJ7wb2krgE1i5+5ImegC4v66lpruq717NtS0++6IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ENiiyqj0c4H/ZSpZSeYQt2NrF3jdkC3QsdFVMeOeaa4=;
	b=m18TXi1iHSppRoO5xIxzXYLo2NvQ4JHsbvaCW5rw716JqjvIYSbCCjcXnxs40d5+n7O7
	 4MRzPA6wmAqRQffUYdFUsvpaBNgj6LSFJsFM56azrZ1ze3qWnmy9q7Tn2naiKtk3vVT6P
	 9B3zMFq7slBcaqQdP7DerqeOo5FCAtWy+9UDov9D1O5eErygNDqxPXEszi12GD1EpPJJs
	 0KmIVVD2ynSe0dKXTSclvICYontUi1H94zOu5zubmch6EwGZNfmuxxjFFRXPy/2cK+T8D
	 CZf/s4fXV4SB6+SXsp7AR/BaKoo9CUC8M23hz9bnnceBFdbE5lJGAzThnrFkvdLMy7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NjdZaseq;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCA1606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDCA1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NjdZaseq
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4ba0e4ca606so625412fac.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013361; x=1797618161; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ENiiyqj0c4H/ZSpZSeYQt2NrF3jdkC3QsdFVMeOeaa4=;
        b=NjdZaseq9fEMRu1RbyiZvTvpJ4kER57M/pltD63VPUnSj/qQsuyGBCaLbG1nrwQ+Dd
         2PlTkeISJ9u19cqKBeUKdThxm30OVi3UTs0JRldElnG5EGZArBtDWA/i6RC8W9Y2OQdf
         oVlJIm7vu+wWkgvLaYTjqwcxzJZuOtj2Z3uDetj0C64R7JqeiAvcX0IsCgMix4FCz3qa
         lmvTVHumAjtxK7rJDPsgSecLjMfGAoZKmLaGLXUCvuHrlIDyGLOo9Ggw4qdC5oT39MAL
         qc8XInEtFocfx2R152dTWMM91nVouMYaY6f8p5NAP/fTC42R59mHnkWjhbM1Ww9xpBTk
         BNCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013361; x=1797618161;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ENiiyqj0c4H/ZSpZSeYQt2NrF3jdkC3QsdFVMeOeaa4=;
        b=DuqU2jPf2xPpqjxnjfxYTU0pM+8uD8odMpGPXJGpxO0PR+qIFqCMJ5j8v4bl+HQdz3
         r4iAGgHrVPPjlGi2XfQFQYULe5baB18SpwXOh9itMhOyf1Jybh7RVaJjzA7QVJ4A3NlA
         0FY5oHovAxUfFO9ICu8G3MGN49fH5jA3dQvoIn5j3b6UF1mLFdKeSgU9ESzkCDXqFq5H
         dQXvqTH4Z0EWVSypzJlvwpIOhMSSDpbRU2haUHiOUpff0yXqPTcSGPCbjyzAVv/banvC
         KhFN32U2tv5IIY5KnmJyXCZr8ZZAznCUJX9RGiEksg2J+pD5Z/FIGeGOSeZrhnxyNjc6
         7kCQ==
X-Forwarded-Encrypted: i=1; AL+hErGMe8qgREtTnftbY2kIFgYTBG2wtmKAlPLXq5E1eMruOSgZAQf4ZwK/vZgdvVlt8XSOJbh48HrcylNywBE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4MNC+CA+bI5v0RwlfBUHTXJhW00PtmyW/+IedvGP23OqrkwpD
	SANMBSD6H7eKKH8sVwl341eQyVSonraLk2LK3Wr2/RSpVMEuZt5c70nDllPZJhTfn3aOXPDcKsh
	QJ+XGde2UAYBXUzDIDjILYlP11w==
X-Received: from oacpx11-n1.prod.google.com ([2002:a05:6871:290b:10b0:4a4:2256:e2bd])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:219b:b0:4bc:2973:2516 with SMTP id 586e51a60fabf-4fac4d28ed3mr2937742fac.39.1797013360608;
 Fri, 11 Dec 2026 10:22:40 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:08 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-2-coltonlewis@google.com>
Subject: [PATCH v11 01/31] arm64: cpufeature: Add cpucap for HPMN0
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a capability for FEAT_HPMN0, whether MDCR_EL2.HPMN can specify 0
counters reserved for the guest.

This required changing HPMN0 to an UnsignedEnum in tools/sysreg
because otherwise not all the appropriate macros are generated to add
it to arm64_cpu_capabilities_arm64_features.

Acked-by: Mark Rutland <mark.rutland@arm.com>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kernel/cpufeature.c | 11 ++++++++++-
 arch/arm64/kvm/sys_regs.c      |  5 ++++-
 arch/arm64/tools/cpucaps       |  1 +
 arch/arm64/tools/sysreg        |  6 +++---
 4 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index 866385b490eb7..afeb4cf9fa470 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -77,7 +77,7 @@
 #include <linux/percpu.h>
 #include <linux/sched/isolation.h>
 
-#include <asm/arm_pmuv3.h>
+#include <linux/perf/arm_pmuv3.h>
 #include <asm/cpu.h>
 #include <asm/cpufeature.h>
 #include <asm/cpu_ops.h>
@@ -566,6 +566,7 @@ static const struct arm64_ftr_bits ftr_id_mmfr0[] = {
 };
 
 static const struct arm64_ftr_bits ftr_id_aa64dfr0[] = {
+	ARM64_FTR_BITS(FTR_HIDDEN, FTR_NONSTRICT, FTR_LOWER_SAFE, ID_AA64DFR0_EL1_HPMN0_SHIFT, 4, 0),
 	S_ARM64_FTR_BITS(FTR_HIDDEN, FTR_STRICT, FTR_LOWER_SAFE, ID_AA64DFR0_EL1_DoubleLock_SHIFT, 4, 0),
 	ARM64_FTR_BITS(FTR_HIDDEN, FTR_NONSTRICT, FTR_LOWER_SAFE, ID_AA64DFR0_EL1_PMSVer_SHIFT, 4, 0),
 	ARM64_FTR_BITS(FTR_HIDDEN, FTR_STRICT, FTR_LOWER_SAFE, ID_AA64DFR0_EL1_CTX_CMPs_SHIFT, 4, 0),
@@ -730,6 +731,7 @@ static const struct arm64_ftr_bits ftr_id_dfr0[] = {
 };
 
 static const struct arm64_ftr_bits ftr_id_dfr1[] = {
+	ARM64_FTR_BITS(FTR_HIDDEN, FTR_NONSTRICT, FTR_LOWER_SAFE, ID_DFR1_EL1_HPMN0_SHIFT, 4, 0),
 	S_ARM64_FTR_BITS(FTR_HIDDEN, FTR_STRICT, FTR_LOWER_SAFE, ID_DFR1_EL1_MTPMU_SHIFT, 4, 0),
 	ARM64_FTR_END,
 };
@@ -2872,6 +2874,13 @@ static const struct arm64_cpu_capabilities arm64_features[] = {
 		.matches = has_cpuid_feature,
 		ARM64_CPUID_FIELDS(ID_AA64MMFR0_EL1, FGT, FGT2)
 	},
+	{
+		.desc = "HPMN0",
+		.type = ARM64_CPUCAP_SYSTEM_FEATURE,
+		.capability = ARM64_HAS_HPMN0,
+		.matches = has_cpuid_feature,
+		ARM64_CPUID_FIELDS(ID_AA64DFR0_EL1, HPMN0, IMP)
+	},
 #ifdef CONFIG_ARM64_SME
 	{
 		.desc = "Scalable Matrix Extension",
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5555e17a77107..1c67f0e2bc7a7 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2218,6 +2218,8 @@ static u64 sanitise_id_aa64dfr0_el1(const struct kvm_vcpu *vcpu, u64 val)
 	if (kvm_vcpu_has_pmu(vcpu))
 		val |= SYS_FIELD_PREP(ID_AA64DFR0_EL1, PMUVer,
 				      kvm_arm_pmu_get_pmuver_limit());
+	else
+		val &= ~ID_AA64DFR0_EL1_HPMN0_MASK;
 
 	/* Hide SPE from guests */
 	val &= ~ID_AA64DFR0_EL1_PMSVer_MASK;
@@ -3434,7 +3436,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 		    ID_AA64DFR0_EL1_DoubleLock_MASK |
 		    ID_AA64DFR0_EL1_WRPs_MASK |
 		    ID_AA64DFR0_EL1_PMUVer_MASK |
-		    ID_AA64DFR0_EL1_DebugVer_MASK),
+		    ID_AA64DFR0_EL1_DebugVer_MASK |
+		    ID_AA64DFR0_EL1_HPMN0_MASK),
 	ID_SANITISED(ID_AA64DFR1_EL1),
 	ID_UNALLOCATED(5,2),
 	ID_UNALLOCATED(5,3),
diff --git a/arch/arm64/tools/cpucaps b/arch/arm64/tools/cpucaps
index a0a0ee33fd097..71a94e7166aac 100644
--- a/arch/arm64/tools/cpucaps
+++ b/arch/arm64/tools/cpucaps
@@ -43,6 +43,7 @@ HAS_GIC_PRIO_MASKING
 HAS_GIC_PRIO_RELAXED_SYNC
 HAS_ICH_HCR_EL2_TDIR
 HAS_HCR_NV1
+HAS_HPMN0
 HAS_HCX
 HAS_LDAPR
 HAS_LPA2
diff --git a/arch/arm64/tools/sysreg b/arch/arm64/tools/sysreg
index 28d319e63d8f1..13647b1fc751e 100644
--- a/arch/arm64/tools/sysreg
+++ b/arch/arm64/tools/sysreg
@@ -1726,9 +1726,9 @@ EndEnum
 EndSysreg
 
 Sysreg	ID_AA64DFR0_EL1	3	0	0	5	0
-Enum	63:60	HPMN0
-	0b0000	UNPREDICTABLE
-	0b0001	DEF
+UnsignedEnum	63:60	HPMN0
+	0b0000	NI
+	0b0001	IMP
 EndEnum
 UnsignedEnum	59:56	ExtTrcBuff
 	0b0000	NI
-- 
2.56.1.987.g2ec0ab4260-goog

