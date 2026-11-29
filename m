Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960959;
	b=RXz7mWqT41Ss/Ff54ML2ja8lQhzjiHMNpPVr5EqETy/GXLm9TOP8gkD5+YPkomBaO7Y8
	 /0K52mmh4i9ICbp9vKmqJ/I5aCQMCq8X3t3cwCG/XtWRS71N7QrsY6annCS/MSWuoLdw0
	 mS74UV+3yAJ0wuGCw+t7SqB+BW/2I8Y4ojV94npKBeKsD6LwDJXOZD70cl6g4veItBEeP
	 eWNFkkKGkaSuLERa1PY6kNWf0l4U8qRGpvz4+FtemYKAMsqIhhZbjOL5/UzdhDOXHetbi
	 H5qbBIJZPO09Ev3BH7t86340TN1F6sYu+nXrR4mqTiLZiVjPd54ZTfAzY0f0CvYzMdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960959;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=z4Jw4c5YCfDcHhgHj37oLKO8hNuN7VWOzMj0ja+FQkU=;
	b=r521tYTFdfMX7ZFPDxOPfD6gTtrs5DXs89VpjIy4efBTbsWCyyUZEBuzrLCURJ932lVH
	 xytlXqiPvFpjk01PEvM7kSxWWahEkZinC1jpBvFsYVGEMxbXNXIC6MZjCBkUSuKgh1D2b
	 r4loAVKtAD4n7kZFg8lhS6ufZAo1MftToytRBv0apWevhlB3M4uqG59trcwkYfdW8SwZo
	 DNW4DsaJrz2i8SmYpBm/rTU99zAbTH8H9Kb5yAtV31+fMd6oxi7k91Gx1rK/bPU2aws4Y
	 fxFu+KFaDHijqhsx9rODWyqnEKPKe0FTy6I9fVsbNbVvLFXHwvNkKa27xFqrx6j0/Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJjgUwqW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C61F9606A31C;
	Sun, 29 Nov 2026 14:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJjgUwqW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10C5E1F00896;
	Sun, 29 Nov 2026 14:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795960959;
	bh=z4Jw4c5YCfDcHhgHj37oLKO8hNuN7VWOzMj0ja+FQkU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EJjgUwqW/sMctEUf9dOhRBHVLbqqzlcrJIIPsADbRHoAxjIy6jn02+BOWunuXqe1i
	 n2UYq8pPJO51w5wpWjPnXCvCSONT5WogRyYHrXOyUBX/kpP1rK78IInbI13VsAOWV7
	 tBhfJXHeCOMal/DccKo7S1Cg32QiN7OqkRLR94oG+fAoYFcFOjt0JiSXhHwTMo+voV
	 IQa4ybbLkkyRbZS+6YqfXPzbuEu4uLe1HYPmpqp3BS2yw+NnO4AweM6fmpvBzvlcNN
	 8Rc4fNmXZnIlyb4PLgyHtd9TD1Rf+mt9/Cw2PfKNUKK9UiLtrbNLv6yjHjzWjk6zsN
	 E9hyp7Vbz+WmQ==
Date: Sun, 29 Nov 2026 15:02:35 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Fernand Sieber <sieberf@amazon.com>
Cc: Peter Zijlstra <peterz@infradead.org>,
	linux-tip-commits@vger.kernel.org, x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [tip: sched/urgent] selftests/sched: Add a core-sched
 forced-idle DL server test
Message-ID: <awwwe-xwrom2dc-K@gmail.com>
References: <20261112161548.78189-6-sieberf@amazon.com>
 <179538776573.92412.6375274230600382710.tip-bot2@tip-bot2>
 <20261123153725.33870-1-sieberf@amazon.com>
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
In-Reply-To: <20261123153725.33870-1-sieberf@amazon.com>


* Fernand Sieber <sieberf@amazon.com> wrote:

> Hi Peter,
> 
> Thanks for picking these up. I think there's an issue with the split:
> sched/urgent has the two fixes and the new selftest:
> 
>   d2583cb03113 ("sched/deadline: Clear stale rq->dl_server when core-sched replaces a pick")
>   f4626e1c3c14 ("sched/deadline: Don't charge core-sched forced idle to the DL servers")
>   6d6fca38f51f ("selftests/sched: Add a core-sched forced-idle DL server test")
> 
> but the ranking patch went to sched/core:
> 
>   87a825f3c680 ("sched/core: Rank DL server picks as deadline in the core-wide pick")
>   https://lore.kernel.org/all/179542773720.92412.4774760214632371644.tip-bot2@tip-bot2/
> 
> Without it the selftest fails on sched/urgent (8/8 in QEMU, the CFS
> task gets 0-1% against the 2.5% floor), and passes with it.
> 
> Could you move 87a825f3c680 to sched/urgent too? If you would rather
> keep it for the merge window, the selftest should go to sched/core with
> it.

I've done this, thanks Fernand!

	Ingo
