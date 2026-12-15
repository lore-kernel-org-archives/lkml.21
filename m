Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370436;
	b=uB6fOY+A/ucv+SDTYuHFVlVV/kjkU/a5Gv4kdMW5pjOPH4lWL20tHVdLx60gFyOSiREG
	 hZxNpSUs2Pz8GIhCklymZUoi3ppw6R5lMlBpnKp/RBXjmp8K3u21muiNwGisllj/CMxZs
	 QGlUXe9OpQnPdwF6PyLlHUIs0KER3IhjSVcPJiCEpP1JJRhuVctR0ha7BmpoQkK+/REZ7
	 Mg7ZUqqEvtjZO+urfG76NHTC2ZKYLyxmuGAv7nRqgQW/Ww1ChpQe2faaXCDyJd8j/DJlD
	 sP6wGdbKrUBcxMwv4d5dGTbunS4iaQ5S36pTNFnnSbQPGQ8eILC9TsNeLeq4qFgqX6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370436;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=a5CEvbbBOFF5aemK3sm/WGgEy+q56VopzDhiyVRhYQQ=;
	b=20nR61Y9BLHF1gJ1Hh/vbt+Kyx1rOSZv+cRBr+ilLs2e+1cT4Qj0sdHvRnk8EvWAdIj+
	 z9bCZDRWAvBf6o/m2l9KW7eIprrA5nhRyjitZJl9/0Dt8kX2VJG9BKnQlphe6/X20GaWh
	 sKbANf0ylwd0hmag6j8koPjFBUhTQYShkLRQwC35Ppc6pcvpqf71PMPm/1FqgPY2a6XO+
	 iLBbCcYW6ZvB/30rlKpVu76qSPj+KDzL+wOfbtxNG2DyTfXuiF6hnrpsfSQ2jTBkM6bb7
	 58wlBk/oz4Ca3I18bAUbyeq9XHfJ/j3U09ieAzgoQ7l4lAGs1a9TT3UXNwVfB9rnBpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LhAS6wn3;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E3A606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LhAS6wn3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=a5CE
	vbbBOFF5aemK3sm/WGgEy+q56VopzDhiyVRhYQQ=; b=LhAS6wn3ukEZz7Gw8i9P
	nIOhoCOlFk4ul2msJUJfxxm8MWBmczXVDjzyDzwIz2CMPUv6xSo6nWbtLqa67T1I
	eCPSFqSeFe3d1kgNfC0CjlQeZFnx0W2/c+8juIWgC+Vuz9Rnpz0G6qmnW75oPrCn
	uLoYoVohRegDZTmlyDTcHh1D80S7p88cf23K0/0t9CBu5q87QIBfpfoUIj2ehqra
	Rw8XK6FDL6IjbpetOzBnb8xb6VvuWWzOFJnfs6+3/5SruP6Eu6lglMQO5ApDKdzv
	UbzhhjXFLFLTCG9bmUQxVJYGx+vvCibwgGeKdMTcwU55NyJuDH5O3TiGp6bWgYql
	sg==
Received: (qmail 778556 invoked from network); 15 Dec 2026 22:33:53 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 15 Dec 2026 22:33:53 +0100
X-UD-Smtp-Session: l3s3148p1@SP826rJiYqgujnuH
Date: Tue, 15 Dec 2026 22:33:53 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 3/8] i2c: mux: add support for per channel bus
 frequency
Message-ID: <ayGyQQmTPKordEde@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-3-778a12cfe93b@gmail.com>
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
In-Reply-To: <20261015-i2c-mux-v13-3-778a12cfe93b@gmail.com>

On Thu, Oct 15, 2026 at 01:01:50PM +0200, Marcus Folkesson wrote:
> There may be several reasons why you may need to use a certain speed
> on an I2C bus. E.g.
> 
> - When several devices are attached to the bus, the speed must be
>   selected according to the slowest device.
> 
> - Electrical conditions may limit the usable speed on the bus for
>   different reasons.
> 
> With an I2C multiplexer, it is possible to group the attached devices
> after their preferred speed by e.g. putting all "slow" devices on a
> separate channel on the multiplexer.
> 
> Consider the following topology:
> 
>                       .----------. 100kHz .--------.
>     .--------. 400kHz |          |--------| dev D1 |
>     |  root  |--+-----| I2C MUX  |        '--------'
>     '--------'  |     |          |--. 400kHz .--------.
>                 |     '----------'  '-------| dev D2 |
>                 |  .--------.               '--------'
>                 '--| dev D3 |
>                    '--------'
> 
> One requirement with this design is that a multiplexer may only use the
> same or lower bus speed as its parent.
> Otherwise, if the multiplexer would have to increase the bus frequency,
> then all siblings (D3 in this case) would run into a clock speed it may
> not support.
> 
> The bus frequency for each channel is set in the devicetree. As the
> i2c-mux bindings import the i2c-controller schema, the clock-frequency
> property is already allowed.
> If no clock-frequency property is set, the channel inherits the parent
> bus speed.
> 
> The following example uses dt bindings to illustrate the topology above:
> 
>     i2c {
>         clock-frequency = <400000>;
> 
>         i2c-mux {
>             i2c@0 {
>                 clock-frequency = <100000>;
> 
>                 D1 {
>                     ...
>                 };
>             };
> 
>             i2c@1 {
>                 D2 {
>                   ...
>                 };
>             };
>         };
> 
>         D3 {
>             ...
>         }
>     };
> 
> Signed-off-by: Marcus Folkesson <marcus.folkesson@gmail.com>

I'll review the other patches on Thursday, except 4+5 where I trust
Bart's review.

