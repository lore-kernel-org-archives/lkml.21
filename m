Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606805;
	b=fUdBiIE7DFrSglh0yJLJPZfhvnaeByeuMSjqlv4Y8RIXNNLIVh+Plhs6kjsGGNh7V7dE
	 r5TuiFZF8Dg1AD9NjYvSwuG8n1VNJg4NGpyDU8I0CQBeO+0BXp4vqmBaMhYGSslaIZ2DG
	 jgYFwFKOsAIOSddZq824DGNTgobtQHSl37aS2dPIfTtBmGNB/B50ZmDXDoMbm336jc45O
	 WZQNgpE6/0PYoaX8Kd8rvtxLFf7izgto30AK4PSNKND/NjoCs0hlwkPi2Js27uFvW31cR
	 J62nfevPSMFluCutvtfjzLhIvqwydnBGNivSRDcNVpg0iXomeSuxmuU5m8+MY4lFPGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606805;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DUbw5GvO7jij+k8fLpr/EU9PyAWrdWJDtPB5pxMvdik=;
	b=zrEwHOc4jsAbkAZe08iTIZ6hAGLUXloDsXxewu8bzgRBb3aCQxKvagGpTCscOBqthSyI
	 Rga+AWnl5cryl3v99R03tNhNemGuN1z6uBbGfxbWfYoqmVHYvwyk+H93qp/ILAb3D4lHF
	 8QJuxXz2MYzzD/AD3G3QdPuWVQjIdRHU2cbH8wvqNzMHXtV/Kvyhrmr+oFdja6wB2B5TE
	 mAlpjsuWvATwVlmfKZatwkBqp0WBiBoWoXWLc1tV1EoUFPjNWVIi7tGiPls5O0ixIMbhe
	 +6mAKijWTb5sC2i5VIy88W6bEC+l31LtkFrFuZQEPk5/ZPaG2U5qNNB+qheH0meVmGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=obYNZdCr;
	arc=none smtp.remote-ip=95.215.58.218
Received: from mta1.migadu.com (out-218.mta1.migadu.com [95.215.58.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29D0606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F29D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=obYNZdCr
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=KkUuvLCUHscwhIz3p9sGr9Ies+Ouklsx8Y9RUxf/WRI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796606803; v=1; x=1797211603;
 b=obYNZdCrHtGU9OcyYkH6VPgx4A3g4EGKkrlhD6kfN3/tQpWfvWuhKuFipK1gzNz9IFx3OpgH
 EgRNU11cBDT63XZp5bk4OSl8WcbdtThLWO33V8MQL3BpPTTTULMgtV5VrDecf/crUxNOidtGnoD
 EAJbXBsUI3ww+T3SAyQ+HMo4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 477879e02526496a;
	Mon, 07 Dec 2026 01:26:43 +0000
X-Mizu-Trace-ID: 477879e02526496a
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 09:26:29 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Andrea Mayer <andrea.mayer@uniroma2.it>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Stefano Salsano <stefano.salsano@uniroma2.it>,
	Andrea Mayer <andrea@common-net.org>
Subject: Re: [PATCH net-next v6 6/6] selftests: seg6: add PSP flavor testing
 for SRv6 End.X
Message-ID: <axYLRU3-Ahw4oTQ3@fedora>
References: <20261202-srv6_flavors_endx-v6-0-4e50b828e702@kylinos.cn>
 <20261202-srv6_flavors_endx-v6-6-4e50b828e702@kylinos.cn>
 <20261205052537.7b1e603d74bc9cba165a2818@uniroma2.it>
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
In-Reply-To: <20261205052537.7b1e603d74bc9cba165a2818@uniroma2.it>

Hi Andrea,
On Sat, Dec 05, 2026 at 05:25:37AM +0100, Andrea Mayer wrote:
> On Wed, 02 Dec 2026 16:46:32 +0800
> Hangbin Liu <hangbin.liu@linux.dev> wrote:
> 
> Hi Hangbin,
> thanks for the v6 and for taking in all the points of the v5 review.
> Just one comment below:
> 
> > From: Hangbin Liu <liuhangbin@kylinos.cn>
> >
> > Add an End.X flavor scenario to srv6_end_flavors_test.sh that applies
> > the same PSP policies as the End scenario, alone and combined with
> > NEXT-C-SID, with every node bound through its adjacency (e.g. 4>2 for
> > rt-4 towards rt-2, 2>h towards the host).
> >
> > Extend policy elements to <nodeid:op:act>, with <op> specifying the
> > flavors and <act> selecting the action. Encode the adjacency in End.X
> > SIDs, for example fcff:3::400a and fcbb:0:34a9:: for rt-3 toward rt-4.
> >
> > Add consumed-SRH coverage for End.X. Insert the extra SRH at ingress
> > because End.X forwards through its configured adjacency.
> >
> > Install unreachable routes in table 90 on rt-3 and rt-4 for the hs-1
> > to hs-2 policies (i.a) and (i.c). These routes make the next SID
> > lookup fail if End.X falls back to End, while forwarding via nh6
> > still succeeds. The route on rt-4 in (i.c) covers the NEXT-C-SID
> > shift.
> >
> > Probe kernel support for End.X PSP and skip the End.X tests if the
> > probe fails. Document the packet paths to each test section so the
> > route taken by the traffic is clear.
> >
> > Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
> > [snip]
> > +# Set up an unreachable route on a router so that a lookup of the next SID
> > +# fails under End, while End.X still forwards via its adjacency (nh6).
> > +# args:
> > +#  $1 - router to configure
> > +#  $2 - adjacent router, or a NEXT-C-SID node list (e.g. "4" or "4>2,2>h")
> > +#  $3 - flavors <op> of the element (e.g. "psp" or "next-csid,psp")
> > +setup_rt_unreachable()
> > +{
> > +	local rt="$1"
> > +	local adj="$2"
> > +	local op_type="$3"
> > [snip]
> > +	case "${op_type}" in
> > +	"psp")
> > +		sid="$(get_rt_sid "${adj}" "psp" "End.X" "${ENDX_PSP_FUNC}")"
> > +		;;
> > [snip]
> > +setup_endx_flv_psp()
> > +{
> > [snip]
> > +	# (i.a) add fcff:4::2af1 unreachable on rt-3 and fcff:2::0af1 on rt-4
> > +	# (i.c) add fcbb:0:42a9:20a9:: unreachable on rt-3 and fcbb:0:20a9::
> > +	#       on rt-4
> > +	setup_rt_unreachable 3 "4>2" "psp"
> > +	setup_rt_unreachable 4 "2>h" "psp"
> > +	setup_rt_unreachable 3 "4>2,2>h" "next-csid,psp"
> > +	setup_rt_unreachable 4 "2>h" "next-csid,psp"
> 
> The $2 line of the comment looks like a leftover from v5: it still
> says "adjacent router" and gives "4" as an example, while $2 is now
> the node ID of the next SID as the policy writes it, e.g. "4>2"
> (fcff:4::2af1). "4" gives fcff:4::af1, so a new call that passes "4"
> instead of "4>2" would not catch an End.X that falls back to End. The
> calls above already pass "4>2" and "2>h", so the test itself is fine.
> Sashiko flagged the $2 line too. Maybe something like:
> 
> #  $2 - node ID of the next SID, as in the policy, or a NEXT-C-SID
> #       node list (e.g. "4>2" or "4>2,2>h")
> 
> Could you please fix this comment in a v7? It is a small change in the
> comment, and it avoids a separate follow-up just for this. The rest of
> the patch looks good to me.

Thanks for the comments. I have updated this and the policy definition
in patch v7.

Regards
Hangbin
