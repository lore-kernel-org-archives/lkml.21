Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432855;
	b=A8Mo6xhzsd1CVi1To/APBKpbvfFCE7fUFqlArfYuOIAWifY5oOkFtOW+orGbvCv3moQz
	 P6DjdCSgJfTSPzIj69hphhat50MPHU5vjPjDTllPaGxVUPICV16gccfumvgqEZuwDiObh
	 813nzYWjrBXDsF4IknlkctW+phFF1tx+r1wnm3+LgmAwZOPOGY+Ud8muUh496f65qiBrd
	 msHGbli5YwYnyaARk8xa+7dKhIQd1uEhmsPf/ObuceuSmEGxDQHcu3LsyQxFTDz4NSHx8
	 v7tr865T5KXJwIcGEwzIRzbKut+N2pLERjSFqv4lHDKagC1KKdvII4gfcx6Iwq3S1lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qu6XGTnS/+67qN2vvSCQJ0/i7GV5MfhecUpwVb/xhd4=;
	b=4F26Iri44hXpdiAI0KFQbr4hCDiczBKczRT+mMCW0JzvyThQjxrvoWblZbSbYkk76g5x
	 OTZ3GQrDGH/HV1Y0jlIfgcHwwyHD/P4e/yF/4OaAsTsHjkfnE7+siFzYMw5+C8/7kRFF2
	 pke3RqSlJ/ipR4RQaGPPSRQ7+RWxuCqzRwk39Fm1Eaebt7dnPm5mkhIfd1n81F5SoUTSE
	 AiWZWez5dDMDSc4wQ+Ba1U2/OQXLq6UMGpCyGy+k50xEP8cXLexXA7CVQ4W445+Nq3MXJ
	 aSEH6Fwtd3jjLprf+XDBz+v7xPSgapCilgf7LY4w1qsuObLU3vM2/LFAAaHCqWzQLMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=F9whaVVB;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8437D606A33E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8437D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=F9whaVVB
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-930c0f9c1b1so223041485a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797432853; x=1798037653; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qu6XGTnS/+67qN2vvSCQJ0/i7GV5MfhecUpwVb/xhd4=;
        b=F9whaVVBalR+ccd6FPoGQ2Ovt7883Ke2+Bx8c7tka0Hw+6QGP9sbncZt7uhqqmrg08
         JraJkDO8xfhaHvhqRi65mJW4l6xNAkpwn978ljtVWRcB7LyZQ8N2Uc+bNwFdbBbq6rb2
         SImFrQ2mPq8gjJmCGKjuRthIhL3g95XRRs/g2FiA0aDCC2rsPg6rYWDy/eSS9MxZG1Cs
         1PtBVwddRmEOJD27e4Ln+KnFwSiPISqIhZDy+TnczwUi/4L2+gN+jMcxtpyPsWFUGixX
         XGrAZDRrbQZs/YRY17sDwkJ8Qqdo+JZG8K2jEUj8JUpzVgi61/f3MdrXSh0ZUyXE5UDV
         WoLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432853; x=1798037653;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qu6XGTnS/+67qN2vvSCQJ0/i7GV5MfhecUpwVb/xhd4=;
        b=vMQjATpGsI50SHrj05taQlhpBb0+NjKHxIk54emrtfoMKVbtUWe4TW3gBxxifvukWw
         /95NneBrX0cwxvT9bhYkXCpHU5qyfhlGH5br4RQR7yrcm//y6HK5zphkAZ4dmERhvTaT
         qLvZz9XGbQThsJR7tAz0YNwEvJ4uGCX6qTnNRnhaK1pvheHtoFF2ropJ8lg550/W3Zh6
         /mThuTNNW11tHDgO4gW5WZwcvVIFW9BPT4tSkUwDblfgMvU1wFir0IanZciVzrGLEOmK
         sq3EmdGZyXH3vnltNiLjdUPe7IQn8idY3pPo9i6TbvWcyOwKGKL82n7c79d0IbM9wGOY
         pLhQ==
X-Forwarded-Encrypted: i=1; AL+hErFcYD1n0lYSU0GPTQkf30GQg055Ue6qxoMRa2VJBtkOMWFNVb6xwJnu0CquyaHaBTK5JtBjQxAOmh7QAIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0ZH1eyG1oIvkFF+Y7YpDLa1PPdWOUIHvPsi34rFjKGVgcM62O
	QVYEnj2KNqsNwlpb3UhEvufL/43VjkGxrRMbTM533EMYoOrSLfDkKONb9yKvYnmua80=
X-Gm-Gg: AZFdTZexYoAJTC/B3254JsQuTpqWB082uId86LWwJyi5m65bHO21c5mHPTiJezWui22
	TuA0hGP8Hh5T6TU8zVp8WkLLMvmP8WF0qxLJUWMpqiqfLnsuW2wP+dJuQfAQn28fllPxNgdVRha
	3JKQ1Dhe5ToB4Ir8+TpppxoaHwhsyd0CRjfQBnnEbx0h2A+ikAWhdh+fWcmn/F/5L08SrL/Q7oY
	+fCuuVfAC/2Q7TNhHKpi86Xcz2j7Vn5uKyFImKaEqgGT7TjiTHN0pI+eDQPVCqoOCY2iN2Y42pX
	ZDO0tcTvAMpT4FZF29uUy6k1OfoH0qpZTs0gtf7ST0qDyDcGN3U+41SQWNWfF79iExYZ2gL5MVJ
	9od1IGpRopDjGelnkg5nxxCHkQXyZUhr9E8v31NKIOWW0ypSdkTtguoR/W4tpuRjJTH6utnWzL+
	Z/ewQ2OfQP08P4Xm97xI3bGDuXFjYgV6qQuaZUnpu67bJDLbWW0Axd1+GHQw/n+CdJgTMsosk6+
	JVIg8digJTRZq1KrDSin0Uy60TEsvED/yvfywpWvewhJZhA+UZiyfzXWWNxsF8rH9ugm+wiGqwf
	my2SChcLOWyw8l31NRAjX0v7aMiIxdEltu43ShinKQ==
X-Received: by 2002:a05:620a:6696:b0:949:7502:69c with SMTP id af79cd13be357-94d49b0ea49mr349058785a.73.1797432853167;
        Wed, 16 Dec 2026 06:54:13 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm146632485a.39.2026.12.16.06.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:54:12 -0800 (PST)
Date: Wed, 16 Dec 2026 17:54:08 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH v3] KVM: arm64: Only emulate an SError's entry for vCPUs
 with NV
Message-ID: <ayKmECqbs-TNEc2M@stanley.mountain>
References: <20261007080833.371899-1-fuad.tabba@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261007080833.371899-1-fuad.tabba@linux.dev>

On Wed, Oct 07, 2026 at 09:08:33AM +0100, Fuad Tabba wrote:
> kvm_inject_serror_esr() emulates an SError's exception entry when the
> host's copy of PSTATE says SErrors are unmasked, although only NV needs
> this, for a nested context whose guest hypervisor owns the vSError. A
> protected vCPU's PSTATE lives at EL2, and the VMM can unmask SErrors in
> the host's copy before the first run, so KVM emulates the entry on that
> copy and the guest never takes the SError.
> 
> Emulate the entry only for a vCPU with NV, which protected VMs don't
> support, and otherwise pend the SError through HCR_EL2.VSE, as KVM did
> before commit ce66109cec867 ("KVM: arm64: nv: Take "masked" aborts to
> EL2 when HCRX_EL2.TMEA is set").
> 
> Fixes: 872383bd12e11 ("KVM: arm64: Add per-EC entry/exit state marshalling for protected guests")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/20261001142109.794CA1F000FF@smtp.kernel.org/
> Suggested-by: Oliver Upton <oupton@kernel.org>
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
> v3:
>  - Gate the emulated entry in kvm_inject_serror_esr() on vcpu_has_nv(),
>    instead of masking SErrors in the host copy at first run (Oliver).
> 
> v2:
>  - Set PSTATE.A and clear SCTLR2_EL1.NMEA in the host copy when the hyp
>    vCPU is created, instead of testing vcpu_is_protected() in
>    kvm_inject_serror_esr() (Marc).
> 
> Applies on kvmarm/next. A follow-up to "KVM: arm64: Confine protected VM
> vCPU state to EL2" [1], from Sashiko's review of its v4 patch 12.
> 
> v2: https://lore.kernel.org/r/20261006092826.2201763-1-fuad.tabba@linux.dev/
> v1: https://lore.kernel.org/r/20261005050352.836980-1-fuad.tabba@linux.dev/
> [1] https://lore.kernel.org/all/20261001135711.1640520-1-fuad.tabba@linux.dev/
> 
>  arch/arm64/kvm/inject_fault.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
> index d6c4fc16f8795..96bf926ca520e 100644
> --- a/arch/arm64/kvm/inject_fault.c
> +++ b/arch/arm64/kvm/inject_fault.c
> @@ -371,15 +371,15 @@ int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
>  	}
>  
>  	/*
> -	 * Emulate the exception entry if SErrors are unmasked. This is useful if
> -	 * the vCPU is in a nested context w/ vSErrors enabled then we've already
> -	 * delegated he hardware vSError context (i.e. HCR_EL2.VSE, VSESR_EL2,
> -	 * VDISR_EL2) to the guest hypervisor.
> +	 * With NV, emulate the exception entry if SErrors are unmasked: in a
> +	 * nested context with vSErrors enabled, the hardware vSError context
> +	 * (i.e. HCR_EL2.VSE, VSESR_EL2, VDISR_EL2) is delegated to the guest
> +	 * hypervisor. Otherwise, HCR_EL2.VSE delivers it once it is unmasked.
>  	 *
>  	 * As we're emulating the SError injection we need to explicitly populate
>  	 * ESR_ELx.EC because hardware will not do it on our behalf.
>  	 */
> -	if (!serror_is_masked(vcpu)) {
> +	if (vcpu_has_nv(vcpu) && !serror_is_masked(vcpu)) {
>  		pend_serror_exception(vcpu);
>  		esr |= FIELD_PREP(ESR_ELx_EC_MASK, ESR_ELx_EC_SERROR) | ESR_ELx_IL;
>  		vcpu_write_sys_reg(vcpu, esr, exception_esr_elx(vcpu));

This change got flagged...

  For a VM without nested virtualization, with PSTATE.A set and
  SCTLR2_EL1.NMEA set, serror_is_masked() is false. That used to
  emulate the SError's entry; since 3bd107ed6b23 ("KVM: arm64: Only
  emulate an SError's entry for vCPUs with NV") it goes through
  HCR_EL2.VSE, and a virtual SError is masked by PSTATE.A alone.
  So the guest doesn't take a non-maskable SError until it clears A.

  Note: I can't test this on QEMU because it doesn't support
  FEAT_DoubleFault2.

  Proposed fix below:

regards,
dan carpenter

diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
--- a/arch/arm64/kvm/inject_fault.c
+++ b/arch/arm64/kvm/inject_fault.c
@@ -373,13 +373,16 @@ int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
 	/*
 	 * With NV, emulate the exception entry if SErrors are unmasked: in a
 	 * nested context with vSErrors enabled, the hardware vSError context
 	 * (i.e. HCR_EL2.VSE, VSESR_EL2, VDISR_EL2) is delegated to the guest
-	 * hypervisor. Otherwise, HCR_EL2.VSE delivers it once it is unmasked.
+	 * hypervisor.  Also emulate it when PSTATE.A is set and SCTLR2_EL1.NMEA
+	 * makes the SError non-maskable: a virtual SError is masked by PSTATE.A
+	 * alone.  Otherwise, HCR_EL2.VSE delivers it once it is unmasked.
 	 *
 	 * As we're emulating the SError injection we need to explicitly populate
 	 * ESR_ELx.EC because hardware will not do it on our behalf.
 	 */
-	if (vcpu_has_nv(vcpu) && !serror_is_masked(vcpu)) {
+	if (!serror_is_masked(vcpu) &&
+	    (vcpu_has_nv(vcpu) || (*vcpu_cpsr(vcpu) & PSR_A_BIT))) {
 		pend_serror_exception(vcpu);
 		esr |= FIELD_PREP(ESR_ELx_EC_MASK, ESR_ELx_EC_SERROR) | ESR_ELx_IL;
 		vcpu_write_sys_reg(vcpu, esr, exception_esr_elx(vcpu));
