Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610731;
	b=pUBiyipCxI/ECTvr+sVoJNgLHpqZFlVSjOJetZrBTLwVO6QgJppntlD9/BaTlztNUaDn
	 ngw2m9T0yVNEePyeedrt76w5N0QwmyiM20xJBtmpbp6vKWfKtXLXY5jliMk2g0U4hzzPE
	 tN/ulSQVj1tM+vPmjS2bUbQPjTw9RTfTHk2GNkbfwmvPrerKYJwe3EeCicI9/Sj3wwX2I
	 2DXMR3cacQLhhx4CmJTDHCofH+hTifaGbl6nzb1XqroxLyHwVdNWeQ0XpoS8hgXlT3u0m
	 CT/VcKdWXlglllFy7nw4adMwTWF0hlg2gTNJJ2ljxd6HmF2VbcxugNmaLsxJn2JojyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610731;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=K1bZQGFgcWt50l/IxzFgXPbNNVP0Rk4EESb3aTKLfJM=;
	b=nvjrg7SbjXY09B1R3odma9+8h/qCQyYsd/tiR3Hzjgs/1ILDOdYOFaqB7886yX/W8igm
	 vQhvdkpNm9PB2Q1H4xM1q6/Iwsc75Y2SpqYJLwROy6/rJC99OMTGnUYbJJTQDPg3mGdKU
	 HW/KFZlw/DIMMVnE770WfPXcyvhwtEFQFOIcyFYWDcc6Ax8zYYC5uHE91u975eN/+AVes
	 SZ88bMtsLpUSvdA2IHtC2LPYcB9q7Md6hLkQtEj10fEAxlIA49y4npAowY2mg8WJbuLVv
	 h4ba5RDrcGDWseNlnDyv29SYydz2Wl0zbisF0qvAaN/NqkCuiW2o0d6CwBL9VE11RLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ckwx8XUH;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04F72606A681
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04F72606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ckwx8XUH
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8B8F71476;
	Fri, 18 Dec 2026 08:18:47 -0800 (PST)
Received: from gentoo-vm (kajpuc01-mac-mini.manchester.arm.com [10.33.9.44])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 4B7553F86F;
	Fri, 18 Dec 2026 08:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797610730; bh=28DWTHZhJXktyPrvkyOzdc+jCl5th1gCw0Dr67g5fHk=;
	h=From:To:Cc:Subject:Date:From;
	b=ckwx8XUHEovBjtXNwL4BdDhbeH4nfHCYE9tOiwGSiNoMEW3LiFeNQs9pDS2aeMk3r
	 qXxhWkGv8RGNB9pTSl3V6cOUBqZz8mq0x1UoNQiWViRVjTxxwjnfqxbAp9rFIrKKnW
	 Mrf76bnl4XDrlDlSwNKrfXqaF4Foz2oPsiyr7JAU=
From: Kajetan Puchalski <kajetan.puchalski@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Kajetan Puchalski <kajetan.puchalski@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] KVM: arm64: nv: Sanitize CPTR_EL2
Date: Fri, 18 Dec 2026 16:16:20 +0000
Message-ID: <20261218161620.1059050-2-kajetan.puchalski@arm.com>
X-Mailer: git-send-email 2.56.1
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

Accesses to CPTR_EL2 are not RES0/RES1 sanitised, meaning that e.g. a
guest writing to a field which should be RES0 due to a particular
feature not being exposed by the host can observe the write taking
effect as if the feature was exposed. Specifically, on a system with
FEAT_AMUv1 implemented on the host but not exposed by KVM, the guest can
still use CPTR_EL2.TAM and receive vEL2 traps of AMU register accesses
instead of receiving injected undefined register exceptions.

Move CPTR_EL2 to sanitised regs, apply the correct RES0 and RES1 masks
depending on the VHE layout, and apply the masks in the
vcpu_[read|write]_sys_reg fast path to ensure correct guest behaviour.

Fixes: e19d533126ac ("KVM: arm64: nv: Add trap description for CPTR_EL2")
Signed-off-by: Kajetan Puchalski <kajetan.puchalski@arm.com>
---

Since v1: https://lore.kernel.org/kvmarm/20261217164615.1019886-2-kajetan.puchalski@arm.com/

* Reworked RES mask construction to use the proper FEAT_MAP machinery
* Included applying the mask in vcpu_read_sys_reg

---
 arch/arm64/include/asm/kvm_arm.h  |  1 +
 arch/arm64/include/asm/kvm_host.h |  2 +-
 arch/arm64/kvm/config.c           | 35 +++++++++++++++++++++++++++++++
 arch/arm64/kvm/nested.c           |  4 ++++
 arch/arm64/kvm/sys_regs.c         |  4 +++-
 5 files changed, 44 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_arm.h b/arch/arm64/include/asm/kvm_arm.h
index ba0062849be9..6eea4da2ccd5 100644
--- a/arch/arm64/include/asm/kvm_arm.h
+++ b/arch/arm64/include/asm/kvm_arm.h
@@ -218,6 +218,7 @@
 				 GENMASK(19, 14) |	\
 				 BIT(11))
 
+#define CPTR_VHE_EL2_RES1	0
 #define CPTR_VHE_EL2_RES0	(GENMASK(63, 32) |	\
 				 GENMASK(27, 26) |	\
 				 GENMASK(23, 22) |	\
diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 97332ffcb130..9e403a65246f 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -596,7 +596,6 @@ enum vcpu_sysreg {
 
 	/* EL2 registers */
 	ACTLR_EL2,	/* Auxiliary Control Register (EL2) */
-	CPTR_EL2,	/* Architectural Feature Trap Register (EL2) */
 	HACR_EL2,	/* Hypervisor Auxiliary Control Register */
 	TTBR0_EL2,	/* Translation Table Base Register 0 (EL2) */
 	TTBR1_EL2,	/* Translation Table Base Register 1 (EL2) */
@@ -624,6 +623,7 @@ enum vcpu_sysreg {
 
 	/* Anything from this can be RES0/RES1 sanitised */
 	MARKER(__SANITISED_REG_START__),
+	CPTR_EL2,	/* Architectural Feature Trap Register (EL2) */
 	SCTLR_EL2,	/* System Control Register (EL2) */
 	TCR2_EL2,	/* Extended Translation Control Register (EL2) */
 	SCTLR2_EL2,	/* System Control Register 2 (EL2) */
diff --git a/arch/arm64/kvm/config.c b/arch/arm64/kvm/config.c
index adaf26ab93b8..f7a07119e481 100644
--- a/arch/arm64/kvm/config.c
+++ b/arch/arm64/kvm/config.c
@@ -1295,6 +1295,33 @@ static const struct reg_bits_to_feat_map mdcr_el2_feat_map[] = {
 static const DECLARE_FEAT_MAP(mdcr_el2_desc, MDCR_EL2,
 			      mdcr_el2_feat_map, FEAT_AA64EL2);
 
+static const struct reg_bits_to_feat_map vhe_cptr_el2_feat_map[] = {
+	NEEDS_FEAT(CPTR_EL2_TCPAC | CPACR_EL1_FPEN, FEAT_AA64EL2),
+	NEEDS_FEAT(CPTR_EL2_TAM, FEAT_AMUv1),
+	NEEDS_FEAT(CPACR_EL1_E0POE, FEAT_S1POE),
+	NEEDS_FEAT(CPACR_EL1_TTA, FEAT_TRC_SR),
+	NEEDS_FEAT(CPACR_EL1_SMEN, FEAT_SME),
+	NEEDS_FEAT(CPACR_EL1_ZEN, FEAT_SVE),
+	FORCE_RES0(CPTR_VHE_EL2_RES0),
+	FORCE_RES1(CPTR_VHE_EL2_RES1),
+};
+
+static const DECLARE_FEAT_MAP(vhe_cptr_el2_desc, CPTR_VHE_EL2,
+			      vhe_cptr_el2_feat_map, FEAT_AA64EL2);
+
+static const struct reg_bits_to_feat_map cptr_el2_feat_map[] = {
+	NEEDS_FEAT(CPTR_EL2_TCPAC | CPTR_EL2_TFP, FEAT_AA64EL2),
+	NEEDS_FEAT(CPTR_EL2_TAM, FEAT_AMUv1),
+	NEEDS_FEAT(CPTR_EL2_TTA, FEAT_TRC_SR),
+	NEEDS_FEAT_FLAG(CPTR_EL2_TSM, AS_RES1, FEAT_SME),
+	NEEDS_FEAT_FLAG(CPTR_EL2_TZ, AS_RES1, FEAT_SVE),
+	FORCE_RES0(CPTR_NVHE_EL2_RES0),
+	FORCE_RES1(CPTR_NVHE_EL2_RES1),
+};
+
+static const DECLARE_FEAT_MAP(cptr_el2_desc, CPTR_NVHE_EL2,
+			      cptr_el2_feat_map, FEAT_AA64EL2);
+
 static const struct reg_bits_to_feat_map vtcr_el2_feat_map[] = {
 	NEEDS_FEAT(VTCR_EL2_HDBSS, FEAT_HDBSS),
 	NEEDS_FEAT(VTCR_EL2_HAFT, FEAT_HAFT),
@@ -1446,6 +1473,8 @@ void __init check_feature_map(void)
 	check_reg_desc(&sctlr_el1_desc);
 	check_reg_desc(&sctlr_el2_desc);
 	check_reg_desc(&mdcr_el2_desc);
+	check_reg_desc(&vhe_cptr_el2_desc);
+	check_reg_desc(&cptr_el2_desc);
 	check_reg_desc(&vtcr_el2_desc);
 	check_reg_desc(&ich_hfgrtr_desc);
 	check_reg_desc(&ich_hfgwtr_desc);
@@ -1713,6 +1742,12 @@ struct resx get_reg_fixed_bits(struct kvm *kvm, enum vcpu_sysreg reg)
 	case ICH_HFGITR_EL2:
 		resx = compute_reg_resx_bits(kvm, &ich_hfgitr_desc, 0, 0);
 		break;
+	case CPTR_EL2:
+		if (kvm_has_feat(kvm, FEAT_E2H0))
+			resx = compute_reg_resx_bits(kvm, &cptr_el2_desc, 0, 0);
+		else
+			resx = compute_reg_resx_bits(kvm, &vhe_cptr_el2_desc, 0, 0);
+		break;
 	default:
 		WARN_ON_ONCE(1);
 		resx = (typeof(resx)){};
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 4d83281a7a28..12c8b81e3f58 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -2112,6 +2112,10 @@ int kvm_init_nv_sysregs(struct kvm_vcpu *vcpu)
 	resx = get_reg_fixed_bits(kvm, MDCR_EL2);
 	set_sysreg_masks(kvm, MDCR_EL2, resx);
 
+	/* CPTR_EL2 */
+	resx = get_reg_fixed_bits(kvm, CPTR_EL2);
+	set_sysreg_masks(kvm, CPTR_EL2, resx);
+
 	/* CNTHCTL_EL2 */
 	resx.res0 = GENMASK(63, 20);
 	resx.res1 = 0;
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index c7d91138a6d4..93cddbd8166f 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -345,7 +345,8 @@ u64 vcpu_read_sys_reg(const struct kvm_vcpu *vcpu, enum vcpu_sysreg reg)
 			return val;
 		case CPTR_EL2:
 			if (cpus_have_final_cap(ARM64_HAS_NV2P1))
-				return read_sysreg_el1(SYS_CPACR);
+				return kvm_vcpu_apply_reg_masks(
+					vcpu, reg, read_sysreg_el1(SYS_CPACR));
 			else
 				return __vcpu_sys_reg(vcpu, reg);
 		default:
@@ -394,6 +395,7 @@ void vcpu_write_sys_reg(struct kvm_vcpu *vcpu, u64 val, enum vcpu_sysreg reg)
 			write_sysreg_el1(val, SYS_CNTKCTL);
 			break;
 		case CPTR_EL2:
+			val = kvm_vcpu_apply_reg_masks(vcpu, CPTR_EL2, val);
 			write_sysreg_el1(val, SYS_CPACR);
 			break;
 		default:
-- 
2.56.1

