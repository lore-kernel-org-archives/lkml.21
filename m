Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311911;
	b=rgYJbfIPE9AH7Fi/Gok0lYJnDV1DR9EHYC1nikpjwSqJ4yKQU+IdIOsXgcbvgKtTV6mV
	 9ml7GEGIwsSwYOKgyuy/Wx9Tm+/Ew/fd1qhmQcyfng5j6N9GX1PbGcR4i3FpxYPoINum6
	 ig5sNuvlY5/i6EMqgcQmv/9KxdMiJ/uxIL4lhlX/E9s6NGe/t7bjEmlCwOaSXg6zaRWHB
	 R7uuZplNhMaFczQf0JmaSMgaZMSv+TsBJqIYgss4WnyOLf8Q0ZlyAgtDpsRAPkk51D52H
	 5CC6cQwU1B6mn2mp9ZJgTF272aKCYVymUCGiggp7Hw+dqWfuLTexRjOd12bXeujgjUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311911;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=WWpE9yn3EJ4CQt8UqlbcYOResri+enfTE5E3juhPG4o=;
	b=cNLFI2y+LTPDr68Gwhng/FOWRdRRW3aqJZcQAHDI2ZuwHL4pk813xQ3TFbN+gLqIcctf
	 w5XpU2mDx9ptTzbeXMkP1P3nCzl/BUYW222U1Ut2ZCYX7TDtvsQerQbb21m+nTUZ/qZSt
	 gjyXng46WjMvZPnt+TZJgA2MZsapFHSODhfgN8QlMOu4c59072XgoVguXcsqPmA6P1/d8
	 pik3yg+Aev6v2Of9aYRlhc6SlsxtXRgMh5h6jH/wnFMVSwXqke9XqduCiyJwCS11Wu6w9
	 RORd67OWkfMkEgDGQYxok50LHae686G8AlaiyC6/CwEuVk/4aqvWJaGnpXnb48AWYuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="nlYZZ/eP";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794A4606A32C;
	Thu,  3 Dec 2026 15:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 794A4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=nlYZZ/eP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Transfer-Encoding:Content-Disposition:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:
	Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Content-Disposition:
	In-Reply-To:References; bh=WWpE9yn3EJ4CQt8UqlbcYOResri+enfTE5E3juhPG4o=; b=nl
	YZZ/ePdOM/WciaLTcgF6/IxtUp3F3uWsiD01e73wQRjSQ6jzeTALopG2dFMx+XGw+RMGzyiqVVD3S
	ZPH6JPHtveiJc5BhhSy+SxQTB+MaqAqyepW1SW7kLZttE3mHZnDmz6v/dvBpVGzjwvTsvs9rmmQTL
	04XgIdhENsormE4=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xZ8mG-0033Qj-OI; Thu, 03 Dec 2026 16:31:20 +0100
Date: Thu, 3 Dec 2026 16:31:20 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: Linus Walleij <linusw@kernel.org>, olteanv@gmail.com, kuba@kernel.org,
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
	linux@armlinux.org.uk, luizluca@gmail.com,
	maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, alvin.sipraga@analog.com,
	gusfmora@gmail.com, kuncy7@gmail.com, fabianotassotti@gmail.com,
	gabonpivovich@gmail.com, contact@c127.dev, o.rempel@pengutronix.de
Subject: Re: [PATCH net-next v19 00/15] net: dsa: realtek: rtl8365mb: add
 support for RTL8367S-VB
Message-ID: <4ecdeefb-2f59-4b7e-a697-9bc9bd57f327@lunn.ch>
References: <59c7992d-1c83-4bf1-a2f4-c853d4777190.ref@yahoo.com>
 <59c7992d-1c83-4bf1-a2f4-c853d4777190@yahoo.com>
 <CAD++jLmmBNdUKhW+CRLT8t0uEzzHBtn_uOQ2cxmMfgQwPRz=Rg@mail.gmail.com>
 <c4502673-8701-431d-8ae1-16cb25a163b6@yahoo.com>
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
In-Reply-To: <c4502673-8701-431d-8ae1-16cb25a163b6@yahoo.com>

> Hi Linus,
> 
> Thanks for the heads-up! 
> 
> I definitely don't plan on splitting this series any further. At this point, 
> I just want to get it across the finish line—I'm honestly exhausted
> from fighting the review bots. That said, I do understand why this happens, as 
> their feedback is often valid and catches real issues.

It is a common comment we are hearing for bigger patches. The review
bot is probably slowing things down, more revisions of patchsets, but
the quality is going up.

It is hard to know where to put the threshold for quality. "exhausted
from fighting the review bots" might drive developers away, keep
patches out of mainline, and without even basic review, the quality is
worse?

Hopefully with time, developers will gain personal access to similar
LLMs, and can avoid the loop via netdev. That should speed things up
and maybe lead to a more closed loop between the LLM generating the
code and the LLM reviewing the code, making less work for the
developer stuck in the middle.

	Andrew
