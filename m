Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874489;
	b=bHKgxOuiDpTZYdsttKHg0pinV1pEU9zUCIPEwgt+LT3eupPaZjpIuYs0DXzLmOwKM0mg
	 WwuaD0qR8eAo5KHu6DbWdj1qJdXKYm6CcRJ87ke13PrQ/lXzkW258LjkM5G2GhTpB2Mwb
	 Ivc8Zu78BnhQY0JP2osQ11GMnT0MMLhlLLrxdcek83uxmPUq57YWn//KU0pd0CzZoeHuR
	 p6SUz0EAo8RW+mWlzMX+BAI7qLNABRLHuOlVppd9U2Q+vHiOaC3nRYwQMwth+6YMZYekx
	 46PDS3qfIP+tp5SJtENb4fH30HThz3543fa1+P7muI5NCtn6UaXiEmqRDM2GfR98IIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874489;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lm59j+zEUmdK499EAfEfCkUWgr7d+sk9V1l26vBIJVo=;
	b=AJ+UPB2+72U74hVjP18e2lGnUZT1PsFPxcH9eTvg7KPRAsr8x2UrPMcmIEVAm1PGKCNK
	 nzYk2qh47ikyQ5+kPiuv5Pmo8D27lcy+aeNCBcSppffLzq2ylE5V2twe3vWABK/kL+1Ec
	 O0YhfmIzkZflwA+CQBFVB1ErW/7Bm9WlNDYhUokB8/45QzeMyIXQpT4cyisNJIy5+sOUA
	 ORuaqVFpmEFKTR/+ykaOWMFDOwrJmGfqHMuDVNteNFLJ+u5okQTKW3IzwYVJBc+LVRjeH
	 iZRCs2obzknKKZiMGWVbTG3HaMpcPqYTVePuRIFLGi9wdKdkI062vxHb8Gzs0pWMbOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SsKDanZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D1F560AA245
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SsKDanZR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B72D1F00AEB;
	Mon, 21 Dec 2026 17:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797874489;
	bh=lm59j+zEUmdK499EAfEfCkUWgr7d+sk9V1l26vBIJVo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SsKDanZRvMlQ5HzRe3VlQh2OkYeRaQMjqVhiAfFB+qQNgKPIU/q5sWFV1vIZiIehC
	 J77a8/lhSAZDydidjpq/x2YDmMy8rNkvahRh/ebDSTF3oeBIGhMw2IBb8+s4QjYQL5
	 gLRBC276E+eTh9QYk7W+eRnv411SGcYUCkn/6ZQw=
Date: Mon, 21 Dec 2026 18:35:25 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Seth <langerseth15@gmail.com>
Cc: saravanak@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] scripts/dev-needs: document interpreter requirements
Message-ID: <2026122152-affluent-angler-9714@gregkh>
References: <20261221060026.34610-1-langerseth15@gmail.com>
 <20261221060026.34610-2-langerseth15@gmail.com>
 <2026122150-daily-pencil-793e@gregkh>
 <CAAY2dPnj4Ck=Tax0X7wpsSHbeb4LWt5rLHFb7tiDyOLJTiPySQ@mail.gmail.com>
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
In-Reply-To: <CAAY2dPnj4Ck=Tax0X7wpsSHbeb4LWt5rLHFb7tiDyOLJTiPySQ@mail.gmail.com>

On Mon, Dec 21, 2026 at 11:29:37AM -0600, Seth wrote:
> The script uses several non-POSIX constructs, including arrays,
> array appends, the function keyword, and local declarations.

Great, then just leave it as bash.

And please do not top-post.

> I've reproduced a syntax error under BusyBox ash, confirming that
> the script fails on some systems where /bin/sh is not Bash.

Where is that?

> I'm working on a POSIX-compatible version that preserves the
> existing functionality without introducing a Bash dependency.
> I intend to submit this as v2 after further testing.

Why not just stick with bash?  What's the problem with that?

thanks,

greg k-h
