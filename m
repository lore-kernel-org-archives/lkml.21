Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797912633;
	b=AXRqXtkaLAf6f4hUxkM9hoYTJHoofW4PK/oKOZqtIJsJxZjGd2yMBYIhKwQoJf4cKlMi
	 ooBunBF9vWjbpH9oceVBRYwsOGvnschyay6E3HeKW5MavJg04NSjPtUXNIU8vlbDw+stM
	 ZM32b+v5eYWaAYzSquXBhGcIKAL09FjIe9s9Um87AGsM00zh9anTqqbz2X+vB1VLkl97x
	 41x/gm3VjXIYm+wR0z0+hXdqf9PTJ+4BpM0vTQS7ErWWvy7gZePQs8r4c1lODS+0TsWse
	 m/uAG7mxesykaR7Cv7mMaIysY3ssggPSJW1HMlY0OEla0zgBSkXufm1BdqV+KYK3+hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=O9bqicNxq91/rI8HPSpyx/t2asy1kb/EduuA36ib4kc=;
	b=1Zs7kAFQX6e2c4alv74fr7FSvtPPvkl9d4apJ0Xp4eASe+iX3G2nd/s7o3aJxkXKD3gw
	 RzZygbAsmOtekSsGm9PBliQ78VKLXZCX81AlFHVwvRuT5tsTi0aiPs92FBZ892Bsne8tM
	 ZfAPBTf4IK2UZybyMc4MDyQdQrvgMkzGsqMP+O9jb/s6PZmaX1wunYEqHwNpsBZW8twWO
	 kiN4MdV61LP39uZDDwXN7rYhjztNKx8y4MM+3NXw6X4OMP0qZk0PJ8YTf6wOVne2Bb9cT
	 pKzNg99AvICJUVMSeVFtq970Jv6r+CyM2Vx9mzDw7huJhpiuuN3Vz9+869RFWM1QfaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QhDazme1;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E07606A6AB
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E07606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QhDazme1
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f717c96531so2986855ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797912632; x=1798517432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O9bqicNxq91/rI8HPSpyx/t2asy1kb/EduuA36ib4kc=;
        b=QhDazme1Fxd5dbvi3Nf95tjhZsgdXiPRaJQvTKhWjQEcuzVQTzaoz5zKQBfqFJ8T8r
         WgttAKN45LsUKsVWQfH4/itEx9DFtPRHdUCKSKrZrmUSQysQOKbfnQjRVerl9aDD5S/+
         nRYBS8Brk6+gJq0WPg9903xtJE1JuepkF7WLAwZHw9lt4srcPocsFRQW+6NP6hoEMrhp
         MUWW54k4jANCdJmouC5tyrRYWGr1JD45RIbCKpx/3nZGSz5zm0XvaKzngmezLmYz9vgU
         PEvQymdVEhHB2G/r1a2vh301R++U/euTo3kiI8Cj6HASWs62wlTbGPSJS7t2K0ieUF66
         2CBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912632; x=1798517432;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O9bqicNxq91/rI8HPSpyx/t2asy1kb/EduuA36ib4kc=;
        b=kzPYXcKxA8uG+Hzoot7UFe2ZDj2bZKerJyRbQDdl+rRlhpnz/+n7of7HwKlcfTzUil
         85FifYuuyOxZMgvmxY7nEJWoXory6uy7/JEzbNPTmi6bqSe8cmxTyfUx2SmToUgZPMEf
         2Suj5dnKTx2nAvk3KwxDNIEamUJ6izAjPiGGTG/OHTf0lY3/XU5KYgtiZt61ccYojGET
         tPfJDKAt6oFGAr0qLuOblVzhaHW0hNGm/LUMqRnSt8GZIswmNgK3xB7lJ/aX1/R4jDe/
         xnO9BqP4SbNcFhDvfa+Wo8HwOPVO9TjwgB3pRAi99VN3npraBRWtYwNJsY+CeUKxa9cX
         kLgA==
X-Forwarded-Encrypted: i=1; AL+hErGQByRiX704NNnbt6CKitsnL8EW/iAbBdM2TjORTAT5sXL+Jrr2N7Sni97OKBaTaA9Agv7UYFLZ7pw+sPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgjmOgHBX6lNjLRohIqF2STN5CTjFF45ffcMRgbzXso5TmxSZU
	W8Uh95ReOcsunUITO735QdJ3os7mKEL2eo9W2EnvzAh6SlpiFQMSw1cqIEXUkNIg6zI=
X-Gm-Gg: AZFdTZez8jyRCMj/QaGOEA5e77dZj9AYMd9FrfIIv5ykAX9gVCg4celG9zMCOlfDWWI
	s/hYGYSLyDE7x9dCXF0wAS6ijzikoqeIYP9By5d8uFMNpHYVC/z9omorhy0tCj1kEF38yFFMmNN
	MrVmhaPPOEIyiJENvOOZvgf67LmC2oMGzo48tK2QBVLDHYam+M0+1h4aMfYJiMV3MlwMXlUSbeH
	OTpqyjIH/aw2wbaYbJUCw4f/FAVjA2IHq0CvgUW0TvaGQu0mCfVo7PcAzzp6rRhj7FJ5/sBEa+k
	+V5cbYkvxaCF4fjM5eE9o1/R6maZvxNjoB2Q4HUz0LDkJ0EgWl1ne/hhsBxdh/VXhkJOs9yh82U
	a1zU12h8KluFnAiFLtoha2Le3oYJUq9RbmBproNoxb7Pj+w2oZhddpPG5Sgq5kgE0cTkWpfdNFR
	F9YB6l1p9/9WD9vlXjAfrF2dh9/O1Fv81oeED9rxySQ+s2IA95Jczev8KQOWlYYkMA/43e/GMKA
	ZrKnm1/HIGD4dq3gyuYI52v5RyIqV4MAVtfbQX9cndqIxzXCIeQd7mXuNeoHJqoB7zlDI5pB8wB
	rXIQDcW62zcd+a+1u1TLNVz91vr1DVCfK3BqGIvWSNrDOw8yzs0x2WENuhHC3wBrL/L7K8vkLvQ
	o49ktCSb3AIWHqDd+Aw==
X-Received: by 2002:a17:902:fc8e:b0:2f3:fd5a:8d3 with SMTP id d9443c01a7336-2f77227065bmr5875075ad.67.1797912631640;
        Mon, 21 Dec 2026 20:10:31 -0800 (PST)
Received: from [100.81.23.93] ([61.213.176.59])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a072dd7sm58449435ad.0.2026.12.21.20.10.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 20:10:31 -0800 (PST)
Message-ID: <8d4111f7-06eb-4132-ad05-e0b7a52c288f@bytedance.com>
Date: Tue, 22 Dec 2026 12:10:26 +0800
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
Subject: Re: [PATCH v2] backing-dev: convert cgwb_release_mutex to
 rw_semaphore
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Tejun Heo <tj@kernel.org>,
 Jan Kara <jack@suse.cz>, Jens Axboe <axboe@kernel.dk>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261220114842.3175722-1-sunjunchao@bytedance.com>
 <20261220214435.0564bd1652dcc1aeb64eb2c8@linux-foundation.org>
 <e413d2fe-61e9-4a97-a215-03104b05f3c9@bytedance.com>
 <20261221130534.5d259c40dee0122287bbc72f@linux-foundation.org>
From: Julian Sun <sunjunchao@bytedance.com>
In-Reply-To: <20261221130534.5d259c40dee0122287bbc72f@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 5:05 AM, Andrew Morton wrote:
> On Mon, 21 Dec 2026 14:12:27 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:
> 
>> On 12/21/26 1:44 PM, Andrew Morton wrote:
>>> On Sun, 20 Dec 2026 19:48:42 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:
>>>
>>>> Commit 3ee7e8697d58 ("bdi: Fix another oops in wb_workfn()") introduced
>>>> bdi->cgwb_release_mutex to synchronize cgwb_bdi_unregister() with
>>>> concurrent cgwb_release_workfn() executions.
>>>>
>>>> Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
>>>> CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
>>>> writeback structures on the same bdi can execute concurrently across
>>>> CPUs.  Using a mutex serializes all of them: if one worker stalls in
>>>> wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
>>>> cgwb_release_workfn() workers on that bdi block behind it, delaying
>>>> memcg/blkcg teardown across the host.  We have observed this in
>>>> production, with multiple cgwb_release_workfn() workers blocked in
>>>> D state waiting on cgwb_release_mutex behind a stalled wb_shutdown().
>>>>
>>>> All operations performed by cgwb_release_workfn() under the lock act on
>>>> per-wb state or are already synchronized internally (wb->work_lock is
>>>> per-wb, cgwb_remove_from_bdi_list() acquires cgwb_lock, and css_put()
>>>> and blkcg_unpin_online() are atomic).  Only cgwb_bdi_unregister() needs
>>>> exclusive synchronization against in-flight cgwb_release_workfn()
>>>> workers.
>>>
>>> Looks like a decent change just for more-concurrency reasons, but what
>>> is causing workers to get stuck like this?
>>
>> Inside cgwb_release_workfn(), wb_shutdown(wb) calls 
>> flush_delayed_work(&wb->dwork), waiting for any in-flight wb_workfn()
>> on that dying cgroup to finish.  On multi-tenant hosts, a single dying
>> cgroup can stall in wb_workfn() for minutes (e.g. draining a large dirty
>> backlog under tight blk-throttle/iocost limits or slow/degraded storage).
>>
> 
> I have a reliable repro for this stall.
> 
> tl;dr: your diagnosis is close but not fully accurate.  This patch
> doesn't help.  This problem and your colleague Jia's
> (https://lore.kernel.org/20261221144045.20429-1-zhujia.zj@bytedance.com)
> have almost the same root cause.  A workaround is to increase
> /sys/devices/virtual/workqueue/writeback/max_active.
> 
> - The stall is not a cgroup draining a large dirty backlog:
>   cgwb_release_workfn() runs only after the last reference to the
>   struct bdi_writeback is dropped, every attached inode holds one, so
>   there is nothing left to write.  The release waits because its final
>   wb_workfn() run, requested by wb_shutdown(), cannot start: all
>   max_active work items of the workqueue bdi_wq are other cgroups'
>   wb_workfn() instances asleep in blk_mq_get_tag().
> 
> - The stall lasts until IO completion lets one of the sleeping
>   wb_workfn() callers free up a bdi_wq slot.
> 
> - This rw_semaphore patch does not shorten the stall.  It moves the
>   wait from bdi->cgwb_release_mutex into wb_shutdown().
> 
> - Your stall and Jia's have the same root cause: code waits for a
>   wb_workfn() run and the device makes it slow.  They differ in where
>   the waiter is queued.
> 
> 
> A way to attack this might be to prevent exiting cgroups from getting
> stuck waiting for a bdi_wq slot when possible.  The common case is for
> this path to finally obtain that slot then to do nothing useful with it
> - there's no dirty memory, no writeback is in flight, wb->work_list is
> empty.
> 
> This won't help Jia's stall - there a waiter sits on one wb's
> work_list, not on a bdi_wq slot.  Fixing this looks...  more involved.
> 
> 
> 
> So I dunno.  Maintainers call, but my vote is "do nothing".  I don't
> many people are hitting this and you can work around it by increasing
> max_active.  Mainline defaults max_active to 1024 and your 5.15 kernel
> defaults to 256 so maybe the mainline default is enough.
> 
> 

Hi Andrew, Tejun, and Jan,

Thank you for digging into this, and especially to Andrew for putting
together the reproducer and pointing out what is actually happening.

You are right -- my earlier diagnosis was inaccurate, and converting
cgwb_release_mutex to a rw_semaphore only moves the wait into
wb_shutdown() without fixing the stall. Please drop this patch.

I checked our 5.15 production hosts: on our 2-NUMA machines, bdi_wq
currently allows 256 active items per node (512 total), whereas on
mainline it is 1024 total across nodes (512 per node on 2-NUMA, or
256 per node on 4-NUMA).

I will confirm the exact root cause on our production hosts first. If
a kernel fix (such as avoiding unnecessary bdi_wq scheduling in
wb_shutdown()) is still needed, I will test it against your reproducer
and follow up after the holidays.

Thanks again for the review and feedback, and happy holidays!

Best regards,
-- 
Julian Sun <sunjunchao@bytedance.com>
