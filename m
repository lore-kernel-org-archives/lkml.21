Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.247.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642678;
	b=OLZZUOsDZ2gB5uAjuUw8avl5gEmGa6TB2QlHLY/2BDivHoc4x3jsWnhKanzUtFqvg9rU
	 tL1qB1+o/YF4awjtPWc7cZetxuwo1BpXV2rB9w6MiSZDaW1pMk0JhEJsh0OazDIKg4OPC
	 /Q8PkqVxtfDyaI96QzMG/deDZIg65d5KdnKF9nChZOFt+KvkalYLfsfWYDITFTOyOsPvF
	 vnr90A0Nsa/+CM3/IY8ohnFpcNeW8cHi53ktaY2Y/8+66Wnu9yM6pGJEWAHf/q1ZqP9zx
	 34giqnKlhQeXeYU6m7a9uDDw5aT0eYLcUg3+PpjjqWjudah6416QUqc6XtQmXsC83bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=uWP2CbPmD8ghSzaBPHhZB7GsD18/fHF0SSuonVf/uag=;
	b=A7+QMTlV6vfp8LtFrWGewMqRGvGReUizA5xq0+VEHG+d54kuWiiqhQKp1Nc8IjE7Ilia
	 rZIS+ygUV1glI8O7/Ffefjksl9HxCrnO3LtQA/Up//ubSyiZVSTgG8Uqlf/vPIAJxuBsS
	 N76iO42MtkrNUpAWubBoabjar1yh0Mahtfp6+O450dbtluFsYf4Pz7o6IrhTfxh5T0+tW
	 Tc//AGAlTD9UfvZLor47wIyJyFJAtvTUW26JLhUWxQaqcz0TWva3zLXqS/MczVm9gsRMz
	 mblXunHU9PTa1Bh4BzpUT/UfAlWgzVs740VLc20EUcNQu9AKK+aqOXsWsnBvo5qfxZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=lrrZePXt;
	arc=none smtp.remote-ip=46.38.247.119
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [46.38.247.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DB1606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2DB1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=lrrZePXt
Received: from mors-relay-8404.netcup.net (localhost [127.0.0.1])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jjfrX604Qz8MJ9;
	Mon,  7 Dec 2026 12:24:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796642668;
	bh=Lj9dfK6T6Wuk1cUaCTyFTIPBQRFvC7N5VLsD71uAosI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=lrrZePXtINq1lq6xLE+Zuh9cdEl5XkD//rMwpFGhq8YCnyZRkhdb1qAOX8V+LGtuu
	 vhNvA530+t4azvpWPb7o++8OvMiPLKX7bJtZURZl70VIODM3M029Qj5FwQYpQqmGVo
	 Ljl2gv2am2f8ZmpxEksYu+FMlg5FAs61Mq/UMm4tU1je7w1yomVZX1TbEvRlO+gbwt
	 BWVM6rvOkpUBA9B3RAUgfPLkLRbKAqhxU46TEbFXoA8ZptsAQaDMlKczPFp6flwoPq
	 Knt9fvpFrzHfxnPa7YepI4ugt7Q5VTxcjNYFPE6vCCfs+Rbl/d2FeIUu0a9ik8baZs
	 c4aJwJXC9fhFw==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jjfrX5FB5z50gt;
	Mon,  7 Dec 2026 12:24:28 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jjfrW1DP1z8sZw;
	Mon,  7 Dec 2026 12:24:26 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 4278F5FB4E;
	Mon,  7 Dec 2026 12:23:36 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <e1ebced6-011d-497e-88c2-349fa5e2a54f@leemhuis.info>
Date: Mon, 7 Dec 2026 12:23:31 +0100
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
Subject: Re: [PATCH] 9p: fix data corruption with writeback caching during
 concurrent stat
To: Michael Mulqueen <mike@method-b.uk>
Cc: Dominique Martinet <asmadeus@codewreck.org>,
 David Howells <dhowells@redhat.com>, Pierre Barre <pierre@barre.sh>,
 ericvh@kernel.org, lucho@ionkov.net, linux_oss@crudebyte.com,
 v9fs@lists.linux.dev, linux-kernel@vger.kernel.org,
 Linux kernel regressions list <regressions@lists.linux.dev>
References: <20251227083751.715152-1-pierre@barre.sh>
 <1667424.1771432276@warthog.procyon.org.uk>
 <e2c960ca-7b29-45e1-b650-849fc357f8b0@method-b.uk>
 <av2r8RSBGsPlDPPG@codewreck.org>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <av2r8RSBGsPlDPPG@codewreck.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179664261672.1803685.9878244594477140199@mxe9fb.netcup.net>
X-NC-CID: hr0eiPnjym7je9ouUU54zYN01o9zfAhfALYBrOBFLUPWRJ/z7Vc=

On 11/18/26 14:45, Dominique Martinet wrote:
> Michael Mulqueen wrote on Wed, Nov 18, 2026 at 12:22:00PM +0000:
>> I've bisected it with my reproducer script and found it was introduced
>> in v6.4, specifically commit d9bc0d11e33b. I wasn't sure about the
>> etiquette of jumping straight into a discussion and tagging regzbot, so
>> I haven't, but I'm pretty confident that this is where the regression
>> was introduced.
> 
> Bleh... Given how old it is I'm not sure regzbot is appropriate (as
> Thorsten pointed out), but it is a bad bug and the lack of follow-up /
> time on my part hasn't helped, having reminders would have helped and
> can still help if nobody feeds the machine so on my side tagging regzbot
> even now is welcome, even if I'd like to hope we can finally get this
> fixed in a timely manner - the third time's the charm?

So here is a reminder about this, as this afaics didn't make any
progress (unless I missed something).

Michael, Dominique below mentioned that it was helpful if you could post
the forwarded patch from David (and I guess ideally with a tested-by).
Could you do that maybe?

Ciao, Thorsten

>> That is the commit that adds the writeback path -
>> before it, cache=mmap did not buffer writes through the page cache, so
>> a stale getattr had no unsent data to zero.
> 
> Right, I wasn't much part of the cache rewrite, but cache=mmap not going
> through the page cache meant that concurrent writes + modifying mmap
> would corrupt the file, so I think enabling write cache makes sense --
> even if it's a side effect that probably ought to have been commented
> better.
> 
> The problem is that this bug happens with cache=writeback in the first
> place; I expect this isn't making more noise because applications
> generally don't stat what they're doing but also that cache modes aren't
> default so probably aren't used all that much...
> 
>> I have tried the fixes (Pierre Barre's v1 and v2, 27 December 2025, and
>> David Howells' sketch, 18 February 2026) discussed in this thread
> 
> For reference:
> Pierre's v1 https://lore.kernel.org/v9fs/20251227083751.715152-1-pierre@barre.sh/
> Pierre's v2 https://lore.kernel.org/v9fs/20251227180137.730385-1-pierre@barre.sh/
> David's sketch https://lore.kernel.org/v9fs/1667424.1771432276@warthog.procyon.org.uk/
> 
> There also was another simple shell repro here:
> https://lore.kernel.org/v9fs/2025543.PYKUYFuaPT@weasel/
> 
> 
> As for the way forward, I'm a bit stuck: David pretty much NACK'd
> Pierre's patch and sent only a draft that I wasn't able to process
> (given my chronic lack of time for 9p)...
> 
> For starters since you've already rebased the patch, could you resend it
> as a v2 as a proper patch? just looking at the diff I expect the
> conflict to be around the size update in v9fs_issue_write() and easy to
> fix but I'd like to at least get the patch sent properly so sashiko has
> a look.
> 
> Given the commit message I also wanted David to split the patch at the
> time, but now I've actually read the diff it's all intertangled and I
> don't really care anymore so let's go on with it.
> 
> Thanks again,

