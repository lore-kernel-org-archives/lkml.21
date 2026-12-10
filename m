Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906383;
	b=UYiaojic/fkDpi6zWrNukISVFZo3UU2PASUXiYpVt/O1NZNEg4+6qB7mmZYfKbqf6IE/
	 dVvvFHKBANGBoCpL5skOHycMO+MVGgzqkB7H8ouwJZlwf1ULKLciq67OyzCHgnmVeFx1+
	 Qvdy0Ea6MJDi+oznn/f5TWqaBCdzhEh+uCoWq/ZANn1X9i47mf8cmQotTSgV4k8JkWTgW
	 HqBoWL9yiHBCBs2e/DEwGV/52iDeshkwPuXtlSEgCUJwjG3w1djRWf4h1Gccu6gAV3FO1
	 cOjinMZOa5lRCJFyxcp1a3lwOynI1tz70kvvZuUWS5vRb9dsEPHMXRxNGdbWhwwfOBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906383;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=06cinAW18fsP/HGpUARvjF5GO1CNEV3t1vTS+6M4Fck=;
	b=IHwqLWa4DChqxl1varj73zSbeOKHEZivLSf/4xKS6MesvrGVlZkIpXosml8mjs3CFeE/
	 SMdiI1GtQC9nFgSPJHTz0OwpSWNe5fDGp4VQG5B7hpmfrG48l5yFpOjiof0bQ4hGkRSL2
	 FLMqTi0N3JADPMwfNAmFes8/ZlHtIXpsY0ufQL+aISppMtJZHbzBSAFT6sVGyr36yLPLv
	 4K5j6p1Qvb1LG55hvAq2+LQ2+ZTu2UJJbkL1psOptCvIzcinbt20zr4KAR0VgwjAhRB/n
	 Rrxk2UIluRnVKKz8lZy1jQr8CMx4vOOAfsKxGgDKd9s06m29kUF9KDrmGmE0PsUk5Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TstZqht1;
	arc=none smtp.remote-ip=95.215.58.167
Received: from mta1.migadu.com (out-167.mta1.migadu.com [95.215.58.167])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6184F606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6184F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TstZqht1
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZVeEUZH4poqjEx/cbPHIC3Zpn1Rgw+/rcyu2O0LxGWg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796906379; v=1; x=1797511179;
 b=TstZqht1M2tWfwK2yIBn5xszYuplGGyD0sxyWt3eXbEJmOOBAGx1kOL2X9zzQ9ZOwv/GMtjF
 o3HiBklzSOCu0CN/pzfjsf/Yd54Q83C5K42cXeS66VTQHS4hZnFHHA8CCYhtTn/A5NWsWbjwp9I
 O1hjRpLzQ/Lxn/J4VzqfKwN4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9d90dd6380c0dd63;
	Thu, 10 Dec 2026 12:39:39 +0000
X-Mizu-Trace-ID: 9d90dd6380c0dd63
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Jia He <justin.he@arm.com>
Cc: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	nd@arm.com,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dan Carpenter <dan@pereq.eu>,
	Yao Yuan <yaoyuan@linux.alibaba.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH v4 1/3] KVM: arm64: Initialise vCPU state before vcpu_load() in KVM_SET_VCPU_EVENTS
Date: Thu, 10 Dec 2026 12:39:34 +0000
Message-ID: <20261210123934.3405409-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207142851.3709151-2-justin.he@arm.com>
References: <20261207142851.3709151-1-justin.he@arm.com> <20261207142851.3709151-2-justin.he@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jia,

On Mon, 07 Dec 2026 14:28:49 +0000, Jia He <justin.he@arm.com> wrote:
[...]
> In __kvm_arm_vcpu_set_events(), return 0 early when no exception is
> pending, validate the input before running the one-time init, and only
> run kvm_vcpu_first_run_init() and vcpu_load()/vcpu_put() for NV vCPUs.
> Non-NV event injection does not switch EL1/EL2 contexts or need loaded
> hardware state; for protected VMs, running kvm_vcpu_first_run_init()
> early would call pkvm_create_hyp_vcpu() and make pkvm_filter_vcpu_ioctl()
> reject subsequent KVM_SET_ONE_REG/KVM_GET_ONE_REG/KVM_ARM_VCPU_INIT
> calls with -EPERM.

For a non-NV vCPU an SError is only made pending, but an SEA is
committed immediately, so it depends on the init and on the load/put
too. Without the init, HCR_EL2.RW hasn't been cleared yet for a 32-bit
EL1 vCPU before its first run, and the abort is dropped. Without the
load/put, a KVM_GUESTDBG_SINGLESTEP step exception is taken one
instruction late, since kvm_vcpu_put_debug() is when the step's
completion at the abort's entry is recorded (HOST_SS_ACTIVE_PENDING).

Could you run both for an SEA as well, and update the api.rst text and
the comment above the init to match? e.g.

diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index 693e29b51bc14..f16bf17124e7a 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -790,7 +790,7 @@ int __kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 	bool has_esr = events->exception.serror_has_esr;
 	bool ext_dabt_pending = events->exception.ext_dabt_pending;
 	u64 esr = events->exception.serror_esr;
-	bool need_load = vcpu_has_nv(vcpu);
+	bool need_load = vcpu_has_nv(vcpu) || ext_dabt_pending;
 	int ret = 0;
 
 	if (!ext_dabt_pending && !serror_pending)

Tested on QEMU with that change, running external_aborts and the
selftest from this series, and booting protected and non-protected
guests.

With that:

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
