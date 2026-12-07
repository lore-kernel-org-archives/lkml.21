Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647355;
	b=A30UTbCoKqVx4U8a/FYxne/tbFXSUb+0b+J9bQMeIDlRr7JP/jLmvOkzz8Ei7LD9pQ7S
	 nD7quD2G1zMupOc5WZV40ldHfzYDrhBE3LXl6tPD5pHZbsB6yVIhcLt9IMcOFyBYMGbRV
	 K5yf+GArkVjIwkq9oaJGN6+S8SEOVixWTYtpek3q2s7uidqDJzIviTmhN9bIzl2MHlP2z
	 TniVDNrNgbFUQsDKN43CZMeGtdy4qSCjI1TwzcHuCMbuJjuuusjGbAGB/Aq7YCrfSsB9Z
	 V4RwcjUcOffI2qmsmi0WYJ3+myz4/yZ/DxVvnvEh2smvBCx/2x0KPurfEs99I7kVzKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hMZxT6Lt5wQSWUe5zb7zxtfyYQATmj2CiZAyY5l0qQM=;
	b=W+5niLh7cZgU9tllm0zvAqrCDvDgKx77hTHatnxhM9hcmiO5oLPBK8mB7VSqUVXHgneF
	 NydQ7dawnPwtDHyOtVIWDun5YSXJMtsJoB7sPrcaoEINLQCNjhy+LZ2GO6E4dFtuhzQX2
	 tHxKMVdD+8zwPInteI/ekk03nGbqMR1KoO2JLvsM01C0zi0eTZ3CUVA9EgTbhpsCjw+Na
	 U5PjT9/PvnDEwHGLMkGLGbuD1py17twCG4+a/GDUypablLOBbxmI01jKjz+/fNHzFXoQ1
	 BXcq5UK+JT1ph07Fnl87GvYuR1AM5jcfDTsipyKCCa4f2cxhOT4sguU0YFzz9M3goUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+hzj1h+;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC07606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC07606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+hzj1h+
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c553eed3da8so193799266b.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647354; x=1797252154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hMZxT6Lt5wQSWUe5zb7zxtfyYQATmj2CiZAyY5l0qQM=;
        b=p+hzj1h+1Z8G/IoXWxspMJUU2W/4qN85CPN8FlLv9LreQ27sLr459bIfikzNi5q0Fk
         HhLoRyO23cIBgRF+xrgJcl/2JbKmCIEuU3aOhKpy1xpb2ul3J4MYzAO9JhhNpsx0dJ6J
         i4KvaarOA8G14m6W0OC9yXeqW0xEe+3wwkCRSkHXU33r683O8ZYXS6uxePnLToefr8Sl
         atlJajVeaNoyczlK1b5iM+f8j5gi84d2qjsCSUboyz+/Y8l8EDlAsUiExhVglZLC+SBT
         pJoeWghlrDNZIQGzoF/ahT/dxAEDx0mR+33uVG0JAMEVYXTFyIjwrVpWvLMjrtuaNDJQ
         BiWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647354; x=1797252154;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hMZxT6Lt5wQSWUe5zb7zxtfyYQATmj2CiZAyY5l0qQM=;
        b=A+n/n+n19/LvS+fQMDRBPH0EthcN7c6JRBldlc7KYLfV0Kh495e383r6QuBYhIBd1M
         ZKwtrh3Aj0G3jZ+14XSy6VX5GssmaRuDVyWbeEJiXHkMp74HVs1dIp2TIhv0HlGU2Rgi
         +1ochcSuR/IUhgQy1pACyXbidDlwG2SM3kNGUZ10WZ6/3WhFcDcRmXkUP/EUwu5JPpG5
         aXLzA+lXI7LJbnElNqu2ZFYxKfPDXuHlrOzMP0k3SW+jYnPDYA/15GP7Icip55bjhuSu
         2IqGivENgUXO8wxuLkHiBdzrW39cIuC7fs5UP/Zn8HnTeFryTA6emS6CmJoPYwlE9X7c
         a4BQ==
X-Forwarded-Encrypted: i=1; AL+hErGiBcSlXaO3AsqVrLTgb0k9lvNBssSgEP9y4dhRZG8nPnm/RWf5HxIeVPEH/EYCFB4zVENMuSCa8gb4hFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ENZzbPiGJhTKFQyF4xm8d58ycbDkwzcwrU9K+J2NutNahCeam
	9EDp2WcHZZkK1F4KhcZsmkdQ7LLpdqXrgY9A/F3YK+xwIwoMRFdqbsk8
X-Gm-Gg: AZFdTZenykOb5kBo/Ea4k2oS9NjtWTkp8NGRyjqNRaIxNtqXGQqjLwRdZnc3H6XZ8GW
	F02isk3Y8ztyBhWDvqG/ThIV7JGjwfuH5HQk5mZ6cyIhrsTqBdrr6hwE3QVahH1G8Cp5MZyfBAe
	Esujx0oYd1ETZ18Hu6DZVOeyA8lYbQ630EGugkyFzIzE7mbM0auNsH59sXAnW2cTWRpqlM3zuy3
	iXDsmZ2FTBKi6smM1IGeOrE8k/vRK0CviwMA9zI0ab9Pxp17beFzHoVpJhSkM5Yf8YpDgGC1Vro
	B9QqbbKFYQP3O6MHW0SglPt/rCy13rl+Mf9zBWGwzSd7JXSbwLCHyNt6fmd1o5wzxiqSsQL/Dh9
	ogtwlrpGollFvAza8x6nOmRXhGoSY4x7ysXmWvGB7eTyZmc3XOjco+yvA0n4FgrKTXo68WW76Yv
	GleVxhj5OTpZg4X0EYDq8R9nCoQWEZpd1era3YLdqr0RMTosyLdhv9FOiRKn/V3zvAmZcjYGjuu
	di+jSmKAsLg/suHHRP4zc5rJXdw2sbacjZT2R9/T3TB1Oz7TOhkbMJlqKeW97eJWLOCEkk9+a5V
	9GbvRU904OSaJmyvwgqBz7+jBisK0SRN8ec+sNZdZ3PyCdeBo7WEfY07poYTs7XJ
X-Received: by 2002:a17:906:595a:b0:c54:c9de:953c with SMTP id a640c23a62f3a-c54c9dea567mr275364666b.24.1796647353706;
        Mon, 07 Dec 2026 04:42:33 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3fbc2asm424992266b.46.2026.12.07.04.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:42:33 -0800 (PST)
Date: Mon, 7 Dec 2026 12:42:31 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Janani Sunil
 <janani.sunil@analog.com>, Marcelo Schmitt <marcelo.schmitt@analog.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Ana-Maria Cusco <ana-maria.cusco@analog.com>, Conor Dooley
 <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
 Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH 07/18] iio: adc: ad4170-4: Fix overflow in sample rate
 fractional part
Message-ID: <20261207124231.7ba72193@pumpkin>
In-Reply-To: <axZ_tQ6rH7UtdRm8@ashevche-desk.local>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
	<20261203-ad419x-release-v1-7-18578ab50524@analog.com>
	<axGjK6SiqLf3lzKd@ashevche-desk.local>
	<20261206201358.57b7a7c2@jic23-hlaptop>
	<axZ_tQ6rH7UtdRm8@ashevche-desk.local>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 7 Dec 2026 11:43:17 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Sun, Dec 06, 2026 at 08:13:58PM +0000, Jonathan Cameron wrote:
> > On Thu, 3 Dec 2026 19:13:15 +0200
> > Andy Shevchenko <andriy.shevchenko@intel.com> wrote:  
> > > On Thu, Dec 03, 2026 at 04:19:47PM +0100, Janani Sunil wrote:  
> 
> ...
> 
> > > >  		tmp0 = div_u64_rem(st->mclk_hz, 32 * ad4170_sinc3_filt_fs_tbl[i],
> > > >  				   &tmp1);
> > > > -		tmp1 = mult_frac(tmp1, MICRO, 32 * ad4170_sinc3_filt_fs_tbl[i]);
> > > > +		tmp1 = div_u64((u64)tmp1 * MICRO,
> > > > +			       32 * ad4170_sinc3_filt_fs_tbl[i]);    
> > > 
> > > A single line is okay in this case.
> > > 
> > > 		tmp1 = div_u64((u64)tmp1 * MICRO, 32 * ad4170_sinc3_filt_fs_tbl[i]);  
> > 
> > Sashiko calls out some issues with the patch description.
> > 
> > I also wonder if we can tweak mult_frac() to deal with 64 bit division?
> > Would be some fun __builtin_choose_expr stuff.
> > 
> > Not sure we need all the options, but some lazy LLM usage later
> > (this was more or less what I was thinking it might look like!)
> > 
> > /* n / d, using math64 helpers only when operands are wider than a long. */
> > #define __div_auto(n, d)						\
> > 	__builtin_choose_expr(						\
> > 		sizeof(n) <= sizeof(long) && sizeof(d) <= sizeof(long),	\
> > 		(n) / (d),						\
> > 	__builtin_choose_expr(is_signed_type(typeof(n)),		\
> > 		__builtin_choose_expr(sizeof(d) <= sizeof(u32),		\
> > 			div_s64((n), (d)),				\
> > 			div64_s64((n), (d))),				\
> > 		__builtin_choose_expr(sizeof(d) <= sizeof(u32),		\
> > 			div_u64((n), (d)),				\
> > 			div64_u64((n), (d)))))
> > 
> > /*
> >  * mult_frac(x, n, d) - compute x * n / d without overflowing x * n,
> >  * safe for 64-bit operands (including a u64 divisor) on 32-bit arches.
> >  * Requires (d - 1) * n to fit in the type of x * n.
> >  */
> > #define mult_frac(x, n, d)						\
> > ({									\
> > 	typeof(x) __mf_x = (x);						\
> > 	typeof(n) __mf_n = (n);						\
> > 	typeof(d) __mf_d = (d);						\
> > 									\
> > 	typeof(__mf_x) __mf_q = __div_auto(__mf_x, __mf_d);		\
> > 	typeof(__mf_x) __mf_r = __mf_x - __mf_q * __mf_d;		\
> > 	__mf_q * __mf_n + __div_auto(__mf_r * __mf_n, __mf_d);		\
> > })  
> 
> We need David to take a look...

A quick look before lunch...
There isn't (usually) a big advantage in using __builtin_choose_expr().
The code for ?: is pretty much the same unless you need the type of
the result to differ.
That then lets you use statically_true() and check the compiler-known
ranges for the value rather then the limit for the type.

If you are calculating a 'sample rate' can the values ever be negative?

If not there is already a function that does 'a * b / c' for u64 types
with a u64 result (allowing for a 128bit product).
(Something like mul_u64_u64_div_u64())
It doesn't come with a compile-time check for small values.
But there are run-time checks.
OTOH I didn't check whether it's division code is actually better
then the u64/u64 code on 32bit archs that don't have a 64/32 divide.

David


