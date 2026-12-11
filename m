Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022420;
	b=B1y/Q6wKIxNY/lKn2UIaKz/N/acFkouzFUoKPiqF2CtP9Y1k8OC0LR6Y208++iH7hyIl
	 smBYWjfSDdvufJlGyNSYXVWh6mu+Cw8M8WXa+PW2nWue8akf0xnN0HJ8HxKuTEchZo7tT
	 XgNuyKmcvx7KRfodxfxZpIVPOgiNPGX5E88H+h7vxlVOSoqIoPIJPDgdnpgWZ+dhWTTrw
	 vWrzip0ZD/zKYPsl3j7mtTg5mQUUeUI0XnM/IwW1xdH3dqlHptQOrDVGc4Gf/HrzntFMw
	 iaaNjc4TMPxF/0vQuiUAtowBqUeXTs0cFDxEI95jIDrEmTAoQKDeGk6TQDcPmF5pECQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022420;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=c4zeDVPdM6kSgsIf89uCA4FcMZ8kyYEZch2XFF7574Q=;
	b=Ofj1q/9tliqCjYOgxtK8Zq9seU/b1fwjr7/vuU4DAyd5joPZ3Tf7TfnM9iNXmpPH1JCQ
	 0YCJ+2KWnu80gXbYviu9hPih3nMuCrZDqh6rQRObg4lF4xnMijc/a2kNJgtaxxIc1v3X7
	 ONkpStqshR08ilygeCH+nOTJkouTSFnbKekOrJ9SG30yjc8jXoT+zOXmD86qQq7q/1w39
	 egkuy6PTbM24JazwoU6byNvnuD/7sUZGGfql3Abxr0VxMdP1+VaRkcXIQo3hFEaZenjLo
	 LGjON9vG/MvxQ8yOcutCb9KSlulyv7Pg1DLPf16CSox4uxxXBDylucNyWiFE+l3w75Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HMqxWmd2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C1E3606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HMqxWmd2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7C581F01564;
	Fri, 11 Dec 2026 20:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022420;
	bh=c4zeDVPdM6kSgsIf89uCA4FcMZ8kyYEZch2XFF7574Q=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=HMqxWmd2TNplMxbKQUAmZ/Db3otdDEBqQ6lH115TwSVj/kMpQsJ5Y0XMybiEju5PC
	 KdT4cXs2YrG7IqbCdFX77z5jgcLqbvLoKPngG+PUQG99XS68hWbq4DVRVwHb/9aYm3
	 6x8anZZ6zOUjxQw8NBVJ3uNa8KhmpJfDSvTpT695twCZZWzWC9fgxK4m8oDIRihDwG
	 UTqRRKBaMiuTq7BEYmsTHV8MrOwOA4d+YLWIi+/s9ghXfx2ho+9UmAmvRrBFtJid7C
	 Cw+2UIMIJ82JKpi44+zvc0s4RHDiTb5apgZsjaIkPh8h0ZjdZKN0+vA00BgZetxMqj
	 HVmuPbUcl3Yew==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id AB4E5CE04F5; Fri, 11 Dec 2026 12:53:39 -0800 (PST)
Date: Fri, 11 Dec 2026 12:53:39 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] x86/nmi: Enable panic() when NMI handler runs too long
Message-ID: <048ed6e3-0edb-4ae8-950c-816e560e05f8@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <12a8439a-c11c-4f18-82b0-f154914c8151@paulmck-laptop>
 <20261210015005.GFaxoFTeSfNEHX_YDb@fat_crate.local>
 <9d803ea9-e251-4af5-88df-251d88493aa5@paulmck-laptop>
 <20261211023816.GEaxtiGMTH0ij_CzXN@fat_crate.local>
 <c0995921-0f1f-466c-a163-3959eed8a978@paulmck-laptop>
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
In-Reply-To: <c0995921-0f1f-466c-a163-3959eed8a978@paulmck-laptop>

On Thu, Dec 10, 2026 at 09:18:32PM -0800, Paul E. McKenney wrote:
> On Thu, Dec 10, 2026 at 06:38:16PM -0800, Borislav Petkov wrote:
> > On Wed, Dec 09, 2026 at 09:03:06PM -0800, Paul E. McKenney wrote:
> > > However, the cases in which we have used were anything but subtle.
> > > We are talking about NMIs that run for more than ten *seconds*.
> > 
> > Without knowing anything about it, this sounds to me like misdesigned firmware
> > crap. Like, being completely void of reality check.
> 
> Yes, you are right.  The *NMI* handlers were just fine.  The reason
> that they were running so long is that they were in turn interrupted by
> completely insane long-running firmware handlers.  :-(
> 
> And that is what we needed to debug, those firmware handlers.  Catching
> them shortly after the enclosing NMI handler completed did allow people
> to do that debugging.
> 
> > > That is well outside of the variations you quite rightly call out above.
> > 
> > I would love to replace that gunk with our own code.
> 
> I would love firmware handers to not run for even milliseconds, to say
> nothing of tens of seconds!  But here we are.
> 
> > > That way, the variations you call out are way down in the noise, and it
> > > becomes quite clear that this knob is for extreme situations, such as
> > > our NMI handlers that ran for more than ten seconds.
> > 
> > I'm proposing a very simple scheme to start with:
> > 
> > let's say that abysmal handler runs for 10 seconds. We record that as the
> > longest time a handler can run. We know it is the longest because on the next
> > run, if it runs for 9.5 seconds, then it is within our made up limit.
> 
> Again, the abysmal handler is *not* an NMI handler, but rather a
> firmware interrupt interrupting that NMI handler.  The NMI handlers
> themselves were way sub-millisecond.
> 
> > Now we say
> > 
> > 	nmi_panic_timeout = 10 * max_duration;
> > 
> > that's 100 seconds.
> 
> From where are you proposing getting the value for max_duration?
> 
> Me, I would use a larger number than 10, and spitball max_duration at a
> few tens of milliseconds.  Which gets me to the cutoff in the tens of
> seconds.
> 
> > Is it insane? Absolutely.
> > 
> > But it should still be an impossible limit even for a handler that runs for 10
> > seconds. Famous last words.
> > 
> > So we set it to 100s and whenever a handler goes off into the weeds and
> > forgets to come back for lunch, we panic.
> > 
> > Or is that handler never going to hit that limit and then slow down the
> > machine for 10 seconds constantly and the whole limiting won't help?
> 
> I could replace the kernel boot parameter with a hard-coded five seconds,
> if that would be better.  It is some orders of magnitude longer than
> the longest legitimate NMI handler execution that I have personally seen.
> 
> > Or should we make the multiplier configurable with a sane default?
> 
> Again, how are you proposing we calculate max_duration?
> 
> > Hmmm...
> 
> "Hmmm" indeed!
> 
> I am back at offering the current patch, but with the cutoff in seconds,
> specified as a boot parameter, defaulting to zero which means "disabled".
> I am also happy to keep it at milliseconds, given that a 200-millisecond
> firmware handler interrupting an NMI isn't exactly within the realm
> of sanity.
> 
> And with more in the commit log.

Apologies for the previous uninformative commit log!  The updated v4
patch may be found here:

https://lore.kernel.org/all/0a6488fd-9bbe-4196-9505-ee018b7f4fe7@paulmck-laptop/

The key point is that this patch is intended to help debug firmware
problems.  Yes, it could also be used to find problems with NMI handlers,
but that is not the main goal.

							Thanx, Paul
