Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018502;
	b=YCp5iTRgiw2O2z5vT2IItF4wHttQzm9mEGQg2kimKfQNbL51YyllZEZOATjNfCe2fEmS
	 zLahCYgddf1xyzZnOrCDPYGXeWIFyrRyiiLi40hOO0ct8+Ywa5wzDRTu9LXtntWmC8KrQ
	 4lfD5gf2E1nseYeOfOKh4bpihre7RkQ9zJ1vj9RCkjO0O1GK3hvcVemflSLz6FjgrVxlh
	 sTg9YQy2QkcbTOOZj2kNbCc57fwhG4hpJBbZ+OcBTYvhlhjGjchioeC19kjOgIosLgbWY
	 UqC7kUnNwCx1L0nQCDOAewJZrHG/lND5HlQ43ZP83dX6EC9ex+5tqnJaqslhx591yew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018502;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rAFvjG292aeg2cuy65w786c9OUDwiituBGuCPanHb+E=;
	b=o+B6jD8JnLPTl7U/mHa0y3PlgJBAN2W4OJLMmBXly07l6zq0EmGV/qs0IDRGC8QJQYRd
	 hTN+GHgEhdddR9Rzpqe0xE5Q0g7GBxeSSk5VmDwwrA85JKG8z5M4zoMx+OBrjYFqAFMgo
	 aPjqXk72IDl5gZ0VL8YI+HYQcguet8ITugM6PpvrIFNZLOaC88Fn6WGIT1pnZB20xJ8vu
	 pLu07oPmSBjsipIWhD9MhXjiwVLeX5UbD2KQUHPHet8Icszl6X5sfkrVOT6uBH3cdXp+6
	 mEcC1c7SI5HvUPMvJsNNBXKjI2CtnTyW8o743XF4XEwOkwaJ3PwF9eS8C/JBP5AUHlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b="WljV/E0C";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Dm1X2EAb;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C29606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01C29606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=WljV/E0C;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Dm1X2EAb
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 29EB8EC2B42
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:48:16 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 14:48:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797018496;
	 x=1797104896; bh=rAFvjG292aeg2cuy65w786c9OUDwiituBGuCPanHb+E=; b=
	WljV/E0CVNIo9P9wJ3LNnlanwHcQJQNYBjPAxWIz7zHXhzIFBKdsTwJ+m9fuPzAk
	H1OLv/kxNMMs7fu6mVgs7zhDd2BOmk3NjzaS45wKnhK+keUNw+dk8Bz3FUqp8ZBL
	ARxy3VcdnMDRtWt3tiXV9jeUbVBQ3VUImc+Jt67POth/QGIA0KiWXz4rLWEbIcev
	Kbja/OViX3mKoEPY5Rs4VFSpuHtdWjpxXjPLqTslwAaR7Z/nxZWjAv1zl7Hub+T6
	EGd6W/0jSzLruQNoP6pEbrjpzou7U8zAzXkNUTdHQ3+K1XVKCTFJpOfyRs3SQ/64
	/0hrokrxvmd+ic43Iki3PA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797018496; x=
	1797104896; bh=rAFvjG292aeg2cuy65w786c9OUDwiituBGuCPanHb+E=; b=D
	m1X2EAb22sZcC1bkpzFGUU3yigrqdPwr2mZZABZqazAySlbK7j9Wx76C+cH8f8Fi
	R3103TgTAAflM+3Mt7S/sFCUf9H86jIoR9hWHONmIMMgEssbhkQEVQYnwwj0/fOW
	bRXu6B3RDxCSBFnH3DWeG/4n4VQSZcud+KCt9UJCv2zl69346c+vPA59dhuxBfOP
	ni6Uv6Uzc35pVIol17wxoAUyY/Rr/rnvi9mMtXhV/B+l8dun/4Ev0SgUOdyLxE6f
	qz6VQz74oYfmvD5EI/ISum6pdrt3r2cQdnS3YzkgOsInAGuYE08pgX3k5y6/wnem
	rXrXwvb+PotA6fx0vBF+w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797018496; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:U2bqM/RQzpd7zgKCbx3qPrz2CzwgxPg04qyWbDk9Ngq275W
	YHMeDvV2IOQLnXt0QfaS30Q+Sun8Hiqm+muoJRQKtPIFR5TIAOZLWXg59yXOgOkB
	83fJPYlW567/fcSRFnQWZo+TbtgSfGRsGiXbGZ16FAuck1u3yfbD7NZv288VdlUx
	JUkAduoyW/bXCL4iEpvOd7oyjybpOkr9XP8ru6Udc6J3rcthb2jwaLRE+dGnaVBt
	iF+MrbQVpyrg680xW0LRnSSbfFqZ6rDikg+v3RR/DQZWcWfFddKq9OG88DBI2Ve8
	D4uDxodx1L670bBUb8s0v1O4tbEDrL3O1B3dy9Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:iea2u1nQmsE3NlWoJWZ3N+2Iigvw9vQjkl+7HqaJjXc=:9jRB2WJ2l9KdM+pZBzXt8v8SppHXOUDgK3/7DSgh9Kk=;
X-ME-Sender: <xms:f1McazQb0jxD-9qOth41Zp8JHpWKu6_Lj_HDHerNn9EWcbiBLY0UCQ>
    <xme:f1Mca-G8w7kzhmAd-Jd9ZaoyZS9ReehBcpdxiyPv_v7rxLeDK7ET94-HMfJUUG0uN
    5GDfyf_h2VXqgK91sMgndZ7eWlFhZYCHcjpzUN7bu_a34DKn880pQ>
X-ME-Received: <xmr:f1McawFh65d-9dMYGqZGf2lwG1G-C0BDBYqwsnq75utNja4aXz9Xs_tvt04on627aZIvZUZyI0j-6WXYvPJwm2tRQg7keMZAtXPITEYHbQyKcEhcTg>
X-ME-Proxy-Cause: dmFkZTGGRi8MgjfhuBDOVLuPq2o01jjnvZCogcC3OOTEqqiptlGd1GrqB7qkfHcYhRW8Fw
    qx+eWsf1l5t6D9dN1uO7hLtALAbqN8xyFZRztJMrqqnibDrnzubbud+E9lyQ0Nc/4PApce
    54MR77kd8IVhj16Ik7fl514G/YUHmIy39lC0AQp0TI/1w1HvRDmq0LfVMre7nHDqn7UAn+
    gLCcwa6CZDIIb7m35hoKIQxSH/WwesncpRWO219glZqjZ1N7gOmpBs9wrWqiC6NMWNAzYN
    OxU4vvEgR50kPNqN6IUaCuBEsPURynT9d9Fqt5O6iatwXT9YU2dSyh+okGxnBIqhGo+4pl
    V66dpdRHBmWzHGH9L5hrajX1b9hZ80jdkM73HiDm8Jq00Z98PF2R/jS/jJoCuosFoEajIH
    GDM4WL0ztVYUNdNJKIHr+T5shujDvPVc/X3NeQKhl73EHy0xgGx+4cSplbeT91bFqC9Con
    9I4lWe4CvinktpgmJCLdRuXG6SauW0/azy8WE4sAy3jVrDLWh7pSRDpOJwrLwtvKRCRDYs
    CAmpPvZtuBv9r5tlfth+KSVclMkS6sd6nhA3NhXWNEgErU0kguA1gJO2nOCNkUr9N4GYBp
    Cwx1meFFZIFO1IHPoTs1/c9e+VUTXdXa9Nm6drY7vS8qosSn/tE60/YQPbyA
X-ME-Proxy: <xmx:f1Mca0RSewJrO_ZeylIbtsK5w8v5xp0BkTOYTQHE0JXjKMmXMLDsnA>
    <xmx:f1Mca5KVI7e72L1nNLG7s00jWYcA4zX19_0LmN_2BJc76a_ahF566w>
    <xmx:f1Mca3bf7W8WjF7Eb5-tluQQ9S12dPpqr0zT1qwhHkBeHtTrgDGssw>
    <xmx:f1Mcaz8FGJ8fRRum3TlpeJq4ryh-LfveryFVQzK3WUmhdg_MVtkswA>
    <xmx:gFMca-X86z7pAv5Hrd5-vfz0jkNmQJUi2U0b0xQ-VEiONb_chqz3MZYA>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 14:48:14 -0500 (EST)
Message-ID: <3441dcc3-3666-4d04-8434-29811fa548b7@bsbernd.com>
Date: Fri, 11 Dec 2026 20:48:12 +0100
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
Subject: Re: [GIT PULL] fuse fixes for 7.4-rc7
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner
 <brauner@kernel.org>, fuse-devel <fuse-devel@lists.linux.dev>,
 linux-kernel@vger.kernel.org, Horst Birthelmer <hbirthelmer@ddn.com>
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
 <CAHk-=wh3-ok2GkVPZOawGtRme_TTUcLC0tKni0j76=X9yr55cw@mail.gmail.com>
 <5aa3ed39-b38b-4a8e-963b-993785364fd1@bsbernd.com>
 <CAHk-=wiR6iY9xqtbMMH30YQ14mQx14qxL+SZ=rUUw-SUMYbJPg@mail.gmail.com>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <CAHk-=wiR6iY9xqtbMMH30YQ14mQx14qxL+SZ=rUUw-SUMYbJPg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 20:08, Linus Torvalds wrote:
> On Fri, 11 Dec 2026 at 10:12, Bernd Schubert <bernd@bsbernd.com> wrote:
>>
>> And yes, I should not have increased the limit to PATH_MAX, but
>> something like 3K.
>>
>> The proposed 1024 limit is too small for DDNs use case.
> 
> What's the actual limit for that broken use-case? I can't tell from
> that code, and I don't understand why anybody thought it was ok to
> begin with when user space programs literally use NAME_MAX and may
> simply not work for larger names anyway?

As I said, I had especially tested with memfs_ll in libfuse and didn't
find any application that would not have worked.
As far as I remember the S3 name has 1024 as limit, but these might be
special characters those are escaped by the translation layer, to max 3
* 1024. I hope my memory is right. Horst might add more details

> 
> (And "not work" may actually be "will SIGSEGV or worse", but whatever
> - we can't fix everybody who used reasonable defaults)

We can easily test with memfs_ll - I didn't see a SIGSEV anywhere and I
should actually add a test for large file names - going to do that tomorrow.


Thanks,
Bernd
