Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979735;
	b=jHK+9lcpABFJ0V0qp5IOHI4Skdan7/yA0ehZ4HaCzn26TuaCMVJmt9R1DExpHoO7QDV0
	 MWCzez56rq1MH7Ic3jMUgwLNTPRlo0azXjFIbM+3EFZPr8vpAVLgkcF5pqg6UiaWPBPcH
	 aD08cMiwcy+CIFq80ktBE0YAMTX2Pw8kGPFqRaxWV6VMU50/YjIBjtqUB/Iu8gJJFLELW
	 Pld4vP8YpAWNubqIdvqOXbJVPn/s8/2ZPB+ouGSrlSztAdaCQuOZbFbQNQd6t89p0NT7s
	 HHCbJKNIE1emIvwQeh6DAme3oU49a0fNNILFxQYpgbyxWlUS2qva3Mv+SdqNnlCCnuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979735;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sNheWVQB8k+91ZCP6gyr8ne1pXSKyLR1colDcOfqJPI=;
	b=Cib6KDhnxGCqg2Pkz5dVnlwem7A3dbz9PdrL4WEStxNChSeqJqz4XLzXG/yQEuGkijES
	 JyUb7i/2C8mwNSHRrnGVYNwPXMsMxE192gYXkxxpUJHd8ZqquD9GlVMTrUWFAlfLyCWsP
	 yxrcFEnNiVZw+c3N2oQYFZzFWAZ8+yaAqyXJixUML3GVgYm2/rZvHit28TYyHfpzK8cjY
	 a/22j4H+YRnFEhjao3RmzYXW7u38XpeFyspCXQULWcRlEEObYAvpFDPBqwJvl18jRihAi
	 Z/mKPL8JODbRbaxLV5In8EhVt1cWCmsGYyZcqjC867LHlTYHC35M2H/zNqTfZsdbBmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wgPJ8Anp;
	arc=none smtp.remote-ip=91.218.175.34
Received: from mta0.migadu.com (out-34.mta0.migadu.com [91.218.175.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CF6606A33F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36CF6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wgPJ8Anp
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mVT7HHUTOqr7jAA+mPuIO2diRnTmD/OeIAkbPKZV2x8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797979732; v=1; x=1798584532;
 b=wgPJ8AnpibycQFzUA20rd+Zn+lMt9VGtgM2qsWbZhufQvPOr4XpD1n5NX+vxiSWVHVfkckdF
 QNllN/DWNRoHKWelqvH+I/lzmyUjh7Ukdh4zwnj/zKFaTaXcuwv6wQwjC0wx8TGdtynI3RsWtN/
 N6JHq1oIpchonsDAeUfZmKTQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d33e4b7ce526fca2;
	Tue, 22 Dec 2026 22:48:51 +0000
X-Mizu-Trace-ID: d33e4b7ce526fca2
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 14:48:47 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCH 11/13] mm/memcontrol: Walk processes with css_proc_iter
 in OOM scans
Message-ID: <ayr91X8RtKhnmYcW@linux.dev>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-12-tj@kernel.org>
 <ayWr04dDn-If5FWL@linux.dev>
 <fe1a839c7f05f52a9112cf6a85d3376f@kernel.org>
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
In-Reply-To: <fe1a839c7f05f52a9112cf6a85d3376f@kernel.org>

On Tue, Dec 22, 2026 at 10:50:43AM -1000, Tejun Heo wrote:
> Hello, Shakeel.
> 
> On Fri, Dec 18, 2026 at 01:59:31PM -0800, Shakeel Butt wrote:
> > > -	memcg = mem_cgroup_from_task(victim);
> > > +	/* @victim's own cgroup is not its process's if it's an exited leader */
> > > +	memcg = mem_cgroup_from_css(signal_css_set(victim->signal)->subsys[memory_cgrp_id]);
> >
> > Any reason we are not changing mem_cgroup_from_task() to do this?
> 
> The charge paths use mem_cgroup_from_task() too. On cgroup1, the threads of a
> process can be in different memcgs and each is charged to its own, which
> going through the process's css_set would change.

Oh yeah, I keep forgetting about v1. (one more reason to push for v1
deprecation).
