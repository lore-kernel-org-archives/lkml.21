Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991863;
	b=Z24BOAxSWhFuC3Hoi0IR/7EhXbBbEtukF0+etqkKFu6jsYWZ1/qs79xmiRKJT5cntcCP
	 IYAntBhwKmOZcbUynsufTfPpjSmw4j5s17oD7aaFN/XglRh0z1IBwj8Hj4KG4WnQBnTyS
	 EaxGKzmClwKamRoWGeNJy0Lty/kdCe7ZzBIqu8KUKAxNOfyP3d6AGULtyE9TRri84z3CN
	 haVjJlGWhyrRV8ujj1TuN47hlddwvsb2ol39sMrRU+PR3Afzjkcmndp3F3pI+/YPwNaEB
	 8H474rBFoWLieirTDevC08CZQmt2s5JE+iBkhRbutIOKmKBuNpA8uPgH/qJhtqPI1PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991863;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=A3Jb8TmQOOw4btfsPqe7b5felhUE/OLTxO51c1tTNR0=;
	b=KZgl8/cXxugHAyjO8KwclOIFWpWWgyudJLDBE3KZFEnzzBsERE4LmgylvpJwc2p5PWbR
	 tRwIRjH2qPV+B3xXV7Cd2BFI3TbUpkM6pDpEjAFwAUk7bZloYdf9uMosY2DGLPAVF2agI
	 Afup421n/8tnSrNHMA5+W1G15gwMT/bi7f3op0DDuRfzylIzumi7BSdYWKT0S3t4EXNPC
	 kZrae3SlrCNfrF2EMGLhLbkHBKrDtW+A4i8rD83Sk+cOMIElBqCcwDj1lCKtiowUzZew7
	 UiUIRpKl27Ae9pvO8utpMB+KzDK/gNky6Amhx0zKr/C5SC+EruL+dYaGF3kIZdZU41Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=GvYGVlbV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O3vXMQlN;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778DD606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 778DD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=GvYGVlbV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O3vXMQlN
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailflow.stl.internal (Postfix) with ESMTP id 94B16130104F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:24:22 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Fri, 11 Dec 2026 07:24:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796991860;
	 x=1796995460; bh=A3Jb8TmQOOw4btfsPqe7b5felhUE/OLTxO51c1tTNR0=; b=
	GvYGVlbV0XDlSeLwc4Ry8HnNe4DaUR/UskvMpwEbag5wD2FvTp5mkMxKUsgAPNiC
	ZaH8311/Pfmn1AgKN/qapGKrU7tabAt2+wV+e2ItYHz69y6/65fzAm+sKH6MKpfH
	idUwLNzcvSeibti5QO8nmap+sL10vQY29MSzE3lTs4fHmXCMQRqDlSpeU2ebRn9I
	NIxU81kH8RqgVCRIsvNn1WxsBdRTaXDrsFyQZhqsCrKiWrLofIp+HCSt+/JWtGjU
	mCpAiBsFcH/C28SNp41A9G0Vy5PFzbEjKTbKl/+XGPEIm4xnZMTzH3eCkqugd7rS
	bnVQlosT/Q47ySTwFSGqgA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796991860; x=
	1796995460; bh=A3Jb8TmQOOw4btfsPqe7b5felhUE/OLTxO51c1tTNR0=; b=O
	3vXMQlN7NSkegCCIU4TJX6hnBNxqa11R2JrIlQ1be1ykHLaXS6EfM3LaCzzUSYY6
	26nhgv1RFbpbWAj8+mvsBvDVePsL0pFL85HAVEsHLlUMqbLOALG8phW5F/GHENnh
	Jd9e4X87rqpzsm48c2bumfSNKwneX4CxuW8Lt8CeZXcN/MZBxcvaxUdhZAnExNzv
	Yom3GHcdtGZJ05e4P1k0um6V6AyxyEuGY87630iD5+E5UrJQjFYDVYUE0zDit23p
	n81I/9PFPX+w4RrJQoS97QovRfYxm7HHo4T8alN5qEFKmsidMGPIb8i59rKg9wS6
	JqXnw3r5q3JEsuG+ol5cw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796991860; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:NRHplsywjtm5l3HfyCIgXJfV5BkPYSHw91fm6tZYld87G87
	miLFmy3Y2MS1b2opeulurUcyG2SO4dpn9YbZp639UabwQW/3vBcXIRtGF+NpZCOI
	6UqPw35AAHKbFro83y1BOTxL1aG+NTIwZtsXoOuJGfwNY/1ey84o34fgCR6jsy0u
	lnogysFDa04HRPO9Fno+HJ9tGcblS9E28Wjx1Iz689hzfnMOxZ5SMQDUgyVptpRa
	FgaxHREdl0Eueekw8WHnSrNF3xhjxMQCRJn0rOWgJ9oNGqyNFwq8uXaRRhXyIOI5
	dm+b/dJecM4rWHsQ+owzYWtquv6/5+xRAUAKYdQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:8fr0yZQ/XmI4yh3wdnTan+EY8zeJWirCm06KrPIelgM=:A3Jb8TmQOOw4btfsPqe7b5felhUE/OLTxO51c1tTNR0=;
X-ME-Sender: <xms:dOsba_Fr8TuqMrnW75n3aG5n141ri6zKrHOgBNxEiB87sYqVWxB7mQ>
    <xme:dOsbay0bX1K-X-nTXzTf_djo5eqzTKMt7U0dkEavyh4qiiy9MeeJ-Xlbf86ZMfNrR
    lSG1rJJ5O2GS4meRBCaO-GRg7ascjTpOmBnUY4ibD5KV7uMsB4EUwBo>
X-ME-Received: <xmr:dOsba_IKTzHBg-1_0aezksb_Q6NFyi2tfuEqyX-geW-qkXdz6nbl9X8wEfJYR3KRf0nV>
X-ME-Proxy-Cause: dmFkZTFaHSqh65qs603Z6HR5bAzsF3h6+osMyujz42Mv1ZMUcSSS8XvZy+qTlRZcll5uJS
    n4p2qAMBdXsArcUdB1s3oQWJSVd0xuZvKIHbE/rU7y3teMkKLFwbUK9xdDoEercfKcleuU
    6GM+b4stKxjNhfjwoPLPCi29hg0H2+INtxS7h+yBaKGcciuBlYesvAUGHHHn38qJbLSzmL
    Gd+knH8ib+zM6IWGIbNIUEME5FQq8XEgWco1wF14DtMAaQQ4zYEnAUr/7ED8yq4wivZ6hm
    oFomb1EeJZthV3m1vjDLc4YgwsMsqIM0WWFwUVxtVyDXYWxZ8JesO3sBlOQ0OMw0JPeJL2
    xscWA1cRLi4giXRmKSx8stcTZbaA231Qq2Mf2i9xu2AlGokyqEgGoTdPwC9jgq+DI5fjYr
    f0P/Zq+akzHf7EuXWXJtOTDDSm1psVdmS5brPInvd9AcJ4LqxyGcn/1Kk1clV878UM3/ay
    GM5R7oQvaKzrTTHHQXquzQroeindYmTpm97lF1vEwAnCUU+TlM1DFjS2ipSBv6GH7w03If
    yvLMCAfWbyIHV7+HXoW9V4cDm2Ee2gVwozDyFmUC4S2N8j59HNDB6KKNFYSx0LMulJNzUb
    8K0UhesvWo0V58ut3NgsewaRNqs4N/cHas4hcDWeC2VFvZ3Gu/HXAmzF59jg
X-ME-Proxy: <xmx:dOsba_1gPwNZH5qXLyKgwailpBBhvJ8hXlniSc5IMsR-8CdOHHPDaw>
    <xmx:dOsba7l8SZz4DHSwUhjKlZNJ188YI9zQIYy2-ZpLgbrQCle7cVZLeQ>
    <xmx:dOsbayhEqpeUu87MYFmRcX2GZVs3PILnzSx_gv9XJRRCG1vSNoBsQw>
    <xmx:dOsba6RCEtk7BKQc-wwPpPMZ2Ld439fECrvlRrfywUGA4BGZQt2WDw>
    <xmx:dOsba_K1vtR6iL2lVYJ7QJzeA_OeWg0oiKt0yMMhtiNFK8-UzuDI2F96>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 07:24:15 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 	arnd@arndb.de, linux@armlinux.org.uk, robh@kernel.org, krzk+dt@kernel.org,
 	conor+dt@kernel.org, alexandre.belloni@bootlin.com, fustini@kernel.org,
 	soc@lists.linux.dev, linux-kernel@vger.kernel.org
Subject:
 Re: [RFC PATCH 0/3] ARM: Add initial support for the Novatek NA51089 SoC
Date: Fri, 11 Dec 2026 20:23:58 +0800
Message-ID: <179699183827.4306.15549538950764489808@fastmail.com>
In-Reply-To:
 <CAD++jLn335W23mGW9J=qj70TomSf2m7dY8oJsby1qxd=Q0WEiA@mail.gmail.com>
References: <cover.1796227386.git.evan.zean@fastmail.com>
 <CAD++jLn335W23mGW9J=qj70TomSf2m7dY8oJsby1qxd=Q0WEiA@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Linus,

> What is it used for? Something display, since Novatek is usually
> this display driver company?

The NT9856x chips are designed for IP cameras. NA51089 is the name
Novatek uses for this platform in its BSP.

The NT98560 can encode 5 MP video at 30 fps. It comes in a 288-ball
BGA (12 x 12 mm) and uses a separate DDR3 chip on the board. The
memory bus is 16 bits wide, and the RAM capacity depends on which
DDR3 chip the board uses.

The NT98562 and NT98566 use pin-compatible 88-pin QFN packages
(9 x 9 mm) with the DRAM inside the package. The NT98562 has 64 MiB
of DDR2L and targets 2 to 4 MP cameras. The NT98566 has 128 MiB of
DDR3 and targets 4 to 5 MP cameras.

Thanks for reviewing the series!

Best regards,
Evan
