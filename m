Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377312;
	b=KzVR3eANNkJGKIKG1oVrYr9WBs3mAIgUqe/1aBjR0PrYxKvK1cjsrJOpYLX7I1HOCXjZ
	 aI/NYpj2D++SAdBL8zbTXFPK6SsVaIcXnt3MsCc2kI0LZwawPjEruEVr66rnIC2SQqTDA
	 Euby6q5oygBEiKaS14n+GcyyXlhyz0UOxyjlT8HssOOpfcIANjITBh+XY4FHKpkZ4CfAt
	 +RUVwqwUrHZwfOEeq0crsljBzQ2ObBItcPp9eC9/ldw6Vnk8yYs00frEwy7InCqh//kOb
	 GXlaiZc9NGcCoczQTR1Ja0qMgSbvT7A1jtICkKm1QifaPMdjjNtBGYi86Gtaw6hO5FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377312;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CUjZ9DE8m88n+X6nTBrvxR0MKDoEEAh/GtyPtWhCZBM=;
	b=BpHJ6SCh7E0GhHhIOxmwP0fJi3cNf5QYkkkqIeiCo5JG2x0suQyzq6h8c+Fy4PYX3RZ2
	 1KdzfXDkQUnwiPGBzpppvBVFQMSabWDNi4CFU/IcKFcpXK+HFuSIW9hnLo/aYw9AJIzjE
	 8d9EAIqsF29a2XgkRYMbkOoWZFij+7rZFji8tDNbu5YzeBrsyPDWyewXBknzZu6qz6iTc
	 GVVa1fUK1oomSUvJO6bMNG9Z6CdBTtFgO1CtSPjT4nUB91CBEf03S1VfJdh368wsxhOBV
	 TTUL6ZylRPeLd+KRd3gNiNh57NGNwHWdTZy5RiUX5g5rCdQPZAegzAKyCoByWzMOXNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=lail54Fg;
	arc=none smtp.remote-ip=95.215.58.173
Received: from mta1.migadu.com (out-173.mta1.migadu.com [95.215.58.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FAF606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FAF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=lail54Fg
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GUalK1uM8FxSKT+1NZ13P/kin5Otz7VR0aWz7s1GRF4=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796377309; v=1; x=1796982109;
 b=lail54FgBIwf1XnUSxQebsyi82XxI0NxwH0ThM4X8+QIpDI7Sl/X+IgEXAQMdwdfS2YqcawG
 YeOjmD92uqH00bHywx6j+6cM6Nu5RftKGgFTXaWQckpl1TEovJA7zsX7ftosNVEJh6MhI+oDfor
 vPqwf5TmMxcXhLWVE9ZBPkAC+kk5lyrJFZl+ddpgxiz2xEP/py1PkNjo6AVAyu+6OWXuQJOOSZ/
 wvMBAfvnaNgvyatXgsG3ubB1OerUIziAG3hFupGKYYH8yxQe3q0yDty7mSZ+fBPjn6MtN3yT14j
 Lsq81diufTfhiywzBhlwpW4MwWgh080STtA+shEowTLSA==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4089de405a16d5e6;
	Fri, 04 Dec 2026 09:41:49 +0000
X-Mizu-Trace-ID: 4089de405a16d5e6
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 17:41:44 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Weijie Yuan <kernel@wyuan.org>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs: submitting-patches: use git switch to create
 branches
Message-ID: <axKK2I-E96FJr73A@wyuan.org>
References: <ardqGdjnd7kC1B-E@wyuan.org>
 <87qzfza1v9.fsf@trenco.lwn.net>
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
In-Reply-To: <87qzfza1v9.fsf@trenco.lwn.net>

On Wed, Dec 02, 2026 at 01:01:14PM -0700, Jonathan Corbet wrote:
> Weijie Yuan <kernel@wyuan.org> writes:
> 
> > From: Weijie Yuan <wy@wyuan.org>
> >
> > Git has been promoting "git switch" since git.git commit 328c6cb853d7
> > (doc: promote "git switch"), and the command is no longer experimental
> > as of Git 2.51.0.
> >
> > Suggested-by: Nguyen Duc Thinh <ducthinh100812@gmail.com>
> > Signed-off-by: Weijie Yuan <wy@wyuan.org>
> > ---
> >  Documentation/process/submitting-patches.rst | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)

[...]

> I found this languishing in my docs folder ... applied now, apologies
> for the delay.

Thanks, Jon!

I fully understand that how a small patch like this could get lost in
all the list traffic. I'd nearly forgotten about it myself until you
brought it up ;-).

Thanks.
