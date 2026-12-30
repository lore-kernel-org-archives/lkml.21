Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611714;
	b=E3rnVIC6ueXORWfrXaVIiJ4J9+nbthpVL4tNvRfoBnCeSMrOGgPh/4kwYz8Gp3PTryVr
	 lhxhrkZxxHtJEpHVmDm6syuvL5JPT/WAziMIC82pomcjzQKLsfJ0JirazTyflN7H69PJo
	 K2zWw77wP2c2r1ZHLO680TMquGi/vQDSsvX1vQvYhXMhQEodt9tIRnh0WzgxFQ4ybiKxD
	 LLJUIzKrgu0DEEEdjMmQaN9HOdrxa/HnkyKpCRIex0kcg73xr30xYed/YLrRm/K7dMiRC
	 lqE1aEUg+LojZp3xKzaaXvSFwyD8JRQlNafVDV37VTK1Mt4j7gAlzM++vwzS7uoIYFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611714;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0nxB5iGT9eTopXOi+6xqzl14yhfgBgUr/elan0c4sSE=;
	b=KdCoUwOYEEwe1aYINXNUhhOABdPyRt8yHEG11yQmKJP+Wxkm/TFaB3mFErkP2W1TMb0p
	 RfFG+4UI+zaWLWhGTjhN0n+FCW0MyaYwpz9ONfQ6/ME2IhyL/0LlZzyL9B/P0UJisLuHo
	 VyerFa+EoiPWx7gQz0dHb/t2O/vfgeq+/i0SgrTXnqqYXXCviZOVfYAedfBxD1YaTD9ND
	 v5i43AscV8Hns2+32jQGVTf+M3aSO+AnLx3xc+lrKa5SGljzdsESrp6g/xGUQpiLfbnnC
	 q43NjxTcQeQExpVqsHw1osmcnN2H5GWEnJul9TWrUQYOcRfF7TK1KhwFTOxRYWQ24lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6p1Tnk3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D53606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6p1Tnk3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B22B1F000DA;
	Wed, 30 Dec 2026 06:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798611714;
	bh=0nxB5iGT9eTopXOi+6xqzl14yhfgBgUr/elan0c4sSE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F6p1Tnk3/2Kaf7r/f/ikha7aAJyS6fKj4eeWJpumkbRTLbH0d7BmowKD+Ecf1Uyic
	 OM6EfOdLj0xvwoOql9jDCR/NVq9NKPiuphdlBUrrW58+e65PPtP2NhWHR15C+TXh4l
	 6M/7LfeJjljvazmFnaxhN7ieLMJx87XVQ43deLw2cs9jmbFitu5oh+OwJ5zkhOWPkr
	 9IMgTz5r6aW9hCPbMxeP2kipceGxedVoqzYWTFPeOim/3X9qFz9C5OTTf/JCqxAj68
	 e3l4jFQ/lob8WRWqL3KJ//Tlei8GNqumKih1fm72yVK2+v0C/cS7C6EvZ6eUq7HRe0
	 aMxBIcdWaUm2A==
Date: Wed, 30 Dec 2026 11:51:50 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Frank Li <Frank.Li@nxp.com>, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [GIT PULL]: dmaengine subsystem updates for v7.5
Message-ID: <azSi_gyaEHp36uC1@parshuram>
References: <azOCM0QFScSQPCC6@parshuram>
 <CAHk-=wgiK05gPZBURxCoJ9caGETZHB7fb12Le35vSgN35vDz_A@mail.gmail.com>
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
In-Reply-To: <CAHk-=wgiK05gPZBURxCoJ9caGETZHB7fb12Le35vSgN35vDz_A@mail.gmail.com>

Hi Linus,

On 29-12-26, 17:12, Linus Torvalds wrote:
> On Tue, 29 Dec 2026 at 01:49, Vinod Koul <vkoul@kernel.org> wrote:
> >
> > Frank Li (14):
> >       async_tx: Mark as Deprecated in Kconfig
> 
> This one is completely bogus and I'm dropping it.
> 
> Adding that (DEPRECATED) message does absolutely the opposite of what
> you actually want it to do: now it starts *asking* people about this
> config option, because suddenly this config option has a message.
> 
> So that's just garbage. Don't do things like this. That config option
> isn't what should get a message, anybody selecting it is what is
> broken.

Sure, will keep this in mind for future. I saw you moved to comment in
Kconfig, that looks fine.

Sorry for this miss

-- 
~Vinod
