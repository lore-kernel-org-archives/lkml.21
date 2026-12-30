Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647120;
	b=k8VVXQU35fNIHIxqYPHO+WPZ7mK6Qz8YJZ3sC45E5tFSo3qlx8YhdDtpZQh3Z/qYTOpk
	 WiHhZx0hPZ2FttmdfQzdsQD8lVSUHNRnBOMk2M8eYEdh3YxUnNQWGzhpMrPDYSC7bIEc6
	 uoLjKlNo2gaYIOaNl8y+QdkDxSbk1L+CMVrvS+Dyq0kl7LqC4hfpQB7uwDuCQwQA4qCoB
	 UiA/Ll53m5+7RKHDTgT0136wPZSx5Sxeg1sfwe3sybSfuKWqTDCsXwQGPoKUVA5op2a7O
	 uVyq8HDckMENxgwLzGTBXcbco6R1JbV6QDPRH93BLGzVWXM8PSFAD5A6JfrCylRUP+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647120;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Ax2Rxadjm8v6pbS9uj8BjMy/KEx+xaBOZmGXUQF/MCE=;
	b=2LmazPl1l7iGqlg94XvoCarX6NtBarsMOw8Wo3pmFVLs5VjnjrX99hxqeLgDfobctZtl
	 I1qUM7dpol/BincJWTDzAqQZSJjPszBzm3/YOZNVrALefCAyXazdDWWH4cOWzS9Un6PnW
	 rWDHZvKEPYh0j0rG7vzE9QGERm3xgVrPgvbu6tVgoaq7Gw62GPmeL4W8ZOTxN6PHXx3m2
	 OzbGx8AWrHHzU3tHh/R4WMOmJ5Xa6Ouxb9nt6j0V1Mn6w+s7tsky7mNi63dXFjRi1JNco
	 5mIUEAYIVTuFvufcknLV6q25xYxJSlWxnKlVHI7Bb5AnyoVu9ZBOjB4BlZPCkel4ysA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=eQ1GVZee;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA02606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=eQ1GVZee
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798647117;
	bh=asJJSlcSbjSHDN6ud4YUy2pXkTYdvpRFlsmFcOT2SB4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=eQ1GVZeeW+z1uYYTjAloShgcD4siMBjPLdVrqtiNGJhifgLiVgm8Mp8leUOQu8usf
	 42sq9MZgPy0EstibVnWVtsxs1n6+zHZZg2xkPT+XJXp7w9+mcOloSXOgckfcZ8DdEV
	 UptI04CEo10LvhkzFl5xgyPiloABLf1wu7WwytCw=
Date: Wed, 30 Dec 2026 17:11:56 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: David Laight <david.laight.linux@gmail.com>
Cc: Willy Tarreau <w@1wt.eu>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tools/nolibc: fix the multiplication overflow check in
 strol()
Message-ID: <d5d3b730-27de-4008-ab30-a1edc7eeda4d@message-id.t-8ch.de>
References: <20261219-nolibc-strtox-overflow-v1-1-14f1460799bd@weissschuh.net>
 <20261220075925.47b4482f@pumpkin>
 <f8a2e0ca-49da-45b0-bed5-be453e14a4ae@message-id.t-8ch.de>
 <20261227145240.10a197ca@pumpkin>
 <87fb5240-b099-4a70-b3f9-85b2ad8c8696@message-id.t-8ch.de>
 <20261227180931.34a4f8b2@pumpkin>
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
In-Reply-To: <20261227180931.34a4f8b2@pumpkin>

On 2026-12-27 18:09:31+0000, David Laight wrote:
> On Sun, 27 Dec 2026 17:41:31 +0100
> Thomas Weißschuh <linux@weissschuh.net> wrote:
> 
> > On 2026-12-27 14:52:40+0000, David Laight wrote:
> > > On Sun, 27 Dec 2026 13:59:39 +0100
> > > Thomas Weißschuh <linux@weissschuh.net> wrote:
> > >   
> > > > On 2026-12-20 07:59:25+0000, David Laight wrote:  
> > > > > On Sat, 19 Dec 2026 15:05:05 +0100
> > > > > Thomas Weißschuh <linux@weissschuh.net> wrote:
> > > > >     
> > > > > > The 'val < old_val' overflow check does not properly handle
> > > > > > multiplication overflows. Depending on the multiplied value, the
> > > > > > overflowed value can still be larger then the previous one.
> > > > > > 
> > > > > > Switch to explicit overflow checking functions.
> > > > > > 
> > > > > > clang for sparc64 emits a libcall for __builtin_mul_overflow().
> > > > > > Add a helper performing an explicit multiplication overflow check.
> > > > > > 
> > > > > > Also update the testcase to use such a pathological value.    
> > > > > 
> > > > > I think you should test decimal values near 2**64.
> > > > > That is 18446744073709551611 (ULONG_MAX), 18446744073709551612
> > > > > (ULONG_MAX + 1) and 1844674407370955120 for the sparc64 code.
> > > > > There may be worse examples in other bases.
> > > > > 
> > > > > I think it is enough to add the check:
> > > > > 	if ((u32)(val >> 56) * base >= 0x100)
> > > > > 		overflow = 1;
> > > > > to the original code.
> > > > > The multiply can exceed 2**64 by at most ((1 << 56) - 1) * base
> > > > > so if it would wrap adding that plus the digit will always generate a
> > > > > smaller value that the original one.    
> > > > 
> > > > This is still only an approximation because it truncates the lower bits,
> > > > which might be the part which leads to the actual overflow.
> > > > We can't err on either side of the estimation, it needs to be an exact
> > > > check.  
> > > 
> > > Indeed, but the amount of the overflow is small and is picked up by
> > > the check after adding the next digit.
> > > While the 'builtin_add_overflow' check can use the carry flag, the
> > > multiply one almost certainly has to generate the double-length product.
> > > (although it can 'or' together all the high words).
> > > 
> > > This is what I meant:
> > >                 old_val = val;
> > >                 if ((unsigned int)(val >> 56) * base >= 0x100)
> > >                         overflow = 1;
> > >                 val *= base;
> > >                 val += c;
> > > 
> > >                 if (val > limit || val < old_val)
> > >                         overflow = 1;
> > > 
> > > Seems to be ok.  
> > 
> > That doesn't work for strtoll("4100000000000", NULL, 36);
> 
> I wanted to make the shift as big as possible to make the literal (0x100)
> small.
> My thought was that it depended on the base, but the max depends
> on the square of the base.
> Since 36**2 is 1296 you can shift by (64 - 12) and compare against 1 << 12.
> As in:
>                 if ((unsigned int)(val >> (64 - 12)) * base >= (1u << 12))
>                         overflow = 1;
> OTOH you could shift 48/16 bits, eg as:
> 		if (((unsigned int)(val >> (64 - 16)) * base) >> 16)

Let's do this. Thanks!

> (if intmax_t isn't 64 bits other things will break...)

For nolibc the general ABI intmax_t ABI problems don't apply, as nolibc
has no ABI at all. But yes, this is not going to change anytime soon.

(...)

> > There is no hurry here, especially as we are in the middle of the merge
> > window and Danish's patches for the same code are also under discussion.
> 
> There is also the question of how conformant this code really needs to be
> for error cases given the use of the nolibc code.
> 
> Of course, if you intend the the code to be used for more than kernel testing,
> then fixing the error paths makes more sense.

The code is indeed used outside of kernel testing, for all sorts of
usecases. So we want to be as conformant as makes sense, considering the
constraints.

> But that requires better support for multi-file programs :-)

Not as a hard requirement :-)
Nobody has complained about this so far.

> > > It is a lot smaller than the code gcc generates for sparc64
> > > using __builtin_mul_overflow().
> > > The same is going to be true for all 32bit arch as well.  
> > 
> > As there are a not so many possible bases we can also just have static
> > constants. The compiler can even calculate them.
> > 
> > static const uintmax_t multiplication_limits[] = {
> > 	[2] = UINTMAX_MAX / 2,
> > 	[3] = UINTMAX_MAX / 3,
> > 	[4] = UINTMAX_MAX / 4,
> > 	...
> > };
> > 
> > (Or with a macro)
> > 
> > That would be a ~300 byte lookup table. Better than an equivalent
> > switch-case block.
> 
> Yes, I did think of that version.
> I also bet that the only bases that ever get used are 10, 16 and
> possibly 8.
> And most of the time 8 is used it is a mistake!

Yep.

> > > I didn't get the corner case correct though.
> > > You want the values just above 2**64/(base - 1)*base.
> > > The existing code gets 20496382304121724017 wrong in base 10.
> > > 
> > > David
> > >   
> > > >   
> > > > > I don't think there is any point having two versions of the code.    
> > > > 
> > > > The __builtin_mul_overflow() is the only actual version.
> > > > The code generation by clang on SPARC64 is just buggy. Especially as it
> > > > works on SPARC32. But I'll see if I can coax clang to do the right thing.
> 
> Hmmm... godbolt doesn't have a clang sparc compiler and I've not got the
> cross compiler downloaded.
> But if it gets it wrong here then all the places that use
> __builtin_mul_overflow() are likely to be buggy.

With 'buggy' I did not mean that the code is incorrect. But on SPARC64
a libcall is emitted, while it is not on SPARC32.

(...)
