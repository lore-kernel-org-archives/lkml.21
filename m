Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486306;
	b=xUymGpIaDNLUHffhTMOQ3Qk8gJbycVJ98iFy9YU68D/odMuqiqsj79wlo/qwxKpITwVn
	 wfcUN4s/pCBIgm2Vk0547y4jgbIhllrbzp1WmhYvruyxBV4m9D6RPV4ASg00O6J6kMpkT
	 QSm73iaR4CEJB4QoKqhafNytJ+Zdwr6HBtFu/6Ksl2d8RAYRiwM/Cu9pAvYas6ulyMgB/
	 Km57MA8YfDHLMlg8I6XIe/ZuVNYFUgfgyg2LJ6dEHmSS8tAHURqaDfNrqPsbaWxHGcQ6g
	 kjACyalIiw+7yaud0uGLRVSxmqRc6/3iMBFQ7CjETJ9Ws18QeAq658ivrFLMq009xKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4cIVlmy0CZ3H71wDhEFaSUf1XH3z0KfLI6NXvMm1Qpg=;
	b=l/Kl7ix8JJVwoVtWL98dyjpA3yzgZcrNHFWz445Z2njzPQPFzGqqu4O0yYF3JmyTU+rl
	 jl3iA0wwVOHRb7sgG3JFN+YDDMYkT2/2Ll9ZPqD8DmjtEHZOmR3wfFQ3ztO7dXs5DDg3M
	 Je1rzY7PKVeak77HPbFbhdpOWc++Lh+Dt0AqPQb1AsuU6sccFWBtq6ZWJZFaeLKguBfjT
	 MOHbBvyfUGDoKrwYWoHPjdA8DLwCYc7hTGiZu0tGjdSWtbmFg8IyJfsxu7LRsLemMM38u
	 M0rQsznNOzWKrPqEoFbB6aG3kXzYyFad7v8J8iCGiWFAcdDVrENkNvuDb3gZLJuytCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5dH4lVO;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E7C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53E7C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5dH4lVO
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso236422e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797486304; x=1798091104; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4cIVlmy0CZ3H71wDhEFaSUf1XH3z0KfLI6NXvMm1Qpg=;
        b=R5dH4lVO7fGPJdI9Yf9iSgmPTS9kcOd8NY/rXE1AahkxJ2LpzwYhtAE42R1M/qdTl2
         p2TZNVjT5GEHpeyDalV4PIt+NsofxoY9pTEVPkc4qd9FG+UrbWoE6u67VACJsmWEKto/
         U7dkbDB9fzfpLmX8v1+aRvN5I3lN/2dTLH7HTBCqzDL+lIfaGN41ajQiouVKcbclYIwD
         VD8NoWSvFIWPZ8DEIfks7HoKVOAMGuoKYuk50Xhxge5HuqIxDZ8TubYjyfM75HJlt6Wk
         cfX22mBDFRfXrH/GFX7I2Wxpwtr9L0RPAlVYfK4hks/YFitxcybRGlWQkJ/whnWvCuIu
         Lh5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486304; x=1798091104;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4cIVlmy0CZ3H71wDhEFaSUf1XH3z0KfLI6NXvMm1Qpg=;
        b=qlJT5VODU6XFeVN6tNJ58OF89Cc6rNthrb6UIMLIx+ttyc+g1q2auNboMPqs4ALgPP
         d8OG2SwtUI+5uFcA+3NDFUG/qF/x89QxBaaeRz3oRQhZlJdTCNP2/fC78Jq/Mgx30ia/
         9nIDxOkTivAo9SN/xBL19pkPkweohNxeUHTy1QCXsCWUIPjh4C6UonQMOdTD8Q2o8IaR
         YZpscDcjym6LAYfDDQXbdpYHfS648mEw+RSrGcAaMij/6KvEYz02x/2y0ZtgqEAEMTJu
         j3bnS9A6kciCfaRZMETimSrjON/mBsUcaWKvbXkIreX13B99rbxWfuNQ25Oh1qkyZoSZ
         N1Bg==
X-Forwarded-Encrypted: i=1; AL+hErFrj6MAj9nS25mT8vXyjeu/dMPYuFPI36XNXSVL4OWgwGSo3+Cb2AwoLcaggW2Y7HQ+TFG1aU4FHRIb3rk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfuP2H+zjsZNz9UtVSbCzewnt/8brJU0HplbtMnX4m4u4WSuaa
	hzo6I3h4UvtXiADGhClb/zhk/4kjW+B/kSBI6UCZhWZEHtge3Aa8xvOApYBJZqaI
X-Gm-Gg: AZFdTZej0tpqvWUdhxA7MdJ1Zrdsx0nddSlsQ0RVQRtVlnPV+19Tey6bTGUk5IZwUun
	aWcvYM8pILyR3A2PhSStXLPKJPjZmQRW59Ob+Hqc6/yJcbsD8k+1mMWela8X3oVBDhFvVrCN6KQ
	jKYqBfDv6B+kyl0qHxjj1Qod3hbx6i7IiefCupEvW1qETOL8PUWJE18dKDgMfG095YdA2XRhY4r
	kif9skaEEaXXX/1yzIs0dIBZlQM9SeShAubY/SbwGzfj6JUvXIRmoFq4F640PX8eqJyY+/jfDQs
	wd6rPqw2GpekQmVyB46wAcnROMmJRbsFuNUC+uTUiHVrDpsDyyGMW5WM6mjuq0JS3ty5RUfqGJe
	k30D0L7b5p0kGaNkCcfMmbXdxxrcqTx7WI5unupr8ItNd1C+IE+ZIZOokfIdwhhYAld2aga/S7K
	8NHCr6Zbu4zDx55/uSvQKBeU+cYNxQjA6wUOneWpoAmtfnnGID4ZN+O4nHwqVIjPK5WptQ0pYwV
	xZIgUNa20kee/pA1LVSSl1gCDNBIbwGDPSMfjSaHA6wZ+I4GdDcipZwZNMRBbuXCSBbcHGtyecS
	Yt8JfwoqTZFpwbSDvMrey+llU+yt//dJrkRlirvy19425pyNk2LcKTuC
X-Received: by 2002:ac2:4569:0:b0:5c1:4e90:27d0 with SMTP id 2adb3069b0e04-5c55b02cfaamr116064e87.66.1797486304262;
        Wed, 16 Dec 2026 21:45:04 -0800 (PST)
Received: from killingmachine ([46.188.59.33])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm10753011fa.20.2026.12.16.21.45.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:45:03 -0800 (PST)
Date: Thu, 17 Dec 2026 08:45:01 +0300
From: Sergey Matsievskiy <matsievskiysv@gmail.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: dmaengine@vger.kernel.org, lars@metafoo.de, vkoul@kernel.org,
	Frank.Li@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: axi-dmac: change IRQ to threaded mode
Message-ID: <ayN23cVHaz-s5TOp@killingmachine>
References: <20261117060124.27914-1-matsievskiysv@gmail.com>
 <ayGkQR1243EnKuq-@lizhi-Precision-Tower-5810>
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
In-Reply-To: <ayGkQR1243EnKuq-@lizhi-Precision-Tower-5810>

> > Additionally, regmap-irqchip requires child devices to handle IRQs in
> > threaded mode.
>
> What's means? this driver have not use use regmap

The general problem I'm trying to solve is the incompatibility of this driver
with some IRQ chip drivers, specifically REGMAP_IRQ-based ones. If a parent IRQ
controller driver uses threaded IRQs, it simply won't work with this
non-threaded IRQ driver and throw EINVAL on request_irq() call.

> Some case need queue new request as soon as possible, not sure other user
> can tolerant, especial work with some peripheral.

Unfortunately, there's no middle ground here. When connected to the threaded IRQ
controller, only the thread_fn() of devm_request_threaded_irq() is getting
called. So, it's either fast queue time or compatibility with threaded IRQ
controller drivers.
