Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223758;
	b=4qcKKXkJgjjUc14DSBI9ABE/7p9HUodTi3r8GEAM4Ks45LVKKCRa6LijcxD4QNfbhYN0
	 NtrOw5nwsVAFYSsqb30bPGKTvL/kZnViGc0EHrJlmUFCIwXQBZP2MsUVDT9TeDgW7/U9g
	 V8iWYyhubHB3g3j3Gc5DgaCB/IhkYblfRFFAdW/MNPQAw4L1Fah8bS7cmG9z6hyWlfCN1
	 gBJcZY2oKJIr5/T6435B3q2ZtlNIHbZBCAiPPH7fuErRanDzk9AZmqqzy6YgSTUxslQD9
	 H5gm42ICRF9OKPQnwmYukMyphkhohgWereJ9ebmbd123ZliCmxaKNbTXe8SD4S5qAiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NxJN9Gcpo0ClbrtcaIJ5jJzWASj4BbTKDJZFm99t9js=;
	b=zYJXa1/feQsCZw52qFJgHh10nIDByephm/9EH4poDU3f50Eik3aHbF+NKTxQ4xIW/Cxp
	 f5ZrHPeczJ4F8Hnk9UPGKmlhG9DzDkmKb8hE2Hb0MyxQKCxnfD57+BI1TW8cSRrB8ibOC
	 WeyLUi+wzy9yeL17mnngzx7PDIhZwR+cSrcYR8hs+65ii68oD5LpGVFQUGekF4nOIlOoU
	 EX9u+5wEB0t5WVqJ9El+04d4TMu7ZJ57t3KzQ52mYfF3PAy2lMg4jrBsDK+MTPDmsAWB7
	 yO5e905E+ESGnIm03XXv3MabPpaVMrVi9at9+7Vc2bmBiM+oysoFh0ZZAbd5n1zrfCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=lc0jT5qE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DAD606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14DAD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=lc0jT5qE
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so11819633f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:02:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796223755; cv=none;
        d=google.com; s=arc-20260327;
        b=eIj/26e5Zbdi8setUhTyARvzc7oPcbaMTVLNK2HrWy8jXTrMHoeoFIbtLRL2/517fk
         S+0NalifC0DwOYbJOdr1XVRU3YX9s72pzFsudEWnuk5FRd+x59aUjm7wYYcUA6xpJlpE
         lmT4jMeI4EGzuZ5/RtCLSzAGrAmM3dcXa/B9e3BsE0gW08wMZz7KBOpWe1vu+8wZfBz+
         9b6knjOk1Q5rner14lWswPNl1knq/3Zv629Kioa3aiNn/kWbu7xFEVna7wLzRyOGCuLj
         Dqn5F2ovbxHaxcDpmW8sCroMN3Kef3eZPvMaZEXEvn2p30CGOdss16GmrZBVy9+y4rcb
         /mIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NxJN9Gcpo0ClbrtcaIJ5jJzWASj4BbTKDJZFm99t9js=;
        fh=kH9f59CPjLsyqKeVgaNy83rqBaViJfh4tMSJYk9K5wE=;
        b=VVNSY72TiRgRKhEZfXrKdXlnE/5cAU3XQWaDFXgS1cKbDxJLbfS8IIg7HGEjVQ/dJs
         7UNE0V40bwsTY6Vyp4TVCbODPBfuaOy817lOXyR7PvDlnzdaBo/7p4E3a+NrUHhFZEyb
         szZKw/Cl7eWWPNS2OK0ahik+w6coX9cDKC4KCaRrTWwwbuRak4Akk0S1ygEwzdJwe8IQ
         W8t9p9LgQZ6FmIZmMx1LO5kYEkAlLTEYObB+2ex8kcVmEaWE3GJMFO6fivFXyuSbMc8y
         osBaEgWW00S0nPV1hIdlJNpuT98tgOlzN64CRPWM63aiN17glf6YBD8CgrXd0jr1ZuNk
         tCdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796223755; x=1796828555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NxJN9Gcpo0ClbrtcaIJ5jJzWASj4BbTKDJZFm99t9js=;
        b=lc0jT5qECYv0Dmt7em93KZ9mXXXpdXZndHUM0hnUvAJSx/BPAk/jL/MJLXXEMTTslR
         BQuTmCjrERhGOdh2iB2uEPk+4Pk8IujkbMGEoT5dnR1W7MFQEsCtXkBEYGRuf00ATlYP
         +uDgP1SXSKAPBPR71bk/DDRq0qIVEq8fIwij11cDk7tWFXgH177yjeM694uo1+POfg7t
         80yNYwYkdgfSbBXylME5630YW+0cVoI+SHkNk0KI+BRUKzzRxNCpxUPn2I+GOFNvsa2f
         ylfIRK4SNowSWyVInrquwg3f+AcQelz3GqnpH1/VVarsWU5J+gXGfPTKW1dB7+4nPvtd
         vtAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223755; x=1796828555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NxJN9Gcpo0ClbrtcaIJ5jJzWASj4BbTKDJZFm99t9js=;
        b=jnDofra70779z/E8DX7zofh1lLjrRXWaaSSSt3LjrAkSSzy41LpznC0ehKF0XDA5L3
         wrqNqLScD/ImQXfH+lb7k3JWSqDYkLB9UeAQrbPjNZCSnGnf8kYsvCDVcEMAaMfbkv2l
         CKyyP1VXNaXqY3QnfArCw9YMpk6L0In0yT6vU680GyrrED7fK++pEK1uJbmdmW39OOCy
         cpniXs7tV0Ld8IHIDV2p3dJFSHfQTZqSO11j3y30w7ra9UpEI0ZLY27uyghX1yNFj851
         lNRoWx229rqogWURY7tT54mH6im/UkDbTtjBm3xsAkLNvsifFrvYNV0xhJvOw6W5cibO
         WoQg==
X-Forwarded-Encrypted: i=1; AL+hErHJysDNX9eLtmdW/j88ZXIgNYqh012nfxY60R5VVWEYlDrlOf9e1P4oNvqdSY4MvtkbZ1QUcxpusux2CPk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IhSeMX95z8IaEqtriUIHwf1Ct1JUOrzBLX1IqS2A0anHUmzcA
	JXDfZQ4ZVuaKA89ehpB28IAjQPh/yhMGFi95uGHY5UYPZ9/nmGxBMkkzxL/Bd3tfSNfYVRRlGak
	dPYsoMwCksDzteKkpHvNGwHlcNbWkwpK3q12H64qvlw==
X-Gm-Gg: AZFdTZelAVSn2MrQOFKGynjbK0ztuQL2CvWZE61O52xUmQtH7aq6zgfhPERH3lSj8EA
	SSbf68XNRR4UvlhAbX7JrJr6ZFEHYVWrhIcijWSSTAjnJ4GDbHFZblXO0VQEPZFBRsDo4TcuI/1
	4bl3yal5X18qY+Q852SdRmldlsphrFRVHq3UJcqEPQEsgpyYhkUkkLHqD581DUvkTiVfbG3e8he
	AL3Xs/76L6OUnWOMYwq5ZwZzQCpipYwqtDnIpwyLmeKaCIGRZjocjVj5YeHUu7Uyb8IM119+c6H
	pB2cYSVmNBvCls4wXBTsKqTbxQ6mN6XvGsVhfIqDyXjhbj8zhL4dCL5gkpcdpFZ4aYnuGoFhDBT
	s/+FAsL9FWvLkQR6kIEgx4cH+IokSpGhBwWNvwit/2Sdho/ULLsK/tNnD8PmjSDi1MX1jaPhgnO
	TZz5J7WVkAHETHn539DTUupBfhx1jNSlHyvTBwRoVOpe9tt5mY8bIl
X-Received: by 2002:a05:600c:8906:b0:4bb:a60e:a316 with SMTP id
 5b1f17b1804b1-4bba60ea355mr400135305e9.12.1796223755158; Wed, 02 Dec 2026
 07:02:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130082259.2524917-1-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261130082259.2524917-1-anup.patel@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:32:23 +0530
X-Gm-Features: Aa3M54ohKKMbiLYjtcBM-4WKM6wEW-f9LV2taddxhhc6t-FmvqV5pK4-tAw3JtE
Message-ID: <CAAhSdy2HJwvuGQ61juYE1ni=vgXVXApTuHJNwTi0DAqtqNEGuw@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: KVM: Sanitize TLB on both previous and next host CPU
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>, 
	Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Yaxing Guo <guoyaxing@bosc.ac.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 1:53=E2=80=AFPM Anup Patel <anup.patel@oss.qualcomm=
.com> wrote:
>
> Currently, KVM RISC-V only sanitize TLB on the next host CPU after
> VCPU migration but the VCPU might have left stale TLBs on the previous
> host CPU which may affect other VCPUs of the same Guest.
>
> To address the above issue, sanitize TLB on previous host CPU before
> the VCPU runs on the next host CPU. This can be achieved by introducing
> per-VCPU sanitize TLB mask where each VCPU sanitizes TLB before running
> if current host CPU is set in it's sanitize TLB mask. The VCPU must also
> kick other VCPU of same Guest after setting previous host CPU in their
> sanitize TLB mask.
>
> Co-developed-by: Yaxing Guo <guoyaxing@bosc.ac.cn>
> Signed-off-by: Yaxing Guo <guoyaxing@bosc.ac.cn>
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>

Queued this patch for Linux-7.5

Thanks,
Anup

> ---
>  arch/riscv/include/asm/kvm_host.h |  4 ++++
>  arch/riscv/kvm/tlb.c              | 29 +++++++++++++++++++++++++----
>  arch/riscv/kvm/vcpu.c             |  2 ++
>  3 files changed, 31 insertions(+), 4 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_host.h b/arch/riscv/include/asm/k=
vm_host.h
> index d705b538875d..bdce08ca4b10 100644
> --- a/arch/riscv/include/asm/kvm_host.h
> +++ b/arch/riscv/include/asm/kvm_host.h
> @@ -9,6 +9,7 @@
>  #ifndef __RISCV_KVM_HOST_H__
>  #define __RISCV_KVM_HOST_H__
>
> +#include <linux/cpumask.h>
>  #include <linux/types.h>
>  #include <linux/kvm.h>
>  #include <linux/kvm_types.h>
> @@ -186,6 +187,9 @@ struct kvm_vcpu_arch {
>         /* ISA feature bits (similar to MISA) */
>         DECLARE_BITMAP(isa, RISCV_ISA_EXT_MAX);
>
> +       /* Sanitize TLB host CPU mask */
> +       cpumask_t tlb_sanitize_mask;
> +
>         /* Vendor, Arch, and Implementation details */
>         unsigned long mvendorid;
>         unsigned long marchid;
> diff --git a/arch/riscv/kvm/tlb.c b/arch/riscv/kvm/tlb.c
> index 2ae34632cdcb..cfff35d0173e 100644
> --- a/arch/riscv/kvm/tlb.c
> +++ b/arch/riscv/kvm/tlb.c
> @@ -207,11 +207,32 @@ void kvm_riscv_local_hfence_vvma_all(unsigned long =
vmid)
>
>  void kvm_riscv_local_tlb_sanitize(struct kvm_vcpu *vcpu)
>  {
> -       unsigned long vmid;
> +       struct kvm_vcpu *tvcpu;
> +       unsigned long i, vmid;
>
> -       if (!kvm_riscv_gstage_vmid_bits() ||
> -           vcpu->arch.last_exit_cpu =3D=3D vcpu->cpu)
> -               return;
> +       if (!cpumask_test_cpu(vcpu->cpu, &vcpu->arch.tlb_sanitize_mask)) =
{
> +               if (!kvm_riscv_gstage_vmid_bits() ||
> +                   vcpu->arch.last_exit_cpu =3D=3D vcpu->cpu)
> +                       return;
> +       }
> +
> +       /*
> +        * The VCPU might have left stale TLBs on the previous host CPU s=
o
> +        * mark previous host CPU in the tlb_sanitize_mask of other VCPUs
> +        * and force VM-exit for other VCPUs using kvm_vcpu_kick().
> +        */
> +       if (vcpu->arch.last_exit_cpu > -1 && vcpu->arch.last_exit_cpu !=
=3D vcpu->cpu) {
> +               kvm_for_each_vcpu(i, tvcpu, vcpu->kvm) {
> +                       if (tvcpu =3D=3D vcpu)
> +                               continue;
> +                       cpumask_set_cpu(vcpu->arch.last_exit_cpu,
> +                                       &tvcpu->arch.tlb_sanitize_mask);
> +                       kvm_vcpu_kick(tvcpu);
> +               }
> +       }
> +
> +       /* Clear current host CPU from the tlb_sanitize_mask */
> +       cpumask_clear_cpu(vcpu->cpu, &vcpu->arch.tlb_sanitize_mask);
>
>         /*
>          * On RISC-V platforms with hardware VMID support, we share same
> diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
> index 570b6864e94c..1fe48918f524 100644
> --- a/arch/riscv/kvm/vcpu.c
> +++ b/arch/riscv/kvm/vcpu.c
> @@ -107,6 +107,8 @@ static void kvm_riscv_reset_vcpu(struct kvm_vcpu *vcp=
u, bool kvm_sbi_reset)
>
>         vcpu->arch.last_exit_cpu =3D -1;
>
> +       cpumask_clear(&vcpu->arch.tlb_sanitize_mask);
> +
>         kvm_riscv_vcpu_context_reset(vcpu, kvm_sbi_reset);
>
>         kvm_riscv_vcpu_fp_reset(vcpu);
> --
> 2.43.0
>
