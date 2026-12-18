Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604341;
	b=I2kiQuwZsBg0gqRVypjsvlQy0+p6JhLgUwgO1WWJQYzuOfTAHM84UtbFccWy5uJPQWvw
	 ZDNgWG2y54lQN6Um6hJ+2PC8hsAtmcQYX4Gdmhx9Ck1rTLFlPdiF5pEq2wbYlI3kHBka1
	 CYu1qRejIYoSwlNUplnD9gz2JiWb3Ynh4OJKQWJ7t4kCF+0aFVslXlQqcCONECY22oG5v
	 v0k65dzO2LBRdN2RoXJwCclEWxbQW1V/j+2/4IqiM5IV4vJhv30UfC9NLy0xDAEAnDIZ2
	 KSjBl6NHkEvYy+DHCf3e0rSnzTWxuawIeUzV6doy1+wsbz8sb92RnIvhIUd63sIOW/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604341;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=G7p+ij9R7N+LliANSpSJkPlne8Ou25Bp3a9P0Fe3Y3U=;
	b=E1aP3Az4df7UNMUB5kEuSRbSRlNE2FYTGyV6cm3FBT5wHhLi5yGCg31Lafif13aLgrta
	 VyJWcEfUSSht0KspHKet1sGU6BKI89EyeQ6lcm644Uvaf4lp75tdNXHOAZ9GGQoZYP2fm
	 gzkVdx19scHISpp67OhOOTO6sajw/PDTfb+6RWw5Ohpp7YJ1FwotMIAiKGpVdNGL8C0ZX
	 POE/qkgn0tdd6IkHyp+5g1E3EJKcY9TiYVNI3j86c3E/E6T2NiE9/wg31gmzeXmMgp6Qb
	 lz+Bu0na3KWwnaBhoCMisa4QN/lKRxPewUe1Y3ylaVgwVf4MeCPL0O6EVkTXME2hQeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=WVYZoBuk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oEcLLsMU;
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466C5606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 466C5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=WVYZoBuk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oEcLLsMU
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id A59F113006B5
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:32:20 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 09:32:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797604339;
	 x=1797607939; bh=G7p+ij9R7N+LliANSpSJkPlne8Ou25Bp3a9P0Fe3Y3U=; b=
	WVYZoBukFK4yl6ZvOiD5XIz/l+g2S85citW+bYpAwyIf6Ueo8WKb7AcTrURBfC7k
	UpyJ74EDW8tQwMrA2TGdTgTZxirF8k98gfEkP2o99UUzD3Yzy/ZOoUwimwiYbx93
	+FVvqIj/Ou4pWibz2aYlR4Z0HrrK6QeUBssQ3FZ0ngHD6l8cSZrSyv7kJ4rzLj9e
	Z03QhnuUm7M4qTb9gfcjPPWTQ0ADPAi/IPTk0kivcYAmi0NVr3P8Ekh1pTS9u9zr
	KQ+OR660kWb9td31z9IJ2565ls6z+aT+NVBZrH6c70uXkIlIUI2nGz7+sQ6/R9P3
	ibsmXF4FFRX5j3onojT/Jw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797604339; x=
	1797607939; bh=G7p+ij9R7N+LliANSpSJkPlne8Ou25Bp3a9P0Fe3Y3U=; b=o
	EcLLsMUVx9yJsOv4ecZ+xWrqmNiMtlFcbla3fseb/WFDcQ6Bvt+DV024tu3PnPPK
	oNaz8YnG+NlwTCzQcKlUaiXsoAgvz2mMWTE8jm7eYayKo+7HZrVnb+hDQ9IvWbmG
	BEs4WI69Ef7x9MK3vvtPbNe0o+/HCw1tqlifUJatJWNcUsay+suGhBwd0hHjZqFc
	iVbhuM4PVCLC/catpeMFN+QLyzN9w5m0aReHX0VfIBaoIk3w5c+K06u9M0le4aLq
	HVi3nkIY9bsCWB1v/bPZ8l+QN3DQr/CEkrDIMYhpcNUY02yzUgwWB2ITM9/xRgi/
	xLuYpCDfV/L5p2vGvNM9A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797604339; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:gPfuuAgGY5h7E6sWrelVXR7pGKbk/6Xx1DhqRQlAh49LcSL
	wcLPYp8TcmsemKNKHIOJ+iifpGSFC6u0Bq93o1znP7yjV5b7yTQBb61FGEPh+3sZ
	pwZKwuIDhzxUotaWHuxhLpigJ5XpvTnA4dG6QixaohplAMggDCHsYJItky/aMxZH
	SFoFLISM/YU+BtKCTkuQGkSDv5rf7FPiF8h2/gpLgkY4hh4uTAjeMof5Q4+ewQsV
	UYZqMt27qVhzYiYjS+1KgMlABRk1FxLgMgNJom7AglcPvWyVgTSaHx8EphDFV4Nu
	7JWCISFLHOo+83SU47KY3wUgJfWlgLchLPuo34w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:dsHfhL8k28+UKv7tN0FjqSrPr3iTo2URq1Qoaa+IU3M=:vY5bn8H/kRuSzro97H82o7ua/RQzUzoQBG/WpbTD74U=;
X-ME-Sender: <xms:80Mlazz75DJctmrQntUU8nvgIVWFjvXtVuL2Juc9iHL5MmAJIkzZfA>
    <xme:80Mla2G0FeS1JpQ5IHlH3RaD2vmDIuuOeOT0qoa3XsPbGIVPDz9IvwAzUxmBMwpuo
    Rd64EHHqm-OKoKsOBYtI6qBkLr9NcB4Y2t34EitYOEYGrKUy390fb6N>
X-ME-Proxy-Cause: dmFkZTGN+g8vS3aR5Jai/C5szJ6gIRv9dRJQjk3ciW5Uk1JbN5RWSf7A/rZyyDBC9pB8LW
    1UWHP+t4xKsS1diRQZQ3EOwaFN6wdOW38cUYKVIhsTCEI08cWS0ciZO5Xp6yBG3SBNlkNm
    2m90ORViYga3QiJ3mPIuOJgkOfTsPPnhHKoJ8EyttgrsTL0r013Q8bPmHcX7uUZUfe0onI
    /Xn5rLAE2nd6Hr4pAeNV73GDq/V89idtXnBQHH2hBFMElnwod97pFoQmyHZmyTukpr3EzY
    PriGBYpXHJ6ITp+06mf/WoOGWgzRtgXcQdps0Vvwnk3ZndaOVQf8F59dtiIBYXsne2eqbk
    sAtOn12XlSDDTVsUf/CB08NI4FKJdIgtpDFUCl/Up1k3phnSRr40e1w55mLbsd7H0goBDz
    VCNFnLJmjVIi6BkSfOjDKgv863Fk3sltXLEoqScJuPqt185TNK5ZRx398YBOzpH+5EG0rN
    XUtaeDlvDVJWueYAJbkUlrPcnz8Nc39Ht+DnsON4rHnTwMWPIaMz+2GpChPh4usAIA4Y8K
    ghpqmtUQ9edGSj7BUniNO3jcY03bv3YF1aVxX74INUdPDDCIfqZhSpGBC13M2Twman6A42
    eEDlZkOkd9JB3rlHPnX4GkBdHP36MT29nYT8rrOtN1a/UhwCdmyetv7ULDng
X-ME-Proxy: <xmx:80Mla3yIjeeazN3D4flOMHpdiUU1JNHsGW0ecR_Yf78qExEOjLgvJQ>
    <xmx:80Mla6OjYqmeRgCfGXkEy9UROERHvqEgx-y-lOg-EzTtFJE-X-9p5g>
    <xmx:80MlawWVUAAhA8g3jLfEgPuHlJse6I-mKjgmWrVmrV5pYdgvbJmAMw>
    <xmx:80Mla231mz1MSQ2ofS87kRZOkI31pdHVpIJ1FEslijcSbWid2pyFqg>
    <xmx:80Mla-BoeqG6bA7ym1q8PSktZOJyGfUzsvCC93dRl_lhkkWtSEhyEXR3>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 64DBAB6006F; Fri, 18 Dec 2026 09:32:19 -0500 (EST)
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
X-ThreadId: AIjx2vDhBIFk
Date: Fri, 18 Dec 2026 09:31:59 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Christoph Hellwig" <hch@lst.de>, "Carlos Maiolino" <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, "Dave Chinner" <dgc@kernel.org>,
 linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <1797603829.7f0571a8d39a528b@bacik.io>
In-Reply-To: <20261218080419.GB12238@lst.de>
References: <20261216-b4-xfs-syncfs-flush-v3-0-dbb6cec5c271@bacik.io>
 <20261216-b4-xfs-syncfs-flush-v3-2-dbb6cec5c271@bacik.io>
 <20261218080419.GB12238@lst.de>
Subject: Re: [PATCH v3 2/2] xfs: flush device caches in syncfs to avoid data loss
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 18, 2026 at 09:04:19AM +0100, Christoph Hellwig wrote:
> I'd much rather take the previous version of this to fix the missing cache
> flush, and then do this policy change (which looks somewhat reasonable) as a
> separate patch that includes fsync as well and stands out.

Yeah that's fair.  Carlos, can you take v2 then?  It has Christoph's reviews
and still applies to for-next:

https://lore.kernel.org/all/20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io/

We haven't hit the case that I added the shutdown for, so I'm leaving that out.

Thanks,

Josef
