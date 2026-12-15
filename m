Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375642;
	b=SWTGwzVo7G3KpggzARykaRjccs4e7pVjHPeYZF4fQ64t4V75U43iNep3/bhRqfbpaWfr
	 wNjfpUTN5j65EJplbvmG1ZGgYsm5JS50UMCodsuQFnexHiNQw8qT//0ciSuggzwj/+C2T
	 X7J2zM6qAvZGjxf1noiWH6ePiApduqjHsrmu/SgvhweKA/sYx6ueyIC9oNApo2wk/zdbC
	 /4UN2ercQWpvuoRQwCSTndkL7vKWfsOPw84ql74M3aNTPf8h0WkvDbO30ucLLb0aepC6E
	 3X4tBqN4h+6MJOiHwCOCocZ4PiCxyx+DsGrR+AYZadX38qcaueNoGbXkP82fFZ5oSfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375642;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wN4XUahkbxJ6a/PqTtW+u8NS7NNT6OnXLIcmJJY8P2c=;
	b=Nd72n2VlL/IqFWLI4lWfMYjtzwu3T6hu13qJVuVpvOER8NJS/xfBSUcNXEeezw3B2XDB
	 nLdpISiD1p3F0mP4mxPP8CUGcz5Uaqcg8cql1WZF/dGmtU7rdRTq8EBz5nOa/QmSVwRbm
	 e9MIFUO2Zpf/OYdoSRKcpRYlPKJd53O3NHJ8CWNApCoy8q/YweDWjC1zl/kFB+P0bQ+Jp
	 11ija5Yv2a1bqAhig4Usnpxh+g3snJ6h/CX4cdG6EoifJ4gmDUAKhcFRRM1mN/UXqEVOw
	 VPjSjhIbwhmJOdc86R72RnStv/ETzvFrLs7sLukVDIBw4UEqsNJvwp50ntl7PTb4Cqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCrGr+DO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5F0606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCrGr+DO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ECE41F01564;
	Tue, 15 Dec 2026 23:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375642;
	bh=wN4XUahkbxJ6a/PqTtW+u8NS7NNT6OnXLIcmJJY8P2c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FCrGr+DOz/V9WF8ke/Cej1+RywJwswlEfdSrmhwW707nLAVhtaKAN4BDV2KceW0mT
	 JB0aU8wTOK8hS2PhfhQYMB9ow+zXLV+F2khCzjLrie/to5O9xJZE3gqYNCoMTMggQh
	 NWV1K47qBGwv5lb36WgaIJ9wZpWMxYuIztBWf+uBN4krwgnz9ZZFRr8qbQQSjtConX
	 rG6Ss4+j6dzWd6GsGy18BKumkbg3OuYt9HGWwZ7e7nWWDVl7WTrhqUczLQRMccHs2m
	 /Y+UXjTcDiY19uDwRKEpZHR+NnrGjBrPalirok0l5RXvAsFbbzeiCVjXbIIs9S8OaV
	 55iFAX3osneKg==
Date: Tue, 15 Dec 2026 23:00:40 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: x86@kernel.org, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Kan Liang <kan.liang@linux.intel.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Jiaming Zhang <r772577952@gmail.com>
Subject: Re: [PATCH 0/4] x86/fpu: Complete the removal of cpu_has_xfeatures()
Message-ID: <20261215230040.GB3719339@google.com>
References: <20261206051225.298193-1-ebiggers@kernel.org>
 <20261215224106.GA3719339@google.com>
 <83302be7-6529-4a36-a171-4120e07e3ef1@intel.com>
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
In-Reply-To: <83302be7-6529-4a36-a171-4120e07e3ef1@intel.com>

On Tue, Dec 15, 2026 at 02:47:18PM -0800, Dave Hansen wrote:
> On 12/15/26 14:41, Eric Biggers wrote:
> > Can the x86 maintainers consider applying this?  Thanks.
> 
> Good news / bad news.
> 
> Bad news: -rc7 is not the ideal time to ask, and we generally don't
> consider taking stuff this late.
> 
> Good news: You have several weeks to go find some reviews/reviewers, get
> some acks, and time these to show up ready to go at the next -rc1. We
> are much more likely to consider things that have even a single review
> tag. Zero review tags lead to less consideration.

They were sent before v7.4-rc6 and they were Cc'ed to x86@kernel.org.
If no one from there responds before it's too late, I can't do much
about that.  (I suspect it doesn't help that x86 still lacks a mailing
list like the other Linux architectures have...)  Anyway, these are just
cleanups and I'll resend them after the next rc1.

- Eric
