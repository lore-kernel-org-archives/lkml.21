Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534184;
	b=mQJTH3GNR8vCtATlo4NrFn6AdpKiZ5eE1sOLSyuajHPLxmxf58R3ESLZaT6lVaiu00Os
	 Qgcav2JBhXlU9+vqtOEhd2k0oFkfyuMtSq4wznJyZzwGvXEpWkpzIfHkJdArzXfXdgWW8
	 3EDbdthJsr9nEIuo2U4qCYWeC/iycLM4CxNew9lN6yH5cUGMVFNr3GG6pn9RMCu8bnnUK
	 piaoGG6A7m71oyb0vDZCQzU5larYQoPnMnQT9kYbmRh1Kz7yBNd7wgVPA9i8cDoQbqVsN
	 rDuofvUgClQF5ooGJ4bXWQQ9RXh2fFz6q7EtAxeB7HUd6Zgxn0cS+Y74ldP9rBjUKkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rrdv0MiEuDxkCIXQ/BM4NNTtRctGx2OI5gVZ06V75gY=;
	b=dO++yRxhrrBSE/07Y38/8UyjyDcgv12LH2uW4bkVOUcAsJPclSPBRRiK0SLhS2W9fa/8
	 VBpFWhaC5E/JLfmUJ6cf+pe9C8wTiElneKvspFf+ygUijJ/SEsh8qcsjCwWJaB2JosTS/
	 rTzvyHc4VP8+DQlxIA43Arco67XbQ1ubLMi/m57f05BQGCb8n1Pq74x4y+NcjbUskCNNw
	 6NuwxQLVnYcwMVK8JTLeiGe7hs02TWdkZH3F0caMKK7WtkKn47e8NVHyo7PIED79JPU5n
	 T0tVi6e9NH1uUQiiL4KIdNlVkkHZZQebUGe+Vv58xM74pQs+wQKFlmWqnCdYhpYLM9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OF+Tef+D;
	arc=none smtp.remote-ip=209.85.208.72
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C82606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C82606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OF+Tef+D
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6c69c71b515so1213113a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534182; x=1798138982; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rrdv0MiEuDxkCIXQ/BM4NNTtRctGx2OI5gVZ06V75gY=;
        b=OF+Tef+DAzNZbOdKl7hQ0C66UKgp/pI+2GoftRidCdkyGbRP3VIR8OmNDE8PnN97tc
         H55/0f1EKJGLWAOgg6j18iC3RqwYCxgzpBI3YquVROTvZQadsId8plS9CD2AKJn3BKC3
         o3khzC5ZaQebQ+6UTLdWlM0royi20qzZ7YdDaeXk5HA6H5KByew5I5aD9fWT3Ci9cCb0
         vPY5yTce4StwlwydxoNFB0YoMOEbrKj/dsIgMmbIlfLb2+mee14FOJN9gyYLI4c3Nz2l
         fXqFJZQOie+mKX5QOjvUuGnd33Npwq4ifOFmim894eZxXsNTrkcImRCdsLstQGxS57+5
         FSCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534182; x=1798138982;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrdv0MiEuDxkCIXQ/BM4NNTtRctGx2OI5gVZ06V75gY=;
        b=P9RLSEP36US3UJ27QDnNqKjluoRUTmt4pmKd3jKKpDqaL91vrU8VSEmvSADeaZwU42
         5XgIw7eNQN3kM4pXaNmPNFFyU4Z53/u8NwWt1v1CXDVdwNty3MZpGiGacoHMRtk8QoAa
         qHyH1ohARULwei5Hv8Wybg4syU4sKKlaGFlK6SdOyrLDy70JZSIiezq1eYJFyw/o2VwU
         NPkl4rvQkl1mbhj6fO5WB4wxai2poyREzhy6Fbh1omkRYA/M2K7DEHYEB/YltKJVd3qF
         8T6KaFxHO37maOgitk9oUoNJLTYo18XqY+6T+f24f0r0TDj2QtrhC3AzezdA0NKr4mKu
         cj3A==
X-Forwarded-Encrypted: i=1; AL+hErGySWa0JcPOHhxwNgTmzNZrucJJFxB4FvUGJYhb2rmJBlFozpvz9g3utzNlsZvjUK4D4ZZFGYzrCrKYm8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdyUFGSrfYlaeqzOg/R4zTOxwy2P7zUVShJO/NGJZTs+TMXhLI
	JkSzJ32URKHM0G5PkhhLun6wYMP2Rmd5Ukvx9vROuqYGKtpQ+uejpr8Lv0QywrUmMyV/cFJX4r/
	YAh/QFlrtkO34205S1g==
X-Received: from edfg4-n2.prod.google.com ([2002:a05:6402:a244:20b0:6cc:60a1:19f6])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:2747:b0:6c6:292f:53d2 with SMTP id 4fb4d7f45d1cf-6cb35f2aa4fmr1752137a12.26.1797534181973;
 Thu, 17 Dec 2026 11:03:01 -0800 (PST)
Date: Thu, 17 Dec 2026 19:03:01 +0000
In-Reply-To: <CAJBmuSizR_UREyFTY-rcRpA0D2Wj7LaCXZTJD3hmdcCJkGjP3Q@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <66478b7e-d265-4842-b20e-76985341fb56@kernel.org>
 <CAJBmuSizR_UREyFTY-rcRpA0D2Wj7LaCXZTJD3hmdcCJkGjP3Q@mail.gmail.com>
Message-ID: <9huzecbfu3ve.fsf@tarunix.c.googlers.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
From: tarunsahu@google.com
To: Jin Jo <jinjooo0321@gmail.com>, david@kernel.org
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Jin Jo <jinjooo0321@gmail.com> writes:

> Hi David,
>
>
>> BTW, is that also a problem with ZONE_MOVABLE or are we already migrating
>> movable memory from ZONE_NORMAL etc to ZONE_MOVABLE when we are tight on
>> unmovable memory?
>>
>> Or is this really only a CMA problem?
>
> This does not appear to be specific to CMA.
>
> A similar issue was reproduced on an unmodified v7.4-rc7
> kernel with CMA disabled (x86-64 QEMU, 3 GiB RAM, one NUMA
> node, movablecore=1G, no swap and THP disabled).
>
> After anonymous allocations fell back to ZONE_NORMAL, the
> initial allocations in ZONE_MOVABLE were released. Memory
> pressure was then induced through page table allocations.

Sorry for the late replies. I am on leave and only checking mail
occasionally in my spare time.

Thanks Jin for reproducing the ZONE_MOVABLE case.
Here is my $2 cents on this:

OOM case is indeed the same underlying problem for both
ZONE_MOVABLE and MIGRATE_CMA, just reached in slightly different ways:

Movable allocations always try ZONE_MOVABLE first and only spill into
ZONE_NORMAL once ZONE_MOVABLE is full. Once ZONE_MOVABLE is freed
or when a user (perhaps via automated memory manager which observes
low-memory counters) hot-plugs new memory into ZONE_MOVABLE on a
running system expecting to increase the system memory. But movable
pages that already reside in ZONE_NORMAL stay there because there is
no path to migrate them to ZONE_MOVABLE. So subsequent unmovable
allocations can still hit OOM even with plenty of free
ZONE_MOVABLE. New movable allocation will land in FREE ZONE_MOVABLE
so Pressure on CMA will be released for MOVABLE allocation.

With MIGRATE_CMA, Having ZONE_MOVABLE, the OOM problem is completely
due to above issue. CMA must be last resort for movable page
migration. But if there is no ZONE_MOVABLE (mostly case) available
or it is full, then we must rely on CMA for migration.

>
> All three runs hit OOM during an order-0 page table allocation.
> The last complete samples before OOM showed:
>
>  - ZONE_NORMAL free:               2-3 MiB
>  - ZONE_MOVABLE free:          953-966 MiB
>  - Tracked anon in ZONE_NORMAL:  ~500 MiB
>
> No migration of the tracked anonymous pages to ZONE_MOVABLE
> was observed via /proc/self/pagemap.
>
> Georgi recently proposed an RFC [1] addressing a similar zone
> imbalance after memory hotplug. The above reproduces a similar
> imbalance without memory hotplug.
>
> [1] https://lore.kernel.org/linux-mm/20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com/
>
I agree to David, This is Core MM migration issue should not depend on
something (like DAMON) which is default N and not everybody uses it.

~Tarun

> Thanks,
> Jin Jo
>
>
>
> On Mon, 07 Dec 2026 10:36:42 +0100, "David Hildenbrand (Arm)"
> <david@kernel.org> wrote:
>> On 12/3/26 18:58, tarunsahu@google.com wrote:
>> >
>> > Hi all,
>>
>> Hi,
>>
>> >
>> > I would like to start a discussion on whether migration of movable
>> > memory to CMA area support is useful for others or not.
>>
>> BTW, is that also a problem with ZONE_MOVABLE or are we already migrating
>> movable memory from ZONE_NORMAL etc to ZONE_MOVABLE when we are tight on
>> unmovable memory?
>>
>> Or is this really only a CMA problem?
>>
>> --
>> Cheers,
>>
>> David
