Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438548;
	b=nX0RktTuP+ucAZfUqX5tOJHgAxrzoVk0uP+cEpa57eZRPvuucZjzlPeEoFvq9x7O01MO
	 fucZKNsOdp4zpiNmrSZGPmneHVZgOgQeY6St7ffV47CCUQFQI2gpld6H7g0lllLZdKif7
	 JXTj9XKI21Li8DCFW5RuhYDWZwEm8YESjh6ztsBu093WNuT3ngKjawHf5aU+D0v8MRS8c
	 l30fPpVWHI1kyhqSbhh/VEGOZtmnWazBtqqcWpK68s+kg/EfGV3wV/OCSzm6cgMaP5sUj
	 ow6XdDQFByCeSyMcHMA8Hn3H7hyqLaOb/T4dbU4dEumFIGAoSOI2BCAGmdoKUotYDkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PxQmRKP3Lz7M8obp+tzsSTOqI+Hy3A4QaQJqggxnZnE=;
	b=nixxtzT+bOVPQW5r1tzeLk/6O3DANYm/OWs/Tvq7FtRDJ6oBbd0Ej2z7sB1rwUhJkRhb
	 E4Bz8yyOMNh1GVa8L7yIea1tfWGCBOVLJiet4DajVzTPwyqjbNnE2BImj/uTL+u28WN5V
	 IN/L4JmAqE4OnEK+r6CtIbSPqFGm+z4Qgmdv3J2/eEi4Q5/KfZ2OO7AXRij0gw05UC6uC
	 VuSAs2S40QUpNam5GlrZlj10CPBopWSr4B+bxDUhUtHTj9RN+0r04BYMU/ps6AKgKLXrO
	 L+4dSOUSfE6lkA/d/W61iiDTu8TjTplYmm2lVbVDLZ8Hv5GUZ7SqzwIzIyYkq/q6faw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Zn1E4F60;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9CF606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D9CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Zn1E4F60
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo495981f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797438547; x=1798043347; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PxQmRKP3Lz7M8obp+tzsSTOqI+Hy3A4QaQJqggxnZnE=;
        b=Zn1E4F60illWn74tvF6s32N8md3WkSnFWUxaPprIQ3X9s3S+F/e3rFb/FIWlBGHtuR
         Ykmriui2sq3RhyrRlsNGAOX6R45H4O1bBSysWTjH3A738jA9WHnJFRji21WhpytxmtmZ
         FEufOfNOKbQi6SBDm0t1NHP39QjbtaaP85tnTh+5AzzOMJeVfowC8m6apbPoi/8oYOnh
         f5hs9e1cTmIQEj2jh6v1DIKkwLtpAq8yLf6P9nMFRVS4mF0EPcTBv5Dtn2L7Txdf6ozw
         ZDfC6rzU7WxuubjMSWNDcLdGHbPnKqUGgxbQqKsBkUA2WFM96eqP699+Dkr9Moj6tZvL
         k+LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438547; x=1798043347;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PxQmRKP3Lz7M8obp+tzsSTOqI+Hy3A4QaQJqggxnZnE=;
        b=Zohmdn/VvR9OHwm4ht8OEVB06Na9IHLiDscPIJt8cldUkMMIgSfNvvYcxN56OtfAqY
         PMtfdT1Cg1Ys6wxIWmwKaWhEsl04l9doStMxbltNbztXUfnHfwRpDFJvr06RZHljlr1z
         SQQkE8jPYCzE1F+sg0WEzjGooLWjh7qt5eYGvgFBGAlpBwIudp4R+Zbnys1CMSnEolVu
         z9EkSRTf43GMwe//XOi2okCZd0KUTzEnVlg2Dm3LSafp1hAuQa55D36u4OZQthj5HtER
         N29e3fCjnKjBjaynz1ZNPXQlM8QluGdAwpKk4JcV4yz+9o67KOVC5v4VIIGJuO6auoNC
         dMVg==
X-Forwarded-Encrypted: i=1; AL+hErH+NlteL6Q0s61zHR77t9YErEyfLBCdxQ9FAMiB0eYCke4y9WdpQL4ptZqkmUyFi0TpsQw3QiEWGQTQDRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcF2nH+SUsb0AxTu7RWYbE5OxdT97vENWE9ps7gagYL1iuAhfi
	PTytjZf8INTG9/QEGjlZmwm5gBkAMB77GEPYlOxdZfwbmSYWhDwbxXyXN3bdqc/VSVQ=
X-Gm-Gg: AZFdTZe5Svq9xLUMpbdDiYypVCS72Ns1+Kp1dKz/WjEnqOmvnE/BKV/QjVtNcKESjBu
	soxkdVwcielXdjsbGtuyOfDCNIdM0O1JJOQ9zjCFAZox7514wEkrubONKpw87UCHREjO63KmDhF
	/DFQIxux1D0XiKSkreRELZ6W2ciCDwI84DUnwwLop9WsOjljcZHyDTb8Nr9//H7yEy+SxZJ48LH
	1E+37GU4auTxJ9zB5JnSrOG/Cw6dQXBkgpVvgFU3vztBFgTuKA5ZJkiVTjTCdGs3EOvCv3UxYUy
	u2IBaq8cCHvxoEafHSLaSdbq6vGqEP76JcqnDTIfLxCU+Jp7ZSBr2nsyJu62DDlKQtefbqV/0NR
	3T87S4TWYXKYlXTY/8rn2itofkr7rHIbNRLZZ9qxO97ZwOFRdVIN9tN62qQBpa25Ha/yKkLzabM
	wDGOGcCsZOe0CiZEI9LFca3FkOdwjqPF+73M9RZxg/jsBh51KzCpY50hTio4ndrqdpNOFpEuDw5
	x0fN40qseYv+006kk6NN4xZ4hQjyTBJBVOVM8CzIJnkpze12PaTowGtcsmdEbCIrD42hWbYY97T
	IvCZ4bvzZcCQvkorurr9ppl4e/jr1Q8PjvgOxidx4NuOsxaBpw==
X-Received: by 2002:adf:e00f:0:20b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4ea7f94cffbmr4144511f8f.21.1797438546962;
        Wed, 16 Dec 2026 08:29:06 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccc00b5sm7191350f8f.59.2026.12.16.08.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:29:06 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 16 Dec 2026 17:33:12 +0100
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
Message-ID: <ayK9SNIlnMsjFjYm@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-21-andrea.porta@suse.com>
 <fbb80edd-66d2-46d6-9819-b9a218c4f711@gmx.net>
 <axlGTCowjV_hYpHy@apocalypse>
 <6547dce8-ab5c-4163-b54c-172f75da375c@gmx.net>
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
In-Reply-To: <6547dce8-ab5c-4163-b54c-172f75da375c@gmx.net>

Hi Stefan,

On 19:02 Fri 11 Dec     , Stefan Wahren wrote:
> Hi Andrea,
> 
> Am 09.12.26 um 13:15 schrieb Andrea della Porta:
> > Hi Stefan,
> > 
> > On 22:03 Mon 30 Nov     , Stefan Wahren wrote:
> > > Hi Andrea,
> > > 
> > > Am 27.11.26 um 13:22 schrieb Andrea della Porta:
> > > > On BCM2711 the last four channels of the DMA block use a different, 40-bit
> > > > programming model, and are going to be described by a separate DT node
> > > > whose reg property only covers those channels. The driver however
> > > > assumes that the register range always starts with channel 0.
> > > > 
> > > > Derive the index of the first channel from the physical address of the
> > > > register range, which is possible since the DMA block is 4 KiB aligned,
> > > > and only consider the channels covered by it. Channel numbers, and thus
> > > > the dma-channel-mask and interrupt-names properties, keep referring to
> > > > the whole DMA block.
> > > > 
> > > > Also describe in the platform data which channels of the block use its
> > > > programming model, and ignore the other ones: some device trees, e.g. the
> > > > downstream BCM2712 one, describe channels with different programming
> > > > models using the same compatible, and driving them with the wrong one
> > > > could corrupt memory.
> > > Is this a real issue with upstream BCM2712 DT including this series?
> > Upstream DT has currently no issue with this, that check has been
> > added to avoid memory corruption in case someone is trying to use
> > the downstream DT with upstream kernel, which could likely happen in
> > practice.
> during my time as BCM2835 maintainer, I didn't spend any effort in
> downstream DT compability. I understand the benefits, but this isn't
> something we want to support/maintain.

Understood. I will drop chan_mask and relative checks, then.

Many thanks,
Andrea

> 
> Best regards
> > 
> > Many thanks,
> > Andrea
> > 
> > > Best regards
> 
