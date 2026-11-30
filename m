Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796014655;
	b=ZMAGD4Q5lLPPgykrC/pu30eCaqPTQ8gQ6OE1k3dmkccnXY+EejPk598FI4mV/LFRAu0r
	 Fk76OjFZZgylLSHRQ4/AA2PyZ/00K81hHBCdH+U7OPsHYf1j9wlw+H/mkdohBW+PPbZPf
	 CWcbmZVx+T90LEwfPX2z20TNU99MoA/X/HE8uxc8JFidmU6yF4+XT83XDyCjSlqmWuB+u
	 UN6DitBu5K4iJ2SZq3UP/k/dM8ihPkigh6aqZ2p/xBMs1heVGrhd82I2kHWE/thL+6hA+
	 zqPqJuXp4hIF/jrnQ0wESUc0KgkKCdXuqTRuifMHuccdLyHhWkBWdBuoWxixcPDN9NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
	b=hVv1T6wVDPdYUKQKBzDyZgGK87C2BJ9n6YV1Afb3xgOMkLuKiWeGxALV2Qf5aHhAIU2s
	 W8X6ddeXQ0Td/StUE08298IHs5NaPoXs/xDojnn6e5GEuXzmgnUfmG806gAeCamD73coV
	 bWo+1vVMCF7gOuOJbXdxKHv3S9F4CMsDLaipTB/BHwF+gPXLLt4y7xp4lKbZh+3BbvsWA
	 EzpkAiuLx6ORlFismRZ6mWQYnM2AwF9jJayOuioXthneCxRpNjAoi8UItgQ4B/3NbAbIf
	 Ng+nMqpI9oLV3jGoJ5MzoTMtaKhH2RcLVp807RjikMSWJC+1XIQ8jvXL3OCIOl6mQ2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gHozJM9X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45727606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45727606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gHozJM9X
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso4283400f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:57:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796014652; cv=none;
        d=google.com; s=arc-20260327;
        b=pMrTI+EXb5veUprV7FrOKFRmCVJ7aFdD0AkgSO1mtuBlP+cA+6gSg6naSwFEhb/7wx
         8t7ijMr7zZqFxdu/bL8SCq9qmiEQqE8rCuH5KPWBqB7OSXhCWK0LPvPQANx+btOt0VuN
         rl4g0ujHHI2CqXpdVTeSAWprgOxCUPWkbHDO2O/bm8jxNu3aP+0jHbFTnPWxIk/2kfxl
         e2KEWbtjutp4kSGlwHjWdjSyz4O0SJphr+zA13UCmoPnnyQkitSZlHP2I8hW/iGRk9m2
         ttKd5+Kd8KY/KVli7xv6gjYK/tGIFXpqVEhfX0DLT7shv+K3HWghxq1T6aB3brR9IIaO
         BpsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        fh=U+jDJw9qlbBk326/j3tujx7o2GwUTYmdCrKi+EvG4Rw=;
        b=XHXjSBtk5zTDBhVZzVIeWxwS+PlmGAfulZdDx8f6MV4VPFZP3gRiRc990ijL9uLkw3
         FpFo9Z/9kCP5GX+vCiL9NBSDrPJrGPoFia45Xat1YFdlVFrBBhFV6j5bGG2QaZKbjdL7
         VSP6Pdf/1HRCfGNHTuWoE+EKekLMJewBu68saCoSljPxspMdFoCSTcqdLvv1Kn/mdFqT
         auQGy9O/PWRQkeskV1Dj3ri+CHILB3D/eBf/VROoQjJ1qmr8fagMTjJZglZK1eDSAOcm
         hDZpYfX41bMyRMp3arv7QjqIiNPhgZHQO4pF63aDSpwHbzYGgsC7j0SZaArirpuRCf0t
         HOFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796014652; x=1796619452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        b=gHozJM9XvTF4W+B5uFhT2KvXfTRK7oFClIH8ubUSypsYXM6l7EErd2pIo5boNGNX3N
         mthHOWXYybyJyhn7PoVFhw2uv69YOtesC219I1ZdGyajUNjXjlDABInxoneXncFIy09e
         +9jzyoYK9Bw1XNVFItmq0mY3xJT6+ewYPjdVe7kJSnL0BckRYTp09Am44YhhlRcL1U4g
         +iJMb82rCK0kYjHj9rNPdare8E3vcBHI0115PSYd9DZBODPtXRK5d1I1LOkuhrLGIrKK
         Tm17oq7mRnu8ehJUNIpaHVzEM6lwaJO7ZzPl13sKi4iFmLHbwsh3dNBqurfHX02EU6ru
         jnlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014652; x=1796619452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        b=WLw96qbnnh1+sY4aj8kunWycG2OWqfhrraDStjbjsJTPeiOlWwHKDVz6rGDKQri0BD
         NnvBNEt6EJZmsmGcD8t041WtnoENO0UvVY5BPpAo7G75pYJTMwAOFhqkk0qMK4qXn1rk
         1gm5+SI3DBdrTGTOgNQAn7xi2FDLutUB+6dS0LbdNtmR+jmRRFIa+koxy4JD6E88EtCF
         lOcroOenqB3lGxMlkIwzG9S2QEX2UZWxTvAPLAoHt/QKk0Tj74KTqaRBfHCNsrTtsMgf
         GOafBuGajIxoUnwk1OWDAL3NFCcfNOxcpXTpU/bo1eW1ClQHr519czIp0rXse2QAUQK7
         fOpQ==
X-Forwarded-Encrypted: i=1; AL+hErGqSbvKEYpAlTBWPipWkuQzQHFN5ND+k3N+DILmGaXvveVfJFqkEn2vDlBRisIFWmSwkIjnRH/ratDOeD0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9whpuC3KHgdFFkzQiT1Lo2pGynqehdglDo1G7J1FDIYxV0Eo98
	cVpOvGdSY0aj999kaBs+xVJIfYYLjRAz8JuerLEMbyqPAIJnZzluWx9QciqXRUzSVSv556s45wI
	2uYb6aSFxB3P3yYGq/uKArGPZPnUJx/maHXT3sD9X9A==
X-Gm-Gg: AZFdTZesCrk4/s+ymUtBuDBgukSduTDK9RNqQ/sClIHaAUF4Qm/xiy/tRwP+T2rgGQe
	f5dl9iivK/g6ojeUqgLtVvKyk7ZmoSaEf5jQMPdKHvYSfYsJWxmN1ZtuFweyPMAJjUAuuKhDcTS
	Hzjt//jdoxsLjeMyMjFmCWtm2mk+xVKsDx1bMrEF+PYZRaw5IQnz1lx+LdxAMM/I9ABuCjkifbN
	n/rqYAaQIxZp1JmtvvWx0kPyYq117r5fEKYq2iHiwUVhuLb6EtTEPmHQxk6yh8/3ugaVM1Istiy
	gyT3NzJPDYear3Ah2P7ArdWBog6/8vMpH1odS1u0FzQF8BkiqucSkG9QoR3eWGXiwCldvDJ9L3g
	YGWqZk2d9y1rJiW6qThC+aq/P3/ey2G81E5NUeWMZvrVJi1PnHcjzbwvM9sQJCfoqspdI1GKrFd
	DV//msZxufTkSRBylLn4CqbvT4ZJGflY0sCJx2E5vEzyfHK5i4k2JH304r
X-Received: by 2002:a05:6000:2383:b0:492:aff5:da4d with SMTP id
 ffacd0b85a97d-4aa545e244fmr86326747f8f.7.1796014652567; Sun, 29 Nov 2026
 20:57:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126013724.2533363-1-tanchi25@mails.ucas.ac.cn>
In-Reply-To: <20261126013724.2533363-1-tanchi25@mails.ucas.ac.cn>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 30 Nov 2026 10:27:21 +0530
X-Gm-Features: Aa3M54oIrBjCoEOJ-cFo7n5d8rciUVe-wcl8LjcBX5Byr3CKBw90d_8bUGeIIyo
Message-ID: <CAAhSdy2L+ZSV8n77J7-XNbKSFbqbqbuh8f-cT=DWEe-K6P-21g@mail.gmail.com>
Subject: Re: [PATCH v2] RISC-V: KVM: Account G-stage page table memory
To: Tan Chi <tanchi25@mails.ucas.ac.cn>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, tj@kernel.org, hannes@cmpxchg.org, 
	mkoutny@suse.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, yosry@kernel.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	cgroups@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, lkp@intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 7:07=E2=80=AFAM Tan Chi <tanchi25@mails.ucas.ac.cn>=
 wrote:
>
> RISC-V KVM currently does not account G-stage page table memory
> in NR_SECONDARY_PAGETABLE.
>
> Use kvm_account_pgtable_pages() to account for the allocation and
> freeing of the root and lower-level page tables, including those
> allocated when splitting huge page mappings.
>
> This makes G-stage page table memory usage visible through
> SecPageTables in /proc/meminfo and sec_pagetables in the cgroup
> memory.stat interface.
>
> Update the documentation accordingly.
>
> Tested on a RISC-V KVM host running under QEMU TCG with Sv57x4.
> The observed G-stage page table memory usage was:
>
>   100 empty VMs:                         1600 KiB
>   8 GiB sparsely mapped with 4 KiB pages: 16448 KiB
>   256 MiB mapped with 2 MiB pages:          36 KiB
>   After enabling dirty logging:           548 KiB
>
> The accounting in /proc/meminfo, /proc/vmstat and cgroup
> memory.stat matched the expected values and returned to zero
> after destroying the VMs.
>
> This reimplements the work originally proposed by Yosry Ahmed
> in 2022, adapted to the current G-stage MMU code.
>
> Link: https://lore.kernel.org/r/20220426053904.3684293-6-yosryahmed@googl=
e.com
>
> Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>

Please rebase this on latest riscv_kvm_queue and send v3

Regards,
Anup

> ---
> Changes in v2:
> - Use the allocation order to calculate the number of root page
>   table pages, fixing a Clang warning reported by the kernel test
>   robot.
>   https://lore.kernel.org/oe-kbuild-all/20261126015340.s7bzBtEB-lkp@intel=
.com/
>
>  Documentation/admin-guide/cgroup-v2.rst |  4 ++--
>  Documentation/filesystems/proc.rst      |  2 +-
>  arch/riscv/kvm/gstage.c                 |  6 +++++-
>  arch/riscv/kvm/mmu.c                    | 12 ++++++++----
>  4 files changed, 16 insertions(+), 8 deletions(-)
>
> diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admi=
n-guide/cgroup-v2.rst
> index 9e3c67b02ae2..c79d6432ecc3 100644
> --- a/Documentation/admin-guide/cgroup-v2.rst
> +++ b/Documentation/admin-guide/cgroup-v2.rst
> @@ -1591,8 +1591,8 @@ The following nested keys are defined.
>
>           sec_pagetables
>                 Amount of memory allocated for secondary page tables,
> -               this currently includes KVM mmu allocations on x86
> -               and arm64 and IOMMU page tables.
> +               this currently includes KVM mmu allocations on x86,
> +               arm64 and riscv and IOMMU page tables.
>
>           percpu (npn)
>                 Amount of memory used for storing per-cpu kernel
> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesyste=
ms/proc.rst
> index fa7a468e8edf..cd1a74da287c 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1208,7 +1208,7 @@ PageTables
>                Memory consumed by userspace page tables
>  SecPageTables
>                Memory consumed by secondary page tables, this currently i=
ncludes
> -              KVM mmu and IOMMU allocations on x86 and arm64.
> +              KVM mmu and IOMMU allocations on x86, arm64 and riscv.
>  NFS_Unstable
>                Always zero. Previously counted pages which had been writt=
en to
>                the server, but has not been committed to stable storage.
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 0aace3215d3e..f8841136d852 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -162,6 +162,7 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstag=
e,
>                                 return -ENOMEM;
>                         set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                               __pgprot(_PAGE_TABLE)));
> +                       kvm_account_pgtable_pages(next_ptep, 1);
>                 } else {
>                         if (gstage_pte_leaf(ptep))
>                                 return -EEXIST;
> @@ -357,6 +358,7 @@ bool kvm_riscv_gstage_split_huge(struct kvm_gstage *g=
stage,
>
>                 set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                 __pgprot(_PAGE_TABLE)));
> +               kvm_account_pgtable_pages(next_ptep, 1);
>
>                 if (flush)
>                         gstage_tlb_flush(gstage, current_level, addr);
> @@ -399,8 +401,10 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gsta=
ge, gpa_t addr,
>                 for (i =3D 0; i < PTRS_PER_PTE; i++)
>                         flush |=3D kvm_riscv_gstage_op_pte(gstage, addr +=
 i * next_page_size,
>                                                          &next_ptep[i], n=
ext_ptep_level, op);
> -               if (op =3D=3D GSTAGE_OP_CLEAR)
> +               if (op =3D=3D GSTAGE_OP_CLEAR) {
> +                       kvm_account_pgtable_pages(next_ptep, -1);
>                         put_page(virt_to_page(next_ptep));
> +               }
>         } else {
>                 old_pte =3D *ptep;
>                 if (op =3D=3D GSTAGE_OP_CLEAR)
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 6861c0e2728d..ab8d8c94a866 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -805,17 +805,18 @@ long kvm_arch_vcpu_pre_fault_memory(struct kvm_vcpu=
 *vcpu,
>  int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
>  {
>         struct page *pgd_page;
> +       int order =3D get_order(kvm_riscv_gstage_pgd_size);
>
>         if (kvm->arch.pgd !=3D NULL) {
>                 kvm_err("kvm_arch already initialized?\n");
>                 return -EINVAL;
>         }
>
> -       pgd_page =3D alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO,
> -                              get_order(kvm_riscv_gstage_pgd_size));
> +       pgd_page =3D alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO, order);
>         if (!pgd_page)
>                 return -ENOMEM;
>         kvm->arch.pgd =3D page_to_virt(pgd_page);
> +       kvm_account_pgtable_pages(kvm->arch.pgd, 1 << order);
>         kvm->arch.pgd_phys =3D page_to_phys(pgd_page);
>         kvm->arch.pgd_levels =3D kvm_riscv_gstage_max_pgd_levels;
>         kvm->arch.pgd_split_page_cache.gfp_zero =3D __GFP_ZERO;
> @@ -828,6 +829,7 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>         struct kvm_gstage gstage;
>         void *pgd =3D NULL;
>         bool flush =3D false;
> +       int order =3D get_order(kvm_riscv_gstage_pgd_size);
>
>         write_lock(&kvm->mmu_lock);
>         if (kvm->arch.pgd) {
> @@ -843,8 +845,10 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>         if (flush)
>                 kvm_flush_remote_tlbs(kvm);
>
> -       if (pgd)
> -               free_pages((unsigned long)pgd, get_order(kvm_riscv_gstage=
_pgd_size));
> +       if (pgd) {
> +               kvm_account_pgtable_pages(pgd, -(1 << order));
> +               free_pages((unsigned long)pgd, order);
> +       }
>  }
>
>  void kvm_riscv_mmu_update_hgatp(struct kvm_vcpu *vcpu)
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.53.0
>
