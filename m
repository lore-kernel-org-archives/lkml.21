Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544310;
	b=qVaHqfw8oCvnS4llzcu74eoKzNlEmjk8JjaoXhUGmk7oLyQOZU/qr61kZxcPDu/BCJhQ
	 zZQrYEOEbHG0jxbVnjScL8Eb1O/8UwWyfAeKsoLINUBMPvGciIzstl0eyvTTJR0thb4sI
	 QVduM3nXkfx+rIxoplE8qiM0OJKTFxApnnIg0/TCgDV7/30zfXFVqc1SxBiRMxABC0mkp
	 K9bjfUn1MQ5FTGrydDcc0f1jwGFKrPSdSMcPWfcSssxZJ9KqadYVWWFuZDjVk/coXCKfN
	 ix/tl32lgQRhVGXzr+PPlctu181PXaXq+TePhPw3jM1RhENvtH3ogTekA+8or6Sugpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544310;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=Irc4u5I64bnhbq+e2BZRpBdWSWqrfg69Mq1DI5h5KMw=;
	b=tjD8XuwYiOgiqieGIVET7XlAc4gstGgHjocTdqCPSspS9RaVK6J0t/LTrGCkfPmv+igD
	 xKIYoztXce98G9L+5ErJ27WfeyPbFW62Bv2AkV7tvCHZ6GzfjoUIlIq3a3XSdJKOtoYZ0
	 ZEEWuRdfdIAZdW6S8AhmUkXyQQ5eOBZaeAiq4IXiuI6Rd9g2Ur3tI/IvqzLSvAR0Dz1Kj
	 FwnGLdSFFMewMOTPoVqDSog/YRN189GnRlTqb+xstZ6ivyaqqlka0Bgh71dGQcJbWDauP
	 OBJU0ssKY0A3Fwj5gqthFV8dyJz+Fwwst9ig0trEaufI5KdhqlrSNC/X5AkrRdCNhTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=A3jlRmKq;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDA6606A31D;
	Thu, 17 Dec 2026 21:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CDA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=A3jlRmKq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=Irc4u5I64bnhbq+e2BZRpBdWSWqrfg69Mq1DI5h5KMw=; b=A3jlRmKq78VYtVXoYOpuAosmR7
	0dWPDcTjPM2WTDPeSQp2zGrH6i4NJDC1OH4oLgZ21IwMs7ZzgYOUQecNpo1LU2krKqPTeeCFjKNbl
	wpCPSEvNUTPCrwPoVcA8pfMKww2BVmI4J2OO/eSBxpDZXXf+MF9KrB5iKZzyHM90Jo+YaN2CG3b3j
	IvVzFRT44NMQ1TZmqcipjJ1lA45xL45r4bbFXfbfPkrJ8VUYifEbXcu65ZzMPYqGZb1JCqre8glYL
	DjVXpHVduK8+Vv39SFyplri1HFyxl3dtJ7lPrXfOkR8N6I3L6ERnUTM/HckBbnGcmsKOIiAU3LVev
	lHLBokPw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Freimut Diener <f.diener@pengutronix.de>, wens@kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Frank Li <Frank.Li@kernel.org>
Subject:
 Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
Date: Thu, 17 Dec 2026 22:51:40 +0100
Message-ID: <iCFGN2_mQBaEzxSldAuyBg@sntech.de>
In-Reply-To:
 <CAGb2v64D0pmteRMzrZwYkHHHA-5+fY1kSDU__tT=DFTbMzFP4g@mail.gmail.com>
References:
 <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <877bh8t9qe.fsf@pengutronix.de>
 <CAGb2v64D0pmteRMzrZwYkHHHA-5+fY1kSDU__tT=DFTbMzFP4g@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Donnerstag, 17. Dezember 2026, 13:32:44 Mitteleurop=C3=A4ische Normalzei=
t schrieb Chen-Yu Tsai:
> On Thu, Dec 17, 2026 at 7:41=E2=80=AFPM Freimut Diener <f.diener@pengutro=
nix.de> wrote:
> >
> > On Mi, Dez 16, 2026 at 04:19:10 +0800, Chen-Yu Tsai wrote:
> > > On Wed, Dec 16, 2026 at 4:04=E2=80=AFPM Freimut Diener <f.diener@peng=
utronix.de> wrote:
> > >>
> > >> Would it make sense to demote the console message to info level while
> > >> retaining the warning for DMA channel acquisition failures?
> > >>
> > >> [...]
> > >
> > > I would go further and also demote the DMA channel failure message to
> > > info level. There are platforms with dw-abp-uart that should have DMA
> > > but don't have it wired up due to reasons (*cough* RK3399). It doesn't
> > > impact actual usage so it shouldn't alarm the user.
> >
> > Regarding the second warning, if the RK3399 example refers to the
> > PL330 limitations discussed in 2021 [1], I wonder whether a change
> > along the lines of my 8250_dw patch could address this case as well.
>=20
> It is, but I think ordering is the issue. If the UARTs came up and
> hogged all the DMA channels, then the sound driver wouldn't probe.
>=20
> > With a firmware-independent way to check for named DMA mappings via
> > a DMAengine API extension, as discussed with Andy [2], we could avoid
> > the warning on systems without DMA mappings while retaining it for
> > failures to acquire described channels.
>=20
> (CC-ing DMA engine folks)
>=20
> Seems like a good idea to me. For many peripherals DMA helps lower CPU
> usage, but is otherwise not critical. UART, I2C, SPI are among these.
> On the other hand sound drivers almost must have DMA to be practical.

the pl080 (and the now removed) s3c2443 dma driver can/could multiplex
its dma channels i.e. just give a dma-request a free one.

This topic of not enough dma channels came up multiple times in the
past already, and I remember someone saying that nobody so far needed
that multiplexing on the pl330, so it wasn't implemented there.
See the comment at the top of amba-pl08x.c


Heiko


