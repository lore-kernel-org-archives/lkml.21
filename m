Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027509;
	b=bcnW6vnYmMyB+OZtLgp5pmVDO/BSELsl+zZ1PBaCpZt+cSvBCxqNRPsQniU/hQ4EcdNL
	 jNQ+PnfN6yH6SRix0NjTeyWixL0V+fs9Aov3nJi6M7PsBYQBYvLdjJFYMqhslM1ONbXGg
	 /4TRFxwQoLV2uVKueEhexbjvxMko2AA2MoPeadTEr2bWbniy8T2u5hkjZFdnhrWSPkROw
	 qKmDVcyAoOPDNqzHcH3UAI2GLXdv4BzeQa7H96fzGvZ0XEYVNgftHMDmSxLioVOE07U8K
	 opUFJpIItPKJxDhgiUmt1p+fHWp2qvxZj0Q9yEynBBm31OJPnfl3B0+2FC8wNIosFuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027509;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=VLwcdn/l+DXfm8RJPmFCYkioHExgAFDN3821yi5lsH0=;
	b=HhnnD0d4bez7u7umEVzJTgE3xTwQxe9ZsZcyQwoCaoQp2fhXLcWd51gSXEzErSEhWbQZ
	 gGlZt+ZcjpjoyIy10rytHuiUK+aRwvUnVoSKqmyBlZ2YJkwqciWnniNrrGzB3sFelrtT1
	 tbSslTfEiCArjaDjxOkOVywpDKe0buMEASNFS/aJqAmVmTufMyJgNRMYEPXiVawEasPYW
	 Hx5Q3cm/b+Zcn2155cepczlJ0fkvk4kuTroBafL+4YG79RipqMsnaII4bgDAhwLEyNSmW
	 IrFmKz82CcmcOo5g67zDDWNGq4e4ER0+aMZzX8nK6XN4aVGLN6498ZGdFApYYj9idoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=az+gEzT5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 880FA606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=az+gEzT5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B33CC1F01563;
	Fri, 11 Dec 2026 22:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027508;
	bh=VLwcdn/l+DXfm8RJPmFCYkioHExgAFDN3821yi5lsH0=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=az+gEzT5GW/Voj8mnHE68OS5BdOqPZUh27AGUCpJ/ddJ5OuW0SHGmljGGcJ4Snxz/
	 12QAI21eVSsPnwsm98KmkQ5oHAIL0jsKBROjLmpdmXnDrjSRI1Tcbulwc62P3S5dOp
	 nn6AoOO5NTKE/DWdiS5umWobPcU6dzu+7QB8FVHfHjRkGEPXmm7THtm3EXHzTalV3M
	 5Cpj73rUdab20cAGvUArL72luLsJrchiUx83lY7mxgC5IHZwjLl85pgusy7p/GxMrQ
	 OEcW7d2bNARV+uQyfh9Y8P9T60QiWs9nLepA/BqsQ8GDXPN83UPzndX1W76esZgnJw
	 TQ3rg5Sne/Bjw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 6C9DFCE04F5; Fri, 11 Dec 2026 14:18:28 -0800 (PST)
Date: Fri, 11 Dec 2026 14:18:28 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] x86/nmi: Enable panic() when NMI handler runs too long
Message-ID: <8dbd0eb3-8e51-4097-979d-52039a4ce10f@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <12a8439a-c11c-4f18-82b0-f154914c8151@paulmck-laptop>
 <20261210015005.GFaxoFTeSfNEHX_YDb@fat_crate.local>
 <9d803ea9-e251-4af5-88df-251d88493aa5@paulmck-laptop>
 <20261211023816.GEaxtiGMTH0ij_CzXN@fat_crate.local>
 <c0995921-0f1f-466c-a163-3959eed8a978@paulmck-laptop>
 <20261211213013.GCaxxrZRRza8QUy520@fat_crate.local>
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
In-Reply-To: <20261211213013.GCaxxrZRRza8QUy520@fat_crate.local>

On Fri, Dec 11, 2026 at 09:30:13PM +0000, Borislav Petkov wrote:
> On Thu, Dec 10, 2026 at 09:18:32PM -0800, Paul E. McKenney wrote:
> > Yes, you are right.  The *NMI* handlers were just fine.  The reason
> > that they were running so long is that they were in turn interrupted by
> > completely insane long-running firmware handlers.  :-(
> 
> Lemme guess: RAS...

You know, I didn't find out exactly what aspect of what firmware was
involved, just that it was a bug.  As I recall it, the firmware developer
did not intend to consume that much time and immediately understood that
consuming that much time was a bug, but then again I was not directly
involved in that discussion.

> If this is on AMD machines, I really wanna know. You can send me private mail
> with stuff.
> 
> > And that is what we needed to debug, those firmware handlers.  Catching
> > them shortly after the enclosing NMI handler completed did allow people
> > to do that debugging.
> 
> Catching them by panicking the machine because there'll be enough breadcrumbs
> in dmesg/kdump?

Yes, plus correlations.  If we have (say) 1000 systems, and we are getting
too-long NMI handlers on at least one of those systems every day, then
after a few days, we can look and see if there is a pattern vs. revisions
of whatever hardware, firmware, or software components those systems have.
That can give us a clue that we might be able to dig into dmesg/kdump for.

> > I would love firmware handers to not run for even milliseconds, to say
> > nothing of tens of seconds!  But here we are.
> 
> Yap. Ain't never gonna happen because of how people think about this whole
> crap. We'll talk over beers.

Fair enough, and I am buying.  The full-house remodel should be done in
a few months, at which point I can resume travel.

> > Again, the abysmal handler is *not* an NMI handler, but rather a
> > firmware interrupt interrupting that NMI handler.  The NMI handlers
> > themselves were way sub-millisecond.
> 
> WTF?!? The firmware manages somehow - SMM or whatever - to interrupt the NMI
> handler but to the OS, the runtime is accounted to the NMI handler because it
> all happens underneath, or am I completely off here?

That is what we were seeing.  The firmware was interrupting whatever NMI
handler was running at the time.  Which was helpful to me in debugging,
because there was no way that all of those NMI handlers grew an long-loop
bug at the same time, especially those that didn't have any loops.  ;-)

> > From where are you proposing getting the value for max_duration?
> 
> I realize that dynamically figuring out some max duration won't fly in all
> scenarios.

Whew!  ;-)

> > Me, I would use a larger number than 10, and spitball max_duration at a
> > few tens of milliseconds.  Which gets me to the cutoff in the tens of
> > seconds.
> 
> Sure, let's make it static. Something insane like, NMI above 10 seconds means
> panic.
> 
> > I could replace the kernel boot parameter with a hard-coded five seconds,
> > if that would be better.  It is some orders of magnitude longer than
> > the longest legitimate NMI handler execution that I have personally seen.
> 
> That's what I am thinking too.
> 
> > I am back at offering the current patch, but with the cutoff in seconds,
> > specified as a boot parameter, defaulting to zero which means "disabled".
> 
> Are you really in love with that boot param or can we drop it?

I cannot say I love that boot parameter, but I am forced into a love-hate
relationship with it.  On the hate side, someone somewhere is going to
set it too low and report a non-bug.  Maybe we require that it be either
zero (to disable) or at least 100 (milliseconds)?  On the love side, here
at Meta we can push a kernel boot parameter change out to 1,000 systems
(to say nothing of 100,000 of them) *way* faster than we can ship new
kernels to them.  Of course, making this setting available via sysfs would
allow even faster changes, but I am not that brave.  Not yet, anyway.

Also on the love side, the too-long NMI handlers can trigger other stall
warnings and have the not-too-long NMI handlers can have different
values of max_duration.  The ability to tune the cutoff allows us to
trade off false positives on the one hand against confusion from the
other stall-warning mechanisms (CSD lock, RCU, lockup, ...) on the other.

Thoughts?

							Thanx, Paul
