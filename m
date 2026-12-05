Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796471585;
	b=uKMcPpIf60mOHFfN0bO1tMOozqeGXVOHgewat+6dKLStnIJGRyn9XUUxYWUFExPX58AM
	 tZUW4sT8nsCDs8RlJypVhcTnccp0i2wZntweSZx3dPcxcy6IlA4o/KCg7ym4+LVw9eX3X
	 ubpAyRCAnmeWWKJIhqul4p+cD8XzD8YxULZ08LE2pfhs81Tgyz0k2YtEXiX8hXXpReg68
	 JZgIobgEjq0aR9WaCx6VMZGBIiFg32h8es3W/qVJnAh5na1YkAFwFMk+D7vgCA6s1tlvI
	 ymIwhGtLZc4otIJsQhG6/2wUAakNNSJhPQe7XARRa4ddkrEDBcYplLpYmOWX6TGVv2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Z10iLhMdOiNnR4C5ARy3tEjNAAaQWCxQu9UkRBzYL5A=;
	b=2AYvVlrFZMBIPxMVpgvHyxf560ghZfWov7+8qD9qVvCcakSOD6u/5MWRaXShSuKejIox
	 MWjP6AkC50cQlBuQWF5xM2PDtsANan9kB1Y3/s42Gyz61zdanRKPdGJk/9caH+tcY7uRP
	 dfyOS2yFchMTHzkp6RdCImol5jkGIi63i8iJZcawFuBsjAiWLWLlQmWqFnnCJ0AdBL2Ec
	 HMlune0eabDxGa1cOqEb/SOaYQN02+M1VUUw6FunGx7VzUEGr2k1CA2boArtsY2ekaVG5
	 ZeZzcEe/THLoRZdjEduFkoX85kb8h3yqHX2hUgy/D0yRxZF9ifhVqNlFz4hDAwh/k0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6mCwdwG;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37AA606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 11:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B37AA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6mCwdwG
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1384153f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 03:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796471583; x=1797076383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z10iLhMdOiNnR4C5ARy3tEjNAAaQWCxQu9UkRBzYL5A=;
        b=c6mCwdwGfGjF6rRErtX+ha65a5r47+N6xbK4y2bFZ3g3REjbvReIv6gOREMSSGGL3M
         mfBq3z7c+XKXKCmbSG5ycY5pGsh30yWEBUFEbe2Z3Pj5fK308qQWLRsMMvXwvjZAf8Gm
         iDTzhNzoQnSRZ7y1uR4ebTg4V/mMXDvhRpS5xg8ra/zSHeM8VP/KJX4V4aqiJeYw5r3M
         /NOHOnXDWuplDSdShswx/nHLQJVo0N65nDu5cZG4zNfpIKeibSQqHXS0IKPOK5BQWCCX
         ApneKfFZHZeDm2jPMBXx4GzNhI5fhOy6iYxYWRaH5i+n2eTUBzGsqDzOhNEWoL4L/8LD
         wESQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796471583; x=1797076383;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z10iLhMdOiNnR4C5ARy3tEjNAAaQWCxQu9UkRBzYL5A=;
        b=2knZmqe+k43V5ENHea9m36O1d05OsZ+r7QG2VMieuURxIjtWRemHGDNsLZDrVAuRwo
         7NFn/lV712ublc5xk+KXpNowVcmJXtK+E4hXc2Gm9EWtOK+JWYM2RjFarB03hrEL1Fg1
         gqgy2nR+aNJG8Ty8dNHRqebZWNViA4tVkRKY7vSO6sEAu0FDdyLXLttvEhetL/bEcK4t
         SeQg5YdWPZt0FOpRcIuSyYeH/orJylGkR64QvYc8fhWivJeSzK6A039z99u7BmG9JQ0f
         5l7ylEc7yzlJGlofJ13KHreZ3/YD0DRmUTn3/7qftb06tOW3ErHa59q5omJtW9SB1I/Z
         3blg==
X-Forwarded-Encrypted: i=1; AL+hErEDMtLZex6WmvYywZY9KN5fRCGYkMuuDUs33KC8mGbecN2KhNAMMSYabgcLjeXhSgXjNbKGkgd38LJCSYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpFVsqmsXmCCZdb+n1afHS8uxUWPksKgZnX3y6cSR/43iqPS+J
	ys2LrBfKg1ZBn6uZaktEQ5Fdwe3U1+LAaD5S4hmEe3iDWhwu1jKii3Zf
X-Gm-Gg: AZFdTZeb+r6OY4403IVbJAQTnTgFSd7gckLotTdSEdl6+ImkrPsoycznYeL3B8V+hOO
	QEJhXU0Fs49/OD4Rw4BdeYdak6Aay2ptVkoYseMSExA+DsPxy6wwGfArwyUvfP5GHfY2E9vfbJ0
	1fpsbw/8NAL78KXpF5vjjZXx2HvN8fmYq3GGeWtjhSBMf38pvHvUGt9ZOpLqWk5cQT0AJ5rfhy4
	wJP+1do5Vx78CwDmrmooFmmP3entRp+WKCznQMzK3ar8OJr84Qd1tyIiYMzz+TQkZsQpWSv4HkX
	K5w1ezm1qw1qUrNFcuAlO1N1d+lc+y2+UPBuD4Qfwrb3Xt/QNPy5ucFvSm2I046hgfP4d+P06DJ
	yLf+eGEim0a500luIgP4pipSboIFr/u2vFDozHIjcadEDPnWukADoC38NkRmUtk/hp9alHqxDY1
	nZ1p5Y0/7YtJ/ZkSjUDBUmbfz86xhpshUc4PoOy+p/ukVDtRjAF55XUZWWeN2SznKApPrevwq9P
	1EmRRzJAjkc8Nb0R44ObSizOnvTE/JwLmyejOT+X4v//2Eh4DfHvfabEyinwkFnweZ6aAnZ5X2o
	02c1Vf/tabQT66NQQZ8oZEKQ2+vLQbDWnIDSaZmCiIr7wk3qDbBG59kQBzjDIdMO
X-Received: by 2002:a05:6000:25c3:b0:48e:7508:bc20 with SMTP id ffacd0b85a97d-4d1e291c3b1mr10926262f8f.2.1796471583113;
        Sat, 05 Dec 2026 03:53:03 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm10496566f8f.28.2026.12.05.03.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:53:02 -0800 (PST)
Date: Sat, 5 Dec 2026 11:53:01 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>, Jonathan Cameron
 <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Nicolas Ferre <nicolas.ferre@microchip.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Maxime Ripard <mripard@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, u.kleine-koenig@baylibre.com,
 linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v6 7/8] iio: adc: at91_adc: use HZ_PER_KHZ instead of
 raw 1000
Message-ID: <20261205115301.02c2a170@pumpkin>
In-Reply-To: <axLTiX7d6VUKpopD@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
	<20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
	<20261204143302.3aa7b7ed@pumpkin>
	<axLTiX7d6VUKpopD@ashevche-desk.local>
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

On Fri, 4 Dec 2026 16:51:53 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Fri, Dec 04, 2026 at 02:33:02PM +0000, David Laight wrote:
> > On Thu, 03 Dec 2026 19:30:11 +0200
> > Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:  
> 
> ...
> 
> > >	adc_clk = clk_get_rate(st->adc_clk);
> > > -	adc_clk_khz = adc_clk / 1000;
> > > +	adc_clk_khz = adc_clk / HZ_PER_KHZ;  
> > 
> > That doesn't seem to be the correct name for the division.
> > HZ_PER_KHZ is (named) for converting between Hz and kHz,
> > but you are converting between MHz and kHz so it is worse than
> > the literal 1000.  
> 
> Can you elaborate? adc_clk is in Hz, and dividing by 1000 (HZ_PER_KHZ)
> we convert the Hz to kHz.
> 

My brain hurts :-(
I do just prefer the constants...

David

