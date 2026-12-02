Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249724;
	b=bdg0x2a/u2QiGAdBXhjyv4gfShEreht4NumxOwoeCwO7KoWgc989Gvdp+2nWDNGDmj5i
	 fTsRckTSZb/O2TruuddvzNJ3QGakHnp2HpzKDeM6ZdKwg5eP6gNQoag2ABwNWgOuYa6xk
	 /W26DuinWTuhLEQ9r1qiGeKnx5/3+5rUC1oXjT2ls3ponYkJp0w4Vz7fZWFUK8Zm5fIAE
	 0F0yOlf4CPKwLO60uUWQhHZ1wvssNL4yNGXFA+1wgWGL6n6eCWUe9x+5Nxk3Q4czEM/XZ
	 h+qCaixK+/WcIpboAUpPgkmXAD/whned6c3LRhHsizr+Wr5oHPUIZ6d76qGHe9APaeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249724;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=x5BwiB2QuILROl0ik+Xam3njTZ2HJBJwsrA8O3732Vo=;
	b=lWTuDW3bT1Tv1XeEhT9sUkLKkipU8EQAfdQFEW5sQSAswa5vwtzV4ysYlXSfqi6XC6IF
	 gMtK4HQUd6NFK++Nm25RYQmMwiTCZJaPOUW1K0vbLL6OP6UXnvP3bDZlSf9pXDc+TDM0B
	 qlHMCnlEa8GIvwjrSUHeIWb4c2rpshoEZ313KYCSYL+WuEB8oOz0JiOFCgiqMKBfRCfJZ
	 aXqhi7pc/2IqG3UYCVIN4GLN8DW641LuZ9M5EpOi182j4zsQVedFwJxEiYeKgzlU/rN/6
	 Wf1QSK37QA/LVTD8LnbRRykqFRbasn7JomV9DwH2qUF8U+uDS6pet92cHiS9wxel47w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eP5oyrUA;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A850E606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A850E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eP5oyrUA
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1B0674E41850;
	Wed,  2 Dec 2026 22:15:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C3B2E6075F;
	Wed,  2 Dec 2026 22:15:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DB88811EA1E07;
	Wed, 02 Dec 2026 23:14:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796249717; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=x5BwiB2QuILROl0ik+Xam3njTZ2HJBJwsrA8O3732Vo=;
	b=eP5oyrUAQtSTOE5E6fu/5AePrsAqv9JID64dXC+zw/RUDjmUyYKn2z/jjTIyeNfQC4pPSE
	u1anVoibqouCp6KUhuU3nV02c1t1S83gvXJbqau5baj4BvOTHdcuRCfPr5f/vx6dDhoYt9
	M7AysS5jFKgTQL2SPvTX91dxQGgkyuZCk4qzmmB4OJDtUKklU/NILpM+3BidIObYN4Zmo5
	ZTmcBCDKi3o6j595OB8jeilFCTgzShYhbJjZN58GCMYdkffQVPXoH+ehM/Qlj6zJ9YVoC0
	FgjXksUU/biXVWL1FEEDhXajQlkp6wjg+I/tIZv59FZQW+9MZ5h7y126RfshSg==
Date: Wed, 2 Dec 2026 23:14:53 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] i3c: renesas: Fix MDYAD(x) field length
Message-ID: <2026120222145313ce2484@mail.local>
References: <20261001-divo-ssgrlpcsrc-2966-i3c_mdyad-v1-1-2250225e6d20@renesas.com>
 <a394e1f4-1a4e-4dda-a39a-5ae7322dc849@renesas.com>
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
In-Reply-To: <a394e1f4-1a4e-4dda-a39a-5ae7322dc849@renesas.com>
X-Last-TLS-Session-Version: TLSv1.3

On 25/11/2026 10:15:48+0000, Diogo Ivo wrote:
> Hi all,
> 
> On 10/1/2026 4:10 PM, Diogo Ivo wrote:
> > Fix the length of the MDYAD(x) macro to be 7 bits as it represents an
> > I3C address, which is 7 bits. The length of this field was confirmed on
> > the documentation of the RZ/G3{E,L,S} SoCs.
> > 
> > Fixes: d028219a9f148 ("i3c: master: Add basic driver for the Renesas I3C controller")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> > ---
> >   drivers/i3c/master/renesas-i3c.c | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
> > index 28c0927a0179..8b264f72e55c 100644
> > --- a/drivers/i3c/master/renesas-i3c.c
> > +++ b/drivers/i3c/master/renesas-i3c.c
> > @@ -37,7 +37,7 @@
> >   #define  BCTL_BUSE		BIT(31)
> >   #define MSDVAD			0x18
> > -#define  MSDVAD_MDYAD(x)	FIELD_PREP(GENMASK(21, 16), x)
> > +#define  MSDVAD_MDYAD(x)	FIELD_PREP(GENMASK(22, 16), x)
> >   #define  MSDVAD_MDYADV		BIT(31)
> >   #define RSTCTL			0x20
> > 
> > ---
> > base-commit: 66b734f67a4a0a4c2313afb89033d5ab8b8f7523
> > change-id: 20261001-divo-ssgrlpcsrc-2966-i3c_mdyad-0ba701c9add9
> > 
> > Best regards,
> > --
> > Diogo Ivo <diogo.ivo.sx@renesas.com>
> 
> Gentle ping on this patch.

This doesn't apply, please rebase.


-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
