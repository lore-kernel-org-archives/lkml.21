Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818267;
	b=g8cL3K5uFwjtCBl416TnUpBexvinqepBqqZBu2gmmQmBI17avWz/WfdKSWSUzaUxEsNf
	 XQdkAU95qI+0V7MZbV6Efq0C7tznS/iSqstj3Mg3AQADKQA2Jb9+UlZ7s8EUXsGgBjxdo
	 XTvqZQ25j45xx/aKpsvktgo5Pi8IT/q5hd7RJkw6XV4nUjvk5cImUjzXv7J2yPlw0Tsdr
	 angyzLHcj28BlBzXqwMXb4YLjY6J93edn5j5Bibu8J34LEmIWnSGqwYAYoMf0FcdNgnaJ
	 cyt/nuveHK8W9FseYutUUjzF6GNMAlY01jFZyqLAF+V6KXYhUajQs5/w4tU8MdnObXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FDYLF/RuqKQKQUm+5wonAyn2DqqnLs7xAhkGnW02He4=;
	b=Ztd92qRy/lichCGrgY9ICtMxr+n41+ioXtym2atw/k1r+ecAitFdsaQYs5C3mWg8PiSD
	 5o05Q89B2kMmXuHxpK8SFYtW+Xwihx+iKekz5qKBXwGKZ5YGpuZiYRHSbqWfOwhqdQRFW
	 ox4T5zjjkwiPtGLcTxFrxSQmWyMv55y+THDVNx77Dq5dTtzDLpBga5sZqwy0NU26N3bkn
	 ZhxiYe5rXgTpZcQ8w4iH3yIkO9CEEXG/0obcfKF97qFzIZmNdIdo1RAiK116J1WF/QepY
	 leE9kKiPH9KM+ChCes8F0+sGvwBZoKkxzaqPaPEB23ZbsLWyF7MkPLzxsp5MQo1j5ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=g8Ii2tKl;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647EE606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 647EE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=g8Ii2tKl
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo673148f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796818266; x=1797423066; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FDYLF/RuqKQKQUm+5wonAyn2DqqnLs7xAhkGnW02He4=;
        b=g8Ii2tKlHrwl1vltfBbfwDM8aRWuI1a3k+XVMGOmXtRy1UdvRURAd8LlJw5q+MDdp3
         16kzrokPwwq+FhVrE01085Nr4+rfCxLS8lz5280fdY5IZXLUjbqlTmeCi0iOTABHZrQk
         Vc9vEHBX1Fe73HI2tQDXNoYqIaoKGmsfBrqxK6zfrHmZ/F7Hk7jMFQUbdH0uolMNusQ9
         hftLC1MQre5XzXMkfMIX0F2IOfJT9R09Yu2I7B2+ZHE7pgx2SpVbaRpWFqteKM+oxAiV
         1BudsceOHEf1QyQXoeZnOvm074Kgc+Ue/WCULfVke7do/ZRQIs/hG/xdle+5o2fdFTlY
         wZog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818266; x=1797423066;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FDYLF/RuqKQKQUm+5wonAyn2DqqnLs7xAhkGnW02He4=;
        b=Su4vwGsUKYVmvUHc7MDbDFrN3pW+VYWwkqBL2cAwZJvxxiepwYcNgQdMWmcKhmA2Pt
         2lIZH9XhUDbWuHyvhRIfDpKd4yMz1JvdaEyvA6v++Sf2LVRUr1m3xtRtRzzBKS+JPPad
         DrKD++pxJu26iMpEOb5+0j8wIwL4U1Eh5VkwGhYROqY6XYeD5Mzyy2PoZ/g2S2HMIzCr
         RSN6ltkXhM3OUWLMVsco7jyyHagqxUBwXhksj7sCLks20563FAD9jvHWYWCPT1mQl+oL
         f/X2DBAAowCPSSzVqzGlaG5D3qQHYmKlJ3pzTgMXu+XYbTHc2K7efWYDqe8eLAxHWgs6
         1CAw==
X-Forwarded-Encrypted: i=1; AL+hErE8kaJsllGTwBeDMF27o1zY0r6Afth4V8iHXEe8bo0to2LkWhgcraoEUVjPrvr6h0ABV4S4CPcXoTnOBoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE32urxitNbfQlNUo9vGtJPqc7LkazSj7cKPnE0o0BUiA1iltZi
	FEWmXDKSPNVs5Y+KuVyVla/P/YNUdYUA92G6VAQokAbiiq6aZoOPizhlOD6Yq39ZR8w=
X-Gm-Gg: AZFdTZfS7jBfo2NfUx0tQiXXIf9P2OU0Q+dZRBSVbglmPd0ULYX5oRLZOZtgU5PfQ1I
	rW3Nlbxkee+QFd5jESvpZszvkyzMlJ3lXgqLQuDmLqnLweGv7An80Gy5ck/qumaNS3qnLhkqVxV
	TdHhldAneVX8Rdv9lPVBdhjNkghgLbwyDLPOla0gcVWkS2thFPtV1fBXZgbjxLXDqGlKXBDYFlE
	WjMrntl3VGjE+LCdYsPH8IqSnzvDrs5wjgnQ54vAnP9y3X/ctj3qzYhjQnQ851woPjD1M1FZblr
	8JPh9+xSPjpFodw/ewSRIBvyJYwSx6uf2bZn/vGewBmrNs0+RLfSRYNXMtXMwXG/Co05gvWN+hu
	scg1QHg+wiZONh/QOk8tA8J+6NF4hVd8sfRSYaUM35kTY8zy4MUiNEp+l7pH8kVKuouX1QrWPMm
	CrZmwMCBwV1SYkonZRmPwCjlzFnD1ywOD/f2ORQPhX35W4AeQZDESaTeAROUGnrj9JTGuUGPACP
	rOymoAWKEPVT4IqJ966WZBLaA6k0pujFSB96TZQVTQ/luNZ9wippO1KOJ/9KExba6fg9OKZQssU
	XAPJVQzAooHv3iFKQciMwNKGRAY=
X-Received: by 2002:a05:6000:40e1:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4dd8325a840mr12061301f8f.24.1796818265682;
        Wed, 09 Dec 2026 04:11:05 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e05c5fdeabsm5126988f8f.0.2026.12.09.04.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:11:05 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 9 Dec 2026 13:15:08 +0100
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 20/28] dmaengine: bcm2835: Support channel subsets in
 a controller instance
Message-ID: <axlGTCowjV_hYpHy@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-21-andrea.porta@suse.com>
 <fbb80edd-66d2-46d6-9819-b9a218c4f711@gmx.net>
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
In-Reply-To: <fbb80edd-66d2-46d6-9819-b9a218c4f711@gmx.net>

Hi Stefan,

On 22:03 Mon 30 Nov     , Stefan Wahren wrote:
> Hi Andrea,
> 
> Am 27.11.26 um 13:22 schrieb Andrea della Porta:
> > On BCM2711 the last four channels of the DMA block use a different, 40-bit
> > programming model, and are going to be described by a separate DT node
> > whose reg property only covers those channels. The driver however
> > assumes that the register range always starts with channel 0.
> > 
> > Derive the index of the first channel from the physical address of the
> > register range, which is possible since the DMA block is 4 KiB aligned,
> > and only consider the channels covered by it. Channel numbers, and thus
> > the dma-channel-mask and interrupt-names properties, keep referring to
> > the whole DMA block.
> > 
> > Also describe in the platform data which channels of the block use its
> > programming model, and ignore the other ones: some device trees, e.g. the
> > downstream BCM2712 one, describe channels with different programming
> > models using the same compatible, and driving them with the wrong one
> > could corrupt memory.
> Is this a real issue with upstream BCM2712 DT including this series?

Upstream DT has currently no issue with this, that check has been
added to avoid memory corruption in case someone is trying to use
the downstream DT with upstream kernel, which could likely happen in
practice.

Many thanks,
Andrea

> 
> Best regards
