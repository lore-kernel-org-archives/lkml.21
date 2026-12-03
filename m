Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318914;
	b=DDELU6xXT9Vsd4fApm+fIER1S7bUnp5dC0moFxNwUbuIzfb+5Wi0hDOPOWcsSzO/808w
	 ksuJcenidls/zi5LPD3uhb6LQjt6f+pWPTDGKT+PDPqMTbt5dOI2Pudbpn+0Fn9Dszk7t
	 /iz8Lh2a/WPcozsb8qYoW21mVXC4HBFDDsvH9nqrKeg1Cuc4CxN2vyyiHI+/wpLEwTefJ
	 NsQp/zeX3UViHnfaaSrl4dLeimXEDjmwH62Y5EBsvCYV5961XyQ+cQvfrM2Afx7Vu5rIq
	 QBxHRq+Dg4sWndyJW1tqM+Pf4J+u1V1tgxgu73S3fc3Iib6tY40Mqpx8+o6pJGS0sOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=YT9KCcAAtzS2RCWjTXbz9k//YKav85BeXdw/ErREWhw=;
	b=Fv23R0dbrBdbGVX09LriCceN4N52arKIZGv8PDr365Rfrg8MBxckQjqPaxbXBbflSnAt
	 vzerz0eyZ2HnUoVOoOb4WG7mdfRUgfjfikx6B0itKwUqbThOC2mK2g+YizSQQEaLMfpQm
	 CUN0P3Zs0tyOjJliSc9mq/nWQxIYyGBgjUKcnQ3Ib9wdrtQcunCDvq7ABq/VkkxpGLTyz
	 ew9YIaqKLRY7yxThyWnt47mnK9VEMt872G+QKpbtIOxuze2WbsQhtWRtEhULsRAZBDtGY
	 1MQsVY7d+ROvDoEDIy0ZtLe3vd7h7PE304WQdAi5ZwD2b2YKBpa/wZiaWuiLMxGQCkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JvdoDvdq;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0245E606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0245E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JvdoDvdq
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cde02b50dd6so894191a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318913; x=1796923713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YT9KCcAAtzS2RCWjTXbz9k//YKav85BeXdw/ErREWhw=;
        b=JvdoDvdqFgeMxZAoTQKmWwwnCKCaKaGDfrgOOCU1iOaHifQjt9HB/xMjXXrnw1yRQt
         P6aQR4dWJ/8ACrgSljLJNJPVVcLuAyWg8whqLhwE5HA+PYJ4ZxY04VkhJBxowwTwOld9
         ZjlvP3alhcnA94JJLM/vCn4k1rLRc720PlmFtMy1S2eJCF94I0gPfNjRXT6LChIFrnD3
         ky0UFcknMIExnrjykHAB1q25Q6pWLNrjNej1K6sFUPNCoPcG00KfLxqhhdlPWVAZKc9U
         R/S6BtU0z0ldndk6Jiz9N/ELbPl4Ff/gq51sfa/19neOaAltqmd7dOZM8bTQ4gYN7pTf
         qVCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318913; x=1796923713;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YT9KCcAAtzS2RCWjTXbz9k//YKav85BeXdw/ErREWhw=;
        b=edIgYpHKqzA9ESivVfkeTr6FcotfPbT2orpt4Lma+oaYwIPsxTu19RYBrJQYidlj9i
         tpnwfAbq+Enon3N2FgBv9+s+CKKrvXAwLBfvHVOzf9MXBpmGKxmIzPon03rgJRVgH2Ki
         j4cbcCYX+pc6S6z7nb9gsakamwtgXw93O3/FRPzbrKa4BEmHVSpCdw+V+chXsH9GGBmh
         nhJBpSXA5p+jhEP0Tr2y7aO8eDOq/bFlz+LGxw+LndaS81vtXPfWa9bOS3uyHrKf5ao4
         sqXgzgeF7ycyuwlL59qDYl9JWgGXIHaQqwpKZ9cDo7EEYctEL/vZDRIyN2ZX0UAzGdSI
         +3uQ==
X-Forwarded-Encrypted: i=1; AL+hErGzrVqaEIL361oZKUnKV+SZThHBQ9W1YH5xUO9dbDFnYFqNEv35d172SqznWB0hThokxB+o1ZiDpeRcG3A=@vger.kernel.org
X-Gm-Message-State: APuU4Z++lfzSgYG5KMrFI6Kra8GxrJDitj38sq1h4uCFouWgKnLMcO7r
	x1CUpJGe/Jd+4IoLiIQ1HUiXV2iSfCopPbUV6bZheuuNNtD+MD+rhsSVdUv3lxvWjqSbsbPuFCJ
	Q56+IPQ==
X-Received: from ploq7.prod.google.com ([2002:a17:903:1aa7:b0:2ee:11d:7853])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e891:b0:2f1:8fcd:80e5
 with SMTP id d9443c01a7336-2f19717fcfbmr22998765ad.27.1796318912947; Thu, 03
 Dec 2026 09:28:32 -0800 (PST)
Date: Thu, 3 Dec 2026 09:28:32 -0800
In-Reply-To: <CAO9r8zMTVS+8SroFTemKR4V35zCE6HumtyBdpk_E5WDdHDKKfw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261117210934.7765-1-seanjc@google.com> <20261117210934.7765-5-seanjc@google.com>
 <CAO9r8zMTVS+8SroFTemKR4V35zCE6HumtyBdpk_E5WDdHDKKfw@mail.gmail.com>
Message-ID: <axGmwGmzPFutbKHD@seanjc-mac.roam.internal>
Subject: Re: [PATCH v2 4/5] KVM: x86: Consolidate nVMX vs. nSVM logic for
 loading CR3 on nested xfer
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Stefan Teodorescu <fane@google.com>, Sashiko Bot <sashiko-bot@kernel.org>, 
	syzbot@syzkaller.appspotmail.com, Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026, Yosry Ahmed wrote:
> On Tue, Nov 17, 2026 at 1:09=E2=80=AFPM Sean Christopherson <seanjc@googl=
e.com> wrote:
> > -/*
> > - * Load guest's/host's cr3 on nested vmentry or vmexit. @nested_npt is=
 true
> > - * if we are emulating VM-Entry into a guest with NPT enabled.
> > - */
> >  static int nested_svm_load_cr3(struct kvm_vcpu *vcpu, unsigned long cr=
3,
> >                                bool nested_npt, bool reload_pdptrs)
> >  {
> > -       if (reload_pdptrs && is_pae_paging(vcpu)) {
> > -               if (nested_npt)
> > -                       kvm_register_mark_for_reload(vcpu, VCPU_REG_PDP=
TR);
> > -               else if (CC(!load_pdptrs(vcpu, cr3)))
> > -                       return -EINVAL;
> > -       }
> > +       if (reload_pdptrs && is_pae_paging(vcpu) && nested_npt)
>=20
> Check nested_npt first like kvm_nested_load_cr3()?

Hmm, sure.  I wanted to keep the ordering of this code, but that's more tha=
n a
little extreme in terms of not introducing unrelated changed.

> > +               kvm_register_mark_for_reload(vcpu, VCPU_REG_PDPTR);
> >
> > -       vcpu->arch.cr3 =3D cr3;
> > -       kvm_register_mark_dirty(vcpu, VCPU_REG_CR3);
> > -
> > -       /* Re-initialize the MMU, e.g. to pick up CR4 MMU role changes.=
 */
> > -       kvm_init_mmu(vcpu);
> > -
> > -       if (!nested_npt)
> > -               kvm_mmu_new_pgd(vcpu, cr3);
> > -
> > -       return 0;
> > +       return kvm_nested_load_cr3(vcpu, cr3, nested_npt, reload_pdptrs=
);
>=20
> We dropped CC() here. Do we also want KVM_BUG_ON(!reload_pdptrs) here?

No, the KVM_BUG_ON() in the VMX code is there specifically to guard setting=
 the
failure code to ENTRY_FAIL_PDPTE.  To keep the CC(), I'll squash this (plus
an include of trace.h in regs.c).

diff --git arch/x86/kvm/regs.c arch/x86/kvm/regs.c
index cd4ddda44c40..5d298793b7ca 100644
--- arch/x86/kvm/regs.c
+++ arch/x86/kvm/regs.c
@@ -209,7 +209,7 @@ int kvm_nested_load_cr3(struct kvm_vcpu *vcpu, unsigned=
 long cr3,
         * or are read from memory on-demand (NPT), i.e. aren't loaded here=
.
         */
        if (reload_pdptrs && !nested_tdp && is_pae_paging(vcpu) &&
-           !load_pdptrs(vcpu, cr3))
+           KVM_NESTED_VMENTER_CONSISTENCY_CHECK(!load_pdptrs(vcpu, cr3)))
                return -EINVAL;

        vcpu->arch.cr3 =3D cr3;
diff --git arch/x86/kvm/vmx/nested.c arch/x86/kvm/vmx/nested.c
index 589bd8db30c4..95cfef17010f 100644
--- arch/x86/kvm/vmx/nested.c
+++ arch/x86/kvm/vmx/nested.c
@@ -1224,7 +1224,7 @@ static int nested_vmx_load_cr3(struct kvm_vcpu *vcpu,=
 unsigned long cr3,
                               bool nested_ept, bool reload_pdptrs,
                               enum vm_entry_failure_code *entry_failure_co=
de)
 {
-       if (CC(kvm_nested_load_cr3(vcpu, cr3, nested_ept, reload_pdptrs))) =
{
+       if (kvm_nested_load_cr3(vcpu, cr3, nested_ept, reload_pdptrs)) {
                KVM_BUG_ON(!reload_pdptrs, vcpu->kvm);
                *entry_failure_code =3D ENTRY_FAIL_PDPTE;
                return -EINVAL;
