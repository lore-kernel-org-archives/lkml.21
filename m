Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798063912;
	b=ZYDtM5wNs2EN3nz1elfh04Q0bgRK+LPz7Pd6Ul7feaDnZeuuMEVP8+n6PvPluYDlRL/x
	 TYtAOrppGUJBQsBo1Vz7Y+oOeCEPqM0CFCV999DN8DSuO/srjCgcFzPt53bB9k0X/c8Ma
	 bZnJOGQ25Hqv/MIhKtL4FiySl7HHox35Je0BnCaTpM/OumR8l4CeLXB7LfYW80G96Ply8
	 PL2LSoL46dQ9HX2UpBhQQN+6ctmtEul5yutgsw8nEQjB4UwgCerRTyeN4Yt4qSuiUqE/x
	 Kl5BA0MRzhhzrHwU3/416XI9DG0Eg+QsKDS9PW0zS2YE/rRrCkBWE49KNbLjRRmFLEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ku17TKyk56bdPx3kOqFli7196Hbnyl7VG5Fa+5jX9TM=;
	b=pRV5kmPB05GEfidT+qlZq8yz4VSVldKs5/G7vS/BEkOFC+MBRmwnNyWUZ6pRMTPqyS8C
	 k3ExKUoezIV+6dSbjtB5IZmczFddkBD5rXNzx1zjVXfeLE2GwdgPreUoJYEsD4VKENccG
	 jn8+X+TUyIFiFwTI9vCUsC7C2Jr6JP7tN8oJeRQifD0OoLI9+MCXmeRQgf874OuWmLQ4Z
	 EeSgT8v004jUT56xB5jEjbKP9t3WcbRd7mDFkJZ07FIh2NGg2Gjn6DExOHVrfBhMejj9e
	 KEOu7QKuDutB1XuAIaJBfgFh1I+d8D4kUOa/p8DwOBX5Mj7aiR7qFNONgQCJfA9elcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=plI+CFQ6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD96606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD96606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=plI+CFQ6
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-952e66f8555so254434085a.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:11:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798063911; cv=none;
        d=google.com; s=arc-20260327;
        b=CdWRDGEgk5S3K9h9oMPMLerD4dapBIR4bHzbHLaz2ayN7Yopr0kkqT/Kw8LpxepwWZ
         CHq2y8QbyZqQwJEfsSN/8EvRigWqtzBUbNH5V6ivU/97XWk57Di4ASNnr25WYYATMO2A
         ZG+EHgldTzK+R9cWqVO9rG/kYZNDdTDJqfpIQl1EAIDAkh6AxHc2qoZb104EXULwefYL
         KT6tJoNiFjJf58bq4C+NP04jZs5fPJME8fqdG78CaobBJMn68+lDAyeEhnFByqSM9Pdk
         5MMbQpkcZNoAuHl87kupPXDLYMqDlcxiMZIAupYj9e5VPUynlNaBbvU26sfX+oTG7xBi
         6lAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=ku17TKyk56bdPx3kOqFli7196Hbnyl7VG5Fa+5jX9TM=;
        fh=H2pSl/G2f1u+LnYUw6AJ9+ZMtccs1nuBxMk/X2nLudk=;
        b=siLQZYuMSMJkqoz7TbHCVSQxTcoQend8ZUFeIsnvhf7RgZiDLLic9AUIu19nUJDbcn
         6rYwhsVewdPtTUTw921zuXJJ7Tk9fzbTXm3n55wwoPCcuhRHmRXq+OhZtBOtPkl99gsH
         /+MpTaySoRwEecLLU36Tfzhw2+uW0meg6zV1RZVeNVYOeAns/E1OeMcBGTrEgONtvsqO
         OaVWkWUChNqyHbUDPWj+OTePh7ogrVPM6cUsQ4F9BiLxo6TzRJGg3KF4qv7Day8f/1Jk
         SsnbLqeSzyYTeNJSeP3XYthS6ZJ+ruVwNV9cIQGcHHaLQAtO0IcjhAn8g+ZRnM6GnUee
         W6XQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798063911; x=1798668711; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ku17TKyk56bdPx3kOqFli7196Hbnyl7VG5Fa+5jX9TM=;
        b=plI+CFQ6mFSkenwEKXtAejAmkAggkvmXSJk25QzS3iONHjWI4x9C/aeJuDergnyAK9
         ho71VQzrrDixbOOi1H/uBaWWZV370mvQkyTtLJTkHkLUFAGsKihMeJy6qrzsL9MchKPs
         ijLIUYUiO/Fh0Al0qWk754G/P8eWlNzS6uB+BuhNyYMv4BTFZtvpa9L6DI+NDlccoV5A
         B5JyA0H3odQLe9WunqbRanufvpa6/xxeMqNu7aPP6/OhHIjWC69owyRZ4r42aHYldSWk
         lRGYOPmVNnW/1Gx+lCZYF1Ub8q3rUTYLQ9AWnv6gIhK15CNZAUO1ToKPjVpMKO1AGbWu
         hn9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063911; x=1798668711;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ku17TKyk56bdPx3kOqFli7196Hbnyl7VG5Fa+5jX9TM=;
        b=0Fq8YCIUgS0XN4MNutj/wK8ChaepT/PbuTDVmtBYddTdP5MgupeW7LeKKq0WvS5KKR
         CZFaAC/xNnimqLtHxTfNsaTJiFXu7tTe9gkXXZL/0rzWGrEmVzBYAhm9ne92M3Efur8X
         nOmZXgLtdRjp1zYPipzhXBpxz8pAjD6n7xyghiem1GPcmEhze6r0zuesR5urtzUEyx8o
         MhegC8pgbBrbbQCxkGV4UGDykCfuvTEAOMYvdYK+0BKStTFJWCZzdqnQcHij0Z20yxmz
         AjGTzlUWdIzjRnngc86n1BF3A9UllIebV8lsiyTHIQKROPOZ8plLUyyRf1LQi0bxg4WV
         7G6w==
X-Forwarded-Encrypted: i=1; AL+hErFE067AcQIA22fZvF2xHwvoWDFGHm6f5ClBi6dE2yjE08kZBWCzvmhYS18Jb+ytJhpk+DUPh4lmDzBTts4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6oEZF1heldNtg6i+J1cBH+x1KxQiMDK3zEb6aDmZDTj2x7OlM
	7f7DVS1kHzehYYP9QPhMyEKwV/vNNdR4FYyQC4jqECk2dvZpvTOPnZw02DbG0nOPTOD1LExkJUi
	u2UoKjdp4CjNuAsf/fhPyDVHji6KYKqPwU3hxq2f6
X-Gm-Gg: AZFdTZfkohD0UdvMgCifxRggRkYZis0g60fMrr3Xs814BAwDoN2fMUamDyS/cz9vlz4
	OYQr4z3zBOSuCVFX+AjuDb2g6nsD6V0OaQ6XuEN1G9CsPMu65J86F7eTiagc5JiwDMveHAXIlAK
	OO0tHcdbbP6JJJJhBBIRVewU5EbvR/i6Ip0ibWEaJkpzWFBWzO6u1LM8MZQWUhFZd3WRNkYgDQx
	kGj5767KoHzIol+VsYWqmaBYOCT40NwVFthDAQ8+pwxOqVnZ+b+1FiDB7Mj7ZhM+OadVnSrFGsO
	p1z0ZMxmj+AFjUD0YG7LdZFaPMWGquLHwol9aMbFvVF/z/xUGMty1k0W3oSZSVaEFjDJ27FdmKU
	q4AwtYiuAXZGHxkyIo83tTYLyEQprf3Lt08OR1LfS1AcDQmCVw69ZWdUI89TDYF+Yh3etY7P7S5
	4dQWBCdWSWoW/Fsgjhd9fzwz0CW3jhOEQwk0D5TifI0N6h
X-Received: by 2002:a05:620a:3193:b0:953:a388:7d17 with SMTP id
 af79cd13be357-9559e611e01mr1538689985a.5.1798063910393; Wed, 23 Dec 2026
 14:11:50 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 14:11:49 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <20261216161749.161009-7-steven.price@arm.com>
References: <20261216161749.161009-1-steven.price@arm.com> <20261216161749.161009-7-steven.price@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 14:11:49 -0800
X-Gm-Features: Aa3M54oBUjrgom8Q1VOk89i_rFyJdnHSXEFaOZ-6CK5YCWHZaNyTj0BPPYmX_N4
Message-ID: <CAEvNRgE4HaAnNLw6y19O57J-0BeiCAcg6sH8Y7DkLp9KvyuhLQ@mail.gmail.com>
Subject: Re: [PATCH v8 06/12] KVM: arm64: CCA: Add Realm RTT mapping and
 invalidation helpers
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, 
	Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

Steven Price <steven.price@arm.com> writes:

>
> [...snip...]
>
> +static void undelegate_range_desc(unsigned long desc)
> +{
> +	unsigned long size = rmi_addr_block_size_to_bytes(RMI_ADDR_RANGE_BLOCK_SIZE(desc));
> +	unsigned long count = RMI_ADDR_RANGE_COUNT(desc);
> +	unsigned long addr = RMI_ADDR_RANGE_ADDR(desc);
> +	unsigned long state = RMI_ADDR_RANGE_STATE(desc);
> +	unsigned long phys, top;
> +
> +	if (state == RMI_OP_MEM_UNDELEGATED)
> +		return;
> +
> +	if (size * count == 0)
> +		return;
> +
> +	top = addr + size * count;
> +	if (WARN_ON(rmi_undelegate_range(addr, top - addr))) {
> +		/* Progress is unknown, so pin the whole range. */
> +		for (phys = addr; phys < top; phys += PAGE_SIZE)
> +			get_page(phys_to_page(phys));

Would like to discuss this, coming from the guest_memfd angle.

get_page() here will be bad for conversions, even on an error path. In
the case where this does happen, the pinning here will prevent
guest_memfd from being able to clean up properly.

For now, conversions back to shared will keep failing due to the
elevated refcount, and gmem doesn't have any way to know if this
elevated refcount was due to an unmap failure or if it was just some
other thing in the kernel holding some temporary refcount.

When we have huge pages, the huge pages can't be returned properly to
the system due to the elevated refcount and the rest of the huge page is
wasted.

On TDX, this was discussed in the mega long thread at [1]. Also see [1]
from Sean, that summarizes the stand for TDX. (Please also see below)

[1] https://lore.kernel.org/all/53ea5239f8ef9d8df9af593647243c10435fd219.camel@intel.com/
[2] https://lore.kernel.org/all/20251030200951.3402865-9-seanjc@google.com/

> +	}
> +}
> +
>
> [...snip...]
>
> +static void realm_unmap_shared_range(struct kvm *kvm, unsigned long start,
> +				     unsigned long end, bool may_block,
> +				     struct kvm_mmu_memory_cache *mc)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	unsigned long next_addr, addr;
> +	unsigned long shared_bit = BIT(realm->ia_bits - 1);
> +
> +	if (start >= end)
> +		return;
> +
> +	/*
> +	 * Callers may pass either an IPA range or its shared alias. Add the
> +	 * shared bit only for the former. Use addition so an exclusive end at
> +	 * shared_bit advances to the end of the IPA space.
> +	 */
> +	if (start < shared_bit) {
> +		start += shared_bit;
> +		end += shared_bit;
> +	}
> +
> +	for (addr = start; addr < end; addr = next_addr) {
> +		long ret;
> +
> +		ret = rmi_rtt_unprot_unmap(realm->rd_phys, addr, end,
> +					   RMI_ADDR_TYPE_NONE, 0,
> +					   &next_addr, NULL, NULL);
> +		if (WARN_ON(ret < 0))
> +			return;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			break;
> +		case RMI_ERROR_RTT: {
> +			int err_level = RMI_RESULT_DATA_LEVEL(ret);
> +			int level = find_map_level(realm, addr, end);
> +
> +			if (WARN_ON(err_level < realm->start_level ||
> +				    err_level > KVM_PGTABLE_LAST_LEVEL))
> +				return;
> +
> +			if (err_level >= level) {
> +				/* Nothing present, so skip */
> +				next_addr = ALIGN(addr + 1,
> +						  kvm_granule_size(err_level));
> +				break;
> +			}
> +
> +			ret = realm_create_rtt_levels(realm, addr, err_level,
> +						      level, mc);
> +			if (ret) {
> +				WARN_ON(ret != -ENOMEM);
> +				/* Splitting failed; unmap the entire existing block. */
> +				next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
> +				end = max(end, next_addr + kvm_granule_size(err_level));
> +				break;
> +			}
> +
> +			/* Retry with the RTT levels in place. */
> +			next_addr = addr;
> +			break;
> +		}
> +		default:
> +			WARN_ON(1);
> +			return;
> +		}
> +
> +		if (may_block)
> +			cond_resched_rwlock_write(&kvm->mmu_lock);
> +	}
> +}
> +
> +static void realm_unmap_private_range(struct kvm *kvm, unsigned long start,
> +				      unsigned long end, bool may_block,
> +				      struct kvm_mmu_memory_cache *mc)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	unsigned long next_addr, addr;
> +	bool try_topup = may_block;
> +	long ret;
> +
> +	for (addr = start; addr < end; addr = next_addr) {
> +		unsigned long out_range;
> +		unsigned long flags = RMI_ADDR_TYPE_SINGLE;
> +		/* TODO: Optimise using RMI_ADDR_TYPE_LIST */
> +
> +		ret = rmi_rtt_data_unmap(realm->rd_phys, addr, end, flags, 0,
> +					 &next_addr, &out_range, NULL);
> +		if (WARN_ON(ret < 0))
> +			return;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			undelegate_range_desc(out_range);
> +			break;
> +		case RMI_ERROR_RTT: {
> +			int err_level = RMI_RESULT_DATA_LEVEL(ret);
> +			int level = find_map_level(realm, addr, end);
> +
> +			if (WARN_ON(err_level < realm->start_level ||
> +				    err_level > KVM_PGTABLE_LAST_LEVEL))
> +				return;
> +
> +			if (err_level >= level) {
> +				/* Nothing present, so skip this RTT entry. */
> +				next_addr = ALIGN(addr + 1, kvm_granule_size(err_level));
> +				break;
> +			}
> +
> +			if (try_topup) {
> +				bool lock_dropped;
> +
> +				if (realm_unmap_cache_topup(kvm, mc,
> +							    level - err_level,
> +							    &lock_dropped))
> +					try_topup = false;
> +				if (lock_dropped) {
> +					/* Retry the RTT walk with mmu_lock held. */
> +					next_addr = addr;
> +					break;
> +				}
> +			}
> +
> +			ret = realm_create_rtt_levels(realm, addr, err_level,
> +						      level, mc);
> +			if (ret) {
> +				/* A failed split cannot leave the backing pages mapped. */
> +				KVM_BUG_ON(1, kvm);
> +				next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
> +				end = max(end, next_addr + kvm_granule_size(err_level));
> +				break;
> +			}
> +
> +			next_addr = addr;
> +			break;
> +		}

TDX's approach to this is to trim down the possible ways that unmapping
can fail to KVM or TDX module bugs, and then let unmapping be a pure
unmap process that kills the TDX VM.

I know this might be looking a little ahead since gmem doesn't have huge
page support upstream, but would that work for ARM as well so that the
conversions can align within gmem?

Here's the possible errors from unmapping and what I think we can do to
trim it away:

* RMI_BUSY/RMI_BLOCKED: KVM should take locks or kick the vCPUs to
  prevent this from happening (see tdh_do_no_vcpus()) so this can be
  trimmed away too.

* Range larger than or misaligned with the request or ENOMEM when
  splitting: Have the conversion-to-shared process first split (unfold)
  the mappings in the gmem _prezap() handler see Yan's series at [2]
  then call realm_unmap_private_range(). realm_unmap_private_range()
  shouldn't handle splitting at all, just KVM_BUG_ON() the VM.
    * TDX's _prezap() handler is failable, so fail at an earlier stage.

* RMI_ERROR_INPUT, RMI_ERROR_DPT: is a KVM bug, shouldn't hit these
  cases

[2] https://lore.kernel.org/all/20260928091227.15727-1-yan.y.zhao@intel.com/

I guess since gmem doesn't have huge page support, perhaps all the
fold/unfolding stuff could be dropped from this series and handed to a
later series like Yan's [2] vs TDX base series so that this series is
more focused as the base series.

> +		default:
> +			WARN_ON(1);
> +			return;
> +		}
> +
> +		if (next_addr > addr)
> +			try_topup = may_block;
> +
> +		if (may_block)
> +			cond_resched_rwlock_write(&kvm->mmu_lock);
> +	}
> +}
> +
> +void kvm_realm_unmap_range_filter(struct kvm *kvm, unsigned long start,
> +				  unsigned long size, bool may_block,
> +				  enum kvm_gfn_range_filter attr_filter)
> +{
> +	/*
> +	 * MMU notifier callbacks only invalidate shared mappings, which can
> +	 * fall back to unmapping a larger block if an atomic split fails.
> +	 * Private invalidation uses a local cache instead of the eager split
> +	 * cache protected by slots_lock.
> +	 */
> +	struct kvm_mmu_memory_cache cache = { .gfp_zero = __GFP_ZERO };
> +	unsigned long end = start + size;
> +	struct realm *realm = &kvm->arch.realm;
> +
> +	if (!kvm_realm_is_created(kvm))
> +		return;
> +
> +	end = min(BIT(realm->ia_bits - 1), end);
> +
> +	if (attr_filter & KVM_FILTER_SHARED)
> +		realm_unmap_shared_range(kvm, start, end, may_block, NULL);
> +	if (attr_filter & KVM_FILTER_PRIVATE)
> +		realm_unmap_private_range(kvm, start, end, may_block, &cache);

If we go with split granular functions, like splitting (unfolding) being
a different operation before unmapping where unmapping assumes properly
split pages and wrongly split pages just over-zaps or is a KVM bug,
can unmap shared and unmap private be simplified into one common function?

> +
> +	if (cache.objects) {
> +		write_unlock(&kvm->mmu_lock);
> +		kvm_mmu_free_memory_cache(&cache);
> +		write_lock(&kvm->mmu_lock);
> +	}
> +}
> +
>  void kvm_destroy_realm(struct kvm *kvm)
>  {
>  	struct realm *realm = &kvm->arch.realm;
>
> [...snip...]
>
