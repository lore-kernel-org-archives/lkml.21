Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372184;
	b=BqyGQBG5vB7H4XByEMHeC4yo8iOf5kkdhBZx5B+od6VpmwEFkRYv9un9qAm2RFce3wp0
	 mgsIyebH4pomErNAgOzPVvk26GOZyRMWEPGnNVVM6d3CuMHwomjUCfkZW4oTZj4SnWKO+
	 YZ9WwYLdAmyzjguRy0fbDYvauKWfM1QTRiawGcZ20axHL4RSQwAR2c8vj3v8lB5t/kqCm
	 6tafejbb6cJE1pDCTLKtjqZ2pqZ3O4Acl2NCrvBlziR0eeVMmf2NUW4SLI1hmCzuSl7RO
	 mwumGNx4YyJJBzC7fF0Yd2yg6RD1kZdjVXg0Hs+E7O369qJn+Cpw9bd5gFmFs61/kpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372184;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=KVbUV/Z6SpQ/c7O8Ne7m/9UKJnfwQwsQtvQzTIogHS0=;
	b=L72gPHV8V4+FrAfWkhiKHWQkfkCVEVCRK3kgGTK0OPju6890rR0pQgUXXyD5CJodshT6
	 D9KezwuSfsk/QidjwX1bFOft82vvFjx7TIa9JyjyNVDZq13ZOTHKXnYoyZaHyCj2j3vLh
	 l+9PBqTiGlo16cgpjxCgGk4AYO0shnrFLRvEX/akxWs5ad7NfPbHDUscQfh6c1ri3/hsQ
	 t7fTirrjM0M8kJT3aFr0iWUFwx3EOp1beih9hTKbx9F6FxZgLG5QYiwfsIM/d2FLkImMA
	 lB3VlpQFczJ+uhGVr4u6L8mUz+ZC2v0IWrV/1lxMaOD0i+H2q9bp9gcSbrgOtOpYOCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzwVetRJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4614D606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzwVetRJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAF781F01564;
	Tue, 15 Dec 2026 22:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372183;
	bh=KVbUV/Z6SpQ/c7O8Ne7m/9UKJnfwQwsQtvQzTIogHS0=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=SzwVetRJ93p7kUHwLDBSAqN3qS354xfkGNK03bKGyr3mIA9voFsXJPD2BJwk6/sZ7
	 Cc1CvKTAyDHb0XaUnumaN6YHZfarSq5In64MdSPW7nkpe+FjKNX32QTtQrLOxFiXP3
	 yRYHGTV38U11l2u2iRGR94iMloHqI+ktwbanYp9c4f6Xuu4czwdd2Id6gliCK7U8Le
	 5o8f80J76nXyphRFkppPI6LWkSmHnYiN7/Jy52JA419X5H3ZvQKzNKb44SH3JVsdXQ
	 q5QUISP0sf3qsE5D4UVp9OsJ+0g8iNetTuhKcsv8dzf7seM73mAQBQr2lJGch0D9Cb
	 mTjhahDMBAB2w==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 873F7CE09D8; Tue, 15 Dec 2026 14:03:03 -0800 (PST)
Date: Tue, 15 Dec 2026 14:03:03 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] x86/nmi: Enable panic() when NMI handler runs too long
Message-ID: <10c454be-079f-4c57-8b83-97b981c25f64@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <12a8439a-c11c-4f18-82b0-f154914c8151@paulmck-laptop>
 <20261210015005.GFaxoFTeSfNEHX_YDb@fat_crate.local>
 <9d803ea9-e251-4af5-88df-251d88493aa5@paulmck-laptop>
 <20261211023816.GEaxtiGMTH0ij_CzXN@fat_crate.local>
 <c0995921-0f1f-466c-a163-3959eed8a978@paulmck-laptop>
 <20261211213013.GCaxxrZRRza8QUy520@fat_crate.local>
 <8dbd0eb3-8e51-4097-979d-52039a4ce10f@paulmck-laptop>
 <20261215172239.GBayF3X4N_D-2d8UmH@fat_crate.local>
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
In-Reply-To: <20261215172239.GBayF3X4N_D-2d8UmH@fat_crate.local>

On Tue, Dec 15, 2026 at 09:22:39AM -0800, Borislav Petkov wrote:
> On Fri, Dec 11, 2026 at 02:18:28PM -0800, Paul E. McKenney wrote:
> > Yes, plus correlations.  If we have (say) 1000 systems, and we are getting
> > too-long NMI handlers on at least one of those systems every day, then
> > after a few days, we can look and see if there is a pattern vs. revisions
> > of whatever hardware, firmware, or software components those systems have.
> > That can give us a clue that we might be able to dig into dmesg/kdump for.
> 
> At scale, statistical debugging. :-P

I have been doing statistical debugging for more than 35 years, and at
scale for the past seven.  So much so that statistics was one of the
most useful classes I took back in the day.  ;-)

> > Fair enough, and I am buying.  The full-house remodel should be done in
> > a few months, at which point I can resume travel.
> 
> Niiice.
> 
> > I cannot say I love that boot parameter, but I am forced into a love-hate
> > relationship with it.  On the hate side, someone somewhere is going to
> > set it too low and report a non-bug.  Maybe we require that it be either
> > zero (to disable) or at least 100 (milliseconds)?  On the love side, here
> > at Meta we can push a kernel boot parameter change out to 1,000 systems
> > (to say nothing of 100,000 of them) *way* faster than we can ship new
> > kernels to them.  Of course, making this setting available via sysfs would
> > allow even faster changes, but I am not that brave.  Not yet, anyway.
> > 
> > Also on the love side, the too-long NMI handlers can trigger other stall
> > warnings and have the not-too-long NMI handlers can have different
> > values of max_duration.  The ability to tune the cutoff allows us to
> > trade off false positives on the one hand against confusion from the
> > other stall-warning mechanisms (CSD lock, RCU, lockup, ...) on the other.
> > 
> > Thoughts?
> 
> Well, 10 seconds duration is too long no matter from which way you look at it.

Agreed.

> then, when you give users a parameter and you already limit it from the getgo
> because they should not set it below a certain threshold, it already tells me
> that parameter is not that useful.

I currently do not limit it.  I was instead offering to.  I am happy
to leave it unlimited if that works better for you.

> And it sounds to me like outside of Meta it will have almost no use.

Meta is far from the only hyperscaler.  And lots of organizations have
or rent well in excess of 1000 servers.  So its usefulness is unlikely
to be restricted to Meta.

> And this parameter is for some stupid BIOS bug which probably will happen
> again only in 10 years time or so but what do I know.

Your experience with firmware must be much less "interesting" than mine
has been.

> So I still don't see the usefulness for the broad audience...

I *can* see how it might be annoying to firmware developers.  But how
they feel about it is their choice.

Look, this patch finds issues that either require long-duration CPU-bound
testing or inspection of firmware source, the latter not being generally
available.  Being able to detect these issues while running production
workloads will make the world better for everyone.

							Thanx, Paul

> Hmm.
> 
> -- 
> Regards/Gruss,
>     Boris.
> 
> https://people.kernel.org/tglx/notes-about-netiquette
