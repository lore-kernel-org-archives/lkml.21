Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527511;
	b=z3l3QorQuRlfEMLmWZKXRNs35eso/cfEwCUkwo1IdhVATQ1ynTYzlQzKssnSEn0q9OsR
	 k8BGf3qtPwMOwWE24YXvBPEt2+eA2m+xt2hUQemt7TN9wRwMEGQBUzsMP9EDanV43YF/F
	 gathHlryeUPc6jqqmM3rZ6y9E8OIIWpw93i7eDhQHnrtjcUbpOOkC0EIzWcyGRApee+OD
	 +t0GI/uueRiVF6qbapvbj/xSXZXygTkQiXbdxl7+KNCBvDpFm47Da9Ur7IsaYZbcLsPGB
	 h5VG7b6tsqLD7jmci6cmg3/wfCW5rIYl+kId9SWm2L6LFseciGuzw8APEmh7OsD1SXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=IGSXX25AUuOOEXYYAcfS/3yP/OKDUQpr2c29y8W0OKI=;
	b=ujkQbf0Q6LXOASreFDxww2hMjYd/zUQmAmWB0FHSIcLq5z3ExZ43YEQLl1jKUtq1eujB
	 14lrrdukIe6L2oZp7WDIwNpYghVNzdjJDF8tHyUkZxmIUmYysRX01rsphrFWC6IUQeVDD
	 0fH7nf1agXniJCjBA4OumVZvyaghdFgrtT7sLkRYQxY73N6QYfLRue1AIJyYycqrDXSGE
	 0MlFQP0jcueQhmVfn/lsIHrj/roRu8WvDCX7VcHJlPKuvJNLOJGsC8f8WudUneUpO5Rc8
	 5+MdD1gjXl0MXEUpryY5ZolIYzQI7DzlKMugMs9cr0gla+94fYH28dkDFsjDgfsjUaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YIrRESVR;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B92360A6F77
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B92360A6F77
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YIrRESVR
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5572868505so104060566b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527509; x=1798132309; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IGSXX25AUuOOEXYYAcfS/3yP/OKDUQpr2c29y8W0OKI=;
        b=YIrRESVRPuVldz3u36FoaL1c066nOWOKcbG4MZmDbZ1f7aTZfmZo3+hlEV52NGUNxF
         BmLrt2Tr4t9GF9hKJZVtjUmeMKweIOEz/yx7A0DIn/J9jdZnMhgnuP9/jJ30yS/SGIv4
         pTwQNyKZEzyUkMPa0FBcEgyy3aSOr9hgWRVMIhJLF2Q9PgSdR9c8Eqm+s//d63zD43pl
         aVIlO9bsiNwXm8vi2ahs6FRBzPkP6ewTLX/LkazVDyevApRIUUIxrzUW44qwrQyWrmsN
         L/o4P6eZyTFUyieFtyTHR4FXVZ0kpVC3eX3UdT9Llyn61+ixdBowSqZhzJkEWCSDtELg
         +7bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527509; x=1798132309;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IGSXX25AUuOOEXYYAcfS/3yP/OKDUQpr2c29y8W0OKI=;
        b=paotV6HDY+blBGgJp/pUASO0rT0sbDb6VpphGhgDIg8j3W4X2oCxy0cu5XN26xJyys
         VDw1Rbncpkrgh/8GJ0JJGPEX2mqsqrVdaOyVhy8GASnHHwCeaB5mofjRPYXLpSVKgGmU
         Vjm4Jypg9EYR8chN0LyahcDsE/w/9HN5QKsqUNxr988p0h4yfTEWCV8zKmKTJpFfdLJe
         Z/+SEwa3TgoYcQcLO76wfxngY5tZtslU86klEV1H3haX053SyOk0O/BMGvO0/05ldjct
         F4oFi6hQVmOSvfYkdYCMZ4yg2ga9wnZ+ru4rLj5oMTZ4HwPvKouoNrAiuxUS/vIdpAxw
         TrOA==
X-Forwarded-Encrypted: i=1; AL+hErEFVoYrRMC5U9qBF+vbwhXlaHKJt3rf7cvl2rFiz3OWrXpsQkz1JZhF4VuLGYHPyjQK2T3a9nvLniQWtRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwh655Fmbh6nWou+KhoypPlbLWdoTeDE2qjCOjeX1MZuNWU+ws
	q7m91HgQmpwiZhzr+LImV8L3iDv2LV6R6E2dWVwIeTNIjL4Q/59iZRnAS01G7Fn6vKHmfAyYIzy
	9fFYKvB4M3Yzn7cELgQ==
X-Received: from edr16.prod.google.com ([2002:a05:6402:44d0:b0:6b5:79ed:5cc7])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:2709:b0:6c8:385b:ce6e with SMTP id 4fb4d7f45d1cf-6cb31de2890mr1450354a12.4.1797527509372;
 Thu, 17 Dec 2026 09:11:49 -0800 (PST)
Date: Thu, 17 Dec 2026 17:11:48 +0000
In-Reply-To: <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <axG0Aq0mUmK82OuC@tiehlicka>
 <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
Message-ID: <9huzh5gbu90r.fsf@tarunix.c.googlers.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
From: tarunsahu@google.com
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Tarun Sahu <tarunsahu@google.com> writes:

> Michal Hocko <mhocko@suse.com> writes:
>
> Hi Michal,
>
> I have tried responding to your both comments in one big comment below.
> Please take a look.
>
>> Sorry for cutting your message somehow aggressively but I suspect that
>> with the current CMA semantics there is not really much you can do about
>> your problem. You have reservations and expect you size them to your
>> known users. From that POV you are effectively creating a restricted
>> resource (similar to 32b low/high mem situation). You can (ab)use CMA
>> ranges for movable allocations as an optimization but at the end of the
>> day those need to be migrateable away to preserve the original intention
>> for the CMA.
>>
>> On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
>>> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no path
>>>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into free
>>>    CMA pageblocks when non-CMA is exhausted. Without swap (or before
>>>    swap-out makes progress), the zone is declared all_unreclaimable and
>>>    the OOM killer fires despite large free_cma.
>>
>> So what happens when you have your real CMA user to request the reserved
>> CMA and it is occupied by movable allocation that simply cannot be moved
>> because there is no target to move it.
>>
>> In other words isn't this just moving the problem around?
>
> Not necessarily.
>
> Ther is a CMA user that does not need CMA till the end of kernel
> life. They use it only just before kernel performs kexec. This is KHO.
> and KHO reserve CMA at the beginning of the boot and this CMA memory
> remains till the end of the kernel life.
>
> CMA area currently anyway are used for movable pages. It is just
> allocated based on some conditional rules. What I am proposing is to
> conditionally enable (which will also be configurable) [0] the migration of
> movable pages to CMA area. This will utilize the memory properly and
> avoid unnecessary OOM caused by non-movable pages when certain CMA area
> never going to be used till the end of the kernel lifetime.
>
> Incase KHO will need CMA just before kexec and can not find the memory
> in normal zone to move movable pages out of CMA, there are two cases
> that will lead to this and should be acceptable which IMHO are better
> than OOM:
> 1. Before kexec user perform preservation calls to preserve files, and
> these calls first pin the memory of these files, So pinning anyway
> trigger migration of any file's movable pages in CMA out of CMA, which
> might cause reclaim but not OOM [1], and preservation will fail if
> migration is not sucessful, then user can make decision on killing
> certain process to free memory that user find ok instead of kernel
> deciding to kill random process. And again retry preservation.
>
> 2. Just before kexec, KHO will try to free CMA area which it has
> reserved so it will again trigger the migration and this migration will
> trigger the reclaim but not OOM [1], So liveupdate will fail and user
> can again make the decision to free memory promptly instead of depedning
> on kernel by triggering the OOM on random processes.
>

2nd option is not correct, KHO does not try to free KHO_BOOTMEM CMA area
before kexec and does not care about the memory staying in KHO_BOOTMEM
(reserved CMA) area because system already has preserved and pinned
the needed memory. Rest is going to be thrown away anyway on kexec.
Sorry for missing this.

I am just correcting my above statement, But it does not affect reason
mentioned in this reply.

~Tarun

>
>
> [0] I am not yet sure what confugration we can add to control the
> migration, but I meant to not trigger migration everytime to occupy all
> available CMA instead limit the migration to certain size of CMA and
> this size can be configured based by each CMA user what they want, Like
> KHO can hint the migration to use its full size, but hugetlb_cma can not
> accept this so only 10-20% of its size.
> PS: I am yet to go through Frank's RFC to find his design.
>
> [1] Currently, it triggers OOM and I have patch that avoid it by passing
> a GFP flags, MAYFAIL. I respectfully invite KHO folks to discuss
> this if this change sounds good.

Posted the patch:
https://lore.kernel.org/all/20261210074617.442306-1-tarunsahu@google.com/

~Tarun

>
> ~Tarun
>
>> -- 
>> Michal Hocko
>> SUSE Labs
