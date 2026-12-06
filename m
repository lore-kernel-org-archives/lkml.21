Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598443;
	b=rHG8FnXmRkOUq1fESzZIe0l1LajwBRturVNI8C+8w/5BKPPmS+UswVa4UQUYY7CcYceY
	 aKn9yUjgL+5/vqtA5Im4MZZ2JaE/C+FwgauS8+vWmjt5K46hCWtnae0SccpUE0A/blghc
	 VXrdDiTZZRjcd4hw5sY/Yw3nE3TOu92/T/HzLgzyLwRNYuBW1PQ5Ng3b2g/JiBCM7BNL3
	 Lks44TVDMRe9rAlyxlqNzK+SloX71VuA1HIBAVnfKTNFeQQWffK6e1QK9k+FztFWEh9Ez
	 n8BWpLuRw8//7/ZHqJQw2MlfVHvzeAwY1RXShEb96FSiV/DO9TsDaYFBbqT6jRn+kdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=JbIW6bMQ6/O2D7nMnvEAZTrBx604GGnUvurrklm0Ef0=;
	b=aazL3Z+aZ8lumBA9KL0dRDPO1Pn+5ImMPkNYQsTfCqxuLv9HTLXMRQpczbgrUigYWmWR
	 no+127Uk1n2sop7+QXpDqaYpRntNSDGUCzWXkjBjCCnGSiW6RSrZsB+df4x7xB3D8XgXh
	 BduuQC1CBCB2m2yphDE3gxanulNJsD02PQbPwHTjtEOdu9yzZMhBJRS5cgKQ+47PoR0v1
	 UhjXY0CgYeyk8vvJNOt2ivduR0esPkou6vjQXOxJ1FlsV5q/bNr6KWffJqBwcVTmOPP19
	 VdZTLDDbkKD28dEDq2aDQWsyvq+40PYjvHhV7dRCGTbciH6DOPYTfyazT6uK+NqQPew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZHYZuv7T;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8F5606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C8F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZHYZuv7T
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c554b04577cso44579566b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796598441; x=1797203241; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JbIW6bMQ6/O2D7nMnvEAZTrBx604GGnUvurrklm0Ef0=;
        b=ZHYZuv7T2hHlvliyaoM743b56zpIJ09/I31Xkl4pqHB4SUKkPRuhYYPkpNrgVpJoRE
         W5R5yWt0gA7yDRHCEj2jGOGuBkMG2k/1h5XWvrPQx0pmshwQF3wlliPUxpYZnaTxQtHM
         Gh5rqKXvfriIRmexKgB+TvKFA+4rliXVSEqK8GQeBXKlOiQdOIbaWpgVFg8e314U8w6+
         WQ5dgDC1x2+AOwdjp6pcIuISH/QZhWoihXbeCNu5OpZTxIqDyREvGP0nxFdlHjJFCGEH
         jlMNqzLiFcJq+XKx3VUGq2E+FgoLa8JoZr8Cu1Cv3z1rSkExNNOHGsDp7QvwlzTvbOS5
         YIeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598441; x=1797203241;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JbIW6bMQ6/O2D7nMnvEAZTrBx604GGnUvurrklm0Ef0=;
        b=NKCN+9e4Y2JXwbPtr8hmH+jfLv0OWMDuMqY8iuv4uywervQ2IlN6V9XRpYb2zFh+MN
         dlGgPtKa5G/JsopEFZvp9iH7yCCRcyCipt+1NRQpeBPZST13jQNI/kWE8vwOZbWXQTSH
         FNyzfTk9WNAXQuqxjVwa54AIGG7zK7GN2LozfjC/AzfMB3kRqQk9ltojp42s2wBikfpE
         IVD/NnLUJG4AsIQyyeZGtg8papUflGx+NdxJfCjzjk7DITVMzxtGtYlCP9bHJElbSP9C
         91icTyk41z1yCk7p18cTq6mt2zKP8/HxOyAt9xBjO9ImrseIS5WhLS1glS5JZiY8V1VB
         9GYw==
X-Forwarded-Encrypted: i=1; AL+hErG+ZsacF1W4NkQtT9F1qRdGXVYmM5jHyT2Va+qQZY220IJIp40CuAgakIVyY57pBmHNc07vEoeq6I1lztk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eM88tyqM99xlgX9W65j3wL4Y0y/tcMDtSHmMixPGFbyy/w4EY
	1mFbQ/Lbte7Ozt4aAJEYyZ2uGJRIyGa8ydEGoN064F3aQNgy/EPuLrCt8Y07bHY0fX91aX0KGLU
	L7otewzLS1q1h7kHF7w==
X-Received: from ejek21.prod.google.com ([2002:a17:906:2a55:b0:c3f:70da:329a])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:c8c8:b0:c29:4fcb:2886 with SMTP id a640c23a62f3a-c52624ad4cbmr511123366b.39.1796598441317;
 Sun, 06 Dec 2026 15:07:21 -0800 (PST)
Date: Sun, 06 Dec 2026 23:07:20 +0000
In-Reply-To: <axG0Aq0mUmK82OuC@tiehlicka>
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
Message-ID: <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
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

Michal Hocko <mhocko@suse.com> writes:

Hi Michal,

I have tried responding to your both comments in one big comment below.
Please take a look.

> Sorry for cutting your message somehow aggressively but I suspect that
> with the current CMA semantics there is not really much you can do about
> your problem. You have reservations and expect you size them to your
> known users. From that POV you are effectively creating a restricted
> resource (similar to 32b low/high mem situation). You can (ab)use CMA
> ranges for movable allocations as an optimization but at the end of the
> day those need to be migrateable away to preserve the original intention
> for the CMA.
>
> On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
>> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no path
>>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into free
>>    CMA pageblocks when non-CMA is exhausted. Without swap (or before
>>    swap-out makes progress), the zone is declared all_unreclaimable and
>>    the OOM killer fires despite large free_cma.
>
> So what happens when you have your real CMA user to request the reserved
> CMA and it is occupied by movable allocation that simply cannot be moved
> because there is no target to move it.
>
> In other words isn't this just moving the problem around?

Not necessarily.

Ther is a CMA user that does not need CMA till the end of kernel
life. They use it only just before kernel performs kexec. This is KHO.
and KHO reserve CMA at the beginning of the boot and this CMA memory
remains till the end of the kernel life.

CMA area currently anyway are used for movable pages. It is just
allocated based on some conditional rules. What I am proposing is to
conditionally enable (which will also be configurable) [0] the migration of
movable pages to CMA area. This will utilize the memory properly and
avoid unnecessary OOM caused by non-movable pages when certain CMA area
never going to be used till the end of the kernel lifetime.

Incase KHO will need CMA just before kexec and can not find the memory
in normal zone to move movable pages out of CMA, there are two cases
that will lead to this and should be acceptable which IMHO are better
than OOM:
1. Before kexec user perform preservation calls to preserve files, and
these calls first pin the memory of these files, So pinning anyway
trigger migration of any file's movable pages in CMA out of CMA, which
might cause reclaim but not OOM [1], and preservation will fail if
migration is not sucessful, then user can make decision on killing
certain process to free memory that user find ok instead of kernel
deciding to kill random process. And again retry preservation.

2. Just before kexec, KHO will try to free CMA area which it has
reserved so it will again trigger the migration and this migration will
trigger the reclaim but not OOM [1], So liveupdate will fail and user
can again make the decision to free memory promptly instead of depedning
on kernel by triggering the OOM on random processes.



[0] I am not yet sure what confugration we can add to control the
migration, but I meant to not trigger migration everytime to occupy all
available CMA instead limit the migration to certain size of CMA and
this size can be configured based by each CMA user what they want, Like
KHO can hint the migration to use its full size, but hugetlb_cma can not
accept this so only 10-20% of its size.
PS: I am yet to go through Frank's RFC to find his design.

[1] Currently, it triggers OOM and I have patch that avoid it by passing
a GFP flags, MAYFAIL. I respectfully invite KHO folks to discuss
this if this change sounds good.

~Tarun

> -- 
> Michal Hocko
> SUSE Labs
