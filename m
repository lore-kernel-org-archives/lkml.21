Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798389695;
	b=aM0rzaASqF09UGnPEINymWFleHfjJyKD9tQ+Rtkvd+ThhP8VLsbrv1zq+iDYwC8XctLB
	 MMUTyjOHbhsf7gMJRXchwDzfW3z89xqkCauMWxMU9LQlCbMfdBZUr2iDUyMkqI7iWddBP
	 ZpJkiGfDjxUvLkgUQ7XlSWAnPhPBaTjRnxoOAaxjb0NLmRkqvjkJgVv8NJZW2WABYcDMn
	 yXh531UvE4JYIoNcJ1dwv/FbXNoBh4ZFxwp3F4l46vsmyITO3Uj2QA0mSUYzMl6u9zhkB
	 lFLtgajGGpJ6Yjj7QhMUbrYyQAq8rY0Ba78v/mvin4uwXaAZ1UXqIGfTvSyjNm9LLzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798389695;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=45TRAWSaLCV3tyhEBPec9frW9HQf4cqFzJN2YtbGbvs=;
	b=GG5ZZnsLr0Nucq+KpVKaKBFzE8fNSBUsBllMnDFZPJPIW9Zl+3oOD+UbbF6e3WBszSf/
	 aH7NWOnLbtxvgHYfCwaQxr8DN6FE0YK1QWhSwilNjJIUNOg5pQVRsBcNmfmh8OmQGayb3
	 VlDUVBCSKbLB7HLd/vNc5qVi8kP6YltPSDrILdRl6Ur9bMGw7Xh+yl5hPjpgRDzigSCRj
	 bkyk+uk8zrGdeMnPCOKjtTH974wCbP38UmHBc04shGVqlPdZPi91xcrF7vfaiBVtss0KY
	 74gqC8dpL27lK5YYcKKaRMWOdqEe7kv+ajeC5EjM0UDVhfEcc8lTc2Qew4ew59I/whw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=Oc2AWN0A;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D13606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1D13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=Oc2AWN0A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798389692;
	bh=DB9ljCGRJUdmULjh7RPzvhCU0joMyWKRLYaQ2tkuH88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Oc2AWN0AkecFxsmP0BkhnwaRxdDL1yb3AR15gYZqEtVimD/hAZS+PsSFyes5Fzxzq
	 3ok61lku9Wx2AIdY9jUusoCY1knyMl2jlW+JY6UXd+RoYczFCeskPHZYHz53+Gp3oL
	 KRXCs1nDSQa1BQ/21UcDSNujm0zqYykZb6yxpk8o=
Date: Sun, 27 Dec 2026 17:41:31 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: David Laight <david.laight.linux@gmail.com>
Cc: Willy Tarreau <w@1wt.eu>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tools/nolibc: fix the multiplication overflow check in
 strol()
Message-ID: <87fb5240-b099-4a70-b3f9-85b2ad8c8696@message-id.t-8ch.de>
References: <20261219-nolibc-strtox-overflow-v1-1-14f1460799bd@weissschuh.net>
 <20261220075925.47b4482f@pumpkin>
 <f8a2e0ca-49da-45b0-bed5-be453e14a4ae@message-id.t-8ch.de>
 <20261227145240.10a197ca@pumpkin>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261227145240.10a197ca@pumpkin>

On 2026-12-27 14:52:40+0000, David Laight wrote:
> On Sun, 27 Dec 2026 13:59:39 +0100
> Thomas Weißschuh <linux@weissschuh.net> wrote:
> 
> > On 2026-12-20 07:59:25+0000, David Laight wrote:
> > > On Sat, 19 Dec 2026 15:05:05 +0100
> > > Thomas Weißschuh <linux@weissschuh.net> wrote:
> > >   
> > > > The 'val < old_val' overflow check does not properly handle
> > > > multiplication overflows. Depending on the multiplied value, the
> > > > overflowed value can still be larger then the previous one.
> > > > 
> > > > Switch to explicit overflow checking functions.
> > > > 
> > > > clang for sparc64 emits a libcall for __builtin_mul_overflow().
> > > > Add a helper performing an explicit multiplication overflow check.
> > > > 
> > > > Also update the testcase to use such a pathological value.  
> > > 
> > > I think you should test decimal values near 2**64.
> > > That is 18446744073709551611 (ULONG_MAX), 18446744073709551612
> > > (ULONG_MAX + 1) and 1844674407370955120 for the sparc64 code.
> > > There may be worse examples in other bases.
> > > 
> > > I think it is enough to add the check:
> > > 	if ((u32)(val >> 56) * base >= 0x100)
> > > 		overflow = 1;
> > > to the original code.
> > > The multiply can exceed 2**64 by at most ((1 << 56) - 1) * base
> > > so if it would wrap adding that plus the digit will always generate a
> > > smaller value that the original one.  
> > 
> > This is still only an approximation because it truncates the lower bits,
> > which might be the part which leads to the actual overflow.
> > We can't err on either side of the estimation, it needs to be an exact
> > check.
> 
> Indeed, but the amount of the overflow is small and is picked up by
> the check after adding the next digit.
> While the 'builtin_add_overflow' check can use the carry flag, the
> multiply one almost certainly has to generate the double-length product.
> (although it can 'or' together all the high words).
> 
> This is what I meant:
>                 old_val = val;
>                 if ((unsigned int)(val >> 56) * base >= 0x100)
>                         overflow = 1;
>                 val *= base;
>                 val += c;
> 
>                 if (val > limit || val < old_val)
>                         overflow = 1;
> 
> Seems to be ok.

That doesn't work for strtoll("4100000000000", NULL, 36);

FYI I am happy to delay this until after you are back from vacation.
There is no hurry here, especially as we are in the middle of the merge
window and Danish's patches for the same code are also under discussion.

> It is a lot smaller than the code gcc generates for sparc64
> using __builtin_mul_overflow().
> The same is going to be true for all 32bit arch as well.

As there are a not so many possible bases we can also just have static
constants. The compiler can even calculate them.

static const uintmax_t multiplication_limits[] = {
	[2] = UINTMAX_MAX / 2,
	[3] = UINTMAX_MAX / 3,
	[4] = UINTMAX_MAX / 4,
	...
};

(Or with a macro)

That would be a ~300 byte lookup table. Better than an equivalent
switch-case block.

> I didn't get the corner case correct though.
> You want the values just above 2**64/(base - 1)*base.
> The existing code gets 20496382304121724017 wrong in base 10.
> 
> David
> 
> > 
> > > I don't think there is any point having two versions of the code.  
> > 
> > The __builtin_mul_overflow() is the only actual version.
> > The code generation by clang on SPARC64 is just buggy. Especially as it
> > works on SPARC32. But I'll see if I can coax clang to do the right thing.
> > 
> > 
> > (...)
