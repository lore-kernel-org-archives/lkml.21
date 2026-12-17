Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513315;
	b=5IDZZvnJQEytBsFj8O2yOg7CPOye1tqKQ/HkFaz0WdCNTGZF0urF2cJEgm1XnVO0tZT1
	 EnHfKhmTbBFMHDTsnCfPEd277I1ibWVEnQkbMhHGSc5EwzAYIy3ZbZndEZ7GVS4TTHhiD
	 sAMxtKOb6qI/jRTXQw4WVEdNFt22WJ3ZdPHYXm+qzWMgR4J6dB2oGQyT1BxU6/sMNawZL
	 D6tFTJ+i8WFh15xolUjSMg0Kq2uq/p5YtlM3vHl4b8+9fFAxVTV4wrJIIvjfWgyENYuuB
	 xGLmAlf0tGs5zKgycPD44tJ42EWUDEcxtW7v0H3lK+LFGS+SttMw4OWXGQp7/gJVWIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513315;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K8mBD8jL4c3lM6d0fkunA9qowFJi9VseEdbKleC9PR0=;
	b=uW7rulDgU5L9W1YPXjgetwZ8qHjwtLllkb+YXwgT0oQNCfGxZlkfunR3xIeUzMkwwLCv
	 oygFJciazJTygJjPk9AzwG65KHqJQ6BgjUgJOQyZkLc8KHJdyf5RhrOqjpKzmSWEvkAhG
	 7QIN1UYyPdp8OHqwlPy02HoPW+qQoFHkmPnZpz2RBsTeQorxtllMEqp8mSOsS5+dc+/Io
	 v/oCHGwDLIBPNzCDVN+UWFafiq+fA2J4jCbeYxd/d9K65ge61gqpztyYKj0RxO0R9yh0+
	 QZ+bjjOXo1VKVH1AndkQpXrvnv+cBVH/VqtJFhZWjAaeHG02bBKowCvwZbVYtcH9oxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=GuRjwBFY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=efnsVZOV;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62EF606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=GuRjwBFY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=efnsVZOV
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 1075A7A0140
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:15:14 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Thu, 17 Dec 2026 08:15:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797513313; x=
	1797599713; bh=K8mBD8jL4c3lM6d0fkunA9qowFJi9VseEdbKleC9PR0=; b=G
	uRjwBFYbuF5/yum4PLESOWwTXTTwmu7enGjZC8IQDuTazls5LUZxx76EUv/r0nKU
	5ngZHENqDVvzkQJY9fyMoSm5bFqAbgtjq6j25duSgDIMtqMDfl1aMhwRIwbHYelr
	r51fo3GPe7aWnZYUxpdmvuhPuy5s0yZeLGd51Rkjo7V8s2ZqP8HniPJJVN8tAyo3
	DEmpbWXL1Ivfq2Uqcm6y6Nurod2jBxaBUMDVQ7lxYeAhHZQ+8GGm1dJN7Y9RXV4y
	8qU55cUmatsCLc2MYulvcC08qqwWVgzvN7XwphJiFEr7mtaZeiEZp8g5+i9jO7mg
	XW9vSPFsmEnv9h28NYnlg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797513313; x=1797599713; bh=K8mBD8jL4c3lM6d0fkunA9qowFJi9VseEdb
	KleC9PR0=; b=efnsVZOVRmJbYYR6cn8lbfJCdf9vXdnwyHdM/AT99JoU7OFlU9B
	G0pofre022RBbyPepQ7rVMpc1L1Esu1SA7230/ohvMa3sKyOkVM5XRXHIbe8dkPb
	OzYXM/lcXKWFjo+9+fpdwS2kDoNKaWNkixdpPGpOJxbYqtZpg4J081S2smUytsb4
	bVqI6eiABjS2P0bxsCaEoLjwj41NLrz2W1kJmuS8QGsyP3pPEKtyRbc8RxfKwLS+
	daRweFJKEL7Q29b5KYTtSVW6Xl2Q8iTj2JYwiXtO4TCVXIzd3lEU78SoolzT5Ke1
	+UrMcHVjHclfYIdfClf7wLvqB6odlMTXLiQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797513313; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jycWE4dzrLfXie4WNn3U0NUDgX9jVkQn8pW6If7NqccnvU3
	YN+MlHv8VhZ5dOozDIk4LqqnI/U8iCCMGEJjhFsshsJ4499AH/2sLLTCp21NiS5g
	ie5DlmAOHhluhthKShm2FEcUQVnqayX2Y97Ilj807dkWTludfRKSnEAa3zz79Whw
	O2Lo6+BgphieSqRoYWyp6wYzMUv+JKIS67NwthlUSN1mVAZL1Ktg1IcMr0QQ5keW
	p5iiCXCPHaSkUlp0TXXgHDqEzeb10g6WEWk5t0DApDKIPFs1/ninUJu89FQ+MMN4
	cPFJjKj0fj6I7dk6rOdAglhbR39j3yhxn/OCb7g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,mail-followup-to,message-id,mime-version,references,
	subject,to;
Message-Instance: m=1; h=sha256:sYY3/PN82+JhG4bS0UFhvszjyjYGVFZSpC86Q7sFeJs=:KowoK9WbMgkj41UNJdolSORYXoE8kzB0R/WbbZY8VY4=;
X-ME-Sender: <xms:YeAja9jWDOoePF6FSMCi2yPmS_UFbnYIgTfQmXprfVYoguLjQiElnQ>
    <xme:YeAja5wNaHh85n4gTaRNeGEi-glP5ASjySACbQtV7ib3tvmHmEW7fHsvMZbAAw_yS
    JEfa4EHA_4VUa0eSVW7JaSywhyAjlkLmsoD1zKQCv-0Y2_rKXNuJLup>
X-ME-Received: <xmr:YeAjawJvuf5Pc1UJ3BAS2ofjZqj1zD7j0H4hNM5fcFM9xkqBjEDSQgNTJP3nGm7_vJhvN_4O_NeV3EpcS_iTA8lfy2Ew>
X-ME-Proxy-Cause: dmFkZTEd4GPIyU9OX6Ok7190mG2lGpguEL1ojgy53CIbjrFCsjYyH4F4iGcctpUNs7xnX6
    gXSmPsdnX7jsdNmMMRjaDOpmiQrcMsWwcmbfu9Nk21GeXzjYMm4b0BURihMJy337iV2+zC
    X1GIKi4862cQngV2Trxc/maAMcCAQH9xMsGSBReMht8Idl6fO176m2iFKKwu1Gl4lvcdW3
    9a4+qs9xmiksNzS527aKjq0+O3ncqgUD18bF+9e6HsPVmUEDDHwLZ1IdNsjT2VzK+Tkm5c
    xgo3yVpXgmBZ1TsWjo65MHjIzsMDq8bftdlNW6sjBsKAb54RovwOQ7rOH1N9EVQ/KxTAs7
    yw0pwae/i66BQp8nME/gwxGquiH9eYAKrs4N2gG0E2uNsrXupn23zwzuwsz2xGcrC6LFy7
    AH9ymLZ5ODZEIgJBXfZPaZgzF23Mecuu+cy00DAxYzfTvxM03Ct+nRAG26GK03ZxY4EHkR
    Lo4ZkceSwKjmH4yHUJ5JbZBzGRMwO3q8QrZ+2IzmfM4wg+WPD7crWF6tN6xle6t03ycZRX
    PUb///IRqSgpBbJz1723ZAObZFo6LFUZvRpstBML+C+ZafWYWPZEyQd9a7vder42xKO4ro
    EA9eaWs6jmYZxUwIzkQC1pWa5lUxcudDfWO43utFPNc1L8M8nCHa+NxiK+qA
X-ME-Proxy: <xmx:YeAjawSRGSsvUgVxWyk2RdPDV7CZka4WIqFDsykRwG8NHgiYhnT1XQ>
    <xmx:YeAja4pgr-cKATFRP8xrLfACrKGZy_WlEXAN_5XJchzPb0BpYIhj9w>
    <xmx:YeAja1rXzkQg-vse0w1yLS1k0fSXrnSMNoGY3kwuIQqB9qyHkSZcVA>
    <xmx:YeAjayObbiIfHdGii5gDvk9ow1Xsg7L_tSc72RAKD1QJdC7s0m5XKQ>
    <xmx:YeAjaywFXt2WBrlqmhNfY_EMk4vOwzpmHm2BXqrIB836aEXPW-PSxO_5>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 08:15:12 -0500 (EST)
Date: Thu, 17 Dec 2026 22:15:08 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: Felipe Sztutman <felipe@aya.cx>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] firewire: ohci: disable MSI on Agere/LSI FW643 rev 08
Message-ID: <20261217131508.GA141536@sakamocchi.jp>
Mail-Followup-To: Felipe Sztutman <felipe@aya.cx>,
	linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
References: <CAO=W+vs2bebg6cEcbP4rHL8=AR4igW7ro4+z-O65u-P3GzO+Ug@mail.gmail.com>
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
In-Reply-To: <CAO=W+vs2bebg6cEcbP4rHL8=AR4igW7ro4+z-O65u-P3GzO+Ug@mail.gmail.com>

Hi,

Thank you for sending the patch. Although I have no objection to the
change itself, I have a slight concern about why MSI detection fails for
the device fails on your platform.

Could you please investigate this using lspci from pciutils package? The
following is an example of the output obtained on my local machine with
the same device (rev 06).

```
$ sudo lspci -vv
...
06:00.0 FireWire (IEEE 1394): LSI Corporation FW643 [TrueFire] PCIe 1394b Controller (rev 06) (prog-if 10 [OHCI])
        Subsystem: LSI Corporation FW643 [TrueFire] PCIe 1394b Controller
        Control: I/O- Mem- BusMaster- SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B- DisINTx-
        Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=fast >TAbort- <TAbort- <MAbort- >SERR- <PERR- INTx-
        Interrupts: pin B routed to IRQ 255
        IOMMU group: 19
        Region 0: Memory at fc600000 (64-bit, non-prefetchable) [disabled] [size=4K]
        Capabilities: [44] Power Management version 3
                Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=375mA PME(D0+,D1+,D2+,D3hot+,D3cold+)
                Status: D3 NoSoftRst- PME-Enable+ DSel=0 DScale=0 PME-
        Capabilities: [4c] MSI: Enable- Count=1/1 Maskable- 64bit+
                Address: 0000000000000000  Data: 0000
        ...
```

In my cacse, the device is correctly detected as not supporting MSI (see
"MSI: Enable-"). This information is properly passed to the 1394 OHCI
driver, and the code path for the disabled-MSI case is executed as
expected.

On Mon, Dec 14, 2026 at 08:37:59AM -0500, Felipe Sztutman wrote:
> The LSI FW643 [TrueFire] (PCI 11c1:5901) rev 08 in an Apple Mac mini
> (Late 2012, Macmini6,1) loses interrupts with MSI enabled. The local
> node is created when nothing is plugged in, but as soon as a remote
> node is attached the controller raises a single busReset event and the
> selfIDComplete interrupt never arrives. The bus is left unconfigured:
> not even fw0 is created when the driver is loaded with the device
> already attached, and no further events are delivered on replug.
> 
> Loading firewire_ohci with quirks=0x10 (QUIRK_NO_MSI) makes the
> problem go away. The bus completes self-ID immediately and a Sony
> DCR-PC9 DV camcorder shows up as fw1, at S100, and captures with
> dvgrab.
> 
> The quirk table already carries QUIRK_NO_MSI for rev 06 of this chip.
> Extend it to rev 08.
> 
> Tested on kernel 7.0.0 (Ubuntu) by loading firewire_ohci with
> quirks=0x10, which sets the same flag that this entry sets. A kernel
> built with this patch has not been tested.
> 
> The fault was found with the help of an AI coding assistant (Claude
> Code), which read the trace events and suggested the quirk. The patch
> was written with its help and reviewed by the submitter.
> 
> Signed-off-by: Felipe Sztutman <felipe@aya.cx>
> ---
>  drivers/firewire/ohci.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
> index c06e8d872..bba67fdf8 100644
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -353,6 +353,9 @@ static const struct {
>  	{PCI_VENDOR_ID_ATT, PCI_DEVICE_ID_AGERE_FW643, 6,
>  		QUIRK_NO_MSI},
> 
> +	{PCI_VENDOR_ID_ATT, PCI_DEVICE_ID_AGERE_FW643, 8,
> +		QUIRK_NO_MSI},
> +
>  	{PCI_VENDOR_ID_CREATIVE, PCI_DEVICE_ID_CREATIVE_SB1394, PCI_ANY_ID,
>  		QUIRK_RESET_PACKET},
> 
> -- 
> 2.43.0


Thanks

Takashi Sakamoto
