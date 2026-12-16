Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430273;
	b=iwEF6t2ACXV6H02BMccDDlQ0F62BJXEq/ltQ1nLKlMR6iuYvy9YjNAIHAYS7I7tHo9Pw
	 RsDYAEkFJ0iQX1ZL75yiiYwy58kaCMXjR6KMcBqVoL0NmdvsvKu+Q3Cdiq4D2t37ovMfS
	 9dBLdygt/HN+6XeOlnjpP/tla8yEReukZokHx6cU9tK2K6ZGeB7lFJoLE/t8p0qbrXu+z
	 IkNFkbEQcS+25wQjKecxhHb7h46lip06zTq5eIJ2VMf3p3umnr2y/NyHMZxGMCSp2MYtc
	 SMH8M9gK/03hc4XTLP0lIM+yFU9/ORxFaxJDChUvAiE+FbNHpQItt6UUZogKyKyE7yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=eztMn3XdZkrG8WnBFXRg43TlIDI17Bf8wyhHcr+7Si4=;
	b=OW55vxHmoM9fFbd5dqVFGsE40UUxxnHi/63rdHdBdlWo0AJinyEEfsNElPBArBgL+8Ck
	 A79fh6GNuA/bxZh7Uf4jhG3Fk3BrTX9XJEKz4P3h7Ky7O1ubJ4CevzwjVqobQAjt3VaMV
	 YPUIIdTr9iQlBWmbjj2a/BkpSQgW4Q2ktXCzOEucdj5kIqtnt5jSLvjhoMr6jS83bxpKh
	 ++Tdmun8/L51w5w/cQBM+Ql0pimLUh4VT6IdN5x536rDtg0TrrDZq0icv29VUmGg7L4Y1
	 ghESIPIg9yuH1DMmZoulv5dFGPoJEVqNSWt2zAo7Hi31jgF3dacW1ZTKuf4YEBIc2tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yhrb/6xH";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD29606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD29606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhrb/6xH
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1350662f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430271; x=1798035071; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eztMn3XdZkrG8WnBFXRg43TlIDI17Bf8wyhHcr+7Si4=;
        b=yhrb/6xH2xdSayyMziRg2/CnrrcbOgVOhxYe8y7hqShk+cHguTZs1NLii4R1QzPufk
         oAdc6z6HFqiw0VgPHcFRjd2PNNtbcVp9KpZEr92bFlwNBtbB3G/VOjt3LTbCE84S3CDg
         zIH1lqADiGBiiMOPJsEe80Pj7eXn2axF+Vy9+wKgwKvOL4nkg7HGJpmOPTS9uLM1Dwrf
         H3fPQaOrivDW0JfUb6Fapm0yxhrtWF2zwwSCyDfvhsdknJ2SU2kAidorcGxPy0jMBr2h
         MTHbH87Jf44wpLtBvyoRDTIRuQbFgY7u5JRzKwsA2IisFGn8z/J4okrTe13+XI3Ye3wm
         2t5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430271; x=1798035071;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eztMn3XdZkrG8WnBFXRg43TlIDI17Bf8wyhHcr+7Si4=;
        b=KcjI2QiAdspM0aBBKrahm2VzBLvRt0RjShP/RhAhEL8cRDqPH08H1+DJZOdWV06AQ+
         SrujXqo8qga0zY6ag8100IjFG6g4j7Bqb0qgS4b5Y65YJhWPBTwCvUFIOEaezwOQlx+2
         xInkAscIrc3uFTlOzwK2u54+WGX4rAgC9oj1OojK/0wyA+uMsA2v1lUooS5LOI4dfr9A
         FizqpguWcUgTAdFTYskOPolKEonclKSZnUodfZNRUbEgtandAdJv0kR4WONl9G2l02K7
         +2+I60JipIj4rgEAJs95msYCMBeoqzL30FHbjK0266hwWSFxMhtcr8O6NEHzVTdoB+of
         QtEQ==
X-Forwarded-Encrypted: i=1; AL+hErE+wf7z9Wbk/IxrLK0+RSvZm5t6WwpYHlBhy+GPHclWF39+Mmqqy2vJmJTKmUM8hKTZLL9DfT1AY7legGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR55OtvHz/XCf/5+mYp76c9Dqpylv40ixC5UzUBq67i2EcMdf1
	bfaESKwUgWAW7tyYHHl0TC/kzOU2UGFRne/+8TvRY2bnMS+hq0XYCn5k
X-Gm-Gg: AZFdTZcyqNkegUvXIBYU0+e+7PqXCOHILH/i8wVo8Jfss2Azr2p7OYwUSND3P88b6Rw
	YZefk+9SJq0FExGQWHQza41HaA/1rhRWSawOeQjUl/ChrJb0TXRutV64fsq3s5SQ4syuKZieQKD
	0V2Uy/KJ2d/PLZ5kkjsn9V6l6wgph2jjrqg2bEorw2Op6hu/aOtK/lja25OY896l/hdY65wVAwd
	koi+OHV/h/91hhhaMG3z2Yg0+3wX3QSerJ/ELkh0nW8cUguaE98o9gYwCQOMfXWd6dzB0+Pl1cA
	B8eKvuaQUSemPqJ+VvZV7tveh+WkJ14N4iVojbUviGkMWbxFziuPnDQR6b/lvr4Bnmv8nu0T8qD
	mfTOAjOlzlqtYy9J3dJwPjjzU8dcqsDSNsGc2DJi3+/o9hqZWFkUl4RMpx8UYqxu2c7nE+DC1UH
	WNVqJx69FDM9lPvrAip/A/xtpfTUXnf299Cf6sch3ofoIun2ZVdq4SFYVkNYNsaZSV7JZYl0xpA
	hiTWTijbcddro/3qvZFW+mRwb6x2gdFV2c+fqTb0gkhNMBltaGWCtDKP3e4ZSjk95TMcIFy6FDt
	jSN+o5XsLgSPvPrgxhk5bNHgU8jOzWi0+4awDkg6a99H5JM+IO9h1tdYxXPn5WM77CsPbGt5Rln
	b+iIyQ62XBMdOcfeeKfJIKUMczKZ/fYeHL5Zxuu7Pg+gmDPU1QFYnE7k=
X-Received: by 2002:a05:6000:2c08:b0:4eb:3bdb:4421 with SMTP id ffacd0b85a97d-4eb3bdb4606mr1725250f8f.39.1797430271374;
        Wed, 16 Dec 2026 06:11:11 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.131.netskope-rdns.com. [24.206.116.131])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm6117945f8f.40.2026.12.16.06.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:11:10 -0800 (PST)
Date: Wed, 16 Dec 2026 14:11:05 +0000
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
To: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, linux@analog.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <xp4oxvrr4cqw3oclphzvjlhnttk6nrrehx6wbylxkenoxr6mkv@fl4fnsk2hggs>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
 <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
 <20261215113012.50ff92155b256a65@analog.com>
 <20261216004707.59454aeb@jic23-hlaptop>
 <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
 <j2bo5hshije7vm3pom5xnipo3u2u63cswfqk3mqs4dhjdiboxm@jx42aya3puir>
 <20261216134814.48df5f564e1c8178@analog.com>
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
In-Reply-To: <20261216134814.48df5f564e1c8178@analog.com>

On 16/12/26 13:48, Nuno Sá wrote:
> On Wed, 16 Dec 2026 12:59:12 +0000, Rodrigo Alencar wrote:
> > On 16/12/26 09:51, Rodrigo Alencar wrote:
> > > On 16/12/26 00:47, Jonathan Cameron wrote:
> > > > 
> > > > > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > > > > +	{
> > > > > > > > +		.name = "calibphase",  
> > > > > > > 
> > > > > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > > > > second user of it though...  
> > > > > >
> > > > > > admv1013 also has a calibphase attr, but in a differential channel.
> > > > > > Then, maybe I could have it documented under:
> > > > > >
> > > > > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency  
> > > > > 
> > > > > Also meant that maybe it's time to move it to a normal channel attr
> > > > > mask. Up to Jonathan though.
> > > > 
> > > > This one is 'natural' enough that I think that is a good idea.
> > > > However I think we just ran out of space.
> > > > So we'd need to add a new set of info_mask_* and the available
> > > > counter parts.
> > > > 
> > > > I don't have a particularly clean solution for that.
> > > > 
> > > > Can either go u64 for each of them and have to bounce
> > > > them through bitmap_from_u64() to use the iterators or
> > > > add more unsigned longs.  I guess the first 32 lasted us
> > > > quite a while so another 32 bits should take us through
> > > > a few years.  After that we'll have to just add additional
> > > > elements and have some.  So my preference is use u64 and
> > > > have slightly more complex core code and set with BIT_ULL()
> > > > for the upper bits.
> > > > 
> > > > Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> > > > no impact on 64 bit systems.
> > > > 
> > > > Whilst I have been assuming we'd need to do that sooner or later
> > > > it feels a bit mean to make it Rodrigo's problem.
> > > 
> > > I would not bother. However, read_raw() and write_raw() callbacks use:
> > > 
> > > 	long mask
> > > 
> > > as parameter. That would be a massive refactoring, unless new callbacks
> > > are introduced and the old ones deprecated. Maybe that would require a
> > > separate patch series. And I suppose it would need to be done carefully,
> > > for instance, instead of using val and val2, I would have an "union iio_val"
> > > to cover multiple formats in a single type, rather than having this integer
> > > breakdown.
> > > 
> > > With all the above, that might be too much for now.
> >
> > You can ignore my overthinking.
> 
> Which led to my own overthinking in the previous reply :). long info is
> not really an issue

That’s true; I led you into an error, just as I myself was led into error
by the parameter name.

> 
> >
> > I could not help but give it a thought. I suppose that the following scales
> > better:
> >
> > /*
> >  * struct that covers both standard and extended attrs
> >  * (we dont need read/write func pointers for each attr)
> >  */
> > struct iio_chan_attr_info {
> > 	const char *name; // NULL for standard IIO_CHAN_INFO_* attr, not NULL for ext_info 
> > 	unsigned int id; // IIO_CHAN_INFO_* could go beyond 64, or ext_info private value
> 
> If I'm not missing nothing the above could be a bit tricky. We would
> need to make sure ext_info private value to not clash with typical INFO
> stuff. Or do you mean having combined_attr_info making the distinction?
> If so, not sure it's much better than the dedicated callbacks for
> ext_info attrs.

In fact, 'name' would indicate if it is an extend attr or not.
That might not look nice indeed.

> > 	unsigned int format; // write format, e.g. IIO_VAL_INT, IIO_VAL_INT_PLUS_MICRO, IIO_VAL_DECIMAL64_PICO, ...
> > 	enum iio_shared_by shared;
> > 	enum iio_available_type; // IIO_AVAIL_* (include IIO_AVAIL_NONE = 0 to skip available attr)
> > };
> >
> > struct iio_chan_spec {
> > 	/* ... */
> > 	union {
> > 	        const struct iio_chan_attr_info *attr_info; // new pointer     
> > 	        const struct iio_chan_spec_ext_info *ext_info;
> > 	}
> > 	/* ... */
> > 	unsigned int combined_attr_info:1; // choose between attr_info or ext_info
> > };
> >
> > union iio_val {
> > 	s64 integer64;
> > 	s64 decimal64;
> > 	struct {
> > 		s32 integer;
> > 		s32 fract;
> > 	};
> > 	struct {
> > 		s32 numerator;
> > 		s32 denominator;
> > 	} fractional;
> > 	struct {
> > 		s32 numerator;
> > 		s32 exponent;
> > 	} fractional_log2;
> > 	char character;
> > };
> 
> I do like the above union. But this is kind of a big refactor that is
> not strictly needed for having >= 32 masks so not sure if it should
> depend on it.

You're right, I only went into it because I told myself new read/write
callbacks were needed. =(

That makes Jonathan's proposal the easiest option forward to support
>= 32 masks.

> - Nuno Sá
> 
> >
> > struct iio_info {
> > 	/* ... */
> > 	int (*read_chan_attr)(struct iio_dev *indio_dev,
> > 			      struct iio_chan_spec const *chan,
> > 			      struct iio_chan_attr_info const *info,
> > 			      union iio_val *val);
> >         int (*read_chan_attr_avail)(struct iio_dev *indio_dev,
> > 				    struct iio_chan_spec const *chan,
> > 				    struct iio_chan_attr_info const *info,
> > 				    const union iio_val **vals,
> > 				    size_t *length);
> > 	int (*write_chan_attr)(struct iio_dev *indio_dev,
> > 			       struct iio_chan_spec const *chan,
> > 			       struct iio_chan_attr_info const *info,
> > 			       union iio_val const *val);
> > 	/* ... */
> > };
> >
> > There are trade-offs involved, but all of that should cover every attribute
> > we may have at the moment, plus, it works as an extension without driver
> > refactoring.

-- 
Kind regards,

Rodrigo Alencar
