Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300333;
	b=qsx6BvbMSIQhM7YuEK+b9STGjYWcVrZ/gmHnNrIGroZQOHZYXbrMCZqKf3J7dNnWMR/I
	 n5ddbddrtl5FpCD15Py2dciJHjBIND1zlMEin7fNxuNzWsLoyL0kWS7AzUtVj1gUw+kkI
	 X9DiD/Ex4DXKrVaSOKgr8oAFiUhPiURXu+Sl+UBxXuF6AIgdBbzHS+QkD3W0poQHBpYWF
	 txfDmTVdKgrImQxoJLAAeVu6VIRg0UbohjoBNqPm5x9/z4EGPXIQtNQLkjLnWx/gOyICj
	 1gqf1nRourX1weRl3H292yEEqvw4dueZgwDaT6eK04zAUF5as7mL6NujtWrGrXAPYOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300333;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=C7dVknThYnWmZm6/J6PuHUdHuRFF43geNZMlkZXHSww=;
	b=E8YOEzAowtMR5nZ8O9nbzoce1tPV6IvomI9ZZMXuN4zK9fsrU4LrdVBwpcnMCqAhy00g
	 olpWCLdxmMxYeEpR/DMyRt1WeY5GRX6HtdoC9M8TijJgx3b9f79ogg+v52gF5qtFZYCQf
	 avQVIjeoZRphR09t2JtcM+UBDUaCSg33Gtg1WVVFPOQsl1ppHzZdzZDG9U5kLtNJcLCMa
	 X8KoOi3TujpZ4okL8aikMIC+AHz/+i9sQGU7cIMdLGqSLjDpR1LTw+ET4uGSCkL53lgo9
	 t5WuJPkAVbPsxzyzOEsI8Ps4wyfMIiTmx3YD6ntZ1bqNxp6LkS2Xlyx9wq1wFSnHpTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGQBh1e8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFB0606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGQBh1e8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0FD41F00893;
	Thu,  3 Dec 2026 12:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300333;
	bh=C7dVknThYnWmZm6/J6PuHUdHuRFF43geNZMlkZXHSww=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZGQBh1e8LyKrUQL9QO1eyJ6dFGICAVEuhQlkKl7BRsFb+XWgD246xPhVZGDFsF7fY
	 wWoZ1ksHHdj8O8KifIVPp8pf+J1sh8bZxYVCZ14tO9SfkdwIFtK5MrIrcWrYxK2/IC
	 kg37no9JVR9trPfz+LFqwHFKhBI119gpPeiiw6aRmpjMAqiu3Y/4BOjX0TIvrOaeeF
	 CvkIHOPCtzImBL3aILZf9SMhWukjuiF6FdbCsutnfF9VwcvUTkfW8QYZlQYTXRoQto
	 qbOBA53hUJyw9RGfWCR004OzdxuGpdMg1Pt9rnBv5sA6EFTeRc3QQmMcy9p32c4ph6
	 /p5Sew5fXJa7Q==
Message-ID: <f84e9227-1e6f-406b-8d4f-3221f00c502a@kernel.org>
Date: Thu, 3 Dec 2026 13:18:47 +0100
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
Subject: Re: ANNOUNCEMENT: memcg changes will be routed through a dedicated
 git tree after 7.4
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, Johannes Weiner <hannes@cmpxchg.org>,
 Roman Gushchin <guroan@gmail.com>, Andrew Morton
 <akpm@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>
References: <axElxOlX-36DW-nn@tiehlicka>
 <ad76aefd-e24b-44f5-9b08-4981f01fbf1e@kernel.org>
 <axFcvB3K2D5SSXZb@tiehlicka>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axFcvB3K2D5SSXZb@tiehlicka>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 13:12, Michal Hocko wrote:
> [Let me fix up Shakeel's email because my initial post has apparently
> used his old email, sorry about that]
> 
> On Thu 03-12-26 09:28:50, David Hildenbrand wrote:
>> On 12/3/26 09:18, Michal Hocko wrote:
>>> Hi,
>>> let me announce that memcg related changes (those that are covered by
>>> "CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" MAINTAINERS
>>> entries) will be maintained through a dedicated git tree and all the
>>> changes later pushed through David's MM git tree.
>>>
>>> I will send the following change in a later 7.4 rc phase so that it gets
>>> in through in 7.5 merge window. We will start collecting fixes for 7.5
>>> and new features for 7.6.
>>>
>>> diff --git a/MAINTAINERS b/MAINTAINERS
>>> index 056408bc086e..3803c79285d4 100644
>>> --- a/MAINTAINERS
>>> +++ b/MAINTAINERS
>>> @@ -6869,6 +6869,7 @@ R:	Muchun Song <muchun.song@linux.dev>
>>>  L:	cgroups@vger.kernel.org
>>>  L:	linux-mm@kvack.org
>>>  S:	Maintained
>>> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
>>>  F:	Documentation/admin-guide/cgroup-v1/memory.rst
>>>  F:	include/linux/memcontrol.h
>>>  F:	include/linux/page_counter.h
>>>
>>> On behalf of memcg maintainers
>>
>> Are there plans of routing oomkill things also through that tree?
> 
> The fit is not all that great but if it would help you to route oom
> patches through a tree I can set up a separate one or a dedicated branch
> wherever there is a good place.

I mean, I also pick e.g., shmem into core.git, just on separate topic branches.

I can pick oomkill as well, it's usually not a lot of volume.

But you could also just pick them on a topic branch in the memcg tree. Whatever
you prefer.

> 
> Until just recently the patchflow was very calm and dedicated tree seemed
> like an overstretch. Hopefully this will calm down and this could be
> just a temporary workaround to make your particular workflow less
> insane.

Right. But I mean, if we have dedicated trusted component maintainers, just
picking patches as they ack them is the best workflow IMHO :)

-- 
Cheers,

David
