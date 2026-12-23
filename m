Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061155;
	b=YjmRj09ZrLHqJA4jdlZMELTT89uZ3zSfvqqFP3x0pRQvU7mWM+8zXjNnfaS7ZgVA3neA
	 qrYdw43hw+aw2sN35sG4WGQHwymEuHvLEqFc/e9Cty+fSI46Ht1sJ0A03VLCgHXPQHfRi
	 ySXq7Qkq4MuGMoVkoPWzpk4aoqycyQMMjyGsKib+10Pk2Cev+7B3JMxr2Bds+nJZmIUqP
	 ndIHOyUQBpcQELcNH3IOfdZYon6flUOKT3OV2fL2P2+Gc7PDl8MBTpqw0USyLmuNXXCb0
	 PpxRS9bj+Ecug0X7p5AGwXeGUGJ2Wk7sraemW3c46OeuUtSkigWREG+/tctUQD4BwXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=n6r98ezEYeZ5UzGqfxDd1KFiLOXAy4gOcmAatYQ0Qmw=;
	b=qjLAExTwF6DAxABy3vYBqJdf40JayBzUFyX9wTe6jIGDdxqWkKrH4cTDo9MZx1mGFryK
	 JmZIHa4bHLZo7Hz4MKsZAnTE+UJOkr5EnpKBhEIyXkbQh01HuxvfFCbaawEvBgHtMBmJk
	 P71V2PTwsQWGxsJXcRY0bHt0EwDT+zwb1gB6K2OMUzJWLCyMmQxTms8uV70GvsWgxEWf4
	 Pr8xPmJ7UqHCVYgiYib41DrJLEk7b8Sh5houl6fqxEnWITh/WOeli2DX2f9NEl6lzdvxN
	 EjlsXjRJ7mMDMHfoCW4dp9uzhgVgXIyvlAyJEgYD0KG9iUPSMuk0n/j5k5VFzqcVsJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=minyard.net;
	spf=pass smtp.mailfrom=minyard.net;
	dkim=pass header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=Upr58mqQ;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4936A606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4936A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=minyard.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=Upr58mqQ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38abd922fc3so3560536eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:25:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1798061154; x=1798665954; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n6r98ezEYeZ5UzGqfxDd1KFiLOXAy4gOcmAatYQ0Qmw=;
        b=Upr58mqQdoUoYvb6A0DDfbXfHphKUexqiIAmdl7FJaBe9vI8irA/pSjCtDVt1Xm2Gs
         Ttu6RHeUaKDyRI4P58nAU+gHwFZE0gihtdpeQPE9RwB11eUm1ROXq2J5yXNNbVuurQGf
         fYQYqaSFXe0ocT8Z1RQHeHyOkMqyfqDlJp7UMIuA8Lh3tIgMk6rpJ4du+SVpJpq8zyoF
         uKXfsVzxLiguXNBiVquV8cCGMJn1GkjlL3PKMUjq3SUGJTHc4fjyShl7FpMdZP83tHMT
         Lep7icm0OWxP2A3NMXSN5bxBfNQTyX2BV57SXRigcnlt+p77K1jOeZ6/nh6XyV+peU7z
         YJ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798061154; x=1798665954;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n6r98ezEYeZ5UzGqfxDd1KFiLOXAy4gOcmAatYQ0Qmw=;
        b=jeCe0rooqKpUu8H9nkTNKDrptGWedzAlwptodnL9QcziVPlWvnBOf8ify3u7fAhfLh
         066EaD9xYnRZlI5gXe5cAt+9rtv7p4C74BHP6k3t8EPHOtLUI654IdDlZGG9M4ifsBYP
         KaNB5vrys6VXvtj4SNn4B+KHZKLl3oiqZMWSEloSRoQAkYkVsnHyR3xR+CXRSoWoa38i
         HAuCvMhmy7SJpnSuSvr7zuJ5FHns6gabkU9CDaTYrwqI25ZHQ74vWmDQP/Gf3kVGkAhV
         6CHZIY8oBi7aZa4mrmCLEdzwYivhxSxTPRb1oXe4OQqR/b6S/yofSWXAQhgFEemJBuXV
         7ASw==
X-Forwarded-Encrypted: i=1; AL+hErGUgnKaeRJNRwRFQe1HzF6jVinurjQpdkTQisQmfySoDYQTHsYF6lDojfZU1uJzJdmHDFcF1qbRPmBo1A8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAIyVTQYMqIhbsKYAebUmpU6x9ZF4ori8QpBIlSLeaybz2muCw
	g2jdNoLiangQkTDAnfbcWgkeWMWWT5Lw7abJhhYqZipmiTTeyVsUBKAeCYk7lWm5QHts+/hILgf
	MriWpuhw=
X-Gm-Gg: AZFdTZebSHeeGtwXc7BR3y4LwdizMdJV8a9Pt7CChPJL/TuKltL6c1YmlwI6aqbcvV2
	dS9FNwLosGQp4MYp0ipYpjtKpm92nuISRJFa/XXPp6c0D+9vmXuJgsOBQvdYqzPSBhC9oZPWQxa
	Xa3g8aori3iO9rFoMgG2/dexgyvttnNyWvegTsbLUXoU00nTXAkN0S0Kzq+0KLLRiX/tTnc+k92
	iR0emv1dUV0RngUnO0YtQwdxCi6+54ZNf9q5cvfX7agBTXpvrSW/BI8+5rxGn7/7s7ytkgIX8Bi
	ZxTZe0xbU9qDSa7PyOXgxVOpYmh8dc1+sdFAX/9M6MOgRCnP1GcjNi/YKiOP3Vs5f+HuNQ2BxiJ
	wKpjnqUlw7nnrjV5GyuBAKd/DY6XQUr+nuSFz6TytFlCY3bJqxgp+4eHOZCWZTR76t5qYIhq0Zl
	7BR1Rlu5CxjQxLdPmM/gRlk75ZkKRCDIwPWqWgkbp/r5vFVIOa1HdVOE84SYBElb/lXg74nz+/h
	mVuUemuwjh9YyqQpY1u04Eg2YQbqkw8pFVokFL0bHexbg+yEc74MMpj/6tzb9hiOWxwRI27noNQ
	8NDy6Y1Gq7wMBVlN6OuiXN25PvNptMoBj16B01zDuULQDNnkDQT5zUaoTgo1AXFyqOGgkINKO34
	VDGuYJ4qSr/l7niIzim1VJBuzteu/gwYOQYk0O5LvBKm0U9dS9Z0NUtNZLy0IQAaN+Qx3v+VqQO
	JGOsa9wY5/t5OXenuFamBoTnvmJd3gyzs=
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr8902397eec.10.1798061154117;
        Wed, 23 Dec 2026 13:25:54 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:2f32:e466:d3ef:5b82])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm7273320eec.28.2026.12.23.13.25.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:25:53 -0800 (PST)
Date: Wed, 23 Dec 2026 15:25:47 -0600
From: Corey Minyard <corey@minyard.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: cminyard@mvista.com, linux-kernel <linux-kernel@vger.kernel.org>,
	openipmi-developer@lists.sourceforge.net
Subject: Re: [GIT PULL] IPMI bug fixes for 7.5
Message-ID: <ayw8W6Q8j8GuTiBH@mail.minyard.net>
Reply-To: corey@minyard.net
References: <ayvbowP08WEK7QGd@mail.minyard.net>
 <CAHk-=wgwDwJU8N5RPbXLB6qsuM90zzw+xboM092kFD00TO1JMA@mail.gmail.com>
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
In-Reply-To: <CAHk-=wgwDwJU8N5RPbXLB6qsuM90zzw+xboM092kFD00TO1JMA@mail.gmail.com>

On Wed, Dec 23, 2026 at 09:55:47AM -0800, Linus Torvalds wrote:
> On Wed, 23 Dec 2026 at 06:33, Corey Minyard <cminyard@mvista.com> wrote:
> >
> > Note: My gpg key expired and has changed.
> 
> .. and you don't say where to find any new key.
> 
> Ok, I fetched the tag, then did a recv-key, and wonder of wonders the
> pgp key infrastructure actually worked.
> 
> ... but now I have a key that I have zero reason to trust.
> 
> It doesn't come from kernel.org, and it is only self-signed.

I did sign it with the old key, but it turns out that keys.openpgp.org
silently ignores these signatures unless you go through another process.

> 
> And the key github exposes in https://github.com/cminyard.gpg is the old one.
> 
> Please people - don't do this. You literally created a new key with
> those fancy new elliptic curves that aren't as safe as people thought
> they were, and it appears that you didn't sign it with your old key
> (or pgp "helpfully" stripped out signatures somewhere - it really is
> the worst UI ever created),

Do you prefer RSA keys?  I think I just took the default, but I'm fine
either way.

And indeed, these UIs are awful.

> 
> So what does that new key tell me? Absolutely nothing. It's a "Trust
> me, bro" key. It's *COMPLETELY* pointless. The old expired key is
> about a million times better, because at least that one says "it's
> still the same person". The new one is just a random number.
> Literally.

Ok, I extended the lifetime of my old key and re-uploaded it to github
and openpgp.org.  I will re-submit the request with the old key.

Meanwhile, I'll look seeing if I can get a proper key signed by someone
else.  I don't get out much, so it's hard to meet people to sign them,
and nobody I have actually asked (with the printed fingerprints and
everything) ever followed through.

Sorry for all the trouble.

-corey
