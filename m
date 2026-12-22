Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931053;
	b=rbEIn/cOZAwO4W6IdYkX9sPVlv51xMxWd72LQR8L4M+X++zecL3csJcEHK4G2swa+CHa
	 QU/GJejtyZvM18NfcKx629iSlQC+2Qiaz9KG5Bn1fK860t9a23bmCEuq7Ja1rIOvmdAUC
	 SQ2hZ7X9tAK+LMFTCyY+Tgfe1GcNn3uxtgF/5L+dzN31FoVhWrfmjJLNC81idT7SI/TAC
	 p+quXYrnBjil7QFfBUlk6bfWOH6M0j46LXPexU53AXHYiKhojsn2TRwUwXNSVCA4mQX4O
	 FXa5gISb6z9+KwJp3n2mZoEHg3bm81zvagOoCRtKNqQqgFfnn0R7JBo6kjW1uc1yLrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=ZcWrzcJmHnKLfIth8Hq0VVVorp5Yd+R9eyEP+D8qZaE=;
	b=1ZGqnWpCssS6LAftkMBdbb5uYOl3GoRGctliHrX58Db4e8OCS///oqFBa9PK1JLH/088
	 C2JOZf/HlpQWyqmWXr7EjAF8LCzDJuGTJG4CUxcvrT228XaxxlE5j0QUmuukuNElj8zqs
	 fBrFvF8sviRsj5m9fGEraJV2Y1w1Vu2ixI0iU2ZhLfOur7JS27ncULTIkNkDygdB36kir
	 SAoaei/mHiZQCQEaAg73sqOOvGMgZ7jeW0f3oGZjuTunHINaPvnNhxEbLzkvYGiVgKW/j
	 FpKMeQeexgwcz13mWVUJbow+C3EpHVcRisZUS1QP763Wm0xR7Kcu6Xn1oBFVwgrImBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sz3d1RII;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD00606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD00606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sz3d1RII
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso2133315e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797931051; x=1798535851; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZcWrzcJmHnKLfIth8Hq0VVVorp5Yd+R9eyEP+D8qZaE=;
        b=Sz3d1RIIT2UN3j/hC1/WeiYat6R1pG2x05wG+iGzJfJQeAZ50H0nZL34KgcQA8qn9C
         LMSxFp9U8dTC9tehFhc3a33pt8PYgqdWzKuBIWfJP59jIaaM6ZlU1Yvcrmwc0nWC0rMN
         Enn8+wJUGXO/YZEqE0zedWiMUsKflRo2SSb8XFljWW2Kx6EpLqCKYprbI5Qp4CxFcrnG
         MBRH4DHuxaL99HndBx0hRF3cndVzjAjv3ZEkHAtR4Y8zNPn+3v0iGi37X1H+9oiRbnEg
         YTcXjQ2tREcWn08mkOkxexAXWRaVloLEl+Y0KGpqTnP8KKeWAhbLUuKvBDsaULN1Yg1B
         H8Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931051; x=1798535851;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZcWrzcJmHnKLfIth8Hq0VVVorp5Yd+R9eyEP+D8qZaE=;
        b=M02NyS6AIFHY+O5HpMWYnm126uWdHMJYOTE7r2R28dPEQxBu2eQG22MpivfMUjn5bm
         OHc4fHKQoQzPrwWkv5uVyKTZ0G4tB6stLY14aqULSag3OQBRBLyqh8mX652dEpujVgtV
         Yz1UELC+dWJv2uE5PfT0s44AmPChndu4fZQo3lxpclbG3KHdGQL6iBp3iMsZM9JO61g3
         1lrIEi8EW6jPRsy32PYJMwrJUoayFKF25U8rXuPfp2F4Xw8Qc0PL2yMYNfjnmqghEoqz
         cHkHOV9npdzL5pmSKLquZTQ9UDLK2KPo2hSfbpi4GRgSCYlOrnPwsWFsy//IYEaOe2Zf
         N7og==
X-Forwarded-Encrypted: i=1; AL+hErGutK/boCiXLXRiEh2pSu41dzRHx38Yp2/cO21oU9KhoEOOiGKFpfythgn6+KKCbhRnxSxHUIB+q7mz2Xs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUxpHQZUWjE8PyaQSCxUf9EpU+5XIbF7BRWuzUvn/g0W2L1jl3
	6OA64cGX2JuK4oQUfJRo0UVQEmgCJrdoVknmVOxf5xCn5xfHrSCiihOL
X-Gm-Gg: AZFdTZfvKs81X89DVMfZgBjzT5e1Wkuhanzayg+m9iGJQQU7BOQF71NFo/DlpSTOD5B
	X2lVQd/901upKjUC75dW6nw8uJI8gw716ButpopdAi386ZHKUl7bczj64KiYMuWba9e7jfG+Xfe
	ldsXh2n1fBBv+/rpfamf4SLSEaYRWVI8yrLJ6JfZvQPdYn6DesbQgd/uR0VC5F2uCcKK0SlUDwu
	7JcrgjOfQrrhTqCiJPh9Q3yt3n0WD/F2VsOlOrbgK2n9OIKWdIpnCJlVXu7rA97WaQzaoZJRI3Z
	O6nn255EVhhuSUtbiAXvaXez736pFfF/oqFtqfSZN0izCzHxOQgBlxtywaktU4+a+G6WRZmRCbk
	NPPzOeG29SMiCgnuuTZDnOZ3jebXLvfKHyADIP7RLvvd1lPgXgNc5m8/eQE2Vlv4gT/MoAm1NS4
	G8fAA1BlWCn0m180bnTf1L+MEHabjafm/KRyo8fXidLHRhD1rp6CkeFQclsl7rQQq4ayqnG68MT
	CfnNJFsA3N/wjvX0Iu/fkcGm8wNsWye+8jHUvcglMhCaQz7b/qDAYH1fW+KJKLF0v3GgB0BJ8n3
	W8pKyqjYf1DCGrBYMS5RY818VphuAPxsJQp5pAypB/X4xemqv1IYv1pYLQN4BJfkIMA5O4SeBqF
	0AixBhSZlJDZw7fW9Hix1FseIrow6exC+gTYMtXLM7mio3GdYGgG7uTw=
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr23609075e9.6.1797931050844;
        Tue, 22 Dec 2026 01:17:30 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.131.netskope-rdns.com. [24.206.116.131])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm23296295f8f.23.2026.12.22.01.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:17:30 -0800 (PST)
Date: Tue, 22 Dec 2026 09:17:28 +0000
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
Message-ID: <64cxbpvyhdut567p4cpkatvyp2ofr5xk4pxlce7tj476ydgbnx@sftp3kb4yhah>
References: <20261215113012.50ff92155b256a65@analog.com>
 <20261216004707.59454aeb@jic23-hlaptop>
 <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
 <j2bo5hshije7vm3pom5xnipo3u2u63cswfqk3mqs4dhjdiboxm@jx42aya3puir>
 <20261216134814.48df5f564e1c8178@analog.com>
 <xp4oxvrr4cqw3oclphzvjlhnttk6nrrehx6wbylxkenoxr6mkv@fl4fnsk2hggs>
 <20261216145551.c850f5dea4cb83e6@analog.com>
 <20261218181433.2bfbbe6f@jic23-hlaptop>
 <20261220114735.64aeefe9d8a0fb0d@analog.com>
 <20261220124656.111803f2@jic23-hlaptop>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261220124656.111803f2@jic23-hlaptop>

On 20/12/26 12:46, Jonathan Cameron wrote:
> On Sun, 20 Dec 2026 11:47:35 +0000
> Nuno Sá <nuno.sa@analog.com> wrote:
> 
> > On Fri, 18 Dec 2026 18:14:33 +0000, Jonathan Cameron wrote:
> > > On Wed, 16 Dec 2026 14:55:51 +0000
> > > Nuno Sá <nuno.sa@analog.com> wrote:
> > >  
> > > > On Wed, 16 Dec 2026 14:11:05 +0000, Rodrigo Alencar wrote:  
> > > > > On 16/12/26 13:48, Nuno Sá wrote:    
> > > > > > On Wed, 16 Dec 2026 12:59:12 +0000, Rodrigo Alencar wrote:    
> > > > > > > On 16/12/26 09:51, Rodrigo Alencar wrote:    
> > > > > > > > On 16/12/26 00:47, Jonathan Cameron wrote:    
> > > > > > > > >     
> > > > > > > > > > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > > > > > > > > > +	{
> > > > > > > > > > > > > +		.name = "calibphase",      
> > > > > > > > > > > > 
> > > > > > > > > > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > > > > > > > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > > > > > > > > > second user of it though...      
> > > > > > > > > > >
> > > > > > > > > > > admv1013 also has a calibphase attr, but in a differential channel.
> > > > > > > > > > > Then, maybe I could have it documented under:
> > > > > > > > > > >
> > > > > > > > > > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency      
> > > > > > > > > > 
> > > > > > > > > > Also meant that maybe it's time to move it to a normal channel attr
> > > > > > > > > > mask. Up to Jonathan though.    
> > > > > > > > > 
> > > > > > > > > This one is 'natural' enough that I think that is a good idea.
> > > > > > > > > However I think we just ran out of space.
> > > > > > > > > So we'd need to add a new set of info_mask_* and the available
> > > > > > > > > counter parts.
> > > > > > > > > 
> > > > > > > > > I don't have a particularly clean solution for that.
> > > > > > > > > 
> > > > > > > > > Can either go u64 for each of them and have to bounce
> > > > > > > > > them through bitmap_from_u64() to use the iterators or
> > > > > > > > > add more unsigned longs.  I guess the first 32 lasted us
> > > > > > > > > quite a while so another 32 bits should take us through
> > > > > > > > > a few years.  After that we'll have to just add additional
> > > > > > > > > elements and have some.  So my preference is use u64 and
> > > > > > > > > have slightly more complex core code and set with BIT_ULL()
> > > > > > > > > for the upper bits.
> > > > > > > > > 
> > > > > > > > > Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> > > > > > > > > no impact on 64 bit systems.
> > > > > > > > > 
> > > > > > > > > Whilst I have been assuming we'd need to do that sooner or later
> > > > > > > > > it feels a bit mean to make it Rodrigo's problem.    
> > > > > > > > 
> > > > > > > > I would not bother. However, read_raw() and write_raw() callbacks use:
> > > > > > > > 
> > > > > > > > 	long mask
> > > > > > > > 
> > > > > > > > as parameter. That would be a massive refactoring, unless new callbacks
> > > > > > > > are introduced and the old ones deprecated. Maybe that would require a
> > > > > > > > separate patch series. And I suppose it would need to be done carefully,
> > > > > > > > for instance, instead of using val and val2, I would have an "union iio_val"
> > > > > > > > to cover multiple formats in a single type, rather than having this integer
> > > > > > > > breakdown.
> > > > > > > > 
> > > > > > > > With all the above, that might be too much for now.    
> > > > > > >
> > > > > > > You can ignore my overthinking.    
> > > > > > 
> > > > > > Which led to my own overthinking in the previous reply :). long info is
> > > > > > not really an issue    
> > > > >
> > > > > That’s true; I led you into an error, just as I myself was led into error
> > > > > by the parameter name.    
> > > > 
> > > > Yeah, I know :)  
> > >
> > > Maybe given it lead you both astray and I wince everytime I see that in a driver
> > > it is time to rename it to element or something like that?  We can do it for
> > > the callback definitions with a comment to explain to anyone confused that it
> > > was named mask previously then start by having new drivers use the new name.
> > > Doing that would be less painful than flipping to an enum (we can wait for c23
> > > to become standard in kernel to do that as it brings enum x : long)
> > >
> > >
> > > It's in there with all the things called masks that are really bitmaps as
> > > they aren't being used to mask anything.
> > > Naming is hard, but sometimes I made some really silly decisions!
> > >
> > >  
> > > >   
> > > > >    
> > > > > >     
> > > > > > >
> > > > > > > I could not help but give it a thought. I suppose that the following scales
> > > > > > > better:
> > > > > > >
> > > > > > > /*
> > > > > > >  * struct that covers both standard and extended attrs
> > > > > > >  * (we dont need read/write func pointers for each attr)
> > > > > > >  */
> > > > > > > struct iio_chan_attr_info {
> > > > > > > 	const char *name; // NULL for standard IIO_CHAN_INFO_* attr, not NULL for ext_info 
> > > > > > > 	unsigned int id; // IIO_CHAN_INFO_* could go beyond 64, or ext_info private value    
> > > > > > 
> > > > > > If I'm not missing nothing the above could be a bit tricky. We would
> > > > > > need to make sure ext_info private value to not clash with typical INFO
> > > > > > stuff. Or do you mean having combined_attr_info making the distinction?
> > > > > > If so, not sure it's much better than the dedicated callbacks for
> > > > > > ext_info attrs.    
> > > > >
> > > > > In fact, 'name' would indicate if it is an extend attr or not.
> > > > > That might not look nice indeed.
> > > > >    
> > > > > > > 	unsigned int format; // write format, e.g. IIO_VAL_INT, IIO_VAL_INT_PLUS_MICRO, IIO_VAL_DECIMAL64_PICO, ...
> > > > > > > 	enum iio_shared_by shared;
> > > > > > > 	enum iio_available_type; // IIO_AVAIL_* (include IIO_AVAIL_NONE = 0 to skip available attr)
> > > > > > > };
> > > > > > >
> > > > > > > struct iio_chan_spec {
> > > > > > > 	/* ... */
> > > > > > > 	union {
> > > > > > > 	        const struct iio_chan_attr_info *attr_info; // new pointer     
> > > > > > > 	        const struct iio_chan_spec_ext_info *ext_info;
> > > > > > > 	}
> > > > > > > 	/* ... */
> > > > > > > 	unsigned int combined_attr_info:1; // choose between attr_info or ext_info
> > > > > > > };
> > > > > > >
> > > > > > > union iio_val {
> > > > > > > 	s64 integer64;
> > > > > > > 	s64 decimal64;
> > > > > > > 	struct {
> > > > > > > 		s32 integer;
> > > > > > > 		s32 fract;
> > > > > > > 	};
> > > > > > > 	struct {
> > > > > > > 		s32 numerator;
> > > > > > > 		s32 denominator;
> > > > > > > 	} fractional;
> > > > > > > 	struct {
> > > > > > > 		s32 numerator;
> > > > > > > 		s32 exponent;
> > > > > > > 	} fractional_log2;
> > > > > > > 	char character;
> > > > > > > };    
> > > > > > 
> > > > > > I do like the above union. But this is kind of a big refactor that is
> > > > > > not strictly needed for having >= 32 masks so not sure if it should
> > > > > > depend on it.    
> > > > >
> > > > > You're right, I only went into it because I told myself new read/write
> > > > > callbacks were needed. =(    
> > > > 
> > > > FWIW I'm not that convinced on the struct iio_chan_attr_info stuff but the
> > > > above representation of an iio val seems interesting to me. Naturally
> > > > that sill means a conversion of the existing callbacks which can
> > > > definitely be done progressively. But it does require someone with the
> > > > will (and time) to do it :)  
> > >
> > > The problem wouldn't be doing it (llm and a few dolars) but the review
> > > that there wasn't something subtle going on + the folk who would moan
> > > at conferences for the pain it is causing them for backports!
> > >
> > > + the pain it would cause those with out of tree drivers.  
> > 
> > True! And I would be one of those suffering with all ADI out of tree
> > stuff :)
> 
> Thinking a bit more on this, we could do it the slow way.
> So new callbacks that we slowly transition drivers over to. Then deprecate
> and remove the old interface maybe a year later (it'll take us about that
> long to review all the per driver patches).

It turns out that LLM agents are pretty good in backports too. I'll see
if I can put together an RFC proposing this slow transition to new callbacks.

In the meantime, I have sent a v2 for this one. Sashiko still has lots of
feedback, so I would appreciate a review that would focus on the ABI.

> 
> Jonathan
> 
> > 
> > - Nuno Sá
> > 
> 

-- 
Kind regards,

Rodrigo Alencar
