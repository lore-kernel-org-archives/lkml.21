Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190419;
	b=M4sYkYYo2SJ5Hs8CGO59I0AXatBBEAiIKlfBCjVG4jHWdqeEkidHi2Kb1PMMvOu3mrvg
	 +qvH13JpAPnCAdIxHaaib16/SZI6XaxkxmH6Nw9zZcsxubliJjYBsNPCmQUBpCmi4Fp4V
	 77nh3M+v+kDtqgYw1LtEFgzDGXYTsMSWB4btHa3R2clnoFcb5+qeDCFmJ0Icwwcyvjpim
	 h06CEQWqNF+lfMf+P8UIe1+F1CSd8rY6p59gM3mg3Kn/J3vaTg8fXlpPdXQI+2LrcHhnm
	 xhggj8mmHv9jjPJupPgiNEEBtZTOhCLCZonlbOkXiNRLdLnszHVyjjtRUTtN1rPJvzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190419;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WzMzgZkwgtUOKvXsrcpN8QvmuMwdydZt3907Ku1m9+M=;
	b=HfWYEpKXv1gwMJTKUhZ4mFBlcWJ9FnkUcvIOTiIMp3OHxE34DlwsEQugQ9iC3qfUydBM
	 yAnVk8xhhLNTOuZ6N4s6/TDI4+O/ir+BkTdwc/XeVRuKfvOIUeMZvONtHkCvb186LBkCO
	 DusRVlbYTrsYf/B8oOOJqi712rqjfWBfOVtTrhqCKzFHhEYN7K8F3pUVMelXvQTPd0G47
	 rQyjwbqfd6krzZaYkZiKIZk0YwqNv+tNNQZJ4BTJRJnqNXGJUi3OQ9RT4wyGJCXG109aa
	 VHvOu9X7pYJTJpQnbvrgKonBMRw+/8JwCrNjL7N39hTAYV/AeNcgPM//xRT2E8VwwMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CV6BgFQl;
	arc=none smtp.remote-ip=91.218.175.106
Received: from mta0.migadu.com (out-106.mta0.migadu.com [91.218.175.106])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5726606A6AB
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5726606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CV6BgFQl
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7RljXyjtzQG6xuR0lSXk2b6Ue52rT/dlC7Vy/gUjVPM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796190412; v=1; x=1796795212;
 b=CV6BgFQld0cpT1mmeYJZVT3pQ1XCaytBNWLovxRe2kQzNS/DQSj76Q/hsPa7EMSr68KtQH4d
 bcaWzTw94O8RTZpjiPvXFC/j4RoSC/hRBCEUcsNGwpWB034+78qLGBXcjXmHKkQe7ZmrLW8McqY
 BKd+Fua8TafVorNRrxaUlUxs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id ce7d225b4d4545f3;
	Wed, 02 Dec 2026 05:46:52 +0000
X-Mizu-Trace-ID: ce7d225b4d4545f3
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 13:46:34 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Andrea Mayer <andrea.mayer@uniroma2.it>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Justin Iurman <justin.iurman@gmail.com>,
	Stefano Salsano <stefano.salsano@uniroma2.it>,
	Andrea Mayer <andrea@common-net.org>
Subject: Re: [PATCH net-next v5 5/5] selftests: seg6: add PSP flavor testing
 for SRv6 End.X
Message-ID: <aw-wNnf6Bz0AbFF6@fedora>
References: <20261126-srv6_flavors_endx-v5-0-4d8232eec404@kylinos.cn>
 <20261126-srv6_flavors_endx-v5-5-4d8232eec404@kylinos.cn>
 <20261201011421.0f393abeefcb9c4f3c5f0ee4@uniroma2.it>
 <aw42oTMEOCMvC22o@fedora>
 <20261202043855.92f9711185e07636c42a669f@uniroma2.it>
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
In-Reply-To: <20261202043855.92f9711185e07636c42a669f@uniroma2.it>

On Wed, Dec 02, 2026 at 04:38:55AM +0100, Andrea Mayer wrote:
> > [snip]
> > > > Hi Andrea, The changelog line is getting extremely long. Please let me
> > > > know if you'd like me to split this into smaller pieces. Thanks a lot
> > > > for your kind review.
> > > 
> > > To me most of the changes look tied together. The new helpers are
> > > added for the End.X elements, and without the End.X scenario their
> > > End.X parts would have no user.
> > > 
> > > One part that could be split out is the read back of the route in
> > > the probe. It also applies to the End probe, which is already in the
> > > tree, so it could be its own patch, before this one.
> >
> > Sorry, which probe do you mean? I didn't get.
> 
> I mean the read back in __test_kernel_supp_or_ksft_skip(), the
> "route show | grep" after the route is added. It also runs for End,
> while the End probe in the tree, test_kernel_supp_or_ksft_skip(), adds
> the route and does not read it back. This was about your question on
> splitting it into smaller pieces.

Got it, I will split the test_kernel_supp_or_ksft_skip change out, with
rename the sub-function to check_kernel_support. This could make the new
patch smaller.

> 
> > [snip]
> > > > +	case "${op_type}" in
> > > > +	"psp")
> > > > +		sid="${LOCATOR_SERVICE}:${adj}::/32"
> > > > +		devname="veth-rt-${rt}-${adj}"
> > > > +		net_prefix="$(get_network_prefix "${rt}" "${adj}")"
> > > > +		ip -netns "${nsname}" -6 route \
> > > > +			change unreachable "${sid}" \
> > > > +			table "${LOCALSID_TABLE_ID}"
> > > > +		defer ip -netns "${nsname}" -6 route \
> > > > +			change "${sid}" \
> > > > +			table "${LOCALSID_TABLE_ID}" \
> > > > +			via "${net_prefix}::${adj}" dev "${devname}"
> > > > +		;;
> > > 
> > > This case changes the underlay /32 into an unreachable route and
> > > restores it in the defer. As in the next-csid,psp case below, an
> > > unreachable route for the exact address, e.g. fcff:4::2af1, would
> > > leave the underlay /32 as it is. Or am I missing something?
> >
> > The psp and next-csid,psp use different unreach route
> >
> > psp use fcff:4::/32 or fcff:2::/32
> > next-csid,,psp use exact route like fcbb:0:42a9:20a9:: or fcbb:0:20a9::
> >
> > The previous routing on rt3 for End is
> > fcff:4::/32 table 90 via fcf0:0:3:4::4 dev veth-rt-3-4
> >
> > I changed it to unreachable so End.X doesn't read the nh via it.
> 
> I asked if I was missing something on the psp case because the two
> cases of the same function do it in two different ways, and I was
> wondering about the reason behind it. In the current setup the /32
> and the exact route give the same test results, the difference is in
> the effect: while the End.X tests run, the /32 makes every address under
> fcff:4::/32 unreachable on rt-3, e.g. fcff:4::e, the End SID of rt-4.
> The exact route makes only fcff:4::2af1 unreachable, and the underlay
> /32 stays. For the reasons above, I would have used the exact SID in
> the psp case too, as you rightly did in the next-csid,psp case.

I see. I will use the exact route.

> 
> > [snip]
> > > > +test_kernel_supp_or_ksft_skip End psp
> > > > +test_kernel_supp_or_ksft_skip End.X psp && HAS_ENDX_PSP=true
> > > 
> > > Here the helper exits for End and returns for End.X when the action
> > > is not supported, but its name says that it skips. In v4 the probe
> > > was inside this helper, while in v5 it is on its own, in
> > > __test_kernel_supp_or_ksft_skip(), and returns on every path. Could
> > > the probe be renamed, for example to check_kernel_support(), and called
> > > directly by the End.X line, as check_srh_match_support() is? Then the
> > > helper could always exit when the probe fails, and the test results
> > > stay the same:
> > > 
> > > 	# Exit with ksft_skip when check_kernel_support() fails, e.g. when
> > > 	# the action with the flavor is not supported.
> > > 	test_kernel_supp_or_ksft_skip()
> > > 	{
> > > 		local action="$1"
> > > 		local flavor="$2"
> > > 
> > > 		if ! check_kernel_support "${action}" "${flavor}"; then
> > > 			exit "${ksft_skip}"
> > > 		fi
> > > 	}
> > > 	...
> > > 	test_kernel_supp_or_ksft_skip End psp
> > > 	if check_kernel_support End.X psp; then
> > > 		HAS_ENDX_PSP=true
> > > 	fi
> >
> > OK, with this, the End is the only caller of test_kernel_supp_or_ksft_skip().
> > Maybe let End also calls check_kernel_support and exit directly? e.g.
> >
> >  	if ! check_kernel_support End psp; then
> > 		exit "${ksft_skip}"
> > 	fi
> >  	if check_kernel_support End.X psp; then
> >  		HAS_ENDX_PSP=true
> >  	fi
> >
> > If make it shorter
> >
> > ! check_kernel_support End psp && exit "${ksft_skip}"
> > check_kernel_support End.X psp && HAS_ENDX_PSP=true
> 
> In general, I prefer to keep the logic in functions. Here,
> test_kernel_supp_or_ksft_skip() would stay for End, and the End.X if
> would go in a small function that sets HAS_ENDX_PSP, as
> check_srh_match_support() sets HAS_SRH_MATCH:
> 
> 	# Set HAS_ENDX_PSP when the kernel supports End.X with the PSP flavor.
> 	check_endx_psp_support()
> 	{
> 		if check_kernel_support End.X psp; then
> 			HAS_ENDX_PSP=true
> 		fi
> 	}
> 	...
> 	test_kernel_supp_or_ksft_skip End psp
> 	check_endx_psp_support
> 
> Your if blocks are shorter, and it is a matter of taste. If you prefer
> them with check_kernel_support() alone, that is fine with me too.

I will keep it with your style.

Thanks
Hangbin
