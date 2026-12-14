Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236418;
	b=IG3YbiErHqV+tZSBALpGeDJZwc+VHbMX5MdGUCsDbF2zXIxhPTOJg/Mt7dTtBsVTQ+nm
	 SbAQzVDdjhXNvX48EU1DCX8yCXx7c4hJr8ZTYMspm4UG3hGnB97zMn7x1cj6bxt2u4r3T
	 aiobthOMipYyuaax39BJTMllPU9ak4urR6lnVfB0t9f8lLMcOG8FYOnNptq6CgX43U6HR
	 10ROjceoDn0T8+IHVC+dJ4xjbjsvcW17K4IgjTfdviugCKgPnLNRrQQcVTHAGA39Hh8OM
	 omQa2UPKAztxR/y3zdFlcwxPM2TIqcZi4gZkd/pt/pEej2V9fE8pQ4eYF4E7mTtFoMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Am81rvVjWIN+VmmQBAwJDld/ivE64vLDpyD6mtv8FW0=;
	b=RpvZ137LkU0iNdv3CY/17V95lfHII0cPhpqZfOUCB18FVKs2JcApksii1OcFoksx/SWi
	 JMmcDBP8Ga3whhN1uVseXjAyYVn5B5bjshHT2SLHnPuWw9IygSrwfjddFOBfjhx8/YDZE
	 DBZM+b7RD5+6i+IbGO/Y7Eenyj4poE/gWcDaOYtXrjvesSDL8kif986rr6Mg8CmnbJCsa
	 DY/L1vXqkWv71f21djE0TuHV0G4S87uiRim0N3Wp4CEebkbeoTtYh29CMSKq6iuXE3Kp7
	 Y3rIzU4JR4QCVa6gpbb2aiJ2SqxTYa6CnWm+qBQDZuNwSCP+8H85oLA13ShcWDQRYAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MxJEr6C6;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 142A2606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 142A2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MxJEr6C6
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so37159005e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797236416; x=1797841216; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Am81rvVjWIN+VmmQBAwJDld/ivE64vLDpyD6mtv8FW0=;
        b=MxJEr6C6IbsGtamwFRyyP5R7j3Nq43r5514XOjxiC2H7WlluGeLJsMMhoPSXohefYQ
         GX4BNqwrsPitQyc2qO0tnHZztVXdNIDtdsBmleau1o1B37nkL568e+140iUg++XRCxlF
         8K1qybk9xadMW6DUV6Zk/Adz7KVdgTNijso9nrofOjf+CwuGM4YEM9gZsHEYF9N2yFOi
         11wKQsXl0yOD+AAMPYANxeYOqZnTmK9lpz76bUUqC/IJdkNDxFCamGgAbqJ1FT2p5fdL
         MEJ72VAWvDA7GGmw8qvhmU+HPSAFpzMhzzxhznd5NCby4UYRGLXWNFZtypIynEPL/s5w
         MMJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236416; x=1797841216;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Am81rvVjWIN+VmmQBAwJDld/ivE64vLDpyD6mtv8FW0=;
        b=EiuuD/a/FDdCkz2joGdPbfcbjNQK6b86vATdYdiTGIt1WeHT1ccb2W2ldcWJZ1lYv6
         cWeMEq+33LaXb8agjCRDz/BQyA1SZHJq3PBMj+ERzzNFI0b/iq/cOhsrn42EXph3P4UH
         D5UPeV1JhBKLktITcOYXhJ5sBZdv0FDEK6buk4zAJt6EJ3+Yoqt0LX8av4N0/4Fw5SUl
         zGMrJN8UFhofSDuj2t21Cf3dc1Hs8uBhmxyZPp0a6ZVxHg+Od2xmolU23na1tj4rQEht
         3xUovaIv8ypughwkEHen0i3vCczSgIQBpryHeZhODSUlcwEorTOfe46lJPjGAJUAuqJ+
         5HMA==
X-Forwarded-Encrypted: i=1; AL+hErELinw4Copg1Gjk1rNFq79a+5CHW66eAsMSJUG1psyrRRiLFiR0UJQT2wjGROlrIAIies4wJj8OwVbTd0U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9H4CEFuwhuvK3VWcncLFIhEJGG3npEUCY1hwu6xqxc57nh+gVS
	qQdl4JQpnUM2ihNeUfZeP1iDU1cIj+Q0tTFF7c0e3c+IQkCl3VcfEaxF53QfmuL23Mo=
X-Gm-Gg: AZFdTZeAGg5lQpR2Kfi4UX/QkQ35hdshlL+kcmnEoqZHMGvjPkHtxxiu0h1b/8/S8Hj
	bK3e3ZfLP9BPIcZgSE6he3P4DWgfQzDvsBiyo+7hgFhysVHppRd4Vq0N3q52Pj0l/41yraXlYFo
	jehqMHS5qfbeqJDZ2C7lLAtPUxlVBYvkRxERn6Fv+vTKaIbvXTNvRo8ozNHInqGknVSDfLx1f/Z
	7qDIykHzZzf9kD3RwSVDvzwDsk4sXoaCMai+gYFarvSHM0lc8T3VLo/kCkOGHHEudSU/K1yaNXs
	tO1kqVrgAkaTMluoLK9ecgtAVL8NoHIxm/GREUX1u6SSgksShLtHTlVUzzhHa5mO3jNImN8MAvc
	0llkU8Y3f1Bv8RfNV7ylNr9qVDOUbwBokcVw8CagAsbWlxzKL5Sx97P5vboL3y9XY/zThsb61Wz
	oamRb5b+slXhdmc+VgUrnV9WtAga2/Ej5vAeE7VnPjSBlJeKJmOyuxkQ22jeaFzmmKBpmw8tpnn
	pPmcJMEtjEpMQ5xroX1XQtiBlQXVitEHpEL4LvxSx78sjIWMzQf5xe+pzKbD9/XwIoDvuWXT0bA
	ESE6img0NqLL78B0qxQv
X-Received: by 2002:a05:600c:83c5:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bc88d50b1dmr69130935e9.24.1797236416275;
        Mon, 14 Dec 2026 00:20:16 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm340366405e9.8.2026.12.14.00.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:15 -0800 (PST)
Date: Mon, 14 Dec 2026 11:20:12 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Rusty Russell <rusty@rustcorp.com.au>,
	James Morse <james.morse@arm.com>,
	Eric Auger <eric.auger@redhat.com>,
	Sebastian Ott <sebott@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>, Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 4/9] KVM: arm64: Discard a pending SError when
 resetting a vcpu
Message-ID: <ax-mvMly54-SVYQ_@stanley.mountain>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
 <20261204-double_exception_v4-v4-4-523921511673@pereq.eu>
 <86ld62wre6.wl-maz@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <86ld62wre6.wl-maz@kernel.org>

On Sun, Dec 06, 2026 at 12:00:17PM +0000, Marc Zyngier wrote:
> On Fri, 04 Dec 2026 08:48:08 +0000,
> Dan Carpenter <dan@pereq.eu> wrote:
> > 
> > Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
> > SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
> > commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
> > it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.
> > 
> > If we reboot a guest while there is a pending SError then KVM delivers
> > it to the freshly booted guest.
> > 
> > Clear HCR_EL2.VSE in kvm_reset_vcpu().
> > 
> > Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
> > Cc: stable@vger.kernel.org
> > Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
> > Signed-off-by: Dan Carpenter <dan@pereq.eu>
> > ---
> > v4: no change
> > v3: no change
> > v2: new patch
> > ---
> >  arch/arm64/kvm/reset.c | 3 +++
> >  1 file changed, 3 insertions(+)
> > 
> > diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
> > index 26081d273408..4b1917b48edc 100644
> > --- a/arch/arm64/kvm/reset.c
> > +++ b/arch/arm64/kvm/reset.c
> > @@ -204,6 +204,9 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
> >  	/* Reset system registers */
> >  	kvm_reset_sys_regs(vcpu);
> >  
> > +	/* Discard a pending SError */
> > +	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
> > +
> 
> It isn't obvious to me why that should be the case.  SError can be
> level-triggered (see R_KTWMT), and therefore keeps being asserted.
> I also don't see a requirement in the architecture for an SError to go
> away, even if it is edge-triggered (as it would when it comes to the
> memory subsystem).
> 

This patch is not based on testing, it's just that I was looking at what
should be cleared and took a maximalist approach.  The specs say this is
implementation defined in:
https://documentation-service.arm.com/static/6abbf41c6db85c5e6614c06a

R_KTWMT
  When any of the following apply, an SError exception behaves like an
  edge-triggered interrupt:

  • The SError exception is due to an External abort generated by the
    memory system that is taken asynchronously.
  • FEAT_DoubleFault is implemented.

  Otherwise, it is IMPLEMENTATION DEFINED whether the SError exception
  behaves like an edge-triggered interrupt or a level-sensitive interrupt.
  This might vary according to the source of the SError exception.

So we could implement it either way.  But I feel like clearing the SError
makes more sense, otherwise eventually we'll want to add a new way to
clear them between runs.  For example, there are ways that a guest could
trigger a crash on the next guest boot on the vcpu which could be
annoying.

[ AI wrote this paragraph ]  Or imagine we have flaky RAM.  A write from
the guest fails asynchronously while the guest has SErrors masked.  The
host takes the SError and KVM passes it on to the guest as a virtual
SError, but the flaky RAM took down the VM.  We reboot the VM but it has
to reboot again to clear the SError.

The only downside of clearing the SErrors is that if we have a device
which is continuously failing then maybe we'd want to keep that.  But
in that situation, hopefully, the device would trigger a new SError for
the new boot.

regards,
dan carpenter

