Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913720;
	b=zvTygMLtA+JiKIxEwk09WuL/H5Wn8qnM6B2URzR8/721ezMhqDfRcWP/asYnnWmU51vc
	 7JN26DcjKYwV53fg5kMg7F43BK3hjMCXtr1x86MMVEtbBSXOhNnnn/K0VLVG07u1Fvgy2
	 xkgOQa1/baLhy5MgHlmYtUMBtO/oC3ewkhZgaxt8gkhLfxwdvoXbbbcyAAd1RPCGgrT+F
	 cpEvVhEVjKjRr/OvUqLUZ+TCxlWaQALVuV1qCeqDL7nxlGJRr1JEVoyFRHdZmbM9j1viA
	 vqHly40RYPyiS743Cx0iLvfQyX3J5qpZjMi7SvJc6NNUq/uC//i4zvPHLX/WTxc6J7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913720;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=C4h7pUf9LX3sfQ0LsoegjE9+pX9neZwP2J6Ux0nGQsA=;
	b=dATn06UJE2/2VlD+npcdpv/xVZ/NM0ffSePIxfG99FRHRqjSYQIIBLbWWltmaed+Sxl4
	 q3lZRLXUNq7pUecNCwBaqKhG6mFmxw4tUJqbNGDDH51R3V4WQzLg53imllYGbKSToxkEv
	 rWm4xHkIVEI+4gLRS1gjzlLWtdBnCyTQcWgLAxUxGu42V78iKmRRCE82AL/E5qwTNwkhi
	 NfUCGuD3iZBYvjPH65aExJoVMsqBV5av0PJcrsjT6SaGqOvDOww1SzOff0ftsuy/hNcK/
	 q4oNIADvYukqnrJ/q0LYxRszBBBSQdvUkyQqXxyXLGmj2nCJG1DlZiDhpE9VW93aQoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="U/5RE+wV";
	arc=none smtp.remote-ip=95.215.58.189
Received: from mta1.migadu.com (out-189.mta1.migadu.com [95.215.58.189])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04491606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04491606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U/5RE+wV
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GbDWi8JKBq5RYtueLBQUFn9b6sEoXzjcnItEnQdzoUU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796913716; v=1; x=1797518516;
 b=U/5RE+wVJZn9JEAM+VIrCLadX1Zh7ER7wnrQEZJqMMPM0fyeIBDOeNcLlOlkk31PzdAnkTri
 gGbZJy85pO5aQV8OAUB/4PMeor+p7EQd7t3ZV/y95ygR/TNJUjx1qmEAbsE1f+dkMsjLXYQUvqF
 Ovp57IOYjlX1rEsHh+OtyUIw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 35ee7b223c262e06;
	Thu, 10 Dec 2026 14:41:56 +0000
X-Mizu-Trace-ID: 35ee7b223c262e06
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Kajetan Puchalski <kajetan.puchalski@arm.com>,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH] KVM: arm64: nv: Return 1 for every stage-2 walk fault the guest causes
Date: Thu, 10 Dec 2026 14:41:52 +0000
Message-ID: <20261210144152.3588019-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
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

KVM's walk of an L1 guest's stage-2 tables returns 1 for a fault. An
invalid VTCR_EL2.SL0, an out of range T0SZ and a descriptor that KVM
can't read return -EFAULT instead. For those, KVM never retires an
AT S12E{0,1}{R,W}, so the guest executes it forever, and on an L2 abort
KVM injects a fault into L1 and then returns -EFAULT from KVM_RUN. KVM
also WARNs each time check_base_s2_limits() fails, and the T0SZ range
check leaves the syndrome at 0, an Address size fault.

Return 1 for all three and drop the WARN. Set a stage-2 level 0
Translation fault for an invalid SL0 (AArch64_S2InvalidSL(),
AArch64_S2InconsistentSL()) and for an out of range T0SZ, which KVM
doesn't clamp (AArch64_S2TxSZFaults()). A failed descriptor read keeps
its external abort syndrome, as a failed descriptor update does.

Fixes: 61e30b9eef7ff ("KVM: arm64: nv: Implement nested Stage-2 page table walk logic")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---

Notes:
    Lorenzo hit the WARN from an L1 guest and asked for its fix to be
    sent ahead of the rest of the series [1]. I've squashed it with
    the two patches that followed it, since all three fix the same
    bug. The remaining fixes from that series will follow as their own
    series.
    
    Tested on QEMU: npVM and pVM boots. With kvm-arm.mode=nested,
    AT S12E1R with an invalid VTCR_EL2.SL0 reports the fault in PAR_EL1,
    and an L2 load through a stage-2 table that KVM can't read no longer
    fails KVM_RUN.
    
    Based on Linux 7.4-rc3 (aebb727447640).
    
    [1] https://lore.kernel.org/all/axlmAlb8ILqZKDph@gremlin/

 arch/arm64/kvm/nested.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 4d83281a7a28b..5c3c9e9d19c66 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -286,13 +286,10 @@ static int walk_nested_s2_pgd(struct kvm_vcpu *vcpu, phys_addr_t ipa,
 
 	stride = wi->pgshift - 3;
 	input_size = get_ia_size(wi);
-	if (input_size > 48 || input_size < 25)
-		return -EFAULT;
-
-	ret = check_base_s2_limits(vcpu, wi, level, input_size, stride);
-	if (WARN_ON(ret)) {
+	if (input_size > 48 || input_size < 25 ||
+	    check_base_s2_limits(vcpu, wi, level, input_size, stride)) {
 		out->esr = compute_fsc(0, ESR_ELx_FSC_FAULT);
-		return ret;
+		return 1;
 	}
 
 	base_lower_bound = 3 + input_size - ((3 - level) * stride +
@@ -318,7 +315,7 @@ static int walk_nested_s2_pgd(struct kvm_vcpu *vcpu, phys_addr_t ipa,
 		ret = read_guest_s2_desc(vcpu, paddr, &desc, wi);
 		if (ret < 0) {
 			out->esr = ESR_ELx_FSC_SEA_TTW(level);
-			return ret;
+			return 1;
 		}
 
 		new_desc = desc;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

