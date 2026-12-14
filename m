Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218523;
	b=Blg6DBxZOfTYpq02L683e78GtGDlQBThWesmUY4kWu7UjLktas8eMluCtoFJyrYiCwPM
	 m/4KnDgbL780f2Jbicl+LRep6NnCZBQiTZBwG8sVdzqSKyVp/Q4gcPxbN6+6h/pe3jboF
	 JD34gjImqadZAWE8lkjs6v8CMzg1/QEYmSIrniecqq55/vXZ+o8Hy7HIk6ZlaVtb9zBgs
	 mL9LbLpP+Xnx8QqAZRtUD8bayTPav9NVVYasGU6ClYuqfcscwc73WCS98bg54VytYSy/8
	 kGo3WzC92t0ZMKEFXu2mr2dsKfQxVTNdIdBZK3WD73l44kbp6bgy9G/j2muSNYZ8Tzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218523;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qUic7H537SlFnQNW5UsR+4pnpa7TR6chMA8rH6FTt2E=;
	b=jdaceqyTig63HRjC2qYSs68ReadXiaISZy3plnA7QmquBQS9qeq/mmUj5VfObtDVO0uh
	 nnKY1hUo7XIQfoS/Zieea73NQWyvxo+GZFCh5KiBCnYARt79uxWnTIP7f7g9ky0EEgoZq
	 50osgNlp9Cl2R53fVSKdjY7DS9W+4UITTClhOGuqZUeHNnNuYE5XSRo6cW8R7YsvFb/fT
	 7Q6A23W6EaboBQNITBGbxh8PB5McJF0c1ETkUmWwNRqbzMhsI0crUhcxmbRiKX81vh2YR
	 TRJLGJNx7pyH2ahiuHgn7mL1Vedr2D+x/ARtSNWqNNGr0/NcgaKC6WkOyuXtlis4Lvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyOCb0Yj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C16606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyOCb0Yj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EA3A1F01568
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218523;
	bh=qUic7H537SlFnQNW5UsR+4pnpa7TR6chMA8rH6FTt2E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UyOCb0YjNsOQxvPIBrji1HQx57Y9tS25cOfPZ00cwC/oI6DjGPPuB40wyXNvXBqm0
	 c/jVECaQagIhCI//92DOlCABMQNpFlQb7ySFhc/jIHEwnXb9+Ea5OljcuIMIMo/0xC
	 4ytgWRRd2lkhGoURD+dmgWkG5vOFQF0k/JWZPbFI0H6APUnse0HK6eGDv6DnJvOQQU
	 q/FSjU+GXC4XEaNoQdTVFHxYIHXlYZhaI0aFHqSSIv9y31FteGldonGYmnvuJLoFXy
	 2WElz9ae4BpIkkGxa+ERKi1AsBO/kjj9GHpFFxd72lB00j7iXI8HJs0Io/6KfJARWZ
	 scbRJNqS/suCQ==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c521de65d01so473464966b.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:22:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErET1mWVIx8iw6MV1LnYC7R+K+oGkiWJwMUffx0bDEGZOuPm87+UIzQCoxKxWQMmfCoNzdnGdXCCx6TBM2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJtjFVNb1jH9oCWuZwyPalqDLkycbKerzPa9dT1rMCKboHwwJV
	Og4Cn5HZyrMP7/sWHoWhBS3zaMYYaC6Qf8dX/dzDZKFKGFelZh571JcxjOhkWBkyZcwH38Kc9GV
	C+oYPmOmvNEnKVruierOAvc+lf1ZvxvI=
X-Received: by 2002:a17:906:d555:b0:c52:7180:8abf with SMTP id
 a640c23a62f3a-c55ede23f29mr307808766b.49.1797218521938; Sun, 13 Dec 2026
 19:22:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210090206.3696467-1-lixianglai@loongson.cn>
 <20261210090206.3696467-2-lixianglai@loongson.cn> <1cb55503-3837-1291-f62a-1028b6d8ed7f@loongson.cn>
In-Reply-To: <1cb55503-3837-1291-f62a-1028b6d8ed7f@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Mon, 14 Dec 2026 11:21:49 +0800
X-Gmail-Original-Message-ID: <CAAhV-H5mGF+i8gtCMmVqJzsncxe08VOuKpq9-qdPXBRzT9ZixQ@mail.gmail.com>
X-Gm-Features: Aa3M54qcJ56OkODhqJqNq9hSWr6S1l-Qd5C84olL7LJFsfW86meLOACr6YTWQgk
Message-ID: <CAAhV-H5mGF+i8gtCMmVqJzsncxe08VOuKpq9-qdPXBRzT9ZixQ@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: KVM: Add a vCPU check block condition
To: Bibo Mao <maobibo@loongson.cn>
Cc: Xianglai Li <lixianglai@loongson.cn>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Tianrui Zhao <zhaotianrui@loongson.cn>, WANG Xuerui <kernel@xen0n.name>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:59=E2=80=AFAM Bibo Mao <maobibo@loongson.cn> wro=
te:
>
> Does this patch need to be backport to stable version?
> If it need, maybe Cc: stable@vger.kernel.org need be added.
I have applied and Cc: stable@vger.kernel.org is added.


Huacai

>
> Regards
> Bibo Mao
>
> On 2026/12/10 =E4=B8=8B=E5=8D=885:02, Xianglai Li wrote:
> > When a vCPU still has unhandled interrupts, it should not enter the blo=
ck
> > state. The following describes an abnormal case fixed by this patch:
> >
> > When an IPI interrupt is asserted, the vCPU should not enter the idle s=
tate
> > otherwise, the secondary core will fail to start.
> >
> > Signed-off-by: Xianglai Li <lixianglai@loongson.cn>
> > ---
> > Cc: Tianrui Zhao <zhaotianrui@loongson.cn>
> > Cc: Bibo Mao <maobibo@loongson.cn>
> > Cc: Huacai Chen <chenhuacai@kernel.org>
> > Cc: WANG Xuerui <kernel@xen0n.name>
> >
> >   arch/loongarch/kvm/vcpu.c | 12 ++++++++++--
> >   1 file changed, 10 insertions(+), 2 deletions(-)
> >
> > diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
> > index 76afd386abd2..ab48ec22b3af 100644
> > --- a/arch/loongarch/kvm/vcpu.c
> > +++ b/arch/loongarch/kvm/vcpu.c
> > @@ -373,10 +373,18 @@ static int kvm_handle_exit(struct kvm_run *run, s=
truct kvm_vcpu *vcpu)
> >       return RESUME_GUEST;
> >   }
> >
> > +static inline bool kvm_vcpu_has_pending_interrupts(struct kvm_vcpu *vc=
pu)
> > +{
> > +     unsigned long estat =3D kvm_read_hw_gcsr(LOONGARCH_CSR_ESTAT);
> > +
> > +     estat &=3D CSR_ESTAT_IS;
> > +     return !!vcpu->arch.irq_pending || !!estat;
> > +}
> > +
> >   int kvm_arch_vcpu_runnable(struct kvm_vcpu *vcpu)
> >   {
> > -     return !!(vcpu->arch.irq_pending) &&
> > -             vcpu->arch.mp_state.mp_state =3D=3D KVM_MP_STATE_RUNNABLE=
;
> > +     return kvm_vcpu_has_pending_interrupts(vcpu) &&
> > +             (vcpu->arch.mp_state.mp_state =3D=3D KVM_MP_STATE_RUNNABL=
E);
> >   }
> >
> >   bool kvm_arch_vcpu_in_kernel(struct kvm_vcpu *vcpu)
> >
>
