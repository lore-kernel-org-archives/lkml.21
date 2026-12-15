Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353383;
	b=lI+XylEeX5mHtMm+lNhbVDDzqR5Cgq9WCZpI2tkF91iVHBpqt0A31pMP/icL0+d77X8h
	 NDsl4F8xOx3rdu4Bfp/A2TNZnnRxjsVu8tNjC5/w0Rcs7WOrmqvezKlw68j1UzJcpzg+e
	 AG+j6FUgQkCJmX4zEI1DTl96TBj8JaUpLS8y74E1fZaM0P4z/GLnHnn4miWmj+AZVlrX4
	 nHuoJ9GaDQ4hVs1ttiJI1X8Y89TeeqT/fCaye9s1RJzSiCdEEwai8t3mbMTBymM7mR+a3
	 cTXyNufar3d4glUkUSabwDHBguh7pQyeUttpm5t3WLlFvITl2eQWLHzi5N6vda9Df9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353383;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=sTqtGFquzUANgjhCm27sucyQ/FdUVnUw1D6wDlC98AA=;
	b=eM0cfybFgufltYOvbJuiny012b6NGH1m4kVVJbyT7aC50596R41+kDGmCjkqddhfFVqk
	 oAflSGQx1GRSj78FUH2drZjS8lqg6OCdGRe4/FKjbdP5zAlqMw1sUetMxoZLntYEev1tj
	 KZdMY3BTS9qgSNuSPUL2kbgwnMH8pPUrYggXEhw8wETsW+PVkTVDnaHBq/49Y+XEmoEAv
	 D6a7Ntb8MqB4H4WPkj0sP59GmuRX/GRZBUoxSUiiPMOw36LvfGWsvNWoHD7mHLAPEsaO1
	 5LQKfgw8NZrLP4VAl/mynzgr87nGUGPElRwUq6stBohNh8S/erkXszbpUMvwDLm3I5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etLxL7Nw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127D9606A31D;
	Tue, 15 Dec 2026 16:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etLxL7Nw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FD4A1F01564;
	Tue, 15 Dec 2026 16:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353382;
	bh=sTqtGFquzUANgjhCm27sucyQ/FdUVnUw1D6wDlC98AA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=etLxL7NwIZThD0GpIfQj0w8TbK9GxYbugXCpZ0zVmIHjaNNEhtwL1YeI0uS+xR1es
	 bUmxkXjxxalAIWchSU1psQ20FkUsU32M9+gLWrXlJdQHd2KKCaNkmfjl+RIWrSSFtA
	 LHpTnJxv3As/4TLnl+/kkBRu8LNVgJUqDib6EQeSMdqQMLyWWbRCmmLPT9JK5yE+iq
	 KlBKwFSkDm/KM396caTvkgsITa4kVbKFzJGo0mCjacDO04ppxKO+WgEiA2ftOrddMr
	 qrSjFLKVIGjxGpsQjnOIB3PCehKQnNA3MhvYK+fRF0B6vrHrcuccu2X0OnEbFVUBnV
	 n++G5Seh6vU7w==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 0114B780043;
	Tue, 15 Dec 2026 11:49:41 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 11:49:42 -0500
X-ME-Sender: <xms:pW8ha_noFk5qA0GunsZXryw0u1t2keoZBZ2PXUCVdqa1qsw0kZGXnw>
    <xme:pW8ha9q7K2TZ1_DHAa1eHfYeVsrAmnTkPg1MzQGjy4b7dqQEucTKFTsbYNcZPgwtJ
    dXioE31jdG248A7Fj2QjEB2VAwBVIgj3upbRXHVNu5eoSjKvXz5LHI>
X-ME-Proxy-Cause: dmFkZTEzVsXS5jJwpht0fzoNatCcmwfO4Uv5BxdphDx1A8Bi0LHTtp8jJeq8LX//0oUJpX
    ef6i7nBzpgYH4//HgB3noZB/GdcjGibzQI7wtW7KfkSMcDT0NRNhaLQveMmj8bmMl+x6MB
    kxqWP+pFHkbu7Om8LbDEY9/8hAfZS0C8ya8h3tyABykOdqgYw+TOZ/7Afl91pCZ683Pbvb
    VL7WRVxKNjWRI+6T8FJSvmM8aUGcBBQ6xc7TM2sUoTrhtiWAFlR79h1NzkR2G0U+kYRuho
    p+hj6evh/IA7MN26KD0TC6FALesTzfa7swL8zcVTH6ckLw2RUfNIm/sBaWeH41hN+TnsDK
    RQ0zEYOB7ZOV3aqSFZTNL1UMvIGzdmpZJ0iP+LAcqgieKwuY/dYbCUJK63S4LUT/8YXkWv
    Z+fdTwTFnS9Y6/T9Jy2uq68jOGG0CS8+SK+lIipRN3Dw6eiMSTGDp4171WsK7dYOARmhmM
    sQDhWOtYMjJbLUCoiyI6mPgSxXi5oQyZUv9q++qH+CIelzN8W0k50YIIuMcHSyi+UdVrja
    fpV7KFNdeSRB3dYUfMy9Bcf4dxsr9W8QCmq58KjIta3klbiWGs5c1YXBRAhtsr+EN6oplH
    N2p294Wr6PurQLuQl0S2QKqu9Xb1SkrRsxhXRqnQVo/mhd8bvU8wYBd4DBnQ
X-ME-Proxy: <xmx:pW8ha03UjSfBvGbdbbmS80mvB5wdb-AF2nKW2AFCWOoA7rIWOHXt8w>
    <xmx:pW8ha7cS_QEtqAK9v9FqEr2VYPDPlKkmJgeWWiVLVOltIMnJZ6TlOg>
    <xmx:pW8haxXzAG39pqsJ88TOV-vK9iqyDwZfju6HliNVp5IcWgXUZzwmcg>
    <xmx:pW8ha79yXRhzNJj0jHJKULoboejSHIROAjlMPLo7fEDYQqRsUldGDw>
    <xmx:pW8hazgVvGtlm8ClyaRnYaOIgjuozhEf21v4nIqJi2bnUE5Ahq-2CzNh>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id B3F02F6008E; Tue, 15 Dec 2026 11:49:41 -0500 (EST)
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
X-ThreadId: Aw1fE-HlVEPN
Date: Tue, 15 Dec 2026 11:48:34 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Pedro Falcato" <pfalcato@suse.de>
Cc: "Eric Dumazet" <edumazet@kernel.org>,
 "Neal Cardwell" <ncardwell@google.com>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 "David Hildenbrand" <david@kernel.org>, netdev@vger.kernel.org,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Simon Horman" <horms@kernel.org>,
 "Christoph Hellwig" <hch@lst.de>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
Message-Id: <1797334866.1.33845.0@kernel.org>
In-Reply-To: <ayEZoV8E4-V3V_J5@pedro-suse.tail5790ac.ts.net>
References: <20261211172730.32051-1-mason@kernel.org>
 <ayEZoV8E4-V3V_J5@pedro-suse.tail5790ac.ts.net>
Subject: Re: [PATCH net] tcp: fall back to a copy at the folio refcount limit
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 15, 2026, at 6:00 AM, Pedro Falcato wrote:
> On Fri, Dec 11, 2026 at 12:42:55PM -0500, Chris Mason wrote:

[ ... ]

>> skb_splice_from_iter() has no socket to allocate from or wait on, so the
>
> This read a bit confusing. Yes, skb_splice_from_iter() can't allocate. I'm
> not sure you need to mention that.

Thanks Pedro.  Happy to reword in a v2.

>> fix used here is to switch to TCP's existing copy path. Zerocopy TLS
>> offload still gets the error, which it needs to limit its own page
>> references.
>
> Why?

tls_append_frag() does its own get_page() without checking the limit,
and keeps that reference until the record is acked.  Today, the -EFAULT
from TCP is what stops it from taking more, and David's series counts on
that (see the merge, 656683f2e292).  If TCP copied instead, TLS offload
would keep going past the limit.

>> nvme-tcp mishandles other send errors the same way, and that needs a
>> separate fix.

[ ... ]

> What is fixed? nvme-tcp still mishandles send errors, so that wasn't fixed.
> Is there a separate bug? I assume not, or this would be Cc: stable?

There are two bugs.  Since 7cdb6670b716, an unprivileged user can make
nvme-tcp's sends fail on a healthy connection, and the same goes for
iscsi_tcp, drbd and ceph.  So yeah, I should have cc'd stable.

The error handling in nvme-tcp is an older bug, with its own fix:

https://lore.kernel.org/all/20261214113736.31744-1-mason@kernel.org/

>> +				if (err == -EFAULT &&
>> +				    !(flags & MSG_SENDPAGE_DECRYPTED)) {
>
> This is IMO too flimsy, perhaps MSG_ZEROCOPY_OR_FAIL (or some
> less-horribly-named variant) would be good. At least internally.

It looks like TLS offload is the only caller that needs the error, and
it's also the only one that sets MSG_SENDPAGE_DECRYPTED.  A new flag
would be easier to read, but it would get set in exactly the same
places.  I'll defer to the netdev maintainers.

> We're also not falling back on any other zerocopy errors. What makes this
> special?

Callers can avoid the -EIO from skb_splice_from_iter() by checking
sendpage_ok() first.  They can't avoid this one, because someone else can
push the page to the limit at any time.

> Perhaps what we want is MSG_ZEROCOPY_MAYFAIL, which users can then use.
> (or the inverse semantic, but I don't think it's useful to switch semantics
> for userspace consumers of zerocopy)

MSG_SPLICE_PAGES is already just a hint, so its callers shouldn't need to
opt in?  The existing comment says "Splice in data if we can; copy if we can't."

-chris
