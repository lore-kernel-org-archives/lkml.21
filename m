Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834339;
	b=T/XAWwBGigRuBqO9W+Pz+f5n9Fi6zHWmOYU7xQa8osKuTBiyJKKkfhaUC/ElO6VjIL41
	 yfCpO+mJJEtbJOeLERCmDO4S+cI1bRil5g9YO311TfQLvBJgnrLRW4tHUBXX1tTepwL63
	 pIKM7CQQQCvNI2fGYsUhubM4n82LjUkxmcVDEDciqABtv/V6NM6UxzIhE5NXp+NyI6/CX
	 MVTfXGjzja2SEkfuhxE/XCBs+RIsKTpZuPfDfxujORa2zIhGzduvCJMQewcxKYcYzAyou
	 uWYiFRYyBtn+oNHFBclv9qL9wjLie3HNYYEFQYEhIh6LT3TvjIJYeleoBCYHIvjQPBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8bkR9SWuUyNVWWruHwLf0Rl1ncyS79qtFsk5MqR6xm4=;
	b=h4YwQNlm8QYFbHDqPUjkgXZUf79JEjs0DAs5pmRcSpcPiCqQNnTm4ufRFQFXKe+IBui/
	 lKCaWf/ng1BAZynxtgM/cQ2KTaqEWleYZqU5Ld0Heat83LN1nW8+JYFJo1mC+NPmynqJ5
	 jCMEkJ7LsNIE/SSd6GqAqFuJA6IHMWzqkMDMgqPKP6qKYTIUEKUmG3kg+cdV5/cPHtL39
	 BYwuWLgAwVG60mneta9bc0z0mnOBlrFuSza0hBisBtt5K2iscCa33IlxfnNT3FT9htMfQ
	 6HJ92J/3gUv6q8ZU7bEYTZGa8V6KzOa4TwnnoLVQ91Db5C1MG3ZtV9n1a7pskxNhhPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="aqg/UYB1";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10DE606A693
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A10DE606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=aqg/UYB1
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1032627f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796834337; x=1797439137; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8bkR9SWuUyNVWWruHwLf0Rl1ncyS79qtFsk5MqR6xm4=;
        b=aqg/UYB12pfd52S7xY/lv3j8/oLsW7fJ3p0bXHagJ8R+ivn4Vz1dlSdkbFZAZeG5xe
         anmWLPID0n0aZpV6uFHyTXdYQVsYVn9EeO442QIc4bN9m3TjdolrvEN1ybP29BtHr3hA
         n2qDJ2ZBNGsS9pN9ir6dQklsNtvIlCyLnBA79WdnfVFe/Lf3RgbcrdSB0Ra6kPOLZpl2
         4bKDWPjVJSEvAPBK7gUS80i13RyJY/fFOs7vMAsiYRldoX2Oohl3LFZeqYCurkMeIkgT
         wsWamE/MOzJ08FXKFLU3CM3QQ3SjGi8Hj5l6siRB8cCct8xfKTUSL1JhBmzs50QqhDwF
         hjzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834337; x=1797439137;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8bkR9SWuUyNVWWruHwLf0Rl1ncyS79qtFsk5MqR6xm4=;
        b=egkcqog0sFycupUVlnlybKCZJkXwQsGLATfyJfXjzVq9GYExkJ20hUksVWO1JSWzmW
         QF2vhi2C/l96QlBws9XUV1RoyROqBr/z01HJAhQY1AyHJub6bd7QD8x73CkdqnN1GEwg
         AZ4ho+gxc6CxLq30P3eyxp/3WWS2iuZDfT+hYy/Faf1nib/v4OFWPNOtx3456tfQ96Vd
         KrBTihvrlIalVyXiUlR9Vx/C6G6GCIlo0AD5Y4q6oHeq7WMQVgJg9LdCXBHrwVUcbevc
         zXRNhEN6Pql16jyLigIRNVsmfz+RBleTnDBW17+YEiZJihE8p3xGyZYAqjQl7O+AFWZm
         5U0A==
X-Forwarded-Encrypted: i=1; AL+hErHbuDI9q/qO9MAyzq0m5vhLDb257qsqGBgHNBOPyFpk9pseoJDq5UsQLosM3BoYzvWyftQIOKUsHvvcf9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXTGWaub2H3SP04FdwqXa1kiAO7N392w/SmBiptPXmQ3It1y8j
	kMj+K93clNQZrPVRrYNzbggFCEzGYKbLi5YAhd4QmohLm4wUZUcZQxq3t2WwaK/kON4=
X-Gm-Gg: AZFdTZflSVm6dbEoMiHM7NwK/eLh4hPcn+gOT7QhxGPnlXz1m/9tMmRZVzOfJImMRWJ
	KAKSvDgXu1noDim00T+g24f5Q/2/xMMcPaUkAwFBiyrDgfwRjluq+3u9BORhAzv8lVJ4/F/R8OF
	DkOxqvhPsPCXA7hWsKR/GKRwFnQMLQwvwD+0CD8UyhQPL7ceYkumal+28sJw+hxy/vPCXXrF8AC
	M/qsIdeVix57mOe0pjAdikgaOqoK5EFvNXgFO5CsLAkH7iNRld2CxsMEwu/baA7jEsRpCNOupSr
	t4YdpdwsTbmkoh1evbmsJ3lSFoE+mao8IvUezxnKMehhnjLaqgAORn7kADpIWREf94w7tbNcpNa
	3d6arwpiBfWD+Gc2QkpXyT1JdMLrnsZjzMF1xSrG+gZp23HZPfsltlF/UuHmAy3jwnUR3p00dEg
	VTNnjmPjAomaXZaBGnvI1g5KbL8rPIHgGFlBw3L5fL1zz4Ft8U/Cr17k8FiydTg6GTfGHrPT7Ac
	7KQi7fBtDywrvcc6uf44Eb0kInt1WvUFbXJIpZYhCByGpGQAO4gtHgeESWtxXABFoCC0jBYXkkR
	SWAB/FYXSUuss88gdSuEyaBoz9cenyI9oKzj/SBwDp4VSS+gT7hVuvnUBF5SuHLMMmH20cHc5DL
	UOnUJ2LLcASsD0Ga+1jEGwR/tFAe4DThjzWKfncw41e5wUiqRwLQkSHGYV8uCo7DnU7DIEC+zph
	aAwSitNXwZOhxH
X-Received: by 2002:a05:6000:2789:b0:48b:4a2:8175 with SMTP id ffacd0b85a97d-4e04c5dfb62mr4223958f8f.43.1796834336880;
        Wed, 09 Dec 2026 08:38:56 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e05c5fdeabsm6434270f8f.0.2026.12.09.08.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:38:56 -0800 (PST)
Date: Wed, 9 Dec 2026 16:38:54 +0000
From: Daniel Thompson <daniel@riscstar.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>,
	Jakub Raczynski <j.raczynski@samsung.com>, netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Alex Elder <elder@kernel.org>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	mohd.anwar@oss.qualcomm.com
Subject: Re: [PATCH net-next 0/8] net: stmmac: Add support for the dcbnl
 interface
Message-ID: <axmEHndFqdMIrDTk@aspen.lan>
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
 <1eab8ca2-d010-4312-bcf3-b5b674e669bf@bootlin.com>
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
In-Reply-To: <1eab8ca2-d010-4312-bcf3-b5b674e669bf@bootlin.com>

On Wed, Dec 09, 2026 at 02:20:48PM +0100, Maxime Chevallier wrote:
> Hi Daniel,
>
> + Sagar and Jakub R.
>
> On 12/9/26 13:18, Daniel Thompson wrote:
> > This series provides support for the dcbnl interface. It is motivated
> > by PFC. However since the PFC interfaces are not standalone a lot of
> > additional infrastructure had to be added.
> >
> > As a result this patchset is larger than I'd like but I've arrange
> > it to introduce things gradually. In fact I think it could be partially
> > applied anywhere in the patchset and still offer some improvements
> > (especially patch #1 which is bug fix for something queued for the next
> > kernel).
> >
> > The first three patches are foundational fixes, although admitedly
> > these fixes also make it easier to add dcbnl support on top. For
> > these patches I hope the individual commit messages are sufficient
> > to justify each change even if it was not laying foundations for
> > the dcbnl code.
>
> Thanks for this work :)
>
> It seems some of it conflicts a bit with Sagar's ongoing work on
> multi-queue support :
>
> https://lore.kernel.org/r/20261124000415.4067701-1-sagar.cheluvegowda@oss.qualcomm.com
>
> Mainly it seems your series has assumptions on the 1:1 mapping between
> the queues and TCs, but it also will likely conflict a lot.
>
> Sagar, do you plan to send a new iteration soon so that Daniel can base
> his work on ? Or maybe Daniel you can pick these up ?

Thanks for the heads up. I'll take a look at this work and see if I can
see how best to align with it.

Is that Sagar's patchset likely to move this kernel cycle or the next?


> The rest looks quite good :)

Thanks.

Given this is a fairly involved patchset that I shared late this
kernel cycle then I'm "winning" if noone hates patch 4 and sashiko
doesn't tear the series to shreds! Anything else is a bonus...

Regarding "not hating patch 4", I went through quite a lot of different
and involved ways to handle layering up the settings before settling
on the current dcbnl_settings+better-helper-functions approach I am using
now.

In general I've worked on the basis that having helper functions
that read the cached state from priv and impose that state on the
hardware is a useful refactoring and will hopefully offset the added
complexity of handling another source of settings!


> > The final five patches fill out the dcbnl interface:
> >
> > 4. Is a minimal implementation of dcbnl::ieee_set/get_ets that limits
> >    support to strictly prioritized traffic only. Whilst not especially
> >    useful on its own is a minimal way to show how dcbnl ops interact
> >    with the rest of the system. On that basis #7 is the most important
> >    patch to understand how I have integrated dcbnl ops.

TL;DR - if you choose to look at any of my patches in detail, make it
patch 4. That's where the design is!

Naturally this makes the #7 typo above more annoying than usual (patch #7
became patch #4 when I synced my work with net-next and I forgot to
update this bit).


Daniel.
