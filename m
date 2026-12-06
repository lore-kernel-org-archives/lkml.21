Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586193;
	b=OpSwIPY9pVygEOMQy2RlJg+V2n238R6av16YEgj4ae+6yb0VnjIKb3peamVZifyRcnBI
	 rB5lzUnJZI2vlASM3G1t5rVj7PLVegvXchCMhDWfxwG+DEYl1e4hrcs9QG/uq3j84ue+Z
	 1ZIDavW5mYRPTi30YzxbRklW4QlfD3xtEhvO4WEfV0i4P+3h/5nyOZD+Pe0tSfYhnqXRa
	 /J568Lhse+Ih8d95laHnkYTuwc+RoRzsoOfxA1ll9dIHuW/zSuJL5sZHGn4HnWSNPvjqi
	 haTFUi6kHr0VT8u1CIJf4lxznbWOZdErmgGZTcMqv2Skh3S2HICOygOLjMBrE5mcfNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586193;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=zmWhMX7JCZEZIVAVGFtRHBud167jFr+8H2HCda/hxpI=;
	b=15PiJ25SzvXixfQTzgvkMsocHq3umGHDZ8yx0JfagskYCb5Df+fJnEFmhbjuGTtmJ1mP
	 hcoXasZhvfpha1vQJRc/lO9iEz55OlsK1sK3fxqxPaavkvKYkgZkqizxu69zVg/FMxxqh
	 2G6/GXYa65qmL3PV82hlOrIDSj7arDNdEuBa5tPwatPumHhdm/4yQwsg1PjC3WYCdGALh
	 4PLphb9pSCvHGSGmQNCmfU/ARJFWhAakVzbwksvqz8+BcS+OupAKdnL0wfpqt2f8b1eqk
	 zgHmxf3lUx0tFuy/DxIY2f536bMtJnIp38QPFX4PLLSyWhbk/6co57QfCzVUK575rDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dsrX2+b9;
	arc=none smtp.remote-ip=91.218.175.7
Received: from mta0.migadu.com (out-7.mta0.migadu.com [91.218.175.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9FF606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9FF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dsrX2+b9
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hoa31iTimBgSuDb0VHnPwxH4MQ+hyFHTuWV7yvPE7qo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796586190; v=1; x=1797190990;
 b=dsrX2+b9voHN2XcPzSe0F1PLpitSAKmrddRYgkNoOQLaJW8EsbK+3aMAaUj64rkHLNOPFAOR
 A+c7cr/bcHfAIqiHe0Pd9J2H4UIahu50OfF5yaJ6xl0eu8+ZdBzxdbLACpWP7KlcJj/+etUg2KL
 Jq6dU/WEmxdGHE+KJE5I2tyE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 513319e8ed59d540;
	Sun, 06 Dec 2026 19:43:10 +0000
X-Mizu-Trace-ID: 513319e8ed59d540
X-Migadu-Flow: FLOW_OUT
Message-ID: <c4ed0d78-a2f3-44fe-a509-ff405950621e@linux.dev>
Date: Sun, 6 Dec 2026 20:43:07 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] RISC-V: KVM: Use cond_resched_rwlock_write() in
 kvm_riscv_gstage_unmap_all()
To: Anup Patel <anup.patel@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
 Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Anup Patel <anup@brainfault.org>,
 kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 Can Qi <qican5708@163.com>
References: <20261206132617.1644596-1-anup.patel@oss.qualcomm.com>
 <20261206132617.1644596-2-anup.patel@oss.qualcomm.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <20261206132617.1644596-2-anup.patel@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/6/26 14:26, Anup Patel wrote:
> The kvm_riscv_gstage_unmap_all() may take longer time when clearing a
> large G-stage page table so allow kvm_riscv_gstage_unmap_all() to drop
> mmu_lock and yield (just like kvm_riscv_gstage_unmap_range()).
> 
> Fixes: e9bf49bbc422 ("RISC-V: KVM: Fix G-stage page table memory leak on VM destroy")
> Co-developed-by: Can Qi <qican5708@163.com>
> Signed-off-by: Can Qi <qican5708@163.com>
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>
> ---
>   arch/riscv/include/asm/kvm_gstage.h |  2 +-
>   arch/riscv/kvm/gstage.c             | 13 +++++++++++--
>   arch/riscv/kvm/mmu.c                |  5 ++---
>   3 files changed, 14 insertions(+), 6 deletions(-)
> 
> diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm/kvm_gstage.h
> index bff1c3812188..bbac2628993d 100644
> --- a/arch/riscv/include/asm/kvm_gstage.h
> +++ b/arch/riscv/include/asm/kvm_gstage.h
> @@ -83,7 +83,7 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
>   bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
>   				  gpa_t start, gpa_t size, bool may_block);
>   
> -bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage);
> +bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage, bool may_block);
>   
>   bool kvm_riscv_gstage_wp_range(struct kvm_gstage *gstage, gpa_t start, gpa_t end);
>   bool kvm_riscv_gstage_age_range(struct kvm_gstage *gstage, gpa_t start,
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 8e011fe74977..bdba5e606eca 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -499,7 +499,7 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
>    * kvm_riscv_gstage_unmap_range() only clears leaf PTEs and leaves the
>    * page tables in place, so it cannot be used to tear down a G-stage.
>    */
> -bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage)
> +bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage, bool may_block)
>   {
>   	u32 level = gstage->pgd_levels - 1;
>   	pte_t *pgd = (pte_t *)gstage->pgd;
> @@ -509,9 +509,18 @@ bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage)
>   	if (gstage_level_to_page_size(gstage, level, &page_size))
>   		return false;
>   
> -	for (i = 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++)
> +	for (i = 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++) {
>   		flush |= kvm_riscv_gstage_op_pte(gstage, i * page_size, &pgd[i],
>   						 level, GSTAGE_OP_CLEAR);
> +		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block &&
> +		    (need_resched() || rwlock_needbreak(&gstage->kvm->mmu_lock))) {
> +			if (flush) {
> +				kvm_flush_remote_tlbs(gstage->kvm);
> +				flush = false;
> +			}
> +			cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
> +		}
> +	}
>   
>   	return flush;
>   }
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index aa42876ce487..899ce33541b8 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -838,7 +838,7 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>   	write_lock(&kvm->mmu_lock);
>   	if (kvm->arch.pgd) {
>   		kvm_riscv_gstage_init(&gstage, kvm);
> -		flush = kvm_riscv_gstage_unmap_all(&gstage);
> +		flush = kvm_riscv_gstage_unmap_all(&gstage, true);
>   		pgd = READ_ONCE(kvm->arch.pgd);
>   		/*
>   		 * Keep pgd_levels unchanged for lockless walkers that already
> @@ -847,10 +847,9 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>   		WRITE_ONCE(kvm->arch.pgd, NULL);
>   		kvm->arch.pgd_phys = 0;
>   	}
> -	write_unlock(&kvm->mmu_lock);
> -
>   	if (flush)
>   		kvm_flush_remote_tlbs(kvm);
> +	write_unlock(&kvm->mmu_lock);
>   
>   	if (pgd)
>   		call_rcu(&virt_to_page(pgd)->rcu_head, kvm_riscv_mmu_free_pgd_rcu);

Hi Anup,

LGTM,

Reviewed-by: Clément Léger <clement.leger@linux.dev>

Thanks,

Clément
