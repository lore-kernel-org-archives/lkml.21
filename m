Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363525;
	b=wf2NmYxg3UW4Q1FoIxa7T3ziJRnnIG7wNNyVBwSINFeHgxS5NAHhy+cuoDR640y2Q1SS
	 2TwZDiiCh0VKmme2Lr9piDQ0Xc7jvtiNOHMu5xtXq+hHkX7cIz/UacgBFwCjzfVPenHOD
	 ZJkRnq/rTtNixfgveKSZouwnwgwSBKZPecDBXwecFvHiKd2nSdArW+moadXDBEE7bLj2R
	 tjJhP3tyGCEVg5Ex4/rojFeAEt6o34zh7//Oe51kW6eOAR1LUYjB+GgTHhy3/at3eJMAN
	 G2tLO3rX4A3k2Q91U6Cci2DlhoSgxuGqUfrUP9rnYV2M0iTXGP1FEBDM0Z6JPvVAISQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363525;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=NrgrvYp/hscXK5TZBDi0skvf7SElrFIHBAET4jLsgeo=;
	b=J5bV67qekA/IA6APdNKv21inU0qx6K40UnQWjybXD5VcsufI7l57Nr7XhLmmttbxbaI6
	 sG0YKxY4d6qe3vbhq4qPAk47p+n9NK5Ub+996ovuOLkgDwzcWH7N/nGVtzTLFzIbrfLfr
	 yv7FYIX50bYxVDXkQFsuun59UWTEJx/LNLDgOxre1AX2rCUL7GGpXUbRtRQaf0auJLdGM
	 V/k+xtdNE1rxzZf5vsJBn1GKzAPNqst16tN4LhQfrfltdwf5vkbEiywftKXDe6jupt2G4
	 fDvE9N+NPACgFk6EoQcEGDs7RsbVQuMf1IMLEMakaaWEYP0jshNHzRkvSN/GhH4GKPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIYoyMvE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154EA606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIYoyMvE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EE031F01565;
	Tue, 15 Dec 2026 19:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363524;
	bh=NrgrvYp/hscXK5TZBDi0skvf7SElrFIHBAET4jLsgeo=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=lIYoyMvELQTgyuyFyEoc+L0EzVvBKXSZKvxGpuNZjUleLLL11eGh7LKvNt34tM1Pp
	 s45PZgfDuUHK2HoeU+1OhaWfrIwacy6BF1lzQ73eJaK3X6sLyZaPsFMk4edklJrDvq
	 yuMbGQ6HZrswBXeeW7CtRXzF1e7mokOACOA/R5jf0a31uxhR62sbOx8zOfGp69ViR+
	 5uDOk6tpsbMjD06WzPv1ZD/eq6jQEug/I3VxxMU4QLRq6qfjHk08HCAL7i+265s3Nn
	 H16HNhFZXzoKnFgZebOpRUDSLNzYFYehZaRBhZtgP9Smmmhny35SzxtMq/68BKBhUL
	 u6de8zoftfL1w==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id B95E8780043;
	Tue, 15 Dec 2026 14:38:43 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 14:38:43 -0500
X-ME-Sender: <xms:Q5cha8ki5iUl9hZ8h-Wtk2ctG37yLb3XMsWiUMFTQLqdVJONOB9ACA>
    <xme:Q5cha2o5GCF3Lr2XF5Ec3CczCYRSZNgfsoe8py-XKOEiUpXxaJamEZER0qWSK-_kZ
    uGX-1f3wex1R1OdKSIusExXdWa-nZNHSaoEQejKSR8e2BZpC1PdzwM>
X-ME-Proxy-Cause: dmFkZTF2y8seismmTazwSSOAGEX1UxAqagF7rF2lq8pX7H40GDxmd3HZuw06GszKCddoZl
    Gi/sYjJuyAz786KEuPexkFOvq+BPRy+Wof6/v9fGsvmEhMJNfi8DLO1cGsoFciYnHLzB3i
    Pn8/O5ODG72514hhB7P49wbsQdOjNQKCgSXnjWVhLM01P71CB3AuAXJKhxlNN+CylPz5q4
    P5TOu5/t3whLg++kYJyMf77lSRRyGsWjfNKWsKkd/CI1WWNk5BNpxcP29Gfj5ML6pcvRrp
    LQgQTjY3S0K4c67kxj+BQ8SnLSCF1EJcjrZwFtGNs4qPX9zPh+hau0oHwcR+86dkn1F4ZD
    WbEit4lOBE094ETSlzLga6eFB+GRkLtZbta9B/bYdMM+4Me4SE6ogHYZtJFY+7JzTDl6Gw
    HBwgTw+NQf3SP5cZpTWOFp9yLskb3/NlaPckIMYpcNUiaDjDdC1FHTnxDKNS75+9aWRO6c
    /mSgCdiIjgyyJ7pWc5bs5vTbdjPXo1WhFAqFj2S/koiObcL072c8GO1GMkhTPM3Y/0TVZg
    +7bltPlUjuVMesvkUpIFSXzbnth7nPK7M6nqZJtTyBOQHvCCyYmGnXitUWFeb5GpGXRQRm
    Y1tjVc5niO/uF2ba21ISHYg6SiLl9ulGp73Z7YpjO6HkXQeAWClokmI3p6pQ
X-ME-Proxy: <xmx:Q5cha6bpLpl9nhlXqCP1TNtJvHTObg2zP7-2nqUuo5yQ2_ZlJO-NXA>
    <xmx:Q5cha6HrlsXo1TFrPrkARgMST9zsIQtTxLJvBI680I-duL0pQkWKCw>
    <xmx:Q5cha43cTgl0JLjhJ1Rqw0Bonrf158Zp15PhXJ-4DPFemJtIWKe9uw>
    <xmx:Q5cha2yJfAbtQEKLmokKnPOy5dmxMArxglnLlv1Gcofy_3nyzHoKTw>
    <xmx:Q5cha5jYhMU0ACLLbYq8J0gplskcCWHwV9kdH8oAyThN71_aI0aWH6kw>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 63F60F6008E; Tue, 15 Dec 2026 14:38:43 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A59Lru3cptsw
Date: Tue, 15 Dec 2026 14:38:23 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Zi Yan" <ziy@nvidia.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
 "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org,
 "Kairui Song" <kasong@tencent.com>, "Yeoreum Yun" <yeoreum.yun@arm.com>,
 "Matthew Brost" <matthew.brost@intel.com>,
 "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul Park" <byungchul@sk.com>,
 "Gregory Price" <gourry@gourry.net>,
 "Ying Huang" <ying.huang@linux.alibaba.com>,
 "Alistair Popple" <apopple@nvidia.com>, linux-kernel@vger.kernel.org
Message-Id: <1797362899.1.41994.0@kernel.org>
In-Reply-To: <DNLJMN2IQUJY.YZ0WJGJ504VY@nvidia.com>
References: <20261215141331.35341-1-mason@kernel.org>
 <C1EEB0AA-4A31-45E2-87AE-8819DD5C0A3B@nvidia.com>
 <fbad0e1e-3e9f-40a2-b5ce-0fd8eb253984@kernel.org>
 <DNLJMN2IQUJY.YZ0WJGJ504VY@nvidia.com>
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 15, 2026, at 2:12 PM, Zi Yan wrote:
> On Tue Dec 15, 2026 at 2:00 PM EST, David Hildenbrand (Arm) wrote:
>> On 12/15/26 19:58, Zi Yan wrote:

[ ... ]

>>> This freeze -> unfreeze -> folio_put() sequence still allows
>>> speculative-gets after unfreeze, right?

Good point,  my first patch did miss those.

[ ... ]

> This is what I come up with after several rounds of disucssion with
> LLMs. It keeps MR_MEMORY_FAILURE handling within migrate_folio_done().

Thanks, the repro passes with your patch on top.  The bots also raced soft
offline against an unmap to cover MR_MEMORY_FAILURE, and didn't
find problems.

David's second diff, with the -EBUSY in __folio_freeze_split_anon(),
passes too.

Sorry for the late send on this one, my new runs are finally sorted,
and so I got some new bugs just last night.

-chris
