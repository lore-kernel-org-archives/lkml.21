Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795940984;
	b=rrZj66/NSxAD+aLplcdlmRUYHPpE4elPzhkbVAvjb8oazyorNQtsJDf89d0cYLaRy78d
	 6f5b6X5sj3rUzm9SSr7Ii5Vxbvoel4qwLx5KYUnD6seRl+E9aES5QGCiWbwUiCPt2o61b
	 G9wioKhAqAjX6Whp4yLTjLI6WB9OVHjE486BHIhw7cuwjcJ4oaNLWPhM6K2LXWu71mv98
	 YtzLl/pWSKlFDfcOAhEp9EOBY8DaSlCwfhGqu3YqaYO15U6aqCTKfU89+RO9FNtHlWrPL
	 oVzGN9DLceF/Lz+zfQZjvs7u+SpSPc3LkaEH0JRnYLlptikpPof60StNvoCznO2BEPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795940984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aM63tNlbIAvjgzpHEPrUZ+XpUSHdmCS6v16bV4tCuEo=;
	b=KlhhaPzL/xC9gNjXMf7MsIPrFAMD2Vjf6/0TN2lQ2he7NyEGRSHsvh5761WoGe1xxffd
	 KQ0e/jIiINupAhvmFXO1SyxZoE+MgOF22Yt4KTiuKB/6zk/Y2evEGrSqQViGEtWdfhf3C
	 wKnUtnUl0/54Hd0ek3ZhK4Hztg0jvXs4Ij6WxKlIJUZwUzUpMwZqiKMCOifSCVsOmdz7y
	 ALThKjDSTQM2aNVFjbc6kl8/dOVhGTPBpBjQlEuYj6ZnAfuwPvZNFfsP0MtTcGFNlwyIg
	 30liCyRzuZCLd+kht1bF4r8C7pXUSXoM5GQPPUW+mECaR7ZxYrowbUK84ICVDyOZ/5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=L5qOuyW8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27517606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27517606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=L5qOuyW8
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso5904950f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:29:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795940982; cv=none;
        d=google.com; s=arc-20260327;
        b=Hi6xxkLPDaRK2aS4RcITTVAdl05SfGKVXeZN9aOIv3jMHw+DFRF8iLnwSjz3S7RlVa
         UUzNmSB4zLu/cA38w6T23WT4MyFV0jEIMa26FRL3fHij0DPovEhdTu5pFmkixvP2too4
         GFygrptqzAsM4YxJ3Y6vQ7bCoEcMaNXC8AYFwuKbdCQ8r6laRUyL6xer4eKOYLz77MsP
         mzkRJ0+ZQrNEdD2Jz/2PJprNxYTpktxP7Ea8jB+eOM9dmXRprNMxn4EnI2QqTMNgeJgb
         wPUgJbKkjWRWMhj2b7gY9f6eUSJFjN6msKczLZidxy+I/Uuu8hX0aKpn/AqnhQoy15Pj
         Rf1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aM63tNlbIAvjgzpHEPrUZ+XpUSHdmCS6v16bV4tCuEo=;
        fh=/p5DNk8SFDhUDCjxL5kYDtgbw/jz7D0GMoTSDp9/XDE=;
        b=ZV+F559dfw6XnLhPcXkXzlyz3x8EHiZc1l7Yn2CRLSFDl7P4OaRmDr+a0n7xqXprP3
         KiYB3hoDSL99MU/9N+RCQxpcbytmeWeS2D0bgerLnelQk1BXmF7pxWLuNPGhhLxbhjVC
         7J28YiENprfWZfANW5GQXlYZZgoyNQyHMZsEoSVy4JlOLwal0Asn8qvwl8BgmVHYUoSJ
         cM+DznARLiiRG29PLaeJT/5eGO3B4ixxvIY/OrXss70pHkKSTK8hCujJKTu/R30XQ+fy
         IJm6W066/6HxE9y7rXaIdXU5UDs0Tax6TYbzBKhhnI11h/cUWO6rwfrWoWfmaaxuDJqd
         AuRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795940982; x=1796545782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aM63tNlbIAvjgzpHEPrUZ+XpUSHdmCS6v16bV4tCuEo=;
        b=L5qOuyW8NS68UJTKgUN7vk5R9sqG+92/Tqh1LFy15EWhcmzfxPiqKEcxoMxZUurbS9
         c6icER2FYTJYc+SpiaQyUeZ4USc074KqFRVzN3/+VYFx68lVWq/YkajijXglCAxkLCn3
         o4xJzN6FmD4Ycx9ty6WmwFdfCpGQ98o5ULK2zjMNgLk3aBc4M4wpjKXmWe4PEmuus9y7
         7CoNzrtMasiy1I4IIidrj5XY17EL0a3UhvT6uANmrpbH4b4wdIrh3KeLcicemuOBNEOI
         /OvaGZ7GYPZiyu9NxyK57OXFIivhcw+jA0GMOGEhJv5ik/Iqn+zqaGPQZBOseH1cVDVX
         88+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795940982; x=1796545782;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aM63tNlbIAvjgzpHEPrUZ+XpUSHdmCS6v16bV4tCuEo=;
        b=DWzB2T7lFG4Fia2iewYm6IfGWnFgE02Zl3nM1HXzyF8g8asBytMNFjXwRhTJMu9lfv
         PhmTYmzD9C6vqKr5D5X5baQxmf3xK7HU9pGh4LVoOqmPEWAgLrdQsgABf26+17Q7bhLJ
         xbc3vs1RKxVX+eMtZxt2J6LhRa85Hj5DFmt7igf6g0+XoP2QK3DnbmS1iQvKAmsajuq9
         +lcCJVV/mBcPnMCLjf6T0TYGAT4FQ39/P3G8w2P/8R14aLgwFiBWjIm/HBF7Ve39cb76
         gQ0KmOyQrms43WHKXtrSaX/BVBce0Tsy49yt9ls9bU65UysTe21CHCi7EAy/mqgKGCxI
         aGOQ==
X-Forwarded-Encrypted: i=1; AL+hErFax+CC/OdvgqUgAZJlU4y+nwt2HsmyL78y1jqkr9zb06OW6Q4k+nbMgoIle/GmwU8tTNEraX0WXW/CgUc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0ZaOMSbhZP5ijQY7D+azzufyFUZEoO4MA34303RRBzjhNjSXS
	nvk/HdXZT0JV3WiQ4sbb5QRiUhO+cB9UoR7OR/Cy4daM5PzrnMZC6bHaL5eDzD0GWnpX1hO8dmD
	fOErJwCidhYo3fLMAfo4CX910gw1oh1SepOM6Q5tfwQ==
X-Gm-Gg: AZFdTZdtzEY5IpNqi+VLsOmIiVaTnAkjSxrrFRMWOjrscBXVbgRqqiY1eS0LlcYaaBI
	XjZCj8pLZrlDKxoEsyyvOygztVD59QF3qmt1/S4sWWw+6I2ppatdQ0fruUWlzZcr3qLQIWiGV3g
	dPqEVYRrbRkQ4tHWS88AqgXXf+pS55FqXAQhexD5ZbApdGgIwq2W0EpXkRtuUssbA8khDkpdeLQ
	oDZ0aUz0twJvaZijunV2kAPrqOL3qoTIe2DAij5+lroAptFSzJSN64gbK2zz24wCkw5Ad9+UiyF
	JCc5izR3QKk7n6WUREgGekeF9M0D6G4xuG6BgpZHiEGZ7Mb3PijDO3J8hEeEWcz/4Xt0qNyJ0cl
	RY9e7QDr7EHujcLwIn7csU3QEiryHbN8bQfqgIRQasvT/zYoJnfihyEAggm19VvagGHNAGibk/F
	RoGiYnnWG+H5XxtwHPZHSQy2dW8L/c9VFKDird0ZCJdPhQSdKvAEun
X-Received: by 2002:a5d:5888:0:b0:48b:1a0:5630 with SMTP id
 ffacd0b85a97d-4abb627ee7fmr53301090f8f.41.1795940982244; Sun, 29 Nov 2026
 00:29:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029120307.721902-1-xiangwencheng@lanxincomputing.com>
In-Reply-To: <20261029120307.721902-1-xiangwencheng@lanxincomputing.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 13:59:29 +0530
X-Gm-Features: Aa3M54obdVvnXCUC1ZBnuqoAX-F8mXCWkeCzfqWmQVAX0aiRd7ljN79yKFjlaSY
Message-ID: <CAAhSdy0zFwLZPxKM8M8PObkSMa8CJJco1Qa8oHT2wRt_k9TSuw@mail.gmail.com>
Subject: Re: [PATCH v3] riscv: KVM: Add hart-to-vCPU mapping for faster MSI injection
To: BillXiang <xiangwencheng@lanxincomputing.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, nutty.liu@hotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Oct 29, 2026 at 5:33=E2=80=AFPM BillXiang
<xiangwencheng@lanxincomputing.com> wrote:
>
> Replace linear searches over all vCPUs in MSI injection paths with a
> hart_index -> vCPU xarray lookup table. This avoids O(n) scans on
> every injected interrupt and improves performance when the number of
> vCPUs is large.
>
> Both kvm_riscv_aia_inject_msi_by_id() and kvm_riscv_aia_inject_msi()
> now use the table instead of iterating over the vCPU list.
>
> Signed-off-by: BillXiang <xiangwencheng@lanxincomputing.com>
> ---
> Changes in v3:
> - Fix format.
>
> Changes in v2:
> - Use xarray instead of normal array to handle incontiguous hart_index.
> - Link to v1:
>   https://lore.kernel.org/kvm-riscv/20260730093614.983508-1-xiangwencheng=
@lanxincomputing.com/
> ---
>  arch/riscv/include/asm/kvm_aia.h |  3 ++
>  arch/riscv/kvm/aia_device.c      | 48 +++++++++++++++++---------------
>  2 files changed, 29 insertions(+), 22 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_aia.h b/arch/riscv/include/asm/kv=
m_aia.h
> index ab03f853e507..3b075f18e1d6 100644
> --- a/arch/riscv/include/asm/kvm_aia.h
> +++ b/arch/riscv/include/asm/kvm_aia.h
> @@ -12,6 +12,7 @@
>
>  #include <linux/jump_label.h>
>  #include <linux/kvm_types.h>
> +#include <linux/xarray.h>
>  #include <asm/csr.h>
>
>  struct kvm_aia {
> @@ -47,6 +48,8 @@ struct kvm_aia {
>
>         /* Internal state of APLIC */
>         void            *aplic_state;
> +
> +       struct xarray hart_to_vcpu;

Using hart_index_to_vcpu as xarray name would have been better.
I will update at the time of merging and also add single line comments
at appropriate places.

>  };
>
>  struct kvm_vcpu_aia_csr {
> diff --git a/arch/riscv/kvm/aia_device.c b/arch/riscv/kvm/aia_device.c
> index efc7c0bcfba9..b76ce0b4669a 100644
> --- a/arch/riscv/kvm/aia_device.c
> +++ b/arch/riscv/kvm/aia_device.c
> @@ -259,6 +259,8 @@ static int aia_init(struct kvm *kvm)
>         if (ret)
>                 return ret;
>
> +       xa_init(&aia->hart_to_vcpu);
> +
>         /* Iterate over each VCPU */
>         kvm_for_each_vcpu(idx, vcpu, kvm) {
>                 vaia =3D &vcpu->arch.aia_context;
> @@ -281,6 +283,11 @@ static int aia_init(struct kvm *kvm)
>                 vaia->hart_index =3D aia_imsic_hart_index(aia,
>                                                         vaia->imsic_addr)=
;
>
> +               ret =3D xa_insert(&aia->hart_to_vcpu, vaia->hart_index,
> +                               vcpu, GFP_KERNEL);
> +               if (ret)
> +                       goto fail_cleanup_imsics;
> +
>                 /* Initialize IMSIC for this VCPU */
>                 ret =3D kvm_riscv_vcpu_aia_imsic_init(vcpu);
>                 if (ret)
> @@ -299,6 +306,7 @@ static int aia_init(struct kvm *kvm)
>                         continue;
>                 kvm_riscv_vcpu_aia_imsic_cleanup(vcpu);
>         }
> +       xa_destroy(&aia->hart_to_vcpu);
>         kvm_riscv_aia_aplic_cleanup(kvm);
>         return ret;
>  }
> @@ -557,30 +565,25 @@ void kvm_riscv_vcpu_aia_deinit(struct kvm_vcpu *vcp=
u)
>  int kvm_riscv_aia_inject_msi_by_id(struct kvm *kvm, u32 hart_index,
>                                    u32 guest_index, u32 iid)
>  {
> -       unsigned long idx;
>         struct kvm_vcpu *vcpu;
> +       struct kvm_aia *aia =3D &kvm->arch.aia;
>
>         /* Proceed only if AIA was initialized successfully */
>         if (!kvm_riscv_aia_initialized(kvm))
>                 return -EBUSY;
>
> -       /* Inject MSI to matching VCPU */
> -       kvm_for_each_vcpu(idx, vcpu, kvm) {
> -               if (vcpu->arch.aia_context.hart_index =3D=3D hart_index)
> -                       return kvm_riscv_vcpu_aia_imsic_inject(vcpu,
> -                                                              guest_inde=
x,
> -                                                              0, iid);
> -       }
> +       vcpu =3D xa_load(&aia->hart_to_vcpu, hart_index);
> +       if (!vcpu)
> +               return 0;
>
> -       return 0;
> +       return kvm_riscv_vcpu_aia_imsic_inject(vcpu, guest_index, 0, iid)=
;
>  }
>
>  int kvm_riscv_aia_inject_msi(struct kvm *kvm, struct kvm_msi *msi)
>  {
>         gpa_t tppn, ippn;
> -       unsigned long idx;
>         struct kvm_vcpu *vcpu;
> -       u32 g, toff, iid =3D msi->data;
> +       u32 g, toff, iid =3D msi->data, hart_index;
>         struct kvm_aia *aia =3D &kvm->arch.aia;
>         gpa_t target =3D (((gpa_t)msi->address_hi) << 32) | msi->address_=
lo;
>
> @@ -595,18 +598,16 @@ int kvm_riscv_aia_inject_msi(struct kvm *kvm, struc=
t kvm_msi *msi)
>         g =3D tppn & (BIT(aia->nr_guest_bits) - 1);
>         tppn &=3D ~((gpa_t)(BIT(aia->nr_guest_bits) - 1));
>
> -       /* Inject MSI to matching VCPU */
> -       kvm_for_each_vcpu(idx, vcpu, kvm) {
> -               ippn =3D vcpu->arch.aia_context.imsic_addr >>
> -                                       IMSIC_MMIO_PAGE_SHIFT;
> -               if (ippn =3D=3D tppn) {
> -                       toff =3D target & (IMSIC_MMIO_PAGE_SZ - 1);
> -                       return kvm_riscv_vcpu_aia_imsic_inject(vcpu, g,
> -                                                              toff, iid)=
;
> -               }
> -       }
> +       hart_index =3D aia_imsic_hart_index(aia, target);
> +       vcpu =3D xa_load(&aia->hart_to_vcpu, hart_index);
> +       if (!vcpu)
> +               return 0;
>
> -       return 0;
> +       ippn =3D vcpu->arch.aia_context.imsic_addr >> IMSIC_MMIO_PAGE_SHI=
FT;
> +       if (ippn !=3D tppn)
> +               return 0;
> +       toff =3D target & (IMSIC_MMIO_PAGE_SZ - 1);
> +       return kvm_riscv_vcpu_aia_imsic_inject(vcpu, g, toff, iid);
>  }
>
>  int kvm_riscv_aia_inject_irq(struct kvm *kvm, unsigned int irq, bool lev=
el)
> @@ -647,10 +648,13 @@ void kvm_riscv_aia_init_vm(struct kvm *kvm)
>
>  void kvm_riscv_aia_destroy_vm(struct kvm *kvm)
>  {
> +       struct kvm_aia *aia =3D &kvm->arch.aia;
>         /* Proceed only if AIA was initialized successfully */
>         if (!kvm_riscv_aia_initialized(kvm))
>                 return;
>
> +       xa_destroy(&aia->hart_to_vcpu);
> +
>         /* Cleanup APLIC context */
>         kvm_riscv_aia_aplic_cleanup(kvm);
>  }
> --
> 2.53.0

Otherwise, LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Queued this patch for Linux-7.5

Thanks,
Anup
