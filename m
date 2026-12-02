Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223067;
	b=5O7tp30d2BlvuAO+yM7qiGiKwSygNSAIaV8d6AbIMpuFCOzF77+0+twGmv7cr/2FJlrO
	 6528kk6kvNnQOzRKdMsuXiMD0AFy2Z7HVy6B6QusZJo18k1zxQJ/WOS56Fq15I6Oj/txk
	 V9QJBknc/UyvU/jGxM5lFrR5W4OjtErQm7zk9EdioP00DsNOatJp9Kehgigv4/3qbq4iy
	 pBEXI8UnadUoUPko+9zH1Il1RBeXfBxZ9zQW/rifT3N0Arif8lguRdFtXbuDgS2r9ZO+i
	 GJmKfeaBFDOrjzUnX+AFiSoNH59lBu3ZnXI7msU0bUkONvUgFXDAdYlS8NVbauVy0YQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tvGNUtC9q24jokzjwLPGo97AT9zlImtNDTWpqlx1n9A=;
	b=rE4Ks6LCdLDqz5ng8Qp6AHWNSGrVxYtrRH4uLP1v4kJoKw8amf+eRcIt1HW3zpO+H2t5
	 rayQdeeyQoCHuK3VimsW02Aox1QOeM8vvjjUsSmLbJeRnNXek+6RSBTodSX5cMUdEOaZD
	 iSESFczo10TN1bnw765z1I55o0+usWTZ97y0IzOwNzm8Mm1QxWpe9C+o3jZ2xlgBH0UU/
	 vOUK30G2vSeFl8egSZhtjeubnyLhJKtnkbysAOegMpYkCZVDPnP3ggvPCzpy4GDGxw1pc
	 bXCTHdXviJxhMwn2QfVY3c02OCph2OOrCcSP59XFgoxiryAL+tCiSBQLtfPAI3x0HaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=LiwVqPjr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A56D606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A56D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=LiwVqPjr
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afebb70b8dso1471281fa.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:51:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796223065; cv=none;
        d=google.com; s=arc-20260327;
        b=jvwLIa8e9DbfuTVKQOBEmz8WFILwKYvBL4/lBo07hKcS72/8zOpm3naCAWPqhiBDCx
         WiAClwljMOEx65pxcPUlDLENSytH1QaisAYkDGCCVVKzSOqytzIHgLvDIMd2RMam9wgc
         0+VIVQO28CSh5YUt7xRn/5FPOYgSN1lx+ITBPDpl6l6GuaGVkE9evC97D9GBuihUbeVP
         IE63oelP4SQKnN0lo/7hDpe7NYP/1NXzZ3LeCBRTlbpheWVbHvcCKNq+PQoUilDKyZb9
         +af6PfXpteYvNbP9O2K0zfy8vBa9ZEmCZC6EkModYsr3Utp32GUO7fsoj7syKL/pxQAo
         I5WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tvGNUtC9q24jokzjwLPGo97AT9zlImtNDTWpqlx1n9A=;
        fh=GlmzXsE0xc70xZ+lVcELYdhcZEEKOvrpuSxQ+KVyfyA=;
        b=VOEzDztBpQK0p6VBJ1dxibY87oAbFvUnIcuowxZiakSEibzaqkYcXaKCIFHxHpqrDQ
         P5+8O0TzNf6I8YkB3pBbwEi8R7TBi44lVJeVAVi01oSq5Y+KNSH/MD5jX4Eh+5FoqbdV
         ZFEO32HiRPxnbUfgokeWcAju4lFgcJvcCmfIEUkEviXXwhKceun4YwE3su8CidpiZM4q
         nBspgeVCk5B9yHw0ea44rxwbEmAAn+tIzhyopiyAWnZ8xKLGPfUXiBOYfYANHMGl1sm5
         rQAkvrdP6zHXG86Q735OANLWRE6ONIXPB89NQYGnyy2omhuB7n2zh44djMwosQAyCFRR
         RjZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796223065; x=1796827865; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tvGNUtC9q24jokzjwLPGo97AT9zlImtNDTWpqlx1n9A=;
        b=LiwVqPjrE7uhlhmbiW8Ta7BEJ6lCz6Q5NogOxmQHiDb8Peqo/t//N3GKzacUNQBwz5
         oKkifZWntO5+aueIW4gleYSkzKipQ2DJ+iHbjyGRch+Tp+pGRpKNme17UIT/0L60YLT2
         Ywmpx7c78OIfO1ocsYcPyCEweSuP1Dvc0xq+9pOtNJ8JXlKvBEkewg2dwsu7hb1BsTNu
         70ctmbyDOLuQ79fPexVTwE8OnXE717B7M6Oe9chwomdaHrKwZqgZiMT6Jjdr/1Ms7pUj
         VcrtR8MUXQMj1aI/4scmyfwFlULe/0fs/bIQqUMyexr2d9ljW6V1la2f2m8jX8dneHwZ
         lqXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223065; x=1796827865;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tvGNUtC9q24jokzjwLPGo97AT9zlImtNDTWpqlx1n9A=;
        b=PAKY6ef2JKhB4RAQ++PzONVn0/Y4FRVr/mhgCkgC9tp5kRjpgqqfvj/U5rhR+swCD5
         CPSqLkaR2eVwml/XTvZfeVwZ64FfODWUKHW/WHamSGLTn2VtiZMadjpRQBNKZynlcGlt
         fj9wWi94TrXyluyUoS7lHLuJ5j4GqL9GxByPskTpF9a9XVV75DHG8SIYvsvH6xvRuJrm
         jyCiWoD1MI1iem823+jqfbfCjTzWBRgP8UziRSI0pEDAIQ928ehfdz5NBd5HyXx2S0du
         E/Ngr1JhzZac9pPaSxqSrzKPBeqnC0j0phMi5WVJCsuaSYvZIwpMM7RPjKkZbNAJID5j
         RJYw==
X-Forwarded-Encrypted: i=1; AL+hErFm8wfxLPDbdUEHhiAtQrVVxtrtgNZ3D7VVpt57+wEuV4q5GLkRTooNNYFN7y021s9lSCf1knu11fjY5E8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XhIoYIadSOIVfKUoKrh0QmXOsf1pssTr+XzJzKBNaTqTlAvbe
	06DMzddKKIaNkG7sC9MTlngVfNqDoRHQOnU2z1bZ2X0hDN8t4DGznzLZq9yvx9xPN/GTWBRxbrV
	k1k7hhdJWOlKMjJ7D8ETCoC70sCcBa4ddIU0SiPdyeg==
X-Gm-Gg: AZFdTZf9+m8yrqP5A/2cKN1CBldobW+AFd7NlGItpMwKP+hFXmou4zlwDcLJHOhLAj8
	H+HX9BstU7APcMT2Ai3AB0Q9udGhKLZi6vDk9MwOLdHgEupTnfTjbbrHDa6ZLCiKPtZaQQQHhub
	0M6DaIPWn7fAZ3x39gCurKnaMqk08mamxWu9qTIo8mc1tg62d66oWaShjTJ677qKpReyACHA7Du
	0bNKBcaE9ZEGNMOcotWdeBpJ4Tfn6hA4n4SGtEcv/MW/fSTp2CtlEMuvJelAo2OG56sRcdt8kwv
	Vukc+kgYbbJFxAustHH+yub0LD6qxaTsb9ouEvBReKyp6Ag47I5Xkm1fvT4tm0d3kZtFUZVEExy
	alBywPYc/OmP+xBVts7Aqk4alRrAiPBO+cv79flcXtuXEapIIBB+93TK79lX60y1z+kmNy8mRHM
	Nzyl0KykbvbEXet1XPVMkQMBHpy12b11WYn6CK4lgkB06rbhagYzKF
X-Received: by 2002:a05:651c:1595:b0:3a6:48ce:2b05 with SMTP id
 38308e7fff4ca-3ae7fa41479mr122557251fa.24.1796223065099; Wed, 02 Dec 2026
 06:51:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAAhSdy0uDmEQ+id-qb+FL3_45RNxGno0FuuZohKN=CKyxQVtuw@mail.gmail.com>
 <20261130102644.928941-1-qican5708@163.com>
In-Reply-To: <20261130102644.928941-1-qican5708@163.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:20:53 +0530
X-Gm-Features: Aa3M54qUAxBtNhpe8ky9uMQCXbo_0i9FCQX94Bnp6e6saDAZOQqvcndYG-kh3VY
Message-ID: <CAAhSdy1mzSu+zY5ZgQTCopUbFcuXhdZuMqVd1Ao7UkW_Xsv7MA@mail.gmail.com>
Subject: Re: [PATCH v4] KVM: riscv: Allow rescheduling during G-stage range unmap
To: Can Qi <qican5708@163.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, kvm-riscv@lists.infradead.org, 
	kvm@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 3:57=E2=80=AFPM Can Qi <qican5708@163.com> wrote:
>
> Removing a populated memslot can require walking a large G-stage range
> while holding mmu_lock. Allow this path to use the existing write-lock
> reschedule helper.
>
> Take the shared root snapshot under mmu_lock for lock-based walkers.
> Lockless aging continues to take its snapshot under RCU. Verify the
> root before walking again after dropping the lock.
>
> Flush pending invalidations before yielding so that a concurrent
> invalidator cannot miss PTEs cleared by the current walker. Return the
> length of the remaining range that needs a flush so the memslot and
> MMU notifier paths flush only that range under mmu_lock.
>
> Keep the recursive teardown and RCU freeing of page tables. Request
> the full VM flush before dropping mmu_lock on root detach so another
> invalidator cannot return early after observing a detached root.
>
> Codex assisted with implementation and validation. Sashiko identified
> the redundant final range flush during review.
>
> Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
> Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
> Signed-off-by: Can Qi <qican5708@163.com>
> ---
> Changes in v4
>
> - Rebase onto the RISC-V KVM queue at Anup's request.
> - Keep lockless aging under RCU and preserve recursive G-stage
>   teardown and deferred page-table freeing. Limit the new
>   rescheduling to memslot range unmap. The existing MMU notifier
>   reschedule path now flushes pending invalidations before yielding.
> - Drop the split page cache change because the queue already frees
>   the cache in kvm_arch_destroy_vm().
>
> Changes in v3
>
> - Flush only the unflushed tail in the memslot and MMU notifier paths.
>
> Changes in v2
>
> - Skip a final range flush when there are no pending invalidations.
>
> Testing
>
> - Cross-built RV64 vmlinux, Image and modules.
> - QEMU 10.0.0 with two CPUs passed guest_print_test,
>   memslot_modification_stress_test and dirty_log_test, also with
>   lockdep enabled. An MMU stress run with lockdep and a competing
>   CPU-bound task timed out.
> - mmu_stress_test -c 2 -m 2 -s 1 passed with lockdep disabled
>   and without the competing task.
> - The trace showed a final memslot flush of 185558 pages out of
>   262144 after yielding.
> - The trace showed a final MMU notifier flush of 68495 pages out of
>   131072 after yielding.
>
>  arch/riscv/include/asm/kvm_gstage.h | 18 ++++--
>  arch/riscv/kvm/gstage.c             | 35 +++++++---
>  arch/riscv/kvm/mmu.c                | 99 ++++++++++++++---------------
>  3 files changed, 88 insertions(+), 64 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm=
/kvm_gstage.h
> index bff1c3812..07e3a8c86 100644
> --- a/arch/riscv/include/asm/kvm_gstage.h
> +++ b/arch/riscv/include/asm/kvm_gstage.h
> @@ -80,8 +80,9 @@ enum kvm_riscv_gstage_op {
>  bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
>                              pte_t *ptep, u32 ptep_level, enum kvm_riscv_=
gstage_op op);
>
> -bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
> -                                 gpa_t start, gpa_t size, bool may_block=
);
> +/* Return the number of trailing pages to flush, or zero if none remain.=
 */
> +u64 kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
> +                                gpa_t start, gpa_t size, bool may_block)=
;
>
>  bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage);
>
> @@ -111,13 +112,22 @@ static inline unsigned long kvm_riscv_gstage_mode(u=
nsigned long pgd_levels)
>         }
>  }
>
> -static inline void kvm_riscv_gstage_init(struct kvm_gstage *gstage, stru=
ct kvm *kvm)
> +/* Protect the shared page tables with mmu_lock or RCU for lockless agin=
g. */
> +static inline bool kvm_riscv_gstage_init(struct kvm_gstage *gstage, stru=
ct kvm *kvm)
>  {
> +       RCU_LOCKDEP_WARN(!lockdep_is_held(&kvm->mmu_lock) && !rcu_read_lo=
ck_held(),
> +                        "G-stage walk without mmu_lock or RCU");
> +
> +       gstage->pgd =3D READ_ONCE(kvm->arch.pgd);
> +       if (!gstage->pgd)
> +               return false;
> +

The kvm_riscv_gstage_init() is going to be used nested virtualization
where we have separate per-VCPU shadown page table so these
changes will break that.

Drop these changes in kvm_riscv_gstage_init().

>         gstage->kvm =3D kvm;
>         gstage->flags =3D 0;
>         gstage->vmid =3D READ_ONCE(kvm->arch.vmid.vmid);
> -       gstage->pgd =3D READ_ONCE(kvm->arch.pgd);
>         gstage->pgd_levels =3D kvm->arch.pgd_levels;
> +
> +       return true;
>  }
>
>  #endif
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 66e25b6b4..d200eacda 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -440,8 +440,8 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstag=
e, gpa_t addr,
>         return flush;
>  }
>
> -bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
> -                                 gpa_t start, gpa_t size, bool may_block=
)
> +u64 kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
> +                                gpa_t start, gpa_t size, bool may_block)
>  {
>         int ret;
>         pte_t *ptep;
> @@ -449,9 +449,19 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage =
*gstage,
>         bool found_leaf;
>         unsigned long page_size;
>         gpa_t addr =3D start, end =3D start + size;
> -       bool flush =3D false;
> +       gfn_t last_flush_gfn =3D start >> PAGE_SHIFT;
> +       bool pending_flush =3D false;
> +
> +       if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL))
> +               lockdep_assert_held_write(&gstage->kvm->mmu_lock);
>
>         while (addr < end) {
> +               /* A concurrent teardown may have freed the root while un=
locked. */
> +               if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) &&
> +                   (!gstage->kvm->arch.pgd ||
> +                    gstage->pgd !=3D gstage->kvm->arch.pgd))
> +                       break;
> +
>                 found_leaf =3D kvm_riscv_gstage_get_leaf(gstage, addr, &p=
tep, &ptep_level);
>                 ret =3D gstage_level_to_page_size(gstage, ptep_level, &pa=
ge_size);
>                 if (ret)
> @@ -460,10 +470,10 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage=
 *gstage,
>                 if (!found_leaf) {
>                         addr =3D ALIGN(addr + 1, page_size);
>                 } else {
> -                       if (!(addr & (page_size - 1)) && ((end - addr) >=
=3D page_size))
> -                               flush |=3D kvm_riscv_gstage_op_pte(gstage=
, addr, ptep,
> +                       if (!(addr & (page_size - 1)) && ((end - addr) >=
=3D page_size)) {
> +                               pending_flush |=3D kvm_riscv_gstage_op_pt=
e(gstage, addr, ptep,
>                                                                  ptep_lev=
el, GSTAGE_OP_CLEAR);
> -                       else {
> +                       } else {
>                                 WARN_ONCE(1, "Skip unmap range addr: %#ll=
x, end: %#llx, page_size: %#lx\n",
>                                                 addr, end, page_size);
>                         }
> @@ -474,12 +484,21 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage=
 *gstage,
>                 /*
>                  * If the range is too large, release the kvm->mmu_lock
>                  * to prevent starvation and lockup detector warnings.
> +                * Flush first so another invalidator cannot miss cleared=
 PTEs.
>                  */
> -               if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_bloc=
k && addr < end)
> +               if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_bloc=
k && addr < end &&
> +                   (need_resched() || rwlock_needbreak(&gstage->kvm->mmu=
_lock))) {
> +                       if (pending_flush) {
> +                               kvm_flush_remote_tlbs_range(gstage->kvm, =
last_flush_gfn,
> +                                                           (addr >> PAGE=
_SHIFT) - last_flush_gfn);
> +                               pending_flush =3D false;
> +                       }
> +                       last_flush_gfn =3D addr >> PAGE_SHIFT;
>                         cond_resched_rwlock_write(&gstage->kvm->mmu_lock)=
;
> +               }
>         }
>
> -       return flush;
> +       return pending_flush ? (end >> PAGE_SHIFT) - last_flush_gfn : 0;
>  }
>
>  /*
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index dee36dc77..31eb667ea 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -26,12 +26,11 @@ static void mmu_wp_memory_region(struct kvm *kvm, int=
 slot)
>         phys_addr_t start =3D memslot->base_gfn << PAGE_SHIFT;
>         phys_addr_t end =3D (memslot->base_gfn + memslot->npages) << PAGE=
_SHIFT;
>         struct kvm_gstage gstage;
> -       bool flush;
> -
> -       kvm_riscv_gstage_init(&gstage, kvm);
> +       bool flush =3D false;
>
>         write_lock(&kvm->mmu_lock);
> -       flush =3D kvm_riscv_gstage_wp_range(&gstage, start, end);
> +       if (kvm_riscv_gstage_init(&gstage, kvm))
> +               flush =3D kvm_riscv_gstage_wp_range(&gstage, start, end);
>         write_unlock(&kvm->mmu_lock);
>         if (flush)
>                 kvm_flush_remote_tlbs_memslot(kvm, memslot);
> @@ -44,7 +43,7 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa, p=
hys_addr_t hpa,
>         pgprot_t prot;
>         unsigned long pfn;
>         phys_addr_t addr, end;
> -       unsigned long pgd_levels =3D kvm->arch.pgd_levels;
> +       unsigned long pgd_levels =3D kvm_riscv_gstage_max_pgd_levels;
>         struct kvm_mmu_memory_cache pcache =3D {
>                 .gfp_custom =3D (in_atomic) ? GFP_ATOMIC | __GFP_ACCOUNT =
: 0,
>                 .gfp_zero =3D __GFP_ZERO,
> @@ -52,8 +51,6 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa, p=
hys_addr_t hpa,
>         struct kvm_gstage_mapping map;
>         struct kvm_gstage gstage;
>
> -       kvm_riscv_gstage_init(&gstage, kvm);
> -
>         end =3D (gpa + size + PAGE_SIZE - 1) & PAGE_MASK;
>         pfn =3D __phys_to_pfn(hpa);
>         prot =3D pgprot_noncached(PAGE_WRITE);
> @@ -72,7 +69,10 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa, =
phys_addr_t hpa,
>                         goto out;
>
>                 write_lock(&kvm->mmu_lock);
> -               ret =3D kvm_riscv_gstage_set_pte(&gstage, &pcache, &map);
> +               if (kvm_riscv_gstage_init(&gstage, kvm))
> +                       ret =3D kvm_riscv_gstage_set_pte(&gstage, &pcache=
, &map);
> +               else
> +                       ret =3D -EFAULT;
>                 write_unlock(&kvm->mmu_lock);
>                 if (ret)
>                         goto out;
> @@ -88,12 +88,11 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa,=
 phys_addr_t hpa,
>  void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long siz=
e)
>  {
>         struct kvm_gstage gstage;
> -       bool flush;
> -
> -       kvm_riscv_gstage_init(&gstage, kvm);
> +       bool flush =3D false;
>
>         write_lock(&kvm->mmu_lock);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false)=
;
> +       if (kvm_riscv_gstage_init(&gstage, kvm))
> +               flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size=
, false);
>         write_unlock(&kvm->mmu_lock);
>
>         if (flush)
> @@ -146,7 +145,7 @@ static bool mmu_split_huge_pages(struct kvm_gstage *g=
stage,
>                         write_lock(&kvm->mmu_lock);
>                 }
>
> -               if (!kvm->arch.pgd)
> +               if (!kvm->arch.pgd || gstage->pgd !=3D kvm->arch.pgd)
>                         return flush;
>
>                 flush |=3D kvm_riscv_gstage_split_huge(gstage, pcache, ad=
dr, 0, false);
> @@ -167,7 +166,8 @@ void kvm_arch_mmu_enable_log_dirty_pt_masked(struct k=
vm *kvm,
>         phys_addr_t end =3D (base_gfn + __fls(mask) + 1) << PAGE_SHIFT;
>         struct kvm_gstage gstage;
>
> -       kvm_riscv_gstage_init(&gstage, kvm);
> +       if (!kvm_riscv_gstage_init(&gstage, kvm))
> +               return;
>
>         kvm_riscv_gstage_wp_pt_masked(&gstage, base_gfn, mask);
>
> @@ -205,16 +205,15 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
>         gpa_t gpa =3D slot->base_gfn << PAGE_SHIFT;
>         phys_addr_t size =3D slot->npages << PAGE_SHIFT;
>         struct kvm_gstage gstage;
> -       bool flush;
> -
> -       kvm_riscv_gstage_init(&gstage, kvm);
> +       u64 nr_pages =3D 0;
>
>         write_lock(&kvm->mmu_lock);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false)=
;
> +       if (kvm_riscv_gstage_init(&gstage, kvm))
> +               nr_pages =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, s=
ize, true);
> +       if (nr_pages)
> +               kvm_flush_remote_tlbs_range(kvm, slot->base_gfn + slot->n=
pages - nr_pages,
> +                                           nr_pages);
>         write_unlock(&kvm->mmu_lock);
> -       if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
> -                                           size >> PAGE_SHIFT);
>  }
>
>  static void mmu_split_memory_region(struct kvm *kvm, int slot)
> @@ -224,12 +223,11 @@ static void mmu_split_memory_region(struct kvm *kvm=
, int slot)
>         phys_addr_t start =3D memslot->base_gfn << PAGE_SHIFT;
>         phys_addr_t end =3D (memslot->base_gfn + memslot->npages) << PAGE=
_SHIFT;
>         struct kvm_gstage gstage;
> -       bool flush;
> -
> -       kvm_riscv_gstage_init(&gstage, kvm);
> +       bool flush =3D false;
>
>         write_lock(&kvm->mmu_lock);
> -       flush =3D mmu_split_huge_pages(&gstage, start, end);
> +       if (kvm_riscv_gstage_init(&gstage, kvm))
> +               flush =3D mmu_split_huge_pages(&gstage, start, end);
>         write_unlock(&kvm->mmu_lock);
>
>         if (flush)
> @@ -332,20 +330,17 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>  bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
>  {
>         struct kvm_gstage gstage;
> -       bool flush;
> -
> -       if (!kvm->arch.pgd)
> -               return false;
> +       u64 nr_pages;
>
>         lockdep_assert_held_write(&kvm->mmu_lock);
>
> -       kvm_riscv_gstage_init(&gstage, kvm);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, range->start << P=
AGE_SHIFT,
> -                                            (range->end - range->start) =
<< PAGE_SHIFT,
> -                                            range->may_block);
> -       if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, range->start,
> -                                           range->end - range->start);
> +       if (!kvm_riscv_gstage_init(&gstage, kvm))
> +               return false;
> +       nr_pages =3D kvm_riscv_gstage_unmap_range(&gstage, range->start <=
< PAGE_SHIFT,
> +                                               (range->end - range->star=
t) << PAGE_SHIFT,
> +                                               range->may_block);
> +       if (nr_pages)
> +               kvm_flush_remote_tlbs_range(kvm, range->end - nr_pages, n=
r_pages);
>         return false;
>  }
>
> @@ -357,8 +352,7 @@ static bool kvm_riscv_age_gfn(struct kvm *kvm, struct=
 kvm_gfn_range *range,
>         guard(rcu)();
>         lockdep_assert_not_held(&kvm->mmu_lock);
>
> -       kvm_riscv_gstage_init(&gstage, kvm);

Drop all these kvm_riscv_gstage_init() related changes.

> -       if (!gstage.pgd)
> +       if (!kvm_riscv_gstage_init(&gstage, kvm))
>                 return false;
>
>         return kvm_riscv_gstage_age_range(&gstage, range->start << PAGE_S=
HIFT,
> @@ -549,12 +543,12 @@ static bool kvm_riscv_mmu_dirty_log_write_fault_fas=
t(struct kvm *kvm,
>         bool dirty_marked =3D false;
>         bool ret;
>
> -       kvm_riscv_gstage_init(&gstage, kvm);
>         mmu_seq =3D kvm->mmu_invalidate_seq;
>
>         read_lock(&kvm->mmu_lock);
>
> -       if (mmu_invalidate_retry_gfn(kvm, mmu_seq, gfn)) {
> +       if (!kvm_riscv_gstage_init(&gstage, kvm) ||
> +           mmu_invalidate_retry_gfn(kvm, mmu_seq, gfn)) {
>                 ret =3D false;
>                 goto out_unlock;
>         }
> @@ -634,8 +628,6 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct k=
vm_memory_slot *memslot,
>         struct kvm_gstage gstage;
>         struct page *page;
>
> -       kvm_riscv_gstage_init(&gstage, kvm);
> -
>         /* Setup initial state of output mapping */
>         memset(out_map, 0, sizeof(*out_map));
>
> @@ -643,8 +635,8 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct k=
vm_memory_slot *memslot,
>             kvm_riscv_mmu_dirty_log_write_fault_fast(kvm, memslot, gpa, o=
ut_map))
>                 return 0;
>
> -       /* We need minimum second+third level pages */
> -       ret =3D kvm_mmu_topup_memory_cache(pcache, kvm->arch.pgd_levels);
> +       /* Size the cache before acquiring the shared root under mmu_lock=
. */
> +       ret =3D kvm_mmu_topup_memory_cache(pcache, kvm_riscv_gstage_max_p=
gd_levels);
>         if (ret) {
>                 kvm_err("Failed to topup G-stage cache\n");
>                 return ret;
> @@ -718,6 +710,11 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct =
kvm_memory_slot *memslot,
>
>         write_lock(&kvm->mmu_lock);
>
> +       if (!kvm_riscv_gstage_init(&gstage, kvm)) {
> +               ret =3D -EFAULT;
> +               goto out_unlock;
> +       }
> +
>         if (mmu_invalidate_retry(kvm, mmu_seq)) {
>                 unused =3D true;
>                 goto out_unlock;
> @@ -831,24 +828,22 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>  {
>         struct kvm_gstage gstage;
>         void *pgd =3D NULL;
> -       bool flush =3D false;
>
>         write_lock(&kvm->mmu_lock);
> -       if (kvm->arch.pgd) {
> -               kvm_riscv_gstage_init(&gstage, kvm);
> -               flush =3D kvm_riscv_gstage_unmap_all(&gstage);
> -               pgd =3D READ_ONCE(kvm->arch.pgd);
> +       if (kvm_riscv_gstage_init(&gstage, kvm)) {
> +               kvm_riscv_gstage_unmap_all(&gstage);
> +               pgd =3D gstage.pgd;
>                 /*
>                  * Keep pgd_levels unchanged for lockless walkers that al=
ready
>                  * observed the old root.
>                  */
>                 WRITE_ONCE(kvm->arch.pgd, NULL);
>                 kvm->arch.pgd_phys =3D 0;
> -       }
> -       write_unlock(&kvm->mmu_lock);
>
> -       if (flush)
> +               /* Synchronize before another invalidator can see the det=
ached root. */
>                 kvm_flush_remote_tlbs(kvm);
> +       }
> +       write_unlock(&kvm->mmu_lock);
>
>         if (pgd)
>                 call_rcu(&virt_to_page(pgd)->rcu_head, kvm_riscv_mmu_free=
_pgd_rcu);
>
> base-commit: bd68956997dddcc3b1a7dd2fadadf584529027a1
> --
> 2.56.1
>

Regards,
Anup
