Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415448;
	b=Jd1yVbBMt+l+tjfe80VYkUj47qe/aiNya68VgkE7Y7FTopq2bw+OzCqu98ipvulgGfAS
	 IbGk6OhCt1Uh+pkuLKurP68CeqCDPH4zFi34Ggh43PBvPX6KLpBO01zK3YPJGKdMuB2NS
	 DOMAlV58lgh9zloRgdKNSc78ERWIuT5L2Cx+JKms9E7XtQ4C2zStW3j1b4Hl3PxqorGm8
	 i5Ukwh+KHTOOEo4nvEt9bzeLotDye8F3BmUGVRkNGZNTM1nulDGACK4pLE4aTvpMaJ291
	 dcpA9GW5eKxzXsM9I3FMg+Zzheh6BJAmeaALSSrlHFErE8ltfyejmc3WBAT7El/5IwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415448;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=v3aqhoF4YI51SEUtVMoI8qbJW9tD7w+pr+Q2FgY7DwY=;
	b=EJOCekvWBhMSglIu21fiYPXjTMzdv5/rGnpf96AkgRrmBmZqr/vqgxr8obkuNRztLb5z
	 ArcI+fXyNQuvPud6FXt5UD+rL35E1446fAA3WyftX4PttFwKMAsFnw6v67FjxyYvQWmug
	 uQoLNxMdgoS0xNsaN/RchwcPDYbswwgvSpwasWSzgBbbQuEhYlbKy8vb8c30zxiG7PWn4
	 SNl6ggL7hLJGznsJXd9nd3PnW99btrpvMDFWw+PtgUWQMA8FwSeAimwou4kV0IN/fOrpP
	 P6sO+j9DjTy1W3J8o/5m86klz6MUQyy+x5ve03OdoE06Xm55Oom3FSyoJIga+2lH85g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cb4nhdvu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6DC606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cb4nhdvu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B2241F00936;
	Wed, 16 Dec 2026 10:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415448;
	bh=v3aqhoF4YI51SEUtVMoI8qbJW9tD7w+pr+Q2FgY7DwY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cb4nhdvu7MMXgq3XAo2PLQGl1gS/a1mNxe/B8GaYulXMTyxyoxjjVVBS/x7UZgBvG
	 v4sEAE4Yq82wPHDAtjq9vi8Pgr2cIGR7nkP8TVTY/fPhehSAIkAXyZ1czXJTjAHExi
	 Swh2KEntR6SlAT49qSC/0jQ2R7yb/7NuFn5g+9cJ13Tb+27FeJM/RGmMC9baGHq9OS
	 x04361o6kBaw1JeS1IlgTNyxucOD2J8mb2TcmaQxlTHAhbIT+yyDLZ/ljN4SfuuU8t
	 27lXahHQU2kNVVGlzZU/tVzQ3/iFi+ktv7rSxA3NwNrGJWJT/WBpkLVAadqxjqMzCf
	 mF90SAEvwiNYA==
Message-ID: <b70c7f65-e127-494a-8996-ed160f757f08@kernel.org>
Date: Wed, 16 Dec 2026 11:03:57 +0100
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
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
To: Jin Jo <jinjooo0321@gmail.com>
Cc: tarunsahu@google.com, linux-mm@kvack.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
 dmatlack@google.com, Chris Down <chris@chrisdown.name>,
 linux-kernel@vger.kernel.org, Zi Yan <ziy@nvidia.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>,
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Kairui Song <kasong@tencent.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
 <66478b7e-d265-4842-b20e-76985341fb56@kernel.org>
 <CAJBmuSizR_UREyFTY-rcRpA0D2Wj7LaCXZTJD3hmdcCJkGjP3Q@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAJBmuSizR_UREyFTY-rcRpA0D2Wj7LaCXZTJD3hmdcCJkGjP3Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 08:01, Jin Jo wrote:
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

Thanks, just like I assumed.

> 
> A similar issue was reproduced on an unmodified v7.4-rc7
> kernel with CMA disabled (x86-64 QEMU, 3 GiB RAM, one NUMA
> node, movablecore=1G, no swap and THP disabled).
> 
> After anonymous allocations fell back to ZONE_NORMAL, the
> initial allocations in ZONE_MOVABLE were released. Memory
> pressure was then induced through page table allocations.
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

Right, but damon is the wrong tool for this very basic rebalancing job.

-- 
Cheers,

David
