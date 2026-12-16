Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457612;
	b=UJZCbwIu0N+gvvhfL9DjPmWJq8mqSXpBY/zwKq/zw9DiCGdcdysXIjU7J0DwWQATFIv3
	 Urpzr8dLQYmGRuwiReiNhisM/60XthC9IwiU1JLOR5aq9dP5CYC6E1mxnL/f+ZsGG7zI+
	 jLdZbUtBnrkFajewxviAZOf9Y3iTW+RUDAHpiN5GeOjrrBWEByoTIy3J6OR/wNdnVeHWY
	 06U97GVLyoQ8m7jO79W4bVBw01Knt5mMOGNa5gTkq1A2pU5X+uVgQrPjhlAZsxRJyVQEC
	 PdFTR2ysgvOEC7b99sZW4d5ArmnxEI+Hd24ewhetF6/Z8B1V9zO7rBFWHI+n+cM8quA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=K9+XvaLanTld9JEo9w5JRxFvLX2MeVZwRzRg4JAJ+kE=;
	b=mBa1OdT771XeMb0vAmLQ566BjXY3LUtC5I/yctuuXKsjG0Sl39fpegRmt2tNpISffi9+
	 JoWPG4uxlJfzk/X08KlPtzn2sJvxxzv6zUKAXq+HRP1EELxtnYwjuji7s+mRJy1s+bm4P
	 G/9tZYRS0zcMiaufHTV3bDh6GmVqLpQj634435p79eWRYQyCAQ1RfC75KyraETTbHZFuv
	 zXbCKSGy0+5HfX+BjN696J1hX1HFOYADVhQftSzjZtSbgx6Ynel/Pah/X10vR0/+VGIvi
	 uaTK7QWbnPaTgnWBAeqomvcAIvm7zTTNxH4IJ1edFwKCMFvBowhdRAvJJh2F0qK1e3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KluUrc5M;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E424F606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E424F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KluUrc5M
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05b674e3eso786415ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797457611; x=1798062411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K9+XvaLanTld9JEo9w5JRxFvLX2MeVZwRzRg4JAJ+kE=;
        b=KluUrc5Mo2ciBHP7zIydMTlj2vpuCo7wOwOnuQcPnyjXYaEa7spvrq5vY5PHU2KxGt
         l29dfgz01P6HHqiaOEoBlydvGNpn49ph1vbgZlANnijguzAC4CeiZ3LpLiOfxV9T5ksc
         OcKMssAxxCcRndSYgWCQtz/mhazBuHksq6x2Ww0c+3sAsDvsxbExocR1QtvakqaMDwm1
         RCkpK6SmhhQ0pDFSoCth+VOSH0JYsptxeF/pUcLATu/l02tL/W3l/6J8Zwlnrl2SZ+/0
         ISjGSueBXidAlREA8+mZTeYfEzTVACVFQZ85eBHbynReL1h7A182e+55z+XDBPDoBtyp
         rHng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457611; x=1798062411;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9+XvaLanTld9JEo9w5JRxFvLX2MeVZwRzRg4JAJ+kE=;
        b=0AyNLw123Gyl4UeQn/hl0bFiynGPZrDgNC15TbED7ijE2jRzbcjxztRVfb2BaJMLhY
         Q5rExzZok/Xs+ZhInJbYTyF6R6MsPOtg3oU6luRChmK9TY1fBkW33KKhszjJn2VQ2QCw
         5pIRDM3XTNhCrNKoRMv2VL/sMyWGr5Q98r9DYTVkZjPZgQPqLAu9y4sAgzO+bKM9+saE
         rskU2RzC6pPAhFwI8G3F2uTkZuAnsRA9ikkWdJpbFdkjpePJqimZCvTYJXS4rb3cp1tn
         aQdm860eSDmagWH7bislyzzGzjj2Auoali5BqFJFtgKVzBilw03T8uHhukA39nkNL7kB
         AU1Q==
X-Forwarded-Encrypted: i=1; AL+hErHl4X1SHNmPcUd4VNyuLP27CEoCMMpyFRpLT495bzZfEU1V7+S6mGp8SSHj2xSQXiFaGiJmCu0fk5Oop6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpfoV+Pn4VM/pFkF90Whx/chygbjPNZpAntP4mQP67MiKw0gY6
	UxQbGk9ZNjeUgVQsddahnXg1mvEKHy2iR0veSMpyEgs8Tlj7xCr9FIpfbLLcZTo3eok9b+6/+vM
	1gVrfBQ==
X-Received: from pga14.prod.google.com ([2002:a05:6a02:4f8e:b0:ce1:5921:fc59])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6372:45a4:b0:41e:2dc:26b8
 with SMTP id adf61e73a8af0-428303f7218mr4362756637.40.1797457610839; Wed, 16
 Dec 2026 13:46:50 -0800 (PST)
Date: Wed, 16 Dec 2026 13:46:49 -0800
In-Reply-To: <CAO9r8zNHNOykai0tXaR+_i+J1wgh47CW05Titr_JL4TdePvSbA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209005902.2515312-1-yosry@kernel.org> <20261209005902.2515312-2-yosry@kernel.org>
 <ayMBYSfD8KBV3vbX@seanjc-mac.roam.internal> <CAO9r8zNHNOykai0tXaR+_i+J1wgh47CW05Titr_JL4TdePvSbA@mail.gmail.com>
Message-ID: <ayMGyaESW6l0qNkc@seanjc-mac.roam.internal>
Subject: Re: [PATCH v4 01/27] KVM: nSVM: Flush the TLB after forcefully
 leaving nested
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, 
	Maxim Levitsky <mlevitsk@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026, Yosry Ahmed wrote:
> On Wed, Dec 16, 2026 at 1:23=E2=80=AFPM Sean Christopherson <seanjc@googl=
e.com> wrote:
> >
> > On Wed, Dec 09, 2026, Yosry Ahmed wrote:
> > > KVM flushes the TLB on nested VM-Enter and nested VM-Exit, but not wh=
en
> > > forcefully leaving nested. In this case, L2 TLB entries can leak into
> > > L1. Flush the TLB after forcefully exiting L2, similar to nested
> > > VM-Exits.
> > >
> > > Note that vmx_leave_nested() handles this correctly, as it reuses
> > > nested_vmx_vmexit(), which handles the necessary TLB flushes on an L2=
 ->
> > > L1 transition.
> >
> > I would very strongly prefer to have svm_leave_nested() synthesize a ne=
sted #VMEXIT,
> > and yes, send that to stable@.  As Sashiko pointed out[*] (and I'm pret=
ty sure I've
> > pointed out the same TSC issues), there are more flaws lurking, probabl=
y far more
> > than we realize.
> >
> > AFAICT, this doesn't have a hard dependency until the nSVM portion of t=
he series,
> > so I'm thinking I'll grab these shortly after the 7.5 merge window:
> >
> >   KVM: nSVM: Drop svm->nested.initialized
> >   KVM: SVM: Only flush the fallback ASID when used by a different vCPU
> >   KVM: SVM: Use a static ASID per vCPU
> >   KVM: SEV: Explicitly initialize the per vCPU ASID on SEV VM migration
> >   KVM: SEV: Expose sev_get_asid() outside of sev.c
> >   KVM: SEV: Do ASID initialization at VMCB initialization
> >   KVM: SVM: Fallback to flush everything if FLUSHBYASID is not availabl=
e
> >   KVM: SVM: Add helpers to set/clear ASID flush in VMCB
> >   KVM: x86/mmu: Support specifying reserved TLB tags
> >   KVM: VMX: Generalize VPID allocation to be vendor-neutral
> >   KVM: SVM: Document number of ASIDs CPUID setting
> >
> > and then let you iterate on the nSVM side of things.  Or I may post a n=
ew version
> > of just the above patches in order to pre-resolve conflicts with "Alway=
s target L1
> > when handling steal-time PV TLB flushes" (which is what got me looking =
at this).
>=20
> IIUC, you want svm_leave_nested() to be reworked to synthesize a
> nested #VMEXIT as the stable backported fix *and* a prerequisite to
> the rest of the series (the nSVM) portion, and you'll grap patches
> 2-12 in the meantime. Did I get that right?

Ya.  Unless you don't think it needs to be a prereq for the nSVM part of th=
is
series?  Honest question.  I haven't spent any meaningful time trying to un=
derstand
the implications, I just assumed that it's a hard prereq since it's patch 1=
.
