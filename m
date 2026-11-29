Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795954944;
	b=adTlnnmC1UCe99Z1xVjyjdPnw30ugAz5ldncMPHlngOsS6GN8NfFvP1Z+ElezAwHZbdL
	 yk0dgvjVbQNP66ssDkDyRTjBQ5YsRiu4+UlLpGBz8N5Cczw6e6y6B5Cc99rmm+dFGzsp9
	 Ylnpiaz2YUwy+gofdY5qmRHmyNmhYK5Q7soiI0crOkARIzdbJd9DmSWY7JGtFnk1+6jNC
	 LRwZ/76S5wPeHxmXWKfNw7/zP0Rp3y+iXjF9g4I9gjB0pqKB5Ch79RXRbvpbkLQmqDjWd
	 DkZirtPTcDPc3r+5JCbrkRVvYny+CSTIQr4WrISdzHgVMa8I6PBF8VaGl2RWuL2X6cA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9aOmpPk1LGyM/QSoQKrHwKkczY1AjEs9cIYEj2YkwLI=;
	b=BzrniPCOoQOBP/QO3ZeC7tDUwoffqdDajmHfhin0jmBq21cHAwnAyBjal0DpgOWpvoYM
	 D02c6XYRKTDfQaG7uMvlmFB4PdUASVk3Xa7HSSW8wVcXCg6+bLcAlk1DvdqsgJ6De5LBX
	 XowjVxabLEIQxOYB8M9PMpdNNUA5Fq8NOppQBhE/mVdSDX2Z73OnDN/EcEZf/BeX9lGOI
	 f7RkEvuuTVfxE+BqMt6iCSOHlyfjPQK3NhYuJ/rYiDfK+oyGO5SPRyY36NKbNcqhIb8cu
	 VEkc3C3nrOWGYeWO3tLcS4okpdIcYPEg17hfCnUkXGqUiYIHUc4wkbfLw5DNV4EeYuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=dHL8Nk+Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C541606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C541606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=dHL8Nk+Q
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-49412eb1474so6287277f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:22:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795954943; cv=none;
        d=google.com; s=arc-20260327;
        b=BpniYHiiIouhKyBtNX/erXhGJLO9wxNxM1n5VBH0UsqlhpNNmMfkGhvkSFE+p/5Rpm
         uZLerASp4ZHAOcJL0vifquPy5eDv82j2pUsPvBvIblqwMUyB1F33gePIzLXVLMVAz+0L
         69Et+uvEp/ba34H8XZqExICwU2wdxX8KwdhMtULbFH5EOE+X7klUD/qDOBdbwBsTUfPp
         W/cVFu0DXpNEPa+QIQoiBE0zqh8J9GdTNZZjisILcyii883BxCg84pgvOxeGik7URXeR
         mIuTo6WfUgNbDtU4EMpw3ZDBbeJ+jP1ZvG/LvWqWIVM4w16ZBDiI3Ku5m21lnUHuNoCW
         dfVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9aOmpPk1LGyM/QSoQKrHwKkczY1AjEs9cIYEj2YkwLI=;
        fh=HxxQXdCsltOzR18Wa3Po7pMTWwmB6AbclPpSRMUUnbc=;
        b=H5YB26R3rkquDToW2hTPBjBRsIt4Kbjjfqdiqt1i795VHUK0aQRce2DClvT/GbK/4z
         zyKvW6l5oL3sfZioY+0hdTYGIlfyhttfPP63HpVqB8g5DmhOo2SWzohnr2vakdF8Jl4C
         bhDpV7/osjSqJJYIDeTFHH7Ix7xrBKWFxqXEJ4Aje5sW2nRlPDe71hMV6Rug/shngzrV
         6VZL0M+Yxx6RAmq+SV4gMNIdqxXa66BzMCOfja8Ai9WH4xPHZr8YciDKzB5CQQgfxFps
         LfilVedobVbpuabgErioQ5vB4agcynSQmK3zbguvlZv9wtrrHf2JPdrJBEMer3NKnRXb
         O/3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795954943; x=1796559743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9aOmpPk1LGyM/QSoQKrHwKkczY1AjEs9cIYEj2YkwLI=;
        b=dHL8Nk+Q02+ue3BLzqMToyhjhgmXs1dms93fh3BWLv6Oq6RDNzSQ8L/DcIiT+DLtWk
         MizwGVOATu8VXM2ZfasOpibVGaE1GpD07YZFlaFCRmNv7gRRR2t5kb9U2/+iOI8CX120
         cGC28VEZQXsVCN4bi8mmPuxEmu9MsondZ03Du0xMX3uzLq24Su0jqFDoOk8c5YjbtJIv
         zkrcuB2n4TA963NQn80H75j7s2flLzVW8jJ6EbSMmeaHgUqiWORNtnBPBJZ1Umcu0NCj
         1I8EbYggMX7JFKdJZ0sxptVWmHNsYEXi6Ro8/9S3Zws9ZCY4JX7H2y45Hp8DeL9icUO+
         xU4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795954943; x=1796559743;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9aOmpPk1LGyM/QSoQKrHwKkczY1AjEs9cIYEj2YkwLI=;
        b=ED922jh47SEyScbYD86hVocHuC05q2UicEXm1N9z8oNaK0NzdhBr8+c/xG9XNUzrar
         G563cJI6l5ZlajX51EyAXHFgPEvIKuVK5sd38DBIABIIfe5TdG13kcqPhqlbipgz3bRU
         nbj4erfpshNh8G7TfZFm9sWK9lyzxxPxDy84b5irzSQWyUJoKFuOOriAbR/F2UHyWnFO
         uiEWBDfcb+50CPhtUQYItqUd3Gp+wn41EW1pYJEKbYXF21Qmi8hVT2APq1SxleGJayS8
         TSN9uwEvQuHy4q5msZIgzaPw5oc9kyoLbs0K/ANoFche7Qp/VAIC6vHPnYvxuiDy3hAC
         NkHQ==
X-Forwarded-Encrypted: i=1; AL+hErGljOU/CVvLHuFPlRBlTPGUb0Cdl5wrSe6qvIV6/oefdkdZKvrTaolgrBC3K5aMiR91xVaaokHRYrWbEt4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eFBaxy7AEN9OpFv48xJ0TRkCa/87QvtCGTADhmd1ciRNCjvyQ
	sxyk/UoL/TI13XgzYek109MNH8ScHGFzHxgi5BK/qCKvfMetH2VHzRz0qjKz0TVU5WoYs7kOf2e
	Ure7fp1bzSnyWQiHBSyI+0vg6tONJzXukUozmIAihSA==
X-Gm-Gg: AZFdTZfv6DaDZfAHuHf9ysWZgefVgKFP39fJuE3qbVM5hzL6XFrifwLzowEdra3hqFr
	IUf2t0/U4Ad0acP7L2+GYH8uM7odUDn/aVP4AErwoR6AHfvSQ3psQ3IfEpIZtp4/EvOp/EcLVCD
	2TzkmuuT9lcnttfwWm1UfeBg9QIBjt6SlFD0Fhjyh9QAhwgj9vmYlnR/Hi4ERHNU9fWAgwufqxv
	yeMrDrO80ik0yC9VDUqDzkOx18asDL3lcE4rShvqAFiUAyKRcYq3Y5Y1W1MfoNq7QiVYLD6cn/s
	wJfPMVXH8wRMWZRu0zA6X+HFre06JXmw/L7WrQE0IQZxhJTyecg262Gs/tCB+C7/X+h9XN1vBSd
	XM7hIaMyh9sQFxhicHgl/5elOPymScss1VBuaRpqgajZNTgpmTOqiRCmmxXA0M52WizzdHclzaU
	aySSB2RsxOX6kusOIAf5t2hInAQF7K6pLoNfpkAx0Vi127wVajJ61X
X-Received: by 2002:a05:6000:2585:b0:4a6:d298:8329 with SMTP id
 ffacd0b85a97d-4abb6b1b034mr58398162f8f.43.1795954942603; Sun, 29 Nov 2026
 04:22:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115081149.901590-1-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261115081149.901590-1-anup.patel@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 17:52:11 +0530
X-Gm-Features: Aa3M54q1n-BE2_tUuhlQ84odJpPAq0owjczQODwB2wRqnUnGnLwxWfTx3qVcjmc
Message-ID: <CAAhSdy0e3FUa8S78szX1U2eCO-=VedhVBuSiCrDR6VoWaQiorw@mail.gmail.com>
Subject: Re: [PATCH v2] RISC-V: KVM: Convert IMSIC vsfile_lock to a raw spinlock
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>, 
	Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 15, 2026 at 1:41=E2=80=AFPM Anup Patel <anup.patel@oss.qualcomm=
.com> wrote:
>
> The kvm_riscv_vcpu_aia_imsic_put() runs from the scheduler preemption
> notifier with the raw runqueue lock held, so it must not take vsfile_lock=
,
> an rwlock_t, which sleeps on PREEMPT_RT. All vsfile_lock critical section=
s
> are short, so a raw spinlock is fine.
>
> In addition, converting vsfile_lock to raw spinlock allows us to drop
> the vsfile_hgei_lock and the raw_spin_unlock() will internally call
> mmiowb_spin_unlock() which in-turn drains the write-buffer at the time
> of releasing vsfile_lock.
>
> Co-developed-by: Andrew Jones <andrew.jones@linux.dev>
> Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>

Queued this patch for Linux-7.5

Thanks,
Anup


> ---
> Changes since v1:
>  - Use writel() instead of writel_relaxed() because mmiowb_spin_unlock()
>    will be only called by raw_spin_unlock() when writel() is called from
>    critical section.
>  - Use swfile_extirq_lock in imsic_swfile_read() to serialize clearing
>    IRQ_VS_EXT.
> ---
>  arch/riscv/kvm/aia_imsic.c | 82 +++++++++++++++++++++-----------------
>  1 file changed, 45 insertions(+), 37 deletions(-)
>
> diff --git a/arch/riscv/kvm/aia_imsic.c b/arch/riscv/kvm/aia_imsic.c
> index 302938972aa0..c5966019cd1f 100644
> --- a/arch/riscv/kvm/aia_imsic.c
> +++ b/arch/riscv/kvm/aia_imsic.c
> @@ -47,9 +47,7 @@ struct imsic {
>          */
>
>         /* IMSIC VS-file */
> -       rwlock_t vsfile_lock;
> -       /* Writers hold both locks; scheduler-out only takes vsfile_hgei_=
lock. */
> -       raw_spinlock_t vsfile_hgei_lock;
> +       raw_spinlock_t vsfile_lock;
>         int vsfile_cpu;
>         int vsfile_hgei;
>         void __iomem *vsfile_va;
> @@ -490,17 +488,6 @@ static void imsic_vsfile_local_update(int vsfile_hge=
i, u32 nr_eix,
>         csr_write(CSR_VSISELECT, old_vsiselect);
>  }
>
> -static void imsic_vsfile_set_hgei(struct imsic *imsic, int cpu, int hgei=
)
> -{
> -       unsigned long flags;
> -
> -       /* Serialize the CPU/HGEI pair with scheduler-out's wakeup setup.=
 */
> -       raw_spin_lock_irqsave(&imsic->vsfile_hgei_lock, flags);
> -       imsic->vsfile_cpu =3D cpu;
> -       imsic->vsfile_hgei =3D hgei;
> -       raw_spin_unlock_irqrestore(&imsic->vsfile_hgei_lock, flags);
> -}
> -
>  static void imsic_vsfile_cleanup(struct imsic *imsic)
>  {
>         int old_vsfile_hgei, old_vsfile_cpu;
> @@ -512,13 +499,14 @@ static void imsic_vsfile_cleanup(struct imsic *imsi=
c)
>          * VCPU is being destroyed.
>          */
>
> -       write_lock_irqsave(&imsic->vsfile_lock, flags);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
>         old_vsfile_hgei =3D imsic->vsfile_hgei;
>         old_vsfile_cpu =3D imsic->vsfile_cpu;
> -       imsic_vsfile_set_hgei(imsic, -1, -1);
> +       imsic->vsfile_cpu =3D -1;
> +       imsic->vsfile_hgei =3D -1;
>         imsic->vsfile_va =3D NULL;
>         imsic->vsfile_pa =3D 0;
> -       write_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
>
>         memset(imsic->swfile, 0, sizeof(*imsic->swfile));
>
> @@ -553,6 +541,7 @@ static void imsic_swfile_read(struct kvm_vcpu *vcpu, =
bool clear,
>                               struct imsic_mrif *mrif)
>  {
>         struct imsic *imsic =3D vcpu->arch.aia_context.imsic_state;
> +       unsigned long flags;
>
>         /*
>          * We don't use imsic_mrif_atomic_xyz() functions to read and
> @@ -561,11 +550,15 @@ static void imsic_swfile_read(struct kvm_vcpu *vcpu=
, bool clear,
>          * a temporary MRIF on stack.
>          */
>
> +       raw_spin_lock_irqsave(&imsic->swfile_extirq_lock, flags);
> +
>         memcpy(mrif, imsic->swfile, sizeof(*mrif));
>         if (clear) {
>                 memset(imsic->swfile, 0, sizeof(*imsic->swfile));
>                 kvm_riscv_vcpu_unset_interrupt(vcpu, IRQ_VS_EXT);
>         }
> +
> +       raw_spin_unlock_irqrestore(&imsic->swfile_extirq_lock, flags);
>  }
>
>  static void imsic_swfile_update(struct kvm_vcpu *vcpu,
> @@ -606,7 +599,7 @@ bool kvm_riscv_vcpu_aia_imsic_has_interrupt(struct kv=
m_vcpu *vcpu)
>          * only check for interrupt when IMSIC VS-file is being used.
>          */
>
> -       read_lock_irqsave(&imsic->vsfile_lock, flags);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
>         if (imsic->vsfile_cpu > -1) {
>                 /*
>                  * This function is typically called from kvm_vcpu_block(=
) via
> @@ -621,7 +614,7 @@ bool kvm_riscv_vcpu_aia_imsic_has_interrupt(struct kv=
m_vcpu *vcpu)
>                 else
>                         ret =3D !!(csr_read(CSR_HGEIP) & BIT(imsic->vsfil=
e_hgei));
>         }
> -       read_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
>
>         return ret;
>  }
> @@ -646,10 +639,10 @@ void kvm_riscv_vcpu_aia_imsic_put(struct kvm_vcpu *=
vcpu)
>         if (!kvm_vcpu_is_blocking(vcpu))
>                 return;
>
> -       raw_spin_lock_irqsave(&imsic->vsfile_hgei_lock, flags);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
>         if (imsic->vsfile_cpu > -1)
>                 csr_set(CSR_HGEIE, BIT(imsic->vsfile_hgei));
> -       raw_spin_unlock_irqrestore(&imsic->vsfile_hgei_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
>  }
>
>  void kvm_riscv_vcpu_aia_imsic_release(struct kvm_vcpu *vcpu)
> @@ -663,13 +656,14 @@ void kvm_riscv_vcpu_aia_imsic_release(struct kvm_vc=
pu *vcpu)
>                 return;
>
>         /* Read and clear IMSIC VS-file details */
> -       write_lock_irqsave(&imsic->vsfile_lock, flags);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
>         old_vsfile_hgei =3D imsic->vsfile_hgei;
>         old_vsfile_cpu =3D imsic->vsfile_cpu;
> -       imsic_vsfile_set_hgei(imsic, -1, -1);
> +       imsic->vsfile_cpu =3D -1;
> +       imsic->vsfile_hgei =3D -1;
>         imsic->vsfile_va =3D NULL;
>         imsic->vsfile_pa =3D 0;
> -       write_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
>
>         /* Do nothing, if no IMSIC VS-file to release */
>         if (old_vsfile_cpu < 0)
> @@ -726,10 +720,10 @@ int kvm_riscv_vcpu_aia_imsic_update(struct kvm_vcpu=
 *vcpu)
>                 return 1;
>
>         /* Read old IMSIC VS-file details */
> -       read_lock_irqsave(&imsic->vsfile_lock, flags);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
>         old_vsfile_hgei =3D imsic->vsfile_hgei;
>         old_vsfile_cpu =3D imsic->vsfile_cpu;
> -       read_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
>
>         /* Do nothing if we are continuing on same CPU */
>         if (old_vsfile_cpu =3D=3D vcpu->cpu)
> @@ -779,11 +773,12 @@ int kvm_riscv_vcpu_aia_imsic_update(struct kvm_vcpu=
 *vcpu)
>         /* TODO: Update the IOMMU mapping ??? */
>
>         /* Update new IMSIC VS-file details in IMSIC context */
> -       write_lock_irqsave(&imsic->vsfile_lock, flags);
> -       imsic_vsfile_set_hgei(imsic, vcpu->cpu, new_vsfile_hgei);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
> +       imsic->vsfile_cpu =3D vcpu->cpu;
> +       imsic->vsfile_hgei =3D new_vsfile_hgei;
>         imsic->vsfile_va =3D new_vsfile_va;
>         imsic->vsfile_pa =3D new_vsfile_pa;
> -       write_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
>
>         /*
>          * At this point, all interrupt producers have been moved
> @@ -874,6 +869,7 @@ int kvm_riscv_aia_imsic_rw_attr(struct kvm *kvm, unsi=
gned long type,
>         struct imsic *imsic;
>         struct kvm_vcpu *vcpu;
>         int rc, vsfile_hgei, vsfile_cpu;
> +       bool swfile_update =3D false;
>
>         if (!kvm_riscv_aia_initialized(kvm))
>                 return -ENODEV;
> @@ -893,7 +889,7 @@ int kvm_riscv_aia_imsic_rw_attr(struct kvm *kvm, unsi=
gned long type,
>         }
>         isel =3D KVM_DEV_RISCV_AIA_IMSIC_GET_ISEL(type);
>
> -       read_lock_irqsave(&imsic->vsfile_lock, flags);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
>
>         rc =3D 0;
>         vsfile_hgei =3D imsic->vsfile_hgei;
> @@ -902,13 +898,16 @@ int kvm_riscv_aia_imsic_rw_attr(struct kvm *kvm, un=
signed long type,
>                 if (write) {
>                         rc =3D imsic_mrif_rmw(imsic->swfile, imsic->nr_ei=
x,
>                                             isel, NULL, *val, -1UL);
> -                       imsic_swfile_extirq_update(vcpu);
> +                       swfile_update =3D true;
>                 } else
>                         rc =3D imsic_mrif_rmw(imsic->swfile, imsic->nr_ei=
x,
>                                             isel, val, 0, 0);
>         }
>
> -       read_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +
> +       if (swfile_update)
> +               imsic_swfile_extirq_update(vcpu);
>
>         if (!rc && vsfile_cpu >=3D 0)
>                 rc =3D imsic_vsfile_rw(vsfile_hgei, vsfile_cpu, imsic->nr=
_eix,
> @@ -959,6 +958,7 @@ int kvm_riscv_vcpu_aia_imsic_inject(struct kvm_vcpu *=
vcpu,
>         unsigned long flags;
>         struct imsic_mrif_eix *eix;
>         struct imsic *imsic =3D vcpu->arch.aia_context.imsic_state;
> +       bool swfile_update =3D false;
>
>         /* We only emulate one IMSIC MMIO page for each Guest VCPU */
>         if (!imsic || !iid || guest_index ||
> @@ -970,17 +970,26 @@ int kvm_riscv_vcpu_aia_imsic_inject(struct kvm_vcpu=
 *vcpu,
>         if (imsic->nr_msis <=3D iid)
>                 return -EINVAL;
>
> -       read_lock_irqsave(&imsic->vsfile_lock, flags);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
>
>         if (imsic->vsfile_cpu >=3D 0) {
> +               /*
> +                * We must use writel() over here because the raw_spin_un=
lock()
> +                * below will do mmiowb_spin_unlock() which in-turn drain=
s the
> +                * write-buffer ensuring the write is visible to the CPU =
owning
> +                * the target IMSIC VS-file.
> +                */
>                 writel(iid, imsic->vsfile_va + IMSIC_MMIO_SETIPNUM_LE);
>         } else {
>                 eix =3D &imsic->swfile->eix[iid / BITS_PER_TYPE(u64)];
>                 set_bit(iid & (BITS_PER_TYPE(u64) - 1), eix->eip);
> -               imsic_swfile_extirq_update(vcpu);
> +               swfile_update =3D true;
>         }
>
> -       read_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +
> +       if (swfile_update)
> +               imsic_swfile_extirq_update(vcpu);
>
>         return 0;
>  }
> @@ -1036,8 +1045,7 @@ int kvm_riscv_vcpu_aia_imsic_init(struct kvm_vcpu *=
vcpu)
>
>         /* Setup IMSIC context  */
>         imsic->nr_msis =3D kvm->arch.aia.nr_ids + 1;
> -       rwlock_init(&imsic->vsfile_lock);
> -       raw_spin_lock_init(&imsic->vsfile_hgei_lock);
> +       raw_spin_lock_init(&imsic->vsfile_lock);
>         imsic->nr_eix =3D BITS_TO_U64(imsic->nr_msis);
>         imsic->nr_hw_eix =3D BITS_TO_U64(kvm_riscv_aia_max_ids);
>         imsic->vsfile_hgei =3D imsic->vsfile_cpu =3D -1;
> --
> 2.43.0
>
