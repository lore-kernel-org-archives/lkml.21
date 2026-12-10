Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900684;
	b=SK+KrB83gCKqNUmrBILuKdyOpIbg6dFwjBRX+cc2XLiYuyZB6uXsCN9and+rqKSNna4m
	 4+tQyQG1tZzJQkoy0+bv2B230f77II7PpyFPcLTmLzcOlksDSi4DKXojHpEkxgv4/GIGl
	 fVj8/2xDjNMYhXyw0ZPsrwX+pBj9CaNgnShN6eIQ4VhaWe6gvGQQZd8jsYeINhWCDG4EG
	 waYfLiYNBNAUVrZhW9fXPwmVmaugK7UtVbsOoBbh5UC7pHKd3St1SrIf5dCUo3aAogs3U
	 sGtvXFFRTIg9MBDA29P8NgfoyZ4nw0ilMKLoTcdCtiMLXp7YdLUg1rflos13sfsLy6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900684;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=iIjLZimYaMNB9Xl8RaQ1syqoqG6w05w7w4N/tRTaKEc=;
	b=dNEjcTEhJT9/YHtrxWNFZEvRnCPykfv4xQg1UaPZxIJ1cwYNbVBbKd9I23YFOZAgR+tz
	 JDfGb/MY/1WJuezcsq7QJ6dIFibkT8fi9+dtZRn8IrXVypVwT+Mb1cFGS3IRyKajOkzgV
	 dD6Sw81Sqc9ULsQFvW+7Ez5JpzceUwTFDiVC7l0hZhc1ysIqYBS6qtCIZYXQgHSeEaq/g
	 vp3A87Dn3aVS6Tlie3UtThbmPcKD2uQPcjjrhDneZD5w1K4BsMdvInpRT1OfceI5PuO1K
	 r0WqnvU7pcit9IaKqwE4qtJ+3FOv3yksz6Vhnnn9rp9GVAzhKzik/RiBL0FgYKlBXcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ISnJONR0;
	arc=none smtp.remote-ip=95.215.58.80
Received: from mta1.migadu.com (out-80.mta1.migadu.com [95.215.58.80])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8E5606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E8E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ISnJONR0
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YRilSSRdCbPAGJCKqDJ3HtZXeJStzDt0JZJAg+o3GN8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796900681; v=1; x=1797505481;
 b=ISnJONR0/8it7qdbp9gymlUrwZVNKnOqW7mHDMjsJpMh+qbxbANfqndafysNMx/npeRf9FJv
 pu7WuM7EH8sd9qOaXchok8Rw0Epj5VfvcQBj8jcw5EBAt8hvUI5bGEdjELYhvmozFGf0yp5CQxd
 CdyEj60HkRhKgvj/Fl4bKhP4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id aeb526237807f02b;
	Thu, 10 Dec 2026 11:04:40 +0000
X-Mizu-Trace-ID: aeb526237807f02b
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 19:04:36 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Nhat Pham <nphamcs@gmail.com>
Cc: Chris Li <chrisl@kernel.org>, Kairui Song <ryncsn@gmail.com>,
	Luka Bai <lukafocus@icloud.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, Barry Song <baohua@kernel.org>,
	YoungJun Park <youngjun.park@lge.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	"Lorenzo Stoakes (Oracle)" <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren =?utf-8?B?QmFnaGRhc2FyeWFu77+8?= <surenb@google.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>,
	Wenchao Hao <haowenchao22@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Tejun Heo <tj@kernel.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>,
	Yosry Ahmed <yosry@kernel.org>
Subject: Re: Virtual Swap Sync
Message-ID: <axqHN68Kjq-KuSau@fedora>
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <awfLp4H_pyefSM5v@fedora>
 <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
 <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
 <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com>
 <CACePvbUtbMyqvVtTa4AdyiTqHfSUekv1FzHOAKPaEDh6v-B4Lw@mail.gmail.com>
 <CAKEwX=MK-YxFNhmTB2j=LtKq+DLyPiMpPvAjTD2YBAAnYsaw3w@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKEwX=MK-YxFNhmTB2j=LtKq+DLyPiMpPvAjTD2YBAAnYsaw3w@mail.gmail.com>

Hi Nhat,

On 12/04/26 at 11:58am, Nhat Pham wrote:
> On Wed, Dec 2, 2026 at 5:47 PM Chris Li <chrisl@kernel.org> wrote:
> >
> >
> > First of all, I want to apologize for the spamming created by the
> > repeated event invite. Bad idea. Never again.
> >
> > For tomorrow's discussion agenda:
> >
> > Chris & Kairui: SEE principle:
> > 1) Simple: Keep things as simple as possible
> > 2) Enablement: Enable and serve more real-world use cases.
> > 3) Efficient: If everything else is equal, faster execution and lower
> > memory usage are better.
> 
> Hi folks, thanks for showing up yesterday, and thanks Chris for hosting.
> 
> Regarding our resolution yesterday to come up with a list of core
> usecases and feature - I'll reach out to Baoquan to see if we can
> build a consensus on the core set of features first, or at least the
> non-controversial ones :)


I am glad you say so and agree to collaborate. I am waiting for your
message on the proposal this week, hope you didn't go off on vacation
for Christmas.

(TL,DR)

While waiting, I spent half day to adjust the xswap interface as vswap,
retesting the whole series. Because you said that's very important to you.
As I's said always, adjusting interface is quite easy, now xswap is
created at boot and kept always, and it's 8PB big.

As David suggested, we two will work together, so I reset some patches
credit to you as author including foundation (phase I), writeback (phase II).
I believe nobody knows xswap/vswap better than we do currently. Any issue
reported to you or me later via patch contact, we can take care of it. By
the way, I set all charging patches author to you, and I own zswap removing
xarray part (phase IV), you can also take phase IV over since you are
zswap maintainer, I believe you can handle it better.

About size tuning interface, I own it now, we can discuss later. For
turning xswap/vswap on/off, I still suggest adding one knob for now.
Because it's new feature and not so stable, porting it to distros or
production environment may risk. With a knob to turn it off when serious
issue emerged and change to take the normal swap device, that will be
more helpful. And back porting it to my company's distros is my plan.
But w/o a knob, either I have to stop until one year or two years later
xswap/vswap become stable enough, or I need add distros ONLY patches to
add the knob.

In last meeting, you asked me in what condition you can win. In fact, what
I want to say is that I've never thought of a total win. Community collaboration
isn't a zero-sum game, where someone wins everything or loses everything.
It can be a double win. The approach I've always offered is win-win: I provide
the foundation which is the phase I, and you do the writeback afterward, phase II
and III. As for removing xarray from zswap, we can discuss who does it. Right
now what I have in mind is that we can work on each stage together. The
foundation can be changed to your interface, name can be discussed. I am
totally open minded. I never want you to lose, whenever you contact me to 
talk about collaboration, this is my plan. I don't want to own this
alone, we can work together to make it, it belongs to community. There
are a lot of tasks in front of us, swap tier, swap ops adding, etc, etc.

Please feel free to send me message privately or publicly, I will be on
standby. If you agree with my proposal, we can start now. You choose to
take over which stage of patches to post. I have no other plan in kernel
for now, if you do go off on vacation, please let me know. 

Below is the patch list you and me own just for your and your team's
reference, the v9 code can be found at below. As you can see, except of
three VM_SPARSE related patches, I leave some trivial patches and phase
IV to myself.

https://github.com/baoquan-he/linux.git xswap-v9

Baoquan He (21):
  mm/vmalloc: support vmalloc-backed VM_SPARSE areas
  mm, swap: refactor free_swap_cluster_info to take swap_info_struct
  mm, swap: use a VM_SPARSE cluster array for xswap devices
  mm, swap: let the command line set the xswap device size
  mm, swap: add CONFIG_XSWAP_DEFAULT_MAX
  mm, swap: add xswap grow trigger on cluster allocation
  mm, swap: add debugfs counters for xswap
  mm, swap: prepare the folio-less allocation path for xswap
  mm, swap: drop swap_folio_sector()
  mm, swap: drop a stale xswap physical slot range before reallocating
  mm, swap: publish the xswap backend owner before its reverse map
  mm, swap: skip a NOFS backend for xswap physical writeback
  mm, swap: pass the folio order through the swap slot allocator
  mm, swap: allocate a multi-slot range without a folio
  mm, swap: pass the folio order to the xswap physical backend
  mm, swap: keep a per-cluster backend record for every swap device
  mm, swap: encode the per-slot backend record
  mm, swap: add accessors for the backend record
  mm, zswap: index entries in the swap device's backend table
  mm, swap: release a range of backend handles at once
  mm, swap: only run the xswap backend hooks on xswap devices

Nhat Pham (22):
  mm: xswap support for zswap
  mm, swap: widen swap_info_struct max/pages to unsigned long
  mm, swap: create the xswap device at boot
  mm, swap: do not give an xswap slot to a cgroup that cannot zswap
  mm, swap: prepare the swap IO path for xswap backends
  mm, swap: tag a swap table entry with its owning xswap entry
  mm, swap: add a physical backend for xswap slots
  mm, swap: support swapoff of an xswap physical backend
  mm, swap: use the xswap physical backend
  mm, swap: fall back to disk when zswap refuses an xswap page
  mm, swap: reclaim physical slots backing cache-only xswap entries
  mm, swap: enable large xswap folios with a contiguous physical slot
    range
  mm, swap: enable THP swapin for xswap entries
  mm, swap: split the swap memcg charge helpers
  mm, swap: do not charge zswap-backed xswap entries
  mm, swap: charge an xswap entry when it gets physical backing
  mm, swap: don't gate xswap on the physical swap free count
  mm, swap: do not retake the cluster lock when uncharging an xswap slot
  mm, swap: uncharge an xswap backend where its record is cleared
  mm, swap: account xswap backends for cgroup v1
  mm, swap: drop a refused xswap backend slot range directly
  mm, swap: route xswap by the zswap eligibility without flushing

