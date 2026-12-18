Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612440;
	b=fNXTht/pUm4heZzwdCT+3f0cLhzk3MAui41jw1jahi/uA5FaHtWofwuqGmsIsmxhEdtq
	 SNWA39F9z6FnPYm3INNDXcKVGyTkgqeIceuF5U/BdkBnbZqQvsaSo7Gf5+6w86eqF2gGc
	 dWnK9suSIUVYEtWxM1Gx8DuHPhKrBAFzRb82u7MUD9NvJk2BpjJAslpEgG+E87VmiVKIA
	 jdBFEZe0zShJb0cwgAXdgaLa+jdWCi0ituEbVI3p6UqE78fntkP+pXuPE1VWh41FTXs+x
	 BDHatsgb9VvVpXN2Lpl6COdaR3Xgj34/rmMzoNHltJQATt4SzF+WIjcQnRtKyoJl86Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612440;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=ioc4QuKhLNhDugQUv5k53PFLVW8Nf1WSYKSzZuQJPD8=;
	b=Bz4/M5KE5PryyshjvKqNaRyT5WxlwZaj1zkmA4BIqgOz49e/kXwlFSMjpzfjrVcROpkO
	 S+g0tZXCJ8e9lfR2iX1X4HLe+T7VFiGJZkWPL4KEv5ADWr0F4FTZky8G+HJU2WQiKpk5E
	 q0GGS/gN3WaIPEitGVpQxMVaSZJ/EURMUvzET6nJ9x2HPErxaycngS11pfjyyFFvT9hYu
	 YiyPvP78TDHESR9kCwrXOHY12nUm7LedkX6X22LhxJWKc0LLW/PtfGhFxj/STWdONY50f
	 NwDkx7/CMBrNG5ndXSswtP35iJGlOlfYs9qHCDeBRzakIRkXEZ8SMwlMPA2r312YJQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gyLA+WKL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dLD5nhxJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1279606A684
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1279606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gyLA+WKL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dLD5nhxJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797612435;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ioc4QuKhLNhDugQUv5k53PFLVW8Nf1WSYKSzZuQJPD8=;
	b=gyLA+WKLtjY0m3S4ieaKnbYQwR/REv2v//idOymKh9QMkn2CaiWcbcKxd942vFD69aX9Dx
	P8VoUw1PxgCeWLw3WfO4p57SC5CCGkKFSCK7sGTf59jyK8c2rgePfq/jrvL5MX3Q1U7hwf
	amSLvVcK0YzPfuoI4InXWd2lueJFk30=
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-64-6Yvfy7TJPVWe7HPnT4DCfQ-1; Fri, 18 Dec 2026 16:47:13 +0000
X-MC-Unique: 6Yvfy7TJPVWe7HPnT4DCfQ-1
X-Mimecast-MFC-AGG-ID: 6Yvfy7TJPVWe7HPnT4DCfQ_1797612432
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so1550736a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:47:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612432; cv=none;
        d=google.com; s=arc-20260327;
        b=po/cOnMgxqPhm387kpSlwKJZOtilLrj5yc6GyqClwql1Lgg98F899yPQPSwo0f9DGy
         ajZmNMYtIrA3+JcIhXV5omutCe6lQEW6nXYqKEHpU45CzPleX9FVpuuc/AwjZFbjcqEH
         OIKMGbTX2nnw9GoN0gTw6Iecgj7e+21POhMpmq1xb6QTIqS8q8DuOdLznVYJGJr+hE74
         +e69T9wQZS01bbnhb9ZnKbyl/CHQK/zrj5xY2dNpXiLjYKZi610eDNnFSzshkRkrCe7J
         sP9sWWtADAp3t5VOl/1Hu2XO44NA9dt+hIDCEQfh+X5M/rYmmffMMpPwnQQBg1aaO2wS
         4GqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ioc4QuKhLNhDugQUv5k53PFLVW8Nf1WSYKSzZuQJPD8=;
        fh=wm2p50baMGyoYSW9XjbrCAQ32GFqt7dQZB4+RhIzNNs=;
        b=ef/nWUl07rEufjseLAmZBHyQY5aJ9fF9R1Jt44Somb7wlRDvAPXl0aD3KJ3MgPPlqn
         h7J0V7105MtY8pzILzYMR0oqcu4nQJOh0vWVdGZXa9JUfJqtZ80btH5YYnU3JSnz2Z0W
         QL7ddl8yNAswBViavzn00rqhTA0xJtU94yyId/En/gxfh7RZa0rb+NYkLb4TDFfCUfgo
         4WgfxLRVJZndf9e7Z0swEDC1NH917EhAEJLSWaUMoYIRnNQ52QBO7XugqxQVErrkJG5w
         NzlV+q80bM+3czy/Ef5tcHOUFM7vkUjbd+MELEDz1tmHgOUXyHx1zRRiw0nwEd6gi5xG
         Egvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797612432; x=1798217232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ioc4QuKhLNhDugQUv5k53PFLVW8Nf1WSYKSzZuQJPD8=;
        b=dLD5nhxJB+YFKeefKKnr1OzEfD48ipH847Xloq3jPZEjyB1b8HQ9AE7a2uX5yTPBke
         0Z9knZ9srA0UJLZlxtC/hSrVIlBL+7SRHoyTpsmchJ+BGGiVddHhAsyGGdrZEB2uJHaz
         BKZFV/YeBna0Ij6gLqaYNdm8k48daIQtUcYZXQjGJE0Ka9q23GFqcrT78AJV/nSiZNau
         S9xT2lcSERDV+ADeqT2M5DGzXeShT3Z6VG00r4gYbJgea5EX8mVXa5EREPWdWtbjJDTo
         Qk5R5jKFSan8FzA18Wmt4+4AStRfzM/sDZINy3jnrtljU9WrGEvbCmyhx7/qFV7HABXk
         06vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612432; x=1798217232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ioc4QuKhLNhDugQUv5k53PFLVW8Nf1WSYKSzZuQJPD8=;
        b=WakUmIgSlaA/17epqMqQsQXm52c4Q8FEUgAnTpHMgiIN7nNeCyJdH/wzR4Cpktq3XM
         eY60BsfYNlk8yu5ETj0FlVig2RSXEVbUEhetIrUxDaHUM/gTqUmdvp62ZwQauxCdKZUc
         cA2kZu+WfBBXF/c9HdYVjWAPNhZ8ApZiB1jIXYUvprpcIF3PCwy72295zz3h50dFFLtk
         OfHgy+k2Z7pdBxVEwtLOudUp1C3MQmdkupp+jJDpP3wk+jYIT32kIlcB2oFa9GXtfyWn
         voZCNgEo4jx6qhi3F1+s5TDSN6865qhL9cjFcgK91ETwDsguFiUGGUhEduJCkQfT+tJj
         Ft1g==
X-Forwarded-Encrypted: i=1; AL+hErFWRJ0neGMCZWDGsUbkFM7LICkcehwPXrZuWexsP0HjnGon8fSKSLCZ0OW1JGXZACkXlV//146bg9UcuVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9gaj2zLfB4uwOK8c+kNlh2mJ9/21Nxe589F87VwAVMHBqImv/
	dCmRVh2ccrDzEjjDq719iV/OJXV2jsN8fFu75RUf2Ogyxzt2dtP74L50BakrutQX1B27sc6Ruo5
	+H/WB2uAcBvYNzlJ7+qNpWQpFtFtIP7luq8vsZQXyObFlKV3/6hxniErZs1cmJCSc/yW/J1jp3y
	k9BpWXpeHOy0ItBwmLRUTtua4+5abqaN2dSqQKKO45
X-Gm-Gg: AZFdTZero0yfBplI0J7yBpotE9qyuO9/zfeAWqQ4JyX0BAVRkOpr3kho8iDHzXYZrVZ
	QsFFhoOM3D/wk9mqZx0G8Q0VfxK22wUHo2/fVytUIRfCT5wK8m+LlLLTPBmUX7/YbTcPkXRh2U4
	p4lSgTHghJDO1plVrA3o4hM4ooROWHPVkLkC0jZLCs+odfjg3hte8BJa4DGFin0gVGt+Dl9cIi/
	2aBzMLaI3xx8cJPQ3SAf6P/1AEYFbXKd/6dAUfNHcGa2KQC14+ombWNFKjDFogARrrUXijfiklc
	eJwrjGtZlkVvVLXvaoAivfNxySGT2iw=
X-Received: by 2002:a05:6a20:a103:b0:41e:8b93:7caf with SMTP id adf61e73a8af0-429e89a4c83mr6647390637.51.1797612432058;
        Fri, 18 Dec 2026 08:47:12 -0800 (PST)
X-Received: by 2002:a05:6a20:a103:b0:41e:8b93:7caf with SMTP id
 adf61e73a8af0-429e89a4c83mr6647362637.51.1797612431516; Fri, 18 Dec 2026
 08:47:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com> <20261216042525.65520-4-seanjc@google.com>
In-Reply-To: <20261216042525.65520-4-seanjc@google.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:46:59 +0100
X-Gm-Features: Aa3M54pEdm6usFDkfrYZUrmsl9-c3C8gFslJYjFJeJ2jgZjlVpuM5cdwwDP0_YU
Message-ID: <CABgObfYiXpx5M=FnN3UNTPyZOuxCWzFuCs6cL8fxgT0mRD0QYg@mail.gmail.com>
Subject: Re: [GIT PULL] KVM: x86: MMU changes for 7.5
To: Sean Christopherson <seanjc@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> Misc bug fixes, including a "fun" one from Yosry where the guest could tr=
ip the
> BUG_ON() in shadow_walk_init_using_root(), though thankfully only with TD=
P=3D0.
>
> This has a minor conflict with the 'misc' branch due to the "tree"-wide c=
leanup
> to use WARN_ON_ONCE() instead of WARN().
>
> diff --cc arch/x86/kvm/mmu/tdp_mmu.c
> index 9169d8dbe43c,7ef5191a501e..97c9d3e6a3d0
> --- arch/x86/kvm/mmu/tdp_mmu.c
> +++ arch/x86/kvm/mmu/tdp_mmu.c
> @@@ -43,14 -43,7 +43,7 @@@ void kvm_mmu_uninit_tdp_mmu(struct kvm
>   #ifdef CONFIG_KVM_PROVE_MMU
>         KVM_MMU_WARN_ON(atomic64_read(&kvm->arch.tdp_mmu_pages));
>   #endif
>  -      WARN_ON(!list_empty(&kvm->arch.tdp_mmu_roots));
>  +      WARN_ON_ONCE(!list_empty(&kvm->arch.tdp_mmu_roots));
> -
> -       /*
> -        * Ensure that all the outstanding RCU callbacks to free shadow p=
ages
> -        * can run before the VM is torn down.  Putting the last referenc=
e to
> -        * zapped roots will create new callbacks.
> -        */
> -       rcu_barrier();
>   }
>
>   static void __tdp_mmu_free_sp(struct kvm_mmu_page *sp)
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/kvm-x86/linux.git tags/kvm-x86-mmu-7.5
>
> for you to fetch changes up to 8f72243a291dbdb57a6611af8744973b8ecd05fc:
>
>   KVM: nVMX: Drop the TODO to sync only the affected SPTEs for INVVPID (2=
026-12-04 12:48:50 -0800)

Pulled, thanks.

Paolo

> ----------------------------------------------------------------
> KVM x86 MMU changes for 7.5
>
>  - Gracefully handle the should-be-impossible (but currently not impossib=
le)
>    scenario where KVM replaces a shadow-present SPTE with an MMIO SPTE.
>
>  - Synchronize RCU to wait for TDP MMU pages to be fully freed only durin=
g
>    module unload, so that destroying a VM doesn't need to wait on RCU.
>
>  - Prevent hugepage recovery on non-gmem GFNs (a misbehaving userspace ca=
n
>    coerce KVM into attempting recovery).
>
>  - Don't try to sync shadow pages from previous roots when when emulating=
 a
>    TLB invalidation of some kind, as KVM assumes that previous roots were
>    created for the current MMU context.
>
> ----------------------------------------------------------------
> Ackerley Tng (1):
>       KVM: x86/mmu: Prevent hugepage recovery on non-guest_memfd private =
GFNs
>
> Qiliang Yuan (1):
>       KVM: x86/mmu: Wait for freed TDP MMU pages only before destroying c=
aches
>
> Sean Christopherson (1):
>       KVM: x86/mmu: WARN and flush TLBs if TDP MMU replaces present SPTE =
with MMIO SPTE
>
> Yosry Ahmed (4):
>       KVM: x86/mmu: WARN, don't BUG, when walking a cached root with a PA=
E MMU
>       KVM: x86/mmu: Drop for_each_shadow_entry_using_root()
>       KVM: x86/mmu: Don't sync cached roots created for a different MMU c=
ontext
>       KVM: nVMX: Drop the TODO to sync only the affected SPTEs for INVVPI=
D
>
>  arch/x86/kvm/mmu/mmu.c     | 89 ++++++++++++++++++++++++++++++++++------=
------
>  arch/x86/kvm/mmu/tdp_mmu.c |  8 +----
>  arch/x86/kvm/vmx/nested.c  |  2 --
>  3 files changed, 67 insertions(+), 32 deletions(-)
>
