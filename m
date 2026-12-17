Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479549;
	b=2/O1+Ob0yzLflcSnzC/Q9VjkqMzQn/T4/G1Z62E5+tOUIO7eZTcVXup2obB7wbHDVM4K
	 LatBH5nLh8A869XssUIixaUuTA+DtnnX2URDW1XcYhPcvLfzZMc+cCOCz2sqIym3e+hhn
	 BQ6yLGNK/X391k37ZNY4mwzNxF1+wH1kGveQH8LW30emr1WTdGQ0slWtpu9b4fsaal2aw
	 WPeogl0YX7/a5AexARHz6jBOHfw/HEeVqYh4uCzaWjJUNdA4Efbn1jCjq3O4AbbrHRFf7
	 BF0z6ZdWjdfWuaWJbKXvDXvA4tRoliwK5x2mJk5OKc5TzDdEh2u+CaeJNHflB0HgKYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479549;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=norJmv1PHl/ECy0uTgt3c2dJvnWGeRqS8/YZHnRF4B8=;
	b=xpsH2fwJUEckA4HK/ifMA8fv35cuQkMejejs4P+N9K1LX/Y5WsCGfm7Jjhbdt28DSF1t
	 q7uyU6tEsw60H9w73ovWkoRZxCBwGp1pgBcc3ltaUXaO/I+pl57RYjdYfRPTHLPyeY22b
	 CUAEonlBDvUg1ylnmu5pfp2Rq5McY38UBlr5jKS/gbGKLV88mgF8Eq7FUNJMUXuTgU0hV
	 hygnze4q0o0xyHjhwZcwAyB9s3zIJrmoPtcConGkng1Oe4Fj75cFJmayiICWpSwjJdauC
	 P9px8ilGOvEDJMtYlGfKawwhmcr58Gp7IBqfBw/lyatp55gFmDLPduqzggfvjXwWkxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S7mbMvWd;
	arc=none smtp.remote-ip=95.215.58.159
Received: from mta1.migadu.com (out-159.mta1.migadu.com [95.215.58.159])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B2F606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B2F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S7mbMvWd
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BYxXDkNXxnccETT7uuNy+ZeFSP+d7EfnnipKa2aHGuk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797479547; v=1; x=1798084347;
 b=S7mbMvWdBTA4E9gpFm2699jTKc8CzoB7inpUbqux+j0O/+LNuAkL748QURCFq6S7mvFS+D2s
 KXwH4YzgPImPb4t2fnfuSLTZvTqP0XATprY7uj9e/I8p9w0IXD+C1CfEwBYkD4KfX6bOiXnJjhJ
 lGxDg1zybl3T1W9bA6EfC2cE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b3564bac6368c4a7;
	Thu, 17 Dec 2026 03:52:26 +0000
X-Mizu-Trace-ID: b3564bac6368c4a7
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 03:52:21 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, andy@kernel.org,
	krzk+dt@kernel.org, robh@kernel.org, dlechner@baylibre.com,
	nuno.sa@analog.com, conor+dt@kernel.org, joshua.crofts1@gmail.com,
	siratul.islam@linux.dev, maxwell@maxwelld.cc,
	u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	akhileshpatilvnit@gmail.com, akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v3 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <20261217035221.GD2022537@u5ce4748bae3b54.ant.amazon.com>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
 <64775cd3c3b72d532c7029a840ecfbc652a6c162.1796958812.git.akhilesh.patil@linux.dev>
 <axwoSf5fnPYJHDlm@ashevche-desk.local>
 <axwphVelkMnQDDK5@ashevche-desk.local>
 <20261213033436.7be360fe@jic23-hlaptop>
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
In-Reply-To: <20261213033436.7be360fe@jic23-hlaptop>

On Sun, Dec 13, 2026 at 03:34:36AM +0000, Jonathan Cameron wrote:
> On Fri, 11 Dec 2026 18:49:09 +0200
> Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> 
> > On Fri, Dec 11, 2026 at 06:43:53PM +0200, Andy Shevchenko wrote:
> > > On Fri, Dec 11, 2026 at 04:13:19AM +0000, Akhilesh Patil wrote:  
> > 
> > ...
> > 
> > > > +static int acd10_get_instrument_num(struct iio_dev *indio_dev)
> > > > +{
> > > > +	struct acd10_state *drv_state = iio_priv(indio_dev);
> > > > +	struct device *dev = &indio_dev->dev;
> > > > +	int ret;
> > > > +
> > > > +	guard(mutex)(&drv_state->lock);
> > > > +
> > > > +	ret = acd10_serdev_transfer(drv_state, ACD10_CMD_READ_INS_NUM);
> > > > +	if (ret)
> > > > +		return ret;  
> > >   
> > > > +	memcpy(drv_state->inst_num, &drv_state->buf[ACD10_FRAME_DATA_START_IDX], 10);
> > > > +	drv_state->inst_num[10] = '\0';
> > > > +
> > > > +	dev_dbg(dev, "Instrument number: %s\n", drv_state->inst_num);  
> > > 
> > > As Jonathan already pointed out, use %.10s.
> > >   
> > > > +	return 0;
> > > > +}  
> > 
> > Ah, now I see what you have done with that. Why not use the same buf size as 10
> > and use actually sizeof() instead of all these 10:s here and there?
> > 
> > So, it will be "%.*s", (int)sizeof(...), inst_num. You don't need to consider
> > it as a NUL-terminated string at all.
> > 
> Ah. I missed the second use.  Why is the inst_num size 16 in the first place?

Instrument number is 10 bytes ASCII.
When NULL terminater added it needs 11 bytes, so I had rounded it up to 
16, just to have some room initially during development.

But, now, in v4, I will keep it 10, and we can use "%.*s" formatting.

Regards,
Akhilesh

> 
> 
