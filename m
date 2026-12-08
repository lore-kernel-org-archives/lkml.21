Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724995;
	b=HURWaf0SJ9aDaX7CQS0qYenIvtwU6qqbjTaIptOLa3FNGDJlMqvguqLNMzsZEF8COh5g
	 s3zMmvN6A2ye9NJNUaNhddkXmWKJSCjYsIvuv0PW2PMPvhPYcStZSP3iUe0ZOLyOPNW18
	 X0Z+AhvmTcYXKIMrQUgTVz3RPRJNVcIrWefVBqLiwGcDj2C7QCnJov9z199E9ILZJMsgh
	 u/zL9OlfW2JYSs9/+Da1eH/LGkpd02JLWMV9nrnhqLFzIKjvTTpzt6k3mmVYvjcVLK7MC
	 S3a9LMOCA4QSOfqzmwjeBvQ3mGsmFkpqMfhb59JqwcNrVtoeym0s7Q3uuKwH0LOrNDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724995;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PWjm1aTaZy+ryK4x2cwRQ7SWrBU7ECUvhbCprTXAEGs=;
	b=ubI+vLfxSOe6nwxSlS0PPtPirXWf+IG4WNAGR9PrpCQ271QGp6FsnL5AeVY26aTrNP2F
	 zpbeMJL7hyfHl5+WJVhZU5Nj/g2gzjt2YcVNtrq6iwh7ihL5N0eN33BKD/ww54zxqveqA
	 E+V438k1NxC/cG3BRZikNmk3lUWcGcHGNqKc2Fq2/osjsamtXjMozHkkQI6/nlTn8JWMJ
	 sTncaPtR+JKM8fuLKHVAH1Vwysfzo+FuVySOxyClLZxfoYn2JuIWqxFczClJ7ve71yEEx
	 IhbU43WyC2T2jukeOECUfE/RvGprkyE1ojijzJmNUNq+xLD+HqNu88J/jJEXaLvI70w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=izxyprlp;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903D7606A31D;
	Tue,  8 Dec 2026 10:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 903D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=izxyprlp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=PWjm1aTaZy+ryK4x2cwRQ7SWrBU7ECUvhbCprTXAEGs=; t=1796724994; x=1797934594; 
	b=izxyprlphw5z/NEGbv9MiHiEUtSP7GJciNJmEJcpouFHwTYbd0GrU/I7G2osNXZ63e0l3Xxku/D
	mxIP+SgplcsNaZO2lNPvdW8YBTBo1WicwheJXV1If/8olDEB7I9NGhq9UePW9KFe26VbOIMWyv/4O
	TLaHWRscgSj6LkAYqADp8EPNDp49qfwlXCJ4b/+4qi2DjujGQ5WDl9Cry1hq9LClNqIKZxZk6ibJs
	e6DaIQCg+7uKnd2vcdmW6ZhhMBFJ36YVb6YThFLK5nNByoUXCXRU3jVIsD5UKU3opromZSKZg0AH0
	YfUp1eBM8P9yL9nHYSnWe8XY5HfhUdZJB/eA==;
Date: Tue, 8 Dec 2026 11:15:58 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team
 <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org,
 imx@lists.linux.dev, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux@yoavmoshe.com
Subject: Re: [PATCH v2 2/3] timer-imx-gpt: Allow 32K clock to be used as a
 clock source
Message-ID: <20261208111558.76b93876@kemnade.info>
In-Reply-To: <awhkwx0O9MPwJxdt@SMW015318>
References: <20261126-imx6-idlestop-v2-0-c6987e7a392f@kemnade.info>
	<20261126-imx6-idlestop-v2-2-c6987e7a392f@kemnade.info>
	<awhkwx0O9MPwJxdt@SMW015318>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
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

On Thu, 26 Nov 2026 10:56:35 -0600
Frank Li <Frank.li@oss.nxp.com> wrote:

> On Thu, Nov 26, 2026 at 12:00:55PM +0100, Andreas Kemnade wrote:
> > To avoid depending on PLL infrastructure for timekeeping, prepare for
> > using the 32K clock by configuring the clock source accordingly.
> >
> > Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> > ---
> >  drivers/clocksource/timer-imx-gpt.c | 17 ++++++++++++-----
> >  1 file changed, 12 insertions(+), 5 deletions(-)
> >
> > diff --git a/drivers/clocksource/timer-imx-gpt.c b/drivers/clocksource/timer-imx-gpt.c
> > index 8335bd7f8c6ce..85fd36fe1c760 100644
> > --- a/drivers/clocksource/timer-imx-gpt.c
> > +++ b/drivers/clocksource/timer-imx-gpt.c
> > @@ -50,8 +50,10 @@ enum imx_gpt_type {
> >
> >  /* MX31, MX35, MX25, MX5, MX6 */
> >  #define V2_TCTL_WAITEN		(1 << 3) /* Wait enable mode */
> > +#define V2_TCTL_STOPEN		(1 << 5) /* Stop enable mode */
> >  #define V2_TCTL_CLK_IPG		(1 << 6)
> >  #define V2_TCTL_CLK_PER		(2 << 6)
> > +#define V2_TCTL_CLK_32K		(4 << 6)
> >  #define V2_TCTL_CLK_OSC_DIV8	(5 << 6)
> >  #define V2_TCTL_FRR		(1 << 9)
> >  #define V2_TCTL_24MEN		(1 << 10)
> > @@ -271,6 +273,7 @@ static irqreturn_t mxc_timer_interrupt(int irq, void *dev_id)
> >  static int __init mxc_clockevent_init(struct imx_timer *imxtm)
> >  {
> >  	struct clock_event_device *ced = &imxtm->ced;
> > +	unsigned long rate = clk_get_rate(imxtm->clk_per);
> >
> >  	ced->name = "mxc_timer1";
> >  	ced->features = CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_DYNIRQ;
> > @@ -281,8 +284,7 @@ static int __init mxc_clockevent_init(struct imx_timer *imxtm)
> >  	ced->rating = 200;
> >  	ced->cpumask = cpumask_of(0);
> >  	ced->irq = imxtm->irq;
> > -	clockevents_config_and_register(ced, clk_get_rate(imxtm->clk_per),
> > -					0xff, 0xfffffffe);
> > +	clockevents_config_and_register(ced, rate, rate == 32768 ? 3 : 0xff, 0xfffffffe);  
> 
> Check 32768 is not good enough, in case board use 32000 osc. Add optional
> clock osc? Or check clk_per is NULL?  OSC clk should always existing.
> 
set GPT_CR to 0x768. led triggered by timer stops blinking upon
entering that new deep idle. I will first send a verison using both 32000
and 1<<15. Probably this DIV8 thing here also needs some brush.

Regards,
Andreas
