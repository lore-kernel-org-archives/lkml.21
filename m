Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878987;
	b=K9oSRzFJ1h8gWSc8itM2WuJtCUDiRJEkGJvtd1xbY2JDia7TxIssF0PxTjeGW4WUu3Zh
	 ijxmEBs920xFNIJ67kVnIABZxai4Ff3XYIxdozaLTu+ceTe3wcjquvNDrU7SUiEEIuc86
	 Eq0pHKso4YRmXzZWQctsnd7sumAUaNY4/DK3DjhrMrGmUBDbpweUSWeWJcSPqqO8qneXt
	 6veL+KUlVumdWF8HNRwV5WYrC1KDX+wLWsOGaIRpLGLlwF8NWS+Qh2Whv516D7+mF2tMQ
	 eD0rzh67xZCcokxNhLWLJxlFdM+YMRLwjYxGwbgSgYUPelKuKCLhJz81AfZrHYgAiLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878987;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ESvYZKFg3ETr3isxD0ZeYOQr+um7TAkVcJiKjBQSoIU=;
	b=P8vGhojbobIE0V1o7beAS/3mceX7DJsqWuOh+RvzwZMU/TbRfhIUsmybgTefdcvwCQFb
	 dv2Preb9dpWcffvJ/taYoq6wXUc3N9m7fSa1VBPfZze7gh9JBrUyvA2r7WuFwvHqjIVXS
	 FNy9282tNOT92C8nmhQcZKU9ydYyTmugz/YjhtHoOCH20R2ZISainjdeyFREOvA3Nhk4G
	 ABwF0I5Dafj4WDQ5SlG3XfMVfFwvzIfmveR/3ZJIW6CImRfHzvqO54l3rpE3gp17+ZHC+
	 JnYOjKRu8Uyr6QKjz8fyWFQOdDQpcLN1uCv8zZgFvFsfZUVK/iNCAV5zhZFU4Jn0TZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvToVLzY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 730DA606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvToVLzY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B6501F00936;
	Thu, 10 Dec 2026 05:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796878987;
	bh=ESvYZKFg3ETr3isxD0ZeYOQr+um7TAkVcJiKjBQSoIU=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=hvToVLzYDdwUmfbRg8aNQKNbrSoNt0LBqBHe0lMVBcrmM85qxUPM0R7MHjK5jXsGT
	 pQ1Eh6aGdILpv0ziJAkKcOD5rRcGEkLlLignHlj2qEOCopb+DjwG3lB3w3sAJgZIE+
	 l5elhtwntprdkoPOSttDrJCTTPWDOWXhnwXKFWftxhwDVXsW5Y/tdqlrDi4BirzqaG
	 zMmam6SysvHdqBkZzM0U/0HH4QHtKqHZ5aDs/rv9wcB18/QcVN7mhZUt/x12pgPn/A
	 y5kfPk4FPEA4KzSjmc224BKOY22BJUinabDQ1ZuSdSvPo4/No/KMp6Y/zlm2MwbjlB
	 R4EMgsia491hg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id BCFD6CE04F8; Wed,  9 Dec 2026 21:03:06 -0800 (PST)
Date: Wed, 9 Dec 2026 21:03:06 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] x86/nmi: Enable panic() when NMI handler runs too long
Message-ID: <9d803ea9-e251-4af5-88df-251d88493aa5@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <12a8439a-c11c-4f18-82b0-f154914c8151@paulmck-laptop>
 <20261210015005.GFaxoFTeSfNEHX_YDb@fat_crate.local>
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
In-Reply-To: <20261210015005.GFaxoFTeSfNEHX_YDb@fat_crate.local>

On Wed, Dec 09, 2026 at 05:50:05PM -0800, Borislav Petkov wrote:
> On Tue, Dec 01, 2026 at 11:06:40AM -0800, Paul E. McKenney wrote:
> > +	if (toolong_nmi_panic && duration >= toolong_nmi_panic)
> > +		nmi_panic(regs, "Panic per toolong_nmi_panic");
> 
> I still don't like the aspect of specifying an exact number of msecs: every
> box and perhaps every NMI handler run executes a different set of
> callbacks/handlers and each handler can technically take different duration
> each time it is called depending on how much work it needs to do and yadda
> yadda...

True, NMI handler durations can vary.

However, the cases in which we have used were anything but subtle.
We are talking about NMIs that run for more than ten *seconds*.  That is
well outside of the variations you quite rightly call out above.

> So how about we try to be a little bit slicker here: we do record the max
> duration of each handler.
> 
> Now we can say: if that handler took excessively longer to execute - duration
> which is not normal anymore - say, perhaps, if the current duration is 10
> times higher then the maximum duration for that handler, then we panic?
> 
> The idea being, yeah, so this NMI handler runs for X msecs max. So if it ran
> 10 times more - 10X - then something is completely out of the ordinary, it
> went off into the weeds and we can safely panic because it is not coming back.
> 
> Hmmm?
> 
> I.e., my angle is: do a scheme which would work for most machines
> automagically. You don't even need to configure it from the outside.
> 
> How's that for a fun game?
> 
> :-P

It could be exciting.  ;-)

I am all for self-adapting and self-tuning systems.

It sounds like you are thinking in terms of collecting data during one
run, rejecting outiers, then using the resulting limit for future runs.
But that would be tricky to keep track of, given variations based on
hardware, kernel configuration, workload, and the like.

Or you might be thinking in terms of tracking the minimum and maximum
encountered thus far, and then complaining if the ratio between
minimum (or some other statistic) and the current measurement exceeds
10x and the current measurement exceeds the maximum thus far.
(Or maybe exceeds it by another 10x?)

But this comes back to the NMI-handler variability you called out above.

Suppose I made the timeout be in seconds instead of milliseconds?

That way, the variations you call out are way down in the noise, and it
becomes quite clear that this knob is for extreme situations, such as
our NMI handlers that ran for more than ten seconds.

							Thanx, Paul
