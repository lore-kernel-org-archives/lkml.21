Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351264;
	b=HjATafDEsliCJQfhEI58qvSD8yGthTv8D+nej+WsBmoRFt3LJy+W6qQVPAkryGPAcOk7
	 3+WE6wQXWbtzOnKWXqha0z1n8c2jSvOtGwRmoXSSsmeCib0Xxhfr10QAPMGJCFLobWzqZ
	 fhKDLgVUF0wsly34sgVCOsOAI4va+5VfZ0499TIkaWB+df91vH6/XpgAQg2JDgA2B7V7p
	 YyyQ/PfuFiOxccYiBzpLi2Vh89Z5r2ILRZaBX5bif//0a1lAwVbYxRz+IWZz3oTLoxfda
	 7AxAADpwcCRJQsP1ZKD4F/vel6alQccxov+IEeQFg26fgojj+IhaiMC0x67aEKGBywQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=evDXIlU+Du7WKRwo3MUC+lc4Ien2E0784jCxhXXnyxk=;
	b=FwsNYtfK36VYGNhA1/bKybOdqYkQoTkUQ2PwILaYCdSDVayDflpXLIOjCg9G1DRN+hZG
	 O3B7hHhHQquBegH5o6HUlw0oHEnrnbRxV9s1PbyCID4ik1GoHnwxbQvqQNbWI7MX3b1NC
	 CFdidGkohCkfHUX6Psw0my2QMenN28EVXU5eEPHOyQQgzSS8RYybStyuz/FExUuXkgR/3
	 mZT/godHgY/KQHmB8e941NIUjXaM2SIPNs78XLbY/CW1rBNMWXt7mprhbuAziYKhjf0dG
	 eY/IkW05aLElb0pfDVtQqFc0NAo9vNprRu/EWanO3LNMYCjfg8f74kwf4lEE7VI0EpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3jOf0zn;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A213D606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A213D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3jOf0zn
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38af265f23cso9589542eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351263; x=1798956063; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=evDXIlU+Du7WKRwo3MUC+lc4Ien2E0784jCxhXXnyxk=;
        b=F3jOf0znsuoMdxYXbH+oPg+Q87Wtjelz8CmKkOuZ8rBF5OOUMyW4PCU3X50LvbbY3u
         CerFmu0T71VW7MU/tBMLJpf7Nw3juWltUBxEbw1ee8TPeb9lwiXPhz72ipf6hQoPmsZy
         JhjCvvfLbcnKcq8jUxBX4UjMOB/sUbU+rMxbjgrXDU0Jy8SOETCVaRD6OtDQpzOaOnDG
         8UEM5chkb2NBTcraVpOFt98InI2y6or9c0QmWKlIfMoerr4OBGLQObljOUm1Kzr3iRUa
         O0h5j7g58zLsYovznDry74sLMGS4ISxV09OEA8uxfqc9TfDxxefoTuza/fVS57LWA7V0
         NjNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351263; x=1798956063;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=evDXIlU+Du7WKRwo3MUC+lc4Ien2E0784jCxhXXnyxk=;
        b=QPiZRoovGgl+dGbHLBAn8Xw8YC9nITPHgr13r3ATJhGi2txBWw/7m21EdtITZ2UPlj
         C2H0EJrpzwcdU64Ewo2cUJMC48iOpTD6CF/33bwgWJWD0u+0DYmrwtmSyreyIQCQjV5J
         hhAeA8l6dT7BrAluyk8N3wXZ1JTFE6b0NRkpJ1Wy2JPYZqUrkPnaCGJ9h7/mAwZQoyTl
         PbS+LeSMpW7G2yDXzxVKyw2EW7MLCymNqSNisXFuhIuGfrLScv2ts1llHazFBN0+wf0i
         mFnd6duuAR2USdlllOP/CgjQdXGKxHaBcCnDwrIf5QiM0l0arMNX5mVdLZHNVUE470wC
         wQVw==
X-Forwarded-Encrypted: i=1; AL+hErFB6cpUF9guYT8n/93f/cApyYufjUaFvhFyOE9FexFKDai3CRbXsQPz2mEWUX9RLT6uvwErAOSuNLySbBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXlXp/KRZ3ctJmcwuEx8+/85Gpo0S/p6cPferKie/B4x5ttO7L
	jiBqHkA1X6PcDGnzDrzXF3gxQ5660Dhcg/GW8UfKO9gwVkfakTK8s6nn
X-Gm-Gg: AZFdTZcygNGIjnHvL54k5fBQJGGjB4obgTXCgDx3IKo1CSkJmjwGjx/MNBqLamEbNcp
	aBLeiP1xOGDdvDSgLQVfFTLbekw4WHYvopTGMS5KvMYRwR9xeffQfAl9T2D5Eln4N0ewOaefiHb
	HDerzw8AonMFhyfqLcH0gel1qtTwvKyx5Q2Pi5ThC4gFyDgJMxCX0x/Xj5aSnFYQfQRW0kjykhK
	VYoYz4VASgXAuGBuvkRiqBwOJmD1wnJ10O0TyqcLrNRVrdnFXKmciZFQeEXl5zKKQAcIEjqYDdp
	Fl2GakgGh5sa6QMV5ofIxlbXi13yONQaKbWaU0g7n4Y8zacvZbYK+fShdLzYb4VcFO6B9FJJAUH
	UasNNzs02LNgZu8u5Ote031NztNPwnlNL3WaGjMz9/sJjy2uY6tmcub7BNu6Epx56XdAujpjtb1
	hZKB2d0w5MK2yG3yV4qCnEV8mJts9zk818fVkNooGFVPV5PQF9+BTXlowaMXEsQqZny5Rik3AjC
	KXRdch84F5J1u7B0A/IE7NbU/8zFOZYusFxRomfq0HpvccyEDxk/KPXOgdTcyEVgUU9VrACiB3x
	hlw+8zW63JKeOur61/CklPkRRYeXz0pAJouPojaeukLsTGjZAFKDb6dXldZwXmHnfdpbhqd9G8L
	J3m8rBSe2jNBQ/DA=
X-Received: by 2002:a05:7300:7256:b0:38a:44df:5d19 with SMTP id 5a478bee46e88-38b277eaaa9mr21479147eec.19.1798351262710;
        Sat, 26 Dec 2026 22:01:02 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm10942381eec.17.2026.12.26.22.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:01:01 -0800 (PST)
Date: Sat, 26 Dec 2026 22:01:01 -0800
Message-ID: <9a7add2403afd451e8bb52b7940557f9@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Philippos Boon Alexaki <palexaki@xs4all.nl>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: xpad - add support for the ZD O+ Excellence controller
In-Reply-To: <aW4k_eiMTHT1mU2x@htpc>
References: <aQPtBpx6bQMCw1tF@htpc> <copxfwjjvudsgq3s72wqimsdcqmrwxzjry3wweg7yrifr6s3cd@gv6w23g4open> <aW4k_eiMTHT1mU2x@htpc>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Philippos,

On Mon, Jan 19, 2026 at 01:35:09PM +0100, Philippos Boon Alexaki wrote:
> On Thu, Dec 18, 2025 at 09:08:03PM -0800, Dmitry Torokhov wrote:
> > On Thu, Oct 30, 2025 at 11:56:06PM +0100, Philippos Boon Alexaki wrote:
> > > +	XPAD_XBOXONE_VENDOR(0x11c0),		/* ZD O+ Excellence */
> > 
> > It is really weird that the matching is added for XboxOne but the type
> > is set for Xbox360...
>
> This is a typo, it behaves like a Xbox360 so this should be changed
> to reflect that. Should I resubmit my patch?

No need to resubmit, I fixed it up to use XPAD_XBOX360_VENDOR() and
applied.

Thanks.

-- 
Dmitry
