Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331593;
	b=3CSUCyNjdZvBUWCWiN+rsn9+YpEl+gR7nJsNd3Y0lL1KATJbZQCnsv31NVxgrTlmWCDc
	 j1J6ldRR14Sxeo7a8dbKRDQVf684eK+73Z/R0fiZiJsU0JJmcfb+OvAYGnclkvaaqiIHK
	 w/VOk7LVG/ci6VgQCBds9HCZesz78krc33taBiIXjV+kXMRukHnrz3I7USSNI0CnMfRmk
	 mcwnBf7iYPFU+XnF2Rn020seizniKlyQsuxv2XtOvGhultXFuKyFzwAzjO+Ky2Hlj432C
	 mZu1gIDoaO4e6JSiWqIpfUOnu5AOM58udNwDntNxwQCKu5iecPCdn1KY7/bYcZ106Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331593;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ud32hG7vcTHoK85BLt71HyanSVpv5OOH7qiaz+1pEto=;
	b=hiZyMwrVgQqWsxhfug1xTM/QH2NHe7jndm7plOQjdLkwzdcrPzMRwZ2Ke+cAO8VSzERd
	 GnwlKtEsgbW+6BjzN7RTGu0PkyzBBmGw/0eFCG26KXdfE92jH2x30dvnGADbkDsz9IeL9
	 2uMHcofpwf+TgazngGf4TTY5xI4XYBRkNCXT5PrYoEmfWe0jIv0OrISzzi+beg+Vh7fkO
	 IHPcSZlvekehGUl9LPdc5SpS1mq7a1cgceFkUCPO6qDc0E4mwSwCNewoM801S2ezvFkY/
	 sMRFFpxI9tp8PVRlE5r4w5hkBmE0mE9jyzsaAsi1ak9PgAwMXbK01lzHrXEsNH9q6Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWQLFLcS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1F3606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 20:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWQLFLcS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 903CF1F000C2;
	Thu,  3 Dec 2026 20:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331593;
	bh=Ud32hG7vcTHoK85BLt71HyanSVpv5OOH7qiaz+1pEto=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oWQLFLcSjTIP2r4e+l4xEEnY1I4MSRSjcAefb8g2oc84VWRpo5nGB73C1GRuzszHT
	 jRlRETCd6B5KpC8MaLoxqaQJgkpmw+5xavgSpTYH12QF2e0HS4SYh6UV9iRbyOtEdx
	 zxOIG6106JsdLdry5Q+kim+cijcMbewKe23fMnSNg6mEAhBbMJDKDq8zwURXMqijLy
	 uIY4VS5cvdWNpzTHiNLl4nqBzuxK1opa/JyC31Ggfsm0ZrN7bsNmobcCCfywy5H94Y
	 tWRVnvs0+6Dsd1Dcpvr+wpntKrl2ZjiaIa7hAdLVumWP2pkjsECLtw3vLrcgJI0mtf
	 xkpso2kPGr3fw==
Message-ID: <2c8b1e97-8b22-458a-a84b-2e7e012bac03@kernel.org>
Date: Thu, 3 Dec 2026 21:59:33 +0100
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
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
To: "Liam R. Howlett" <liam@infradead.org>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi
 <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
 Youngjun Park <youngjun.park@lge.com>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <blgm6hhcnvsaiim7e2jhbafeinftgbc5i4wi56cjfrkssfglhv@fiwze3d4p7rm>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <blgm6hhcnvsaiim7e2jhbafeinftgbc5i4wi56cjfrkssfglhv@fiwze3d4p7rm>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 20:24, Liam R. Howlett wrote:
> On 26/12/01 06:58PM, Lorenzo Stoakes (ARM) wrote:
>> mm has moved to a proactive model of maintainership, and as such,
>> MAINTAINERS needs to reflect those who are actively engaged in
>> maintainership and review upstream.

Hi Liam,

let me jump in here real quick. Me and Lorenzo discussed this cleanup approach
beforehand.

I can completely understand why the "removing reviewer" part of this series
might be taken personally, when it really wasn't meant to like that by Lorenzo.

Let me try to explain below.

> 
> As someone asking others to help, this is not a constructive way to
> engage the people trying to donate time to maintain or review things.

Yes, the "donating time" part is the important thing.

But I think there are two parts to the "trying" aspect:


(1) Maintainers

A maintainer that is unable to keep up with the responsibilities, for whatever
reason, is in fact no longer maintaining that code.

And I am not talking about "overloaded" maintainers (because of the sheer
volume), but maintainers that simply have other responsibilities that leaves no
effective time to maintain specific code.

It happens to the best of us and there is nothing shameful about that.

But that person will be listed in the file and contributors will have the
expectation that people listed as M will actually take ownership of their entry
for code submissions, reported fixes, high level guidance, conflict resolution,
community work ...

This gets even more important as we delegate more responsibility to MM component
maintainers.

Now, it is perfectly fine if maintainers are temporarily not able to
participate. Ideally, they let their co-maintainers know and at some point it
will just return back to normality. Perfectly fine.

But being listed as M for a long period while everybody else is doing the real
work is not helpful for anybody.

Some maintainers realize that themselves and just give it up at some point. For
example, I did that with most of my maintainership in QEMU when I joined Arm.


*maybe* there are cases here where it's really just a temporary thing, then we
can discuss. Or we can re-add these people later as maintainers once they ...
actively maintain again and the other maintainers agree.

But listing long-term non-maintainers as maintainers doesn't make sense and is
unfair to the other maintainers that do the work.


(2) Reviewers

The main point of having reviewers listed is for them to get CCed on patches,
with the expectation that they will ... review.

Repeatedly CCing into a black hole is not helpful.

With reviewers I think the "trying" part is more relevant. We do have people
that skim over a lot of patches without replying, looking only for areas that
are relevant to them.

I do that myself in KVM for s390x. I see if there is something that I can
comment on, but mostly don't provide tags. I would understand if people would
decide to remove me from that entry. I just don't have the capacity to actively
review anymore.

(likely I would agree if people would suggest to remove me there)

So IMHO the reviewer part is more of a reality check. See below.

> 
> I don't know how much time I will have to dedicate to R/M at my new
> position, but I have negotiated time to do it.  

That's great!

> Your changes don't stop
> me from reviewing things but it certainly doesn't encourage me - quite
> the opposite.

You don't have to be listed in the file to review :) But it sure makes it easier
if people CC you, so I understand that. And people have the expectation that
there is at least some review coming back.

With

"Everybody removed accounted for less than 0.5% of the review in the entry
over the past 6 months."

There is not a lot coming back, so the honest question "is this R entry still up
to date".

Because the last thing people with other priorities have is to update
MAINTAINERS entries. :)


[...]

>>
>> This is no comment whatsoever on anybody's past contributions - it is
>> simply a bookkeeping exercise so the entries correctly reflect those who
>> are actively engaged in the community.
> 
> I think your script misses some important details.
> 
> Please provide the values required to meet the proactive model of
> maintainership and reviewership, from your perspective.
> 
> Who has decided on the values required to meet the matainership or
> reviewership level?
> 
> Are numbers kept hourly, daily, weekly, or yearly to meet these
> values?
> 
> How do you handle a specific file being monitored closely by one
> reviewer/maintainer and only being a small number in the metrics?
> 
> What about specific areas within a file that are closely monitored by a
> reviewer/maintainer?
> 
> Is there a delinquency period where someone may have been sick, on
> vacation, or otherwise unable to achieve the proactive model number?
> 
> Does it matter if your job is to focus on upstream or if you're only
> able to work on upstream in a limited capacity?
> 
> If you are removed due to not donating enough time, how do you regain
> maintainership?
> 
> I have negotiated with my employer to get a percentage of my time for
> the community, how can I ever ensure I can dedicate enough to reach
> 'actively engaged' status?
> 
> Since this is an email quota, how does one equate a rubber stamp or
> spending tokens vs reading through changes and providing feedback?  Does
> it matter if it was tokens spent vs time?
> 
> The metric being volume of responses encourages cheap responses over
> thoughtful answers.  Essentially, you are rewarding AI slop or blind
> review tags over peoples time.
> 
> If you want to be transparent about these changes, please provide a full
> table of the statistics for everyone within a section and the cut-off
> point.  Before you do that, please provide the value (email count?
> percentage?) we are being retroactively judged against.

I don't think there is any judgment here intended.

This is just an attempt to bring the MAINTAINERS file up to date, regarding
reviewers: is there still real review happening or do we tell people there are
reviewers to CC, when in fact there will effectively not be a response. IOW,
dead entries.

It doesn't make your review or experience any less valuable. It's not a judgment
about your past reviews ("you've been a bad reviewer, you have to go").

In fact, maintainers usually know whom to CC on specific code changes, even
without people being listed as reviewers.

So there would be no escaping for you in any case to get CCed where your
experience is desperately needed :P

> 
> I know I haven't been as active as I wanted to be and that's really
> upsetting on its own.  This change makes me want to leave entirely.

Please don't, we appreciate all review (especially in these crazy times)!

IMHO, if you say "I will be reviewing in that area with the capacity I can
offer" that is perfectly fine.

Obviously, if there is no review at some point we might ask the same question
again :)

But as a reviewer that gets his R proposed for removal, ask yourself: is this
still true. Maybe it's true for some entries, but not for others.

(there are some cases where effectively 0 review is coming back, and I'd argue
that we'd first would want to see some actual review before re-adding entries)

> 
> Lorenzo, you have made 21% (7/34) of the changes to the Memory
> Management areas of the MAINTAINERS file in the last 6 months.  Does
> this meet the maintainership level of engagement?
> 
> Who is deciding these things?

So far me and Lorenzo discussed this off-list, with the intend to improve things
and ... not with the intend to make people sad, unhappy or demotivated ;)

Maintainers that are permanently inactive are not maintainers anymore, I think
that's clear. I'd consider 6 months already borderline ... but life is full of
surprises so there can be valid cases where that's not the case.

-- 
Cheers,

David
