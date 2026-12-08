Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719590;
	b=TLwx8668p1VKnp2wqSj3fHevLPAHNtY1rw4T4Wg9iiJ1hvF8DD3ZZDUFNTISO/dlvYjg
	 50enCE9099mkhsRrmFoylado5s6+EOxuqU2Uime/p0OJb9FSZjndnJ83e0px2y2gRENZB
	 II3Z/8fK3Yl6KPkqx8AgaQjx4yZl004fJU9e94Rs/a2yEldjb7NXchD6Ve+IWc63LGYTI
	 8BzenybC08JCVcnQxH0atwNcCzflY7xV/2w/tWRPRev5keEkBvvD9UcYzQUaTj+MAZnn5
	 lztiRf4SL6zCU1wnzkdeWS7dLZ5qHZLhbdcLCBCOUneq+w7/87tUN7r6+N5wU2vFk1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719590;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rNbhdcte/JCiiyBEDqhLV3Gf6bV/SJ4v+4DBFZGThIw=;
	b=bnmYD/CJMtVJn51+3fi3ZjOjw0rDO5+RRvNyGalPmthzfYalhoWIsK6wmE1hzLo2r2yM
	 4cCpXg8Jj/qAadUB8tWOm2dD1bHDO2MDtxwdO8OUwJekSXCYr+6Uunyw6YOgZLeqYQT3K
	 Q9h2yevKZAW60YFiq92eoajzInxXkZgy9Pz/OUuppzVaY/naiYYef+ajofkDHMjzpaFXF
	 mhpV4lYJ0xZFUPBmItAuc+ZsDPyTPFzw5NeNyEB2yqv8HYp0YxRMm05ytqGzXNHtfwK4p
	 DHhB6Lgy31PAB0rhZfUEhDQxL4+iJwgkcBCu2c2xUDxGCAFLfzf7n7tpuHPIe/bLumQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HX2EnAwB;
	arc=none smtp.remote-ip=95.215.58.57
Received: from mta1.migadu.com (out-57.mta1.migadu.com [95.215.58.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33896606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33896606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HX2EnAwB
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AhEtIza8Skn4WJ478mJ9fvG8ZUDwJQQGRCBZM/4LFik=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796719588; v=1; x=1797324388;
 b=HX2EnAwBEkPATukHHZWBBbYL+V9wEXhoWAU2QN8V84f+p6SQ8r+SkUJ9TmjR2t/krScA7qI3
 NFgpjNEaRLDjL8e4vfnC3GL4Ra70boe6xnfLWqET6k5lTRyz3maG1XFHfj/qhURb4kmNeZokh3D
 v0fVlPIhn+gyd9jbTK/h16us=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b8834026b1d4f9d9;
	Tue, 08 Dec 2026 08:46:28 +0000
X-Mizu-Trace-ID: b8834026b1d4f9d9
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Fuad Tabba <tabba@google.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/4] KVM: arm64: Remove AArch32 from the host's view of protected VMs
Date: Tue,  8 Dec 2026 08:46:16 +0000
Message-ID: <20261208084618.2006915-3-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208084618.2006915-1-fuad.tabba@linux.dev>
References: <20261208084618.2006915-1-fuad.tabba@linux.dev>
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

pKVM doesn't support AArch32 in protected guests, and EL2 computes the
ID registers that a protected guest reads. The host's copy of the VM's
ID_AA64PFR0_EL1 still advertises AArch32 at every exception level
where the CPU has it. The VMM reads that copy, and the host reads the
VM's features from it, so the host treats AArch32 as allowed for the
VM.

For a protected VM, limit the EL0 to EL3 fields of the host's copy to
AArch64 only. A write of AArch32 to those fields from userspace now
fails with -EINVAL.

Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/sys_regs.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index c7d91138a6d49..c0dcc91f98239 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2162,6 +2162,17 @@ static u64 sanitise_id_aa64pfr0_el1(const struct kvm_vcpu *vcpu, u64 val)
 
 	val &= ~ID_AA64PFR0_EL1_RME_MASK;
 
+	/*
+	 * EL2 runs a protected guest in AArch64 only, and the host reads
+	 * this register to check if a VM has AArch32.
+	 */
+	if (vcpu_is_protected(vcpu)) {
+		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL0, IMP);
+		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL1, IMP);
+		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL2, IMP);
+		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL3, IMP);
+	}
+
 	return val;
 }
 
-- 
2.47.3

