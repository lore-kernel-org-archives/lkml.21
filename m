Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414693;
	b=guWTNgoi6mQNufE/Vx9/XEnpo7UanpL69SCB14cntFXM0OO8xmDFijTYivE4s+UHMBWo
	 +Le73D1rrt1/R/Mm0tAUBQ/TZTFO7I3eP0JyWC+uvH93PqI8SCj3K0MdY46WildyAWzTM
	 rClKDlytJiRrOCXhPTBlv1A8O6qb9MOjYVwP4rxNEqsPPv642BgNhEAsEgGAKGDV82HNp
	 FtcAJqkrkLOhB1e2MyK5sAFIU1r4mP+T4b6LjvkTGBBDRp3LDu1qZtEx1cX/rJw2tNz09
	 elKwVu050Dk3hiYtSTxluyoWezbNFN9pIwQkB6VYREaE0zr7Nr9BJpCHgL5JxAwjRxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1Cb9dncsdUp7tHDHdQlef2MQHBllRIMQdNwROipR9LA=;
	b=Tvn/5r3jlToowDOUrtRm1dzX8A4pbwVKlC219p1Nm7ofZjkELZk+TkgHvwdwAI1csL0i
	 fVVtli87bJeDeG3sK5ylVLnbV01tL3lqHG+WM73lXCISV0IJs1LBA1Zeu1zPka6Tr2ubz
	 umSokc8PIR1GibG5LEFkhZ/l3PVTjzW5k/FfzNJ36WwrabVtmtHhqBslPg4kuQMDj3sdu
	 uYZG7V7QAFkaW2a773ooUCfLzG+6KnStAfPuvy+0IT1D0BXLJggMKRPsRQaeQhyBWtxzz
	 ae/aMDI85DV1PXPG3Y1croB2wq8BRI1qZmV/hUE6xv+eMP2oTGX27iBBNMlWB1o8QOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G//S85Jo";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4822606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4822606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G//S85Jo
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1364989f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414691; x=1798019491; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Cb9dncsdUp7tHDHdQlef2MQHBllRIMQdNwROipR9LA=;
        b=G//S85JohtJhkP37w4q3QDc8vgLamF4qaV9xIcHszXUgePy39ZcS+iwDLxPAbjvAaN
         qimGidj4FRYqgfjUwbNDp5kidohhRipLCgMu+8BOL/yJbKKwvYTNgDIqohOtKXbHDLgh
         dBOuduSD8QP27IAiZMj96QMyQAB4R6li6QMVkHF5/Jz3w9jTAweKsC2eHzPj0z9fG3u6
         q/UFARNkxjM1EjknxvwwH+4SU9LtgEvyrp6xp2YoqGJZT+kXQiC59AFxz5L8WdunbOvR
         pjYwkT6pZa8O400j81ba598FDFS1z+uITJmBZfdBnI8/ccit9xIidBR7VZJtH7aQmV4O
         SQpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414691; x=1798019491;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Cb9dncsdUp7tHDHdQlef2MQHBllRIMQdNwROipR9LA=;
        b=LrGieLyAtmVqM+RtxUDFEplQ5ynDFgyrh4vRWbE+yLWGqkNirvdSmjHrEyDibJd7HT
         QD3ZqWvOVKqB+1PsO4tcN2Hg7agVN/cHVYp4lgbEAaCb35wE025MYLyOkVkqtNAba5dr
         2U5ZSQ7lukp5/9J/9zcMOePa7tphDo6wHnQg8hrrtU312q9KikGgSU7P2s8bPrqLfwPS
         QGMcDPbBg2PN+ahEJyDu3hF7csvnd7Qky+fo58aVKNBpHglWwEekQ6mjpJMWD0vxsQqd
         KF3TG8UO8/4t1z2OuasLuej9h48v28Jro3NYrycs/GrTkmDdqFi6MLKFx0/rFwbrXSgK
         bd1Q==
X-Forwarded-Encrypted: i=1; AL+hErEpCzp9iAXl3RppX1qGVXT2UxrhBuYdkJynEGWVcBJEdf+x5K/Ua4ML97khKagDKQHfuJkbusUMJOHW3gU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiKpCnMGBDu4j/anliAV25PZpisi4pbg3GhE3eoptLIav66AO1
	3iiGDXhZrlwrKiq+j9wecDAaDnbTAqrgkx+CE9LeBvn9ZjvraV5s/bEx
X-Gm-Gg: AZFdTZf5pCKNH5edR+kcqoke0xz6RVDEABJCSYJUO8Y8NNOvJ7uJTt6fMq26jkKxV60
	jfk39D6eGovvpA2WXL6KJkyFMXJJkJGn29ghrFJd5dt7a5S/IFTvUsB09ay9jT8QLlHEAUvY6wf
	qjMq19ZaYpcPNwzIVj1yA+UCppqxt1QTkD/nATmLpOWTnyd6vME9L3lYvszHL+kVqcEkdTQ0hgF
	AjgyKhhRATs7pXbzv7t40jPMyp6dvU70zh1n4wkYeCwX01F1dd3OiwiuACRLuipNezEWjiBof+6
	WO2iwP7PrWH35oQ0qzcYSBDE0/GQwLNZ1Iax1LqNInWsOr5EqgEY6FxKo86xGrSRH6wlX43Rg+s
	YT8EDzHQVXnsh+AAh1HwUO85K+OBizx5SPYiNj3BFQamij9sSXrvRDeKemlh2Q0bYeILJNmFcrB
	yg8CK05l02xVuaw6hw2xMkEolbx24w2y4i2Cy5XVXkR52AWEvWsOnW0MU4higFW5UKNFcaNcd/K
	FYhqdA9kdM5R67v/jrLq/iuUoW6qyBnVV6rA3paTVEONq4Ws4A64SZMli4YCl8EoRqKUYmbTSZM
	jL4iOC5JMt8jIQPmL0EHFEYC1doMSmgt4XezOrSmvNKLzYU5OmDwRq8tlYYLeusP0PgE1oJVp3p
	YNgZ5zygRy44lYxNnF2hQgc0KPEar3ThLWHn/K0ymLX+OOF8g57F/vn0=
X-Received: by 2002:a5d:59c4:0:b0:4c4:64b0:9378 with SMTP id ffacd0b85a97d-4ea807b3f21mr2943492f8f.56.1797414691286;
        Wed, 16 Dec 2026 01:51:31 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.103.netskope-rdns.com. [24.206.116.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm4357519f8f.54.2026.12.16.01.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:51:30 -0800 (PST)
Date: Wed, 16 Dec 2026 09:51:25 +0000
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Michael Hennerich <Michael.Hennerich@analog.com>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
 <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
 <20261215113012.50ff92155b256a65@analog.com>
 <20261216004707.59454aeb@jic23-hlaptop>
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
In-Reply-To: <20261216004707.59454aeb@jic23-hlaptop>

On 16/12/26 00:47, Jonathan Cameron wrote:
> 
> > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > +	{
> > > > > +		.name = "calibphase",  
> > > > 
> > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > second user of it though...  
> > >
> > > admv1013 also has a calibphase attr, but in a differential channel.
> > > Then, maybe I could have it documented under:
> > >
> > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency  
> > 
> > Also meant that maybe it's time to move it to a normal channel attr
> > mask. Up to Jonathan though.
> 
> This one is 'natural' enough that I think that is a good idea.
> However I think we just ran out of space.
> So we'd need to add a new set of info_mask_* and the available
> counter parts.
> 
> I don't have a particularly clean solution for that.
> 
> Can either go u64 for each of them and have to bounce
> them through bitmap_from_u64() to use the iterators or
> add more unsigned longs.  I guess the first 32 lasted us
> quite a while so another 32 bits should take us through
> a few years.  After that we'll have to just add additional
> elements and have some.  So my preference is use u64 and
> have slightly more complex core code and set with BIT_ULL()
> for the upper bits.
> 
> Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> no impact on 64 bit systems.
> 
> Whilst I have been assuming we'd need to do that sooner or later
> it feels a bit mean to make it Rodrigo's problem.

I would not bother. However, read_raw() and write_raw() callbacks use:

	long mask

as parameter. That would be a massive refactoring, unless new callbacks
are introduced and the old ones deprecated. Maybe that would require a
separate patch series. And I suppose it would need to be done carefully,
for instance, instead of using val and val2, I would have an "union iio_val"
to cover multiple formats in a single type, rather than having this integer
breakdown.

With all the above, that might be too much for now.

> 
> Of course, maybe I can't count and we aren't there yet.
> 
> Jonathan
> 

-- 
Kind regards,

Rodrigo Alencar
