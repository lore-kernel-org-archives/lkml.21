Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795965312;
	b=R0BamCT5gxGd0rCZs4i/3TDQUXAM8sTv3SmIoz+U1p1aaJeolAG7oSmjPuR8m7oUNm4S
	 CirOLp2lCRHyFG9asiXAxzGsHUN4ZmxR3tN4EhS00ybLk9bEOQiM78UML4xrnsVHXJAdt
	 MLecicHR/+VHVCO1SlMWoC81gNiNEfJ20FXlAALwrrpLM7SQ4uRqmjH1C1rYhFKErYGX1
	 IDoGPR28H/SOyDksvItKyOBmQCWFeVfPEYicbe3q5PhJIcUacRjRsQTHYxzyrx+sJmW95
	 e9dmJfjrRvn4AH8AAbD14CmF3u+CGpyMCUTjJXq9BN+GfPI7+Wld2kjJc0UiOmj/DvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oNFZ6t7HXaFJg25yOl0gLczqZ/9vocUAev4Raq00uEo=;
	b=yV/XMyY8YxZeVbJwVoqznW0e8hBaABzqr4yk+6TpYQ5fu1f07KhS0c44M7ySMPdsNjsZ
	 nuEz8k1ZREgm1Gskon00S9JzbBtzh8+KNP32q7KKLAwXB4fiXBeuzkPjRTF4kDnLXTvDo
	 CLi1GqxiEunoxr42Yc6zSKwgxjdUIOQOb8vwmaye3MJqnFOrnvY3evCuSMi68UdNKIbeX
	 0CX35QV7p3R2TIWSLsBKMRObza5fl8IcrqBf4WXJ5hpu23dw4+qKG43lT0/AV1ACVwQFu
	 jsMU34Rst/olqs5vfP/Vfy2ub+jj16OLB+hjjqf9pCm9/d5tgb8hpvvOoSkgstZyfnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=hrEiOtTG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 422CF606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 422CF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=hrEiOtTG
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so80263615e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:15:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795965311; cv=none;
        d=google.com; s=arc-20260327;
        b=KCeqUgUPyOSKDi6fqSRCLYU84V03IiKxMarxa58ysY9PtHCA2ZhCi/BcZEV1JRpB6U
         LmQcfsGqteFvnaa7j9CFIE0kffG0zSEkn2KoLYIPAQ4DP0ou/IAJ658cv5Rs1joR95GC
         KcSJtereEG1/2vBbRtt55BmB1TlV+L6x0AlooE/0ubYZ4vNBr7dX2veeMZiGN7Z+scVF
         Ud1YjInfdluGt/JLKrnnpMjhGnt3jSroJrJ3Sou43Hs/g64Qyln0ZnuDFUQ/vemoomW1
         o/bqRfttNeZpuqgcEZewkxVEwqkRWMFX70S/cyoMZ7OYM0jnMLsaS4t6vWihOQDcJ3kf
         nvtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oNFZ6t7HXaFJg25yOl0gLczqZ/9vocUAev4Raq00uEo=;
        fh=P318tf0i/l45ZO+hDg3w6oLsGUXV1XBEffr9nPG5PBg=;
        b=kDy++DDUAupdg3yk3S8jXhaafLrUmM+ypNeut3YC1hHoJD+76AKqyVaY/eOrN0iTf/
         ESAbDtf0qod5lsYRQWEHQYcdkMdPGyyyXJs8oaBCBmZCeCqeoWLroW3DqC1RtcS+AJ2+
         CxIjP3PpqZxLy9Bp+ej09oMWMIAtqi3aZX3r6W+fhO+7UGzh7zZ7L/bDoiiXgWc4oost
         yFCuXMVlrPsFCSeROhJByXE5cDBHSK7s08A8571fclL+3+ni8sR3ykxcrgiBgnIkzNOC
         1XfJw7dGGvNAG61SgA3QLggF/MIbu7ihH4YGuLdOF2d8GTKLcaZk58qWh3RkUnYT5Moq
         oJkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795965311; x=1796570111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oNFZ6t7HXaFJg25yOl0gLczqZ/9vocUAev4Raq00uEo=;
        b=hrEiOtTGSAVimKrFH4pMjvlHl1hSVwxKuviQsZZ9qfJMG7mdxtF2fQHRvTTB1svfXg
         vZ7WezfMqt7AxgpiP9oXOK8rOeHHbHkQWQEUhdtoYAiL2SXQEc2Spx642nqs0zK1qqGh
         VGbxJSI0hoXT6fD1gehXLhiTmuWbtFJpDZ7HHegRyoNzX0MAGFqQsuqvdyO+f/r7CJio
         P1nNg0p7LbyvSRuSHqDcsYY5f/GY5m75cqwKEqb3EQaNZ9Ye6zrdhYnDG9Rz6ZdKDoJz
         4MVqsLG1xaiuWN2zrtAXpgl4dSQ8qmgrp2N4kKIk4I7Z/e2C76Y0J7DM1KGkkesUgtiN
         6CaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795965311; x=1796570111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oNFZ6t7HXaFJg25yOl0gLczqZ/9vocUAev4Raq00uEo=;
        b=VD44sWfDEhW497ad01Tlz1gyv8xai3Xm1WjLaJWPHmDZrXSNlE8YxGM8XE6duD+1IJ
         2akCtCaCd7cuDEReENJpi6irwFg1+bDCSvm7yynCl49+sy7LwN2P0d+YkKdxCqTEeNov
         f+MxdjvuFe/1CkGyjc2hFBUFbOygg8WXvvLIthdK/JI3AuGz+qwSpuY7kvGeqYuxW/MT
         wIcSIvbep3QxwTyVrdzhiyhoaGgd9j4PVQoHclyoCLK9mU+2cBSxUuWD+2pu4+U+fajh
         YTvQxS+pvO8Z6tb1cm0CWCPMp8bp5KJpJ0ujfIETy+U2sc5ZSKAWfsKHP7FgDVIH4CTL
         bxig==
X-Forwarded-Encrypted: i=1; AL+hErElKRJpxhrm7W0af28l6U7+t9NHg2Td/3pDPXNmnGhQdqM3oVdrVH7x7HJOkpRJOUPx1VHqZWDE18jCMmA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5/gc+EIoLOMZgldvA/FCeXCG901KOjqgtSpfQbbMznOwk+Qqo
	81IJl9JwmNMgnnMTwWrj3+4JBAKlvvOW+uHuYGJ8N7ZAJ2NUk0nd4a4AgMtfug0RGQl1HLKBl6a
	P+PPdVaZGDVDwLItSCQHvBoTP6pf6vGMa9HLgcypdwQ==
X-Gm-Gg: AZFdTZchBDFB8VnZdo0D+nHHkpOWxaa4UT2q0V6B4Nxs7BV1rw6ukOv8NM+q8dr879r
	lCVqBohSVtboPRJm+unXFAPpe4Af119Fn466sN2XYK34ugqyNQDXqtEHMowvGJLdlNCUFx23U1T
	L5tdj45y31TRu9E5n+G3BoOJnQIuXYYGnJq0EY9243UHMfccr/b7fqapHSEMul6Lngkom2O65pI
	XWIGdUba7lDfpa+HQ+UJUNIhZnZoB6ylxGbC0JhYnVJ9Wn00S5cdfcvHxp0NwHGIDu9fgf+QJSh
	RUttdzq1XBGn+tLWOJsQrnIfc+eTw4Uw6x/LDZSDddL+fbCiJGvD6ImrfwTDnr6KLXli3U1WX8q
	TPLdxLEc9ixgVWG4XucpWCvJr2/rH/eaLToQzHuGQXdSLLacLmicv7xjCufY4dgMd/YiM4ZpQqd
	Ekguk70OiIJjKxJ5SqBZUiUCojQ9vZIDUShPW+KaJq0pmQ2bS5sPjCXWCQ
X-Received: by 2002:a05:600c:a05:b0:4bb:5e6b:49e with SMTP id
 5b1f17b1804b1-4bb88807c0fmr617949735e9.6.1795965310649; Sun, 29 Nov 2026
 07:15:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106140247.155817-1-suunj1331@gmail.com>
In-Reply-To: <20261106140247.155817-1-suunj1331@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 20:44:58 +0530
X-Gm-Features: Aa3M54oONXHAyHWBZxOkM1nfU26IBlrONoFDk2NdC5lBUlckzJ93PzyTn2Oo_AA
Message-ID: <CAAhSdy2Jjmrvf36SB9PANdFXpkNNrg7k9zjrW9JieqVJjdRUNw@mail.gmail.com>
Subject: Re: [PATCH v2] KVM: riscv: Only fast-path dirty-log write faults on
 host-writable leaves
To: SeungJu Cheon <suunj1331@gmail.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, jinyu.tang@linux.dev, 
	inochiama@gmail.com, kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 6, 2026 at 7:33=E2=80=AFPM SeungJu Cheon <suunj1331@gmail.com> =
wrote:
>
> The dirty-log write fault fast path sets _PAGE_WRITE without checking
> whether the backing page is host-writable. A read fault can install
> a read-only mapping to the shared zero page. A subsequent guest write
> then takes the fast path and writes into the zero page instead of
> going through the slow path to break CoW.
>
> Use RSW bit 9 to record host writability before dirty logging forces
> the mapping read-only. Preserve this bit across write-protection and
> fall back to the slow path when it is clear.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-174168@kernel.org/
> Fixes: 7705be59eb2d ("KVM: riscv: Fast-path dirty logging write faults")
> Cc: stable@vger.kernel.org # 7.2+
> Reviewed-by: Jinyu Tang <jinyu.tang@linux.dev>
> Signed-off-by: SeungJu Cheon <suunj1331@gmail.com>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Queued this patch for Linux-7.5

Thanks,
Anup

> ---
> v2:
>  - Pass host_writable to kvm_release_faultin_page() as well
>    (Inochi Amaoto, Sashiko)
> v1: https://lore.kernel.org/all/20261017030927.345454-1-suunj1331@gmail.c=
om/
>
> Testing (v2, QEMU -cpu rv64,h=3Dtrue, 4 vCPUs):
>
>   A selftest makes the guest read an untouched page, then write to it
>   with dirty logging enabled. Before the fix, the host zero page is
>   corrupted (0x5a5a5a5a5a5a5a5a !=3D 0). After the fix, CoW allocates a
>   private page and the zero page stays zero.
>
>   dirty_log_perf_test -v 2 -b 128M -i 3 completes for Sv39/Sv48/Sv57
>   with no warnings in dmesg.
>
> v1 was additionally tested on a HiFive Premier P550 (no noticeable
> regression in dirty_log_perf_test -v 3 -b 256M -i 3). The board is
> not available for v2.
>
> This patch applies on top of the Accessed-bit fix [1].
>
> [1] https://lore.kernel.org/all/20261016101458.221648-1-suunj1331@gmail.c=
om/
>
>  arch/riscv/include/asm/kvm_gstage.h |  5 ++++-
>  arch/riscv/kvm/gstage.c             |  5 ++++-
>  arch/riscv/kvm/mmu.c                | 17 ++++++++++++++---
>  3 files changed, 22 insertions(+), 5 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm=
/kvm_gstage.h
> index aaf080ba1b7..0d19ad6d7df 100644
> --- a/arch/riscv/include/asm/kvm_gstage.h
> +++ b/arch/riscv/include/asm/kvm_gstage.h
> @@ -35,6 +35,9 @@ extern unsigned long kvm_riscv_gstage_max_pgd_levels;
>  #define kvm_riscv_gstage_pgd_xbits     2
>  #define kvm_riscv_gstage_pgd_size      (1UL << (HGATP_PAGE_SHIFT + kvm_r=
iscv_gstage_pgd_xbits))
>
> +/* RSW bit 9: the host mapping behind this leaf is writable. */
> +#define KVM_GSTAGE_PTE_HOST_WRITABLE   BIT(9)
> +
>  static inline unsigned long kvm_riscv_gstage_gpa_bits(unsigned long pgd_=
levels)
>  {
>         return (HGATP_PAGE_SHIFT +
> @@ -61,7 +64,7 @@ bool kvm_riscv_gstage_try_update_pte(struct kvm_gstage =
*gstage, u32 level,
>  int kvm_riscv_gstage_map_page(struct kvm_gstage *gstage,
>                               struct kvm_mmu_memory_cache *pcache,
>                               gpa_t gpa, phys_addr_t hpa, unsigned long p=
age_size,
> -                             bool page_rdonly, bool page_exec,
> +                             bool page_rdonly, bool page_exec, bool host=
_writable,
>                               struct kvm_gstage_mapping *out_map);
>
>  bool kvm_riscv_gstage_split_huge(struct kvm_gstage *gstage,
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index be70607a33e..d9bfd0c6d5f 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -207,7 +207,7 @@ static void kvm_riscv_gstage_update_pte_prot(struct k=
vm_gstage *gstage, u32 leve
>  int kvm_riscv_gstage_map_page(struct kvm_gstage *gstage,
>                               struct kvm_mmu_memory_cache *pcache,
>                               gpa_t gpa, phys_addr_t hpa, unsigned long p=
age_size,
> -                             bool page_rdonly, bool page_exec,
> +                             bool page_rdonly, bool page_exec, bool host=
_writable,
>                               struct kvm_gstage_mapping *out_map)
>  {
>         bool found_leaf;
> @@ -246,6 +246,9 @@ int kvm_riscv_gstage_map_page(struct kvm_gstage *gsta=
ge,
>                         prot =3D PAGE_WRITE;
>         }
>
> +       if (host_writable)
> +               prot =3D __pgprot(pgprot_val(prot) | KVM_GSTAGE_PTE_HOST_=
WRITABLE);
> +
>         found_leaf =3D kvm_riscv_gstage_get_leaf(gstage, gpa, &ptep, &pte=
p_level);
>         if (found_leaf) {
>                 /*
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 5664383a1a3..b41534dd500 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -586,6 +586,12 @@ static bool kvm_riscv_mmu_dirty_log_write_fault_fast=
(struct kvm *kvm,
>                         break;
>                 }
>
> +               /* Let the slow path handle host-side write protection an=
d CoW. */
> +               if (!(pte_val(old_pte) & KVM_GSTAGE_PTE_HOST_WRITABLE)) {
> +                       ret =3D false;
> +                       break;
> +               }
> +
>                 if (!dirty_marked) {
>                         mark_page_dirty_in_slot(kvm, memslot, gfn);
>                         dirty_marked =3D true;
> @@ -630,6 +636,7 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct k=
vm_memory_slot *memslot,
>         bool is_hugetlb;
>         bool unused =3D false;
>         bool writable;
> +       bool host_writable;
>         unsigned int vma_pageshift;
>         gfn_t gfn =3D gpa >> PAGE_SHIFT;
>         struct vm_area_struct *vma;
> @@ -714,6 +721,8 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct k=
vm_memory_slot *memslot,
>         if (is_error_noslot_pfn(hfn))
>                 return -EFAULT;
>
> +       host_writable =3D writable;
> +
>         /*
>          * If logging is active then we allow writable pages only
>          * for write faults.
> @@ -739,10 +748,12 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct=
 kvm_memory_slot *memslot,
>         if (writable) {
>                 mark_page_dirty_in_slot(kvm, memslot, gfn);
>                 ret =3D kvm_riscv_gstage_map_page(&gstage, pcache, gpa, h=
fn << PAGE_SHIFT,
> -                                               vma_pagesize, false, true=
, out_map);
> +                                               vma_pagesize, false, true=
, host_writable,
> +                                               out_map);
>         } else {
>                 ret =3D kvm_riscv_gstage_map_page(&gstage, pcache, gpa, h=
fn << PAGE_SHIFT,
> -                                               vma_pagesize, true, true,=
 out_map);
> +                                               vma_pagesize, true, true,=
 host_writable,
> +                                               out_map);
>         }
>
>         if (ret)
> @@ -750,7 +761,7 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct k=
vm_memory_slot *memslot,
>
>  out_unlock:
>         kvm_release_faultin_page(kvm, page,
> -                                unused || (ret && ret !=3D -EEXIST), wri=
table);
> +                                unused || (ret && ret !=3D -EEXIST), hos=
t_writable);
>         write_unlock(&kvm->mmu_lock);
>         return ret;
>  }
>
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> prerequisite-patch-id: aea68332f05283074bb715e7dde093a2a316a51a
> --
> 2.52.0
>
