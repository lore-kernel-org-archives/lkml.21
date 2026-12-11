Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022347;
	b=4YQARDj0dnFe1PlKY0HfqLHQcBhhXoRMiY7h4vXYncmWxbmyouMeNhSyLNnqJyoo6Y6N
	 66i9EtQJB8jvxkuRrS3TInuutcqu5HKMchI3wTo6eQXSsiDKLqO73ooRuIINwJvEr6Ivo
	 eD6lha3z4W2AZFzfrhu7WzMPC7OiWuZiy1LWsaDq7pgTuY0IUCKSBes1bSsSRdfkdD2hg
	 H49YmlLyvPyRiZNiKIKUO23WqndugC0OtGtEWVl1D+m6hJn4ctlrNqt+ScMJD74Soq3+2
	 9BA9nebo1lHoJYUwrlcQjYrNRLuBRDzpo0MLwnxta8ftIKzGG1K15y854O018vz60Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=ZlzaG72anOcuSo+ljcXS6jr24kSXZVtpADKLbNlhfdc=;
	b=W0uLr4ViOeTumTvMcO5lixPA8RrntFseDRVq4LyBJjGL2SxDzprNuR9fSgc+0Zgz8y5n
	 VSBtysmSVZdb/g8g/HGES9X3+QRGQX7h/MlDyrS8lt2djBmlohB4/cTZXnYt8t7uH3Abq
	 lWsm3BaYIX3LvX6uVpDA9otoDWKSpdlxFdMqEurLEsa0LG0YzDz3KMm/301+foxPtWxxk
	 W3vkcEiRztGVtZCCKjN4IWN/3Vs9LY0i2cR3KftBvRVWpjSkMciYILVC+XrD/HdlbHimR
	 jOaEu3DxeRvAjLqVszV6NpoyR2ijRxQMmTjQYxUdIpVmMX9g0SmJewi7xeD1sq5b/5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WwRA2s/u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB5A606A325;
	Fri, 11 Dec 2026 20:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwRA2s/u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 793311F01563;
	Fri, 11 Dec 2026 20:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022347;
	bh=ZlzaG72anOcuSo+ljcXS6jr24kSXZVtpADKLbNlhfdc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=WwRA2s/uSlftop8HKAdoGGgKik+vRem4cj8Gft8PqGZaFelxlZZNp2fM58qaUljTZ
	 XLHESHx6BiUi2eFhzuxiGRHSIjXXfZGU/thxffIiNrZ2n+nAg9sjQeFsLgmwpXSLtl
	 clpMflXYkM+WV7l4A3uR6byAlUHupd7VBzA5S/QjGeKDmtjwt4QcF4l8Q0SyqkpKJm
	 4puN7LAO5JYG687Fu3d0+9K+vSkVDRzWreuyrFZqWwGCE7A6wf1d6p3sDrFq1yhRR6
	 s8NXpbHEouR9KFskt0fHojLd9iSKotNGF91/RnbVNEsigIp0270ntNzCUAqGD2ob26
	 xN0U2OjIUd+yw==
From: Thomas Gleixner <tglx@kernel.org>
To: Alex Elder <elder@riscstar.com>, radu@rendec.net, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: Daniel Thompson <daniel@riscstar.com>, p.zabel@pengutronix.de,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 danielt@kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] irqchip: introduce TC9564 SoC MSIGEN support
In-Reply-To: <a9f13c42-2d4f-4e24-a3ef-20c1cb0f9bc6@riscstar.com>
References: <20261209202354.2239914-1-elder@riscstar.com>
 <20261209202354.2239914-3-elder@riscstar.com> <87bj6ti456.ffs@fw13>
 <a9f13c42-2d4f-4e24-a3ef-20c1cb0f9bc6@riscstar.com>
Date: Fri, 11 Dec 2026 21:52:23 +0100
Message-ID: <874icjh75k.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Fri, Dec 11 2026 at 07:26, Alex Elder wrote:
> On 12/10/26 8:47 AM, Thomas Gleixner wrote:
>>> +static void tc9564_msigen_irq_domain_exit(struct irq_domain *irq_domain)
>>> +{
>>> +	struct tc9564_msigen *msigen = irq_domain->host_data;
>>> +	unsigned int irq = msigen->irq;
>>> +
>>> +	irq_set_chained_handler_and_data(irq, NULL, NULL);
>>> +	synchronize_irq(irq);
>> 
>> This synchronize_irq() is a NOOP and therefore wishful thinking.
>
> Interesting.  I added this in response to a suggestion from
> Sashiko.  Yet it seems to have triggered a "whole thing" in
> your mind about chained handlers...

The whole discussion with you and with a few other people made me look
deeper into all the nasty details.

And yes. AI gets it wrong. A decent advanced model told me that there is
no problem at all because of lots of handwaving :)

> I read your description of the things that can happen.  But
> for now I'm going to skip over that, because I think the main
> point is that the chained handler infrastructure actually
> gets in the way of correct behavior in (at least) our case.

All removable domains are affected by that.

>> I hacked this up just to see how that works because after thinking about
>> this I need to actually look at the other existing instances of modular
>> drivers using chained handlers.
>
> It looks like the main thing you're doing is using a "hard",
> non-threaded IRQ handler rather than a chained IRQ handler.
> It appears to have identical functionality, but is simpler
> and avoids anything in the "chained" layer.

Correct.

> A few other things:
> - The domain and generic chip are instantiated the same way,
>    but we hang onto the domain pointer because we need it (in
>    addition to the mapped registers address) in the interrupt
>    handler.
> - Because we need two fields saved in the msigen structure,
>    the msigen pointer is passed to request_irq().  (Previously
>    we passed to irq_set_chained_handler_and_data() just the
>    irq_domain pointer.)

Correct.

> I had to make a few small adjustments, but you're right, your
> suggested approach "just works".  Yes, the irq_domain pointer
> needs to be set before requesting the IRQ, so it's available
> immediately for the handler to use if necessary.
>
> I've been working on understanding more deeply what you said
> about chained handlers, but I think I'm going to post the next
> version of this code after I review it this morning, using
> your suggested approach.
>
> Thank you very much Thomas.

Thank you for being a good listener and coming up with great questions
which at the end made me look deeper into the overall picture!

It's a pleasure to work with you.

Thanks

        Thomas
