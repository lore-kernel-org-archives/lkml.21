Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719591;
	b=Ei8F3zxstduGrfF1EsSgJ+IIJXFMO8OrilhcaWivlT6XXFOHJifqYnMDGMnaZ55dKwZA
	 NTxS2hZ86Ya9un4V34H3pmkicYaZsZUW6jozIl4WqI67GFc5IvxkJqoKc1Ki7ZmqU9DAI
	 3Bo1d5rhUF1dZ6l3yn2/QPdivX43VvzGstA47OGwu+TwDlNnMed9CDgTvI/jSado6muEU
	 7Hvvqjo6htdIaIcteUbLOiE/5LjP3cDIXTwqz8HDj5DLrTtzRZK0COWwytaF6rOR6iv0s
	 cyAiskhzL95IvORP9uxeu2ZoGaMfbXEwfA/ACT8a4sIwlwuD/HwIvGaLKSx6axbLUNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719591;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xfswpfc8GImxniwLGZzVaNTaU5kGkoB+/S9pfXvPiSg=;
	b=vP6obvxcWjQKl1YzPAsyqXr7C6xIYoXYvMQNtXuFUJgTg/m4iUExaKOTNj3bvRHxkWG4
	 3G+ONEkP3TusNapzSnXoRT9YYYXfXOGDjfoZkilWVmgcjuNHn+7H4CPO84jiZwRS+Ua36
	 /0gwkPeGNVry4DS5uss2byK6qIqQkGcIOOOTqMk/VQX0ds+Fn+3FJBsr1UOOxPwiB23/h
	 hcOVTRJ0V0nl5q8VsUrem7+4M8WyE4LidFyzVwY7PR0YLvHofrWZDOsOpBzww2o9M1h8i
	 pkXknHVNiLWSKD+IxlSbDz2kWLdrY7ze13MtR72yMqQ6/7xDgxFrbp6SPgb0S9JO3Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mSU5xody;
	arc=none smtp.remote-ip=95.215.58.63
Received: from mta1.migadu.com (out-63.mta1.migadu.com [95.215.58.63])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0256E606A336
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0256E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mSU5xody
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OY9ztjk7SczBV8lzJ558a0n4tvurDtXRtyQVZzzUq7M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796719589; v=1; x=1797324389;
 b=mSU5xodyFtQRDzK7fysNNCH6FXfj5bO6LTmrZc7sdZrcuZAA2VTKy1RFb2Tci4INs8egLFkg
 FAMZtG+YHkty/vx9ZULSu07jBImdmMUBpZfBY+UzTJMuW5crD48VqJHwHTdvr+851wysAFxjs2D
 KbDxrl0K4nqhmZWCK768pzXY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6c7b2b39b9c77f7f;
	Tue, 08 Dec 2026 08:46:29 +0000
X-Mizu-Trace-ID: 6c7b2b39b9c77f7f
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
Subject: [PATCH v2 3/4] KVM: arm64: Update the host's copy of a protected vCPU's mode on every exit
Date: Tue,  8 Dec 2026 08:46:17 +0000
Message-ID: <20261208084618.2006915-4-fuad.tabba@linux.dev>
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

The host's copy of a protected vCPU's PSTATE holds only the mode bits,
with SErrors masked, but EL2 updates it only on WFx, system register
and data abort exits, and leaves out PSR_MODE32_BIT. After any other
exit the host reads an older mode, or what the VMM wrote before the
vCPU first ran. These exits include the one that EL2 forces when it
finds the guest in AArch32, after which the host tests the mode for
AArch32.

Update the copy on every exit, and include PSR_MODE32_BIT.

Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/hyp/nvhe/hyp-main.c | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-main.c b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
index 179d7c8277b88..e082aace630cc 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
@@ -347,15 +347,7 @@ static u64 pvm_host_esr(u64 esr)
  */
 static unsigned long pvm_host_pstate(unsigned long pstate)
 {
-	return (pstate & PSR_MODE_MASK) | PSR_A_BIT;
-}
-
-static void handle_pvm_exit_wfx(struct pkvm_hyp_vcpu *hyp_vcpu)
-{
-	struct kvm_vcpu *host_vcpu = hyp_vcpu->host_vcpu;
-	struct kvm_vcpu *vcpu = &hyp_vcpu->vcpu;
-
-	*vcpu_cpsr(host_vcpu) = pvm_host_pstate(*vcpu_cpsr(vcpu));
+	return (pstate & (PSR_MODE_MASK | PSR_MODE32_BIT)) | PSR_A_BIT;
 }
 
 static void handle_pvm_exit_sys64(struct pkvm_hyp_vcpu *hyp_vcpu)
@@ -364,9 +356,6 @@ static void handle_pvm_exit_sys64(struct pkvm_hyp_vcpu *hyp_vcpu)
 	struct kvm_vcpu *vcpu = &hyp_vcpu->vcpu;
 	u64 esr = kvm_vcpu_get_esr(vcpu);
 
-	/* The mode is required for the host to emulate some sysregs */
-	*vcpu_cpsr(host_vcpu) = pvm_host_pstate(*vcpu_cpsr(vcpu));
-
 	/* r0 as transfer register between the guest and the host. */
 	if (pvm_sys64_is_write(esr)) {
 		int rt = kvm_vcpu_sys_get_rt(vcpu);
@@ -407,7 +396,6 @@ static void handle_pvm_exit_dabt(struct pkvm_hyp_vcpu *hyp_vcpu)
 		vcpu_set_reg(host_vcpu, 0, rt_val);
 	}
 
-	*vcpu_cpsr(host_vcpu) = pvm_host_pstate(*vcpu_cpsr(vcpu));
 	host_vcpu->arch.fault.far_el2 = vcpu->arch.fault.far_el2 & GENMASK(11, 0);
 	host_vcpu->arch.fault.hpfar_el2 = vcpu->arch.fault.hpfar_el2;
 	sctlr = __vcpu_sys_reg(vcpu, SCTLR_EL1) & (SCTLR_ELx_EE | SCTLR_EL1_E0E);
@@ -466,7 +454,6 @@ static const hyp_entry_exit_handler_fn entry_hyp_pvm_handlers[] = {
 
 static const hyp_entry_exit_handler_fn exit_hyp_pvm_handlers[] = {
 	[0 ... ESR_ELx_EC_MAX]		= NULL,
-	[ESR_ELx_EC_WFx]		= handle_pvm_exit_wfx,
 	[ESR_ELx_EC_SYS64]		= handle_pvm_exit_sys64,
 	[ESR_ELx_EC_IABT_LOW]		= handle_pvm_exit_iabt,
 	[ESR_ELx_EC_DABT_LOW]		= handle_pvm_exit_dabt,
@@ -773,6 +760,7 @@ static void sync_hyp_vcpu(struct pkvm_hyp_vcpu *hyp_vcpu, u32 exit_reason)
 			.esr_el2 = pvm_host_esr(hyp_vcpu->vcpu.arch.fault.esr_el2),
 			.disr_el1 = hyp_vcpu->vcpu.arch.fault.disr_el1,
 		};
+		*vcpu_cpsr(host_vcpu) = pvm_host_pstate(*vcpu_cpsr(&hyp_vcpu->vcpu));
 	} else {
 		/* Non-protected: the host gets the full fault. */
 		host_vcpu->arch.fault = hyp_vcpu->vcpu.arch.fault;
-- 
2.47.3

