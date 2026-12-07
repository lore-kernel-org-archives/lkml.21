Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664981;
	b=4ihskvSeseagoR8QxQrsKpxVDapADefqon/OYb+Di09/DGF2V6npmZSlbfd+CxvWBZfE
	 quZG47LAaPGd0V/Q+sd0l4n1Jgg01K+ErGu4twyr3eDE/9QBa1ruEV8mYjaOLuhrGW0VA
	 a8n9wsWprLKZjsQQwH1j0RRXQTV3PECL19nOHQqox5+Oi8p8CluNQLHCCoglXQJ0B/JC5
	 ZyEc8lO7ZJMmPa2BaEvnmBGuCmXs5w2XQHoY0h66VcJak8Sf8dYnZvBJyH4j9aHzYIzlM
	 VeXRKMdd3h0PAjzDpDvBBAO3BwVi+ch84gqOc3E85srV2zPYbE+fnrRUYrJdYjVr5Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664981;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ScNFpv4D+OtOCqw9LVdpshnXmFgFbBYmby92hNyoLvA=;
	b=Uh6UcNfUDe4vQf0AyVhDED1KMIUxegRTPPa069ZibIPfvqYIpRRbND1Q9zYRsJxluG2H
	 oIELE3zW8RlgYSqYJu2MJwFz9Vg04MRr0DmHfYVhrx6xETxmz7JztHeFHh8XHb0IQBmLZ
	 2sJxT2GW6lRziuPtUwAqFz3zJ4qxbd76Zz7HfToMIVKrexnXQaYjvp5zaT2dhay03Z5oN
	 JZB7mjq8wuN6N6/mSR+deiI9ZYMmpbPFa+P8Z27IWx+blJxD8YtgOT1Lu7hGXQUDzb1Zk
	 0tFqNfPlM5Ppful560BJigS0V7L8N2IDNuI0zfvF8CsnQ67lEn7Cd6Kum5DhQ+A13Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="PZ/FiVku";
	arc=none smtp.remote-ip=95.215.58.15
Received: from mta1.migadu.com (out-15.mta1.migadu.com [95.215.58.15])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCBF606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BCBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PZ/FiVku
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6zZYFsx81kUHFB42W8r+u/DHipSKMrbRY3K3pAtoVOw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796664978; v=1; x=1797269778;
 b=PZ/FiVkuCHB9GSPBOXn9ArlPct1A6uOYYrwZLwENIcczmm70wh8TevtVdkak+mP37OlSOqrK
 4yfmHdjaCn58M8pGj/RfEdSeT4Gbt5fFALpSZql3lStj9N/lNF0CtAQYDLe9KqoyhArfTu0F5PF
 +ivx5QQuNHZ06TA7TAnpa0s4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b69f63150d69fca3;
	Mon, 07 Dec 2026 17:36:18 +0000
X-Mizu-Trace-ID: b69f63150d69fca3
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 09:36:12 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <guroan@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>
Subject: Re: ANNOUNCEMENT: memcg changes will be routed through a dedicated
 git tree after 7.4
Message-ID: <axbuXrux3PxMv-HQ@linux.dev>
References: <axElxOlX-36DW-nn@tiehlicka>
 <ad76aefd-e24b-44f5-9b08-4981f01fbf1e@kernel.org>
 <axFcvB3K2D5SSXZb@tiehlicka>
 <f84e9227-1e6f-406b-8d4f-3221f00c502a@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f84e9227-1e6f-406b-8d4f-3221f00c502a@kernel.org>

On Thu, Dec 03, 2026 at 01:18:47PM +0100, David Hildenbrand (Arm) wrote:
> On 12/3/26 13:12, Michal Hocko wrote:
> > [Let me fix up Shakeel's email because my initial post has apparently
> > used his old email, sorry about that]
> > 
> > On Thu 03-12-26 09:28:50, David Hildenbrand wrote:
> >> On 12/3/26 09:18, Michal Hocko wrote:
> >>> Hi,
> >>> let me announce that memcg related changes (those that are covered by
> >>> "CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" MAINTAINERS
> >>> entries) will be maintained through a dedicated git tree and all the
> >>> changes later pushed through David's MM git tree.
> >>>
> >>> I will send the following change in a later 7.4 rc phase so that it gets
> >>> in through in 7.5 merge window. We will start collecting fixes for 7.5
> >>> and new features for 7.6.
> >>>
> >>> diff --git a/MAINTAINERS b/MAINTAINERS
> >>> index 056408bc086e..3803c79285d4 100644
> >>> --- a/MAINTAINERS
> >>> +++ b/MAINTAINERS
> >>> @@ -6869,6 +6869,7 @@ R:	Muchun Song <muchun.song@linux.dev>
> >>>  L:	cgroups@vger.kernel.org
> >>>  L:	linux-mm@kvack.org
> >>>  S:	Maintained
> >>> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
> >>>  F:	Documentation/admin-guide/cgroup-v1/memory.rst
> >>>  F:	include/linux/memcontrol.h
> >>>  F:	include/linux/page_counter.h
> >>>
> >>> On behalf of memcg maintainers
> >>
> >> Are there plans of routing oomkill things also through that tree?
> > 
> > The fit is not all that great but if it would help you to route oom
> > patches through a tree I can set up a separate one or a dedicated branch
> > wherever there is a good place.
> 
> I mean, I also pick e.g., shmem into core.git, just on separate topic branches.
> 
> I can pick oomkill as well, it's usually not a lot of volume.
> 
> But you could also just pick them on a topic branch in the memcg tree. Whatever
> you prefer.
> 
> > 
> > Until just recently the patchflow was very calm and dedicated tree seemed
> > like an overstretch. Hopefully this will calm down and this could be
> > just a temporary workaround to make your particular workflow less
> > insane.
> 
> Right. But I mean, if we have dedicated trusted component maintainers, just
> picking patches as they ack them is the best workflow IMHO :)
> 

Yeah oom topic branches on memcg tree seems reasonable to me. 
