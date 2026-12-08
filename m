Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796742259;
	b=qgxbLLY21FHcrBf21mYoUqQnx2AA1FxMTWDZ1wUXOgckD85WNNPImgx+N5VAvHcPcX0a
	 jd++/0M9BtwcjOzVT5SsTF5qLLrjHD+nclzjqDrTV5F2o0NWELtiRflBrFQbUyctYnh8T
	 TuMe2apcq9HHpDq1dPQ8quGsDlfP2ROLQLL3YOGtytDFTiwUId6qE8jpbm5s6HZEOYvNN
	 kNU/JZ3+uf8SL0ueByjZw5EFnphjjRJADWGfOc04ZDHjQsfYViMv0fQ5VA4DoHu8+H8yu
	 qVtYetafAlnaleH2lpypXpHq5zWMGo3R4Nz7qxC9U0xwsJoDkVNLqFMneyMOwaurVsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XAE7/c2H1+rvuIPLteABf/ocPr90LKLSUM38YI6z2ys=;
	b=gfe8dOqRrTKSJqtHBMTuMcc0pSkxEhXhBRyvjvH9P3tHlw75/Jkq8giocwQL3FrFxPf4
	 bU0l/TjP7rfiOLseAtlCrZ7bTb4B0BKqvUDW6slmDOYJoCKqzKABC+0Aj2El4ci8/RxgN
	 XQyKRv0jrvFKy4z5sGztSKLM8+xBv5z+QWY51KVUUP9T/WzoTP8h8uxAlGXO+NJWc61RT
	 zUqNxpaGWYFEEhCA/705lFkwj+FAw3//Vx56qf3URZByFN+BekAc3Unes34eJJwqPhq5X
	 mUJUkeln7SZ34/hWonbSHXBxxjjU9oeUN44Rcsv//ewuMw00M8Y6bnu436xJrO02R1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=iqtEXm00;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEBA606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EEBA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=iqtEXm00
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5588e01920so78501366b.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:04:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796742258; cv=none;
        d=google.com; s=arc-20260327;
        b=suhSw2HvAgE7j6Ka1gvYR3u4qEaWzyjl21hqPS6nFuOYc0rJjPUcdTdNDqnSNLEhxt
         Axt0GoubNtiSpOLPYCoQNkRVW1jC19GsUwakVFEUm56rpspOIyWDFa6MAfQI+wqQ6puf
         NZlJSJzSMWq9pQrW7sQTRKJPW73iyYbPTnVHaQcuTtrQkdnJUlfKWnrCH758DQqh81st
         ZvlbtyOdH8InhfYeOSRmXLhjwBCuFcsRjb6bqd5MkqB4jLqZlCbTsWd6dbrAW2SiyrsB
         DdFhahoICJfyia7wek+eLALeTSQF0UhLrmtIXLczs4YxYxiOizsx/Tuz7CcQVNjAGKNP
         zb6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XAE7/c2H1+rvuIPLteABf/ocPr90LKLSUM38YI6z2ys=;
        fh=xGym4gW+IZk1gJSsY9fQ2DuicRTBR9uWQ4rpTGen1eo=;
        b=i10YO582IudQEVaEk2bqi2XyMydcym9meQlR2rm0ft07j+DYDeIMRNFGHz2uWzbWFM
         Z8HmJNXBrrQohJmljix2uTnQVPnfVK+2IifTEa5twGGPksBFaJRtyYDHn/YYcwziPGsR
         eZsA7tHYcoxL+3PBw30sOfcwOuHtndapSAg0BO/dJz0w5vo8r+NblHZj8Auu2KUzGA5z
         0wpBc6+KGBH2887+UkIznrakhacSR0g1U3w2qHb+r3f5tZrAfbwuFq48YSHog+1GLLK5
         PFTgFO61fXDctuqwC7N3OdG9xV+nJDRCSY24ikr7Q3GyiBq3Mdc/R2nfpzjb+fToAJyv
         KAVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796742258; x=1797347058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XAE7/c2H1+rvuIPLteABf/ocPr90LKLSUM38YI6z2ys=;
        b=iqtEXm00tdwDYnoWc10wAF/zlJkxlTUjJk9AriZnI3Kl1NWfq7KALmHZY0CdrAznml
         d+grnq1SnhFZal1Hh3hLeBsdPyVhM3NOpxn9BekIWCki5eh97LfE4wd2Qpz3hPaPct+q
         W6O5pRmb+lxOd0Y75rM5wvnYp2GGGfTC9dyKWtDU4spkcrdAHqZoLeCAzGMG5ItboCun
         KcIWfxaupe6fLetL2fVjKHyTcJnQe437OzornqiGf0sHJ9Zv1ASpjZyGRl+vrzcC5YGc
         LbNqpb+87fYtdf7SuC/e0QnhHys48gksa+jKzSPS4VcjhdJ6/kmwvh/a8wxz07bz6NWS
         YmSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742258; x=1797347058;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XAE7/c2H1+rvuIPLteABf/ocPr90LKLSUM38YI6z2ys=;
        b=a6W0jT2WY0TJkcZ+H0EqMnGFxK0zL3nYxgGzh/dtmVYGS389a1vutaLNblo+vJntEp
         y8tfAi+d1IrpDdUp/vLKGHsmT//omFkFKpzAejkPdT+cMTIK4GVYTY3+G7gkWIC5CTfL
         nVl0CA07HhliBmgDebtedvi4Nyw+H9pDTA9iuo6QTem0hNU7aJEmhVjaergpGzQMtOXx
         N5C7kOnLGRCaGJA0xMm8t//qv9pR2Q95x2aOuNizA9U00lK3YGgxbN4Cf3mbkUf198R3
         xBs2LX50ET94vxAmtH0BAS5GqOim2eJC9aPIHqFlsy27yr1QdjQsUc9yqqlOmseEvHnS
         IS0Q==
X-Forwarded-Encrypted: i=1; AL+hErEfFyeOYjpJyjKtOCPfyxh5JV07+x3XlQyGB1jX7hEjbXvKiMT9+4d8H8xzrg5QPBgrxqKf1184aOBjNIY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hTreWKBxN8Mv1mt8aSqlwJ1qq7OEO90M3M+W8LXzXoD4vsgAx
	D76eexfvV6qfQVRRxRPqR38pWYsmycYywKKzrhffGLQOgIEJ+h7jvGJ8rx9W0E/YM0GVsRMTTLy
	W89keQah8lD8JrlePPUXHNdmdPPCvV0zErsJldlQTKA==
X-Gm-Gg: AZFdTZfAay6XNo6D/AGTjS99UHsdbEpZPMQVXgz/zMgi6A8brATqFpHC/ydenTleDI9
	OgSF1fw5aOyFiGPTAtRQS3VfRPwdwyI6hlR9ZsNNCQOOIHys9CgwsBDnZL8VtLLJ+1/+cIxDwCv
	fImqznXsQWvuTYWYzibbul0zO8uQfYBlGpYG+YF61f3qqnHO+A5uN1CGxoFTdZwHWY8FzG+y247
	5cogYfXOEsH5sFr8lFqQPTuEG1uCtTLs8SAXEB9aLbBWb5qDwUXZ3GOBJMTishirye31wOHUr9/
	DEC/Wyzb+jaM/8LpoC+vD2pp9KEWSAnGp/vzB0jhMEgVGnL9myzYnwX6HCvutE+UOu1wmhqLZLh
	1g98A9k/LhntiAYp8/4+Mefjn1xY59MBAYqJzRJTKUO/Igq8ErIcPJkBUQ4P2dn6j3Q448FwOFF
	iGJXwekQWUK+hE0w6gc9l1mFg+5hWHHW5yvYOjUOGP+h8F82FTNf/uAsjM
X-Received: by 2002:a17:906:d54a:b0:c25:5159:6a25 with SMTP id
 a640c23a62f3a-c5576f7b4acmr221135266b.6.1796742257439; Tue, 08 Dec 2026
 07:04:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 8 Dec 2026 20:34:05 +0530
X-Gm-Features: Aa3M54r6VVhaPVzMwezGojcnpnMX8qwgFnXynp_suBi35mo9dIWG-p1X5DQuW2c
Message-ID: <CAAhSdy20uA7f6RB1sNfNZrWRw+OGLo7p=7hapJN=81mmzR=mkA@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock
 when yielding
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>, 
	Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Kyle Zeng <kylebot@openai.com>, stable@vger.kernel.org, 
	Clement Leger <clement.leger@linux.dev>, Sean Christopherson <seanjc@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 5:43=E2=80=AFPM Anup Patel <anup.patel@oss.qualcomm.=
com> wrote:
>
> From: Kyle Zeng <kylebot@openai.com>
>
> When unmapping a GPA range, flush TLBs for the processed GPA range *befor=
e*
> dropping mmu_lock. The ENTIRE point of holding mmu_lock is to ensure othe=
r
> MMU operations will either see the present stage-2 PTEs, or can rely on a=
ny
> references to the old PTEs being fully zapped.
>
> E.g. if a MMU notifier invalidation event runs while the zapping task
> has dropped mmu_lock and yielded, then the MMU notifier task observe
> the missing PTE and return without issuing its own TLB flush, resulting
> in a use-after-free (if the to-be-invalidated page was freed or moved).
>
> Fixes: 60aa6734f542 ("RISC-V: KVM: Batch stage-2 TLB flushes")
> Cc: stable@vger.kernel.org
> Reviewed-by: Clement Leger <clement.leger@linux.dev>
> Signed-off-by: Kyle Zeng <kylebot@openai.com>
> [sean: rewrite changelog and drop the comment]
> Signed-off-by: Sean Christopherson <seanjc@google.com>
> [anup: updated kvm_riscv_mmu_iounmap()]
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>

Queued this patch for Linux-7.5

Regards,
Anup

> ---
> Changes since v2:
>  - No change.
> Changes since v1:
>  - Address sashiko's comment about TLB re-flushes by further extending
>    kvm_riscv_gstage_unmap_range() and struct kvm_gstage to directly.
> ---
>  arch/riscv/include/asm/kvm_gstage.h |  4 ++++
>  arch/riscv/kvm/gstage.c             | 21 +++++++++++++++---
>  arch/riscv/kvm/mmu.c                | 34 ++++++++++++++---------------
>  3 files changed, 38 insertions(+), 21 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm=
/kvm_gstage.h
> index bff1c3812188..9a20bd795159 100644
> --- a/arch/riscv/include/asm/kvm_gstage.h
> +++ b/arch/riscv/include/asm/kvm_gstage.h
> @@ -16,6 +16,8 @@ struct kvm_gstage {
>         unsigned long vmid;
>         pgd_t *pgd;
>         unsigned long pgd_levels;
> +       void (*flush_tlbs_range)(struct kvm *kvm, gfn_t gfn, u64 nr_pages=
);
> +       void (*yield)(struct kvm *kvm);
>  };
>
>  struct kvm_gstage_mapping {
> @@ -118,6 +120,8 @@ static inline void kvm_riscv_gstage_init(struct kvm_g=
stage *gstage, struct kvm *
>         gstage->vmid =3D READ_ONCE(kvm->arch.vmid.vmid);
>         gstage->pgd =3D READ_ONCE(kvm->arch.pgd);
>         gstage->pgd_levels =3D kvm->arch.pgd_levels;
> +       gstage->flush_tlbs_range =3D NULL;
> +       gstage->yield =3D NULL;
>  }
>
>  #endif
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 241f4c19ca18..c9641cf5d62e 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -453,7 +453,7 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *=
gstage,
>         u32 ptep_level;
>         bool found_leaf;
>         unsigned long page_size;
> -       gpa_t addr =3D start, end =3D start + size;
> +       gpa_t fstart =3D start, addr =3D start, end =3D start + size;
>         bool flush =3D false;
>
>         while (addr < end) {
> @@ -480,8 +480,23 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage =
*gstage,
>                  * If the range is too large, release the kvm->mmu_lock
>                  * to prevent starvation and lockup detector warnings.
>                  */
> -               if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_bloc=
k && addr < end)
> -                       cond_resched_rwlock_write(&gstage->kvm->mmu_lock)=
;
> +               if (gstage->flush_tlbs_range && gstage->yield && may_bloc=
k &&
> +                   addr < end && (need_resched() || rwlock_needbreak(&gs=
tage->kvm->mmu_lock))) {
> +                       if (flush) {
> +                               gstage->flush_tlbs_range(gstage->kvm, fst=
art >> PAGE_SHIFT,
> +                                                        (addr - fstart) =
>> PAGE_SHIFT);
> +                               fstart =3D addr;
> +                               flush =3D false;
> +                       }
> +                       gstage->yield(gstage->kvm);
> +               }
> +       }
> +
> +       if (flush && gstage->flush_tlbs_range) {
> +               gstage->flush_tlbs_range(gstage->kvm, fstart >> PAGE_SHIF=
T,
> +                                        (addr - fstart) >> PAGE_SHIFT);
> +               fstart =3D addr;
> +               flush =3D false;
>         }
>
>         return flush;
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index e92d564f9c77..1f86f80dac9b 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -85,20 +85,22 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa,=
 phys_addr_t hpa,
>         return ret;
>  }
>
> +static void riscv_mmu_resched_rwlock_write(struct kvm *kvm)
> +{
> +       cond_resched_rwlock_write(&kvm->mmu_lock);
> +}
> +
>  void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long siz=
e)
>  {
>         struct kvm_gstage gstage;
> -       bool flush;
>
>         kvm_riscv_gstage_init(&gstage, kvm);
> +       gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
> +       gstage.yield =3D riscv_mmu_resched_rwlock_write;
>
>         write_lock(&kvm->mmu_lock);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false)=
;
> +       kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
>         write_unlock(&kvm->mmu_lock);
> -
> -       if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
> -                                           size >> PAGE_SHIFT);
>  }
>
>  static bool need_topup_split_caches_or_resched(struct kvm *kvm, int coun=
t)
> @@ -205,16 +207,14 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
>         gpa_t gpa =3D slot->base_gfn << PAGE_SHIFT;
>         phys_addr_t size =3D slot->npages << PAGE_SHIFT;
>         struct kvm_gstage gstage;
> -       bool flush;
>
>         kvm_riscv_gstage_init(&gstage, kvm);
> +       gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
> +       gstage.yield =3D riscv_mmu_resched_rwlock_write;
>
>         write_lock(&kvm->mmu_lock);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false)=
;
> +       kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
>         write_unlock(&kvm->mmu_lock);
> -       if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
> -                                           size >> PAGE_SHIFT);
>  }
>
>  static void mmu_split_memory_region(struct kvm *kvm, int slot)
> @@ -332,7 +332,6 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>  bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
>  {
>         struct kvm_gstage gstage;
> -       bool flush;
>
>         if (!kvm->arch.pgd)
>                 return false;
> @@ -340,12 +339,11 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kv=
m_gfn_range *range)
>         lockdep_assert_held_write(&kvm->mmu_lock);
>
>         kvm_riscv_gstage_init(&gstage, kvm);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, range->start << P=
AGE_SHIFT,
> -                                            (range->end - range->start) =
<< PAGE_SHIFT,
> -                                            range->may_block);
> -       if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, range->start,
> -                                           range->end - range->start);
> +       gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
> +       gstage.yield =3D riscv_mmu_resched_rwlock_write;
> +       kvm_riscv_gstage_unmap_range(&gstage, range->start << PAGE_SHIFT,
> +                                    (range->end - range->start) << PAGE_=
SHIFT,
> +                                    range->may_block);
>         return false;
>  }
>
> --
> 2.43.0
>
