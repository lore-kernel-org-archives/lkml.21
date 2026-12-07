Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652597;
	b=t8d8oEpYdSMvw3ydPjIdgFgTH8nXUFOUStnw65eprnxQQZPJ1E2z+xdWTW+ivxbtfuG/
	 MSOYH/VG7PpNan8yvZiUcwrGr6GE7QQoAV7X05F6hgqc0EkyqcXZAC5B9CD/zhj06NuHZ
	 WlijroE0ekWE3TJTfwKxKq1ZAyH+UCcX80buWh3uaK+ydvRWJDIzDaiC6n5EvomdzPsLm
	 YbJSH71ld2dhsaHKDknJ2kXjyvt61RcAALvyonAXn26EN0/sCsKLZDb8jAIQoEuEbW6ng
	 8xGXwWJa+XHL6789NTuHTqyQAfC04hVQDR95qOTvgeH/3oY50hkIdwepjOU//ktNiQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k6ay5iwvKKOVD7N6KrrYeD9gXNge4RgrbYSKPMCyzRA=;
	b=pISIgBCTjt7zbQ71xqJkhSUQlTSu+HRFQ+ft2PsPCCFj55XjO6KYGiqrYxSbZDRM0nXd
	 KxuirgPCw1O9rDDI+j34r33I4LxAFW1Yj9jT1Z3u6zqx7SvAl8ddnzT0sw8qcen2HrCpX
	 HFu1U6cvBc1ldUVMSScKfZl7wHi8hAYHXR5/nn3q4YdTzcxtDAQ9y7nrCuj7PN4vYLrAx
	 gnmQtH1cIgaWazImgyFIwkr3TS5PeGkOUwDh8BJecxSUq2AU6qPfREZ3zkTk/oMQLcJ0H
	 OadZ8rZSVywdHjmaZsE7n2G3WfRD3ZP/85sx4wbOD0S7SlmsHrreX5Hlfqeo5QNRS0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FfKGTKCK;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EF4606A334
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0EF4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FfKGTKCK
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1659249f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796652595; x=1797257395; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k6ay5iwvKKOVD7N6KrrYeD9gXNge4RgrbYSKPMCyzRA=;
        b=FfKGTKCKyqEgEV5q8AI4uGUbZ4r18Ltd7fNiEjyGnt169l1qVoDL5QYQzk9HgO12HB
         J5sZs9KjAH5fIN7DI3d3Poafl3NzM3+mom//Shfhczg174FA0byYhSobwMYPVO/TFIN1
         nzLChGWh48l/whB7S1LYzoLzQ60P/El9k8w0i95x2sVadgqGHrNzrG2xXOyka2gMXBMc
         IdIcRjBM5hrHZ2t8gnlDHjMBl0PBvgcK2lQCwnitcnN4QxS1JcGz84UsfM5lBiF5aXFt
         /Dn6QiWZ31QCAwmAPh+Mbibo2epBps/0kQgdB4H/cvTgUjs613wMGwmz90UhW3CZJaZB
         QGEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652595; x=1797257395;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k6ay5iwvKKOVD7N6KrrYeD9gXNge4RgrbYSKPMCyzRA=;
        b=BYlYYaa7labXhNdg7y3Xmb1YGWJ1CKYQ1vO468AnMfi5upWeEc7iZgnuB9Uj3ZUchw
         0tmlJRDvcnC/y8s+xHRfBL3paE7V8gebnycTnSm6Cfx0avojFja8RhUPImHgzJhz3dLA
         7SjA3mexe7h3tFCleHUOdvSyAED5FJDx8eRrneTjpuvYRrXcSc59+/mrLyRJx2jp5Zrp
         quri0rNqXOgivTrmMg3YqN7CxGXAbpZSJ0ojUaU9E6jRXJIPP4DcOqO+EU1Mhb4Cx3Mt
         HJIdN2lTIJ0wDedvUjWRynbVhtQguRZQffaoYGoTpyNcZSeLSJlwk6tEbSYfkFJ/ZW54
         Nwlg==
X-Forwarded-Encrypted: i=1; AL+hErG1InldDuv7NrYgv/dGg8BEZwUKolpFjoxqlsPTRLPWL/ScOzQE3Y8gMniPZqFO/Y6CmFhiEOCr5RxnCpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2uvFs9obIWNEEau5HS/4YE2Q6T+4f4uqrpV4cT2Xdpimm1qSe
	QrnliD9z0NyFWwyh3/OaTcM7moo6OFtvga+U/rgm9g2KH6m2yt+QzvEg/CJBExGuvDc=
X-Gm-Gg: AZFdTZftmWzuUAzCUJSPjYIGdAo/Dnt65sKZZEDasHNMHXqHTlLbMYY85XE7/XaXyO+
	9YJXZpLcC64sWr/OuRNR66S9yLpGN7JtrWPz6A4NZKDPk/nHgy1IfuM2/iiHG4y2MQLJVdH3LP9
	86PwtFEsrUWrh9jlaNuE8l8+jQcfnKKFZXDw3IZs1IOqz6hZfINXaSQCr5RDiD147AUqvBoXwvE
	4wP8kjJ5zX9Wapef8hyltZSmtTYvtPamj5CVbR0QnENl5vEhPGQhF5xHk5btEbsfrCLRDYpuyO/
	wZvzQKadbNOuc/ERyqz3OjqOaXyH6lZOnhi8nvKr3Wng+RW+j2Dtw3UcugIvkGM1xXvVJurj8B6
	c57U6T78LD5/Nb/Dw4XlVfKWiClrEtpQXmXE7y0tcO5KLFOc8XrBbSur1vY2XutHQRaIjK35xju
	Ni2TsgL/ClLqIoxDss9OFYtJ3tw8hARqfVSCWz/a+603ajvgUnmshlpjeQ9BG3NMnc1ecPQYgYN
	2jhCppu5LWN/5tXtqUNmO/EtMVAz/MM+UzEuYEnIp4mm/3urIbefHADyJxRP2IIx3WiiVEFSuXv
	H5movDoIYVRPIWs7Awxrn4/faxK4dcWtWI3Jkl0nDai52t3utA==
X-Received: by 2002:a5d:64c9:0:b0:4a5:a777:b5d5 with SMTP id ffacd0b85a97d-4d1eb8ccbe9mr21535752f8f.55.1796652595124;
        Mon, 07 Dec 2026 06:09:55 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm26852038f8f.41.2026.12.07.06.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:09:54 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Mon, 7 Dec 2026 15:13:57 +0100
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 06/28] dt-bindings: dma: brcm,bcm2835-dma: Document
 dma-channel-mask and DREQ flags
Message-ID: <axa_JW8F6yQPeZHX@apocalypse>
References: <20261123145728.29082-1-andrea.porta@suse.com>
 <20261123145728.29082-7-andrea.porta@suse.com>
 <e2d27b2e-db69-4fac-b7f3-28961a9e094c@gmx.net>
 <awhL0itLEAIsK4HR@apocalypse>
 <ba983cd0-68d7-4184-ab75-d79f2666520c@gmx.net>
 <awnSy5BOabcnj73I@apocalypse>
 <95404e33-369c-4cf3-b9ad-75d6ea8dff18@gmx.net>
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
In-Reply-To: <95404e33-369c-4cf3-b9ad-75d6ea8dff18@gmx.net>

Hi Stefan,

On 22:31 Fri 27 Nov     , Stefan Wahren wrote:
> Hi Andrea,
> 
> Am 27.11.26 um 19:58 schrieb Andrea della Porta:
> > Hi Stefan,
> > 
> > On 19:23 Fri 27 Nov     , Stefan Wahren wrote:
> > > Hi Andrea,
> > > 
> > > Am 26.11.26 um 16:10 schrieb Andrea della Porta:
> > > > Hi Stefan,
> > > > 
> > > > On 18:49 Mon 23 Nov     , Stefan Wahren wrote:
> > > > > Hi Andrea,
> > > > > 
> > > > > Am 23.11.26 um 15:56 schrieb Andrea della Porta:
> > > > > > The available channels are currently described by the vendor specific
> > > > > > brcm,dma-channel-mask property, while the generic dma-channel-mask
> > > > > > property from dma-common.yaml carries exactly the same information.
> > > > > > Allow the generic property and mark the vendor one as deprecated,
> > > > > > requiring at least one of them, so that device trees can provide both
> > > > > > for compatibility with older kernels.
> > > > > > 
> > > > > > The single specifier cell is also not limited to the DREQ number: the
> > > > > > driver interprets some of the upper bits as per-channel flags (AXI
> > > > > > priorities, wide accesses, burst and write-response handling). Document
> > > > > > the meaning of those bits.
> > > > > > 
> > > > > > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > > > > this patch should before the bcm2835-dma patches which modify the dma-cell
> > > > > behavior.
> > > > Ack.
> > > > 
> > > > > > ---
> > > > > >     .../bindings/dma/brcm,bcm2835-dma.yaml        | 26 ++++++++++++++++---
> > > > > >     1 file changed, 23 insertions(+), 3 deletions(-)
> > > > > > 
> > > > > > diff --git a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> > > > > > index c9b9a5490826..f619e395cf0d 100644
> > > > > > --- a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> > > > > > +++ b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> > > > > > @@ -37,15 +37,30 @@ properties:
> > > > > >         maxItems: 16
> > > > > >       '#dma-cells':
> > > > > > -    description: The single cell represents the DREQ number.
> > > > > > +    description: |
> > > > > > +      The single cell contains the DREQ number in bits 0-4, optionally
> > > > > > +      combined with the following per-channel flags:
> > > > > > +        bits 16-19: AXI priority
> > > > > > +        bits 20-23: AXI panic priority
> > > > > > +        bit 24: use wide (128-bit) source reads
> > > > > > +        bit 25: use wide (128-bit) destination writes
> > > > > > +        bit 27: do not wait for AXI write responses
> > > > > > +        bit 28: wait for outstanding writes before signalling completion
> > > > > > +        bit 29: do not pause the channel when the debug signal is asserted
> > > > > > +        bit 30: use multi-beat bursts
> > > > > No strong opinion, but mixing DREQ number with per-channel flags is ugly
> > > > I agree it isn't pretty, but it is the encoding the downstream DTBs have been
> > > > using for years. Switching to #dma-cells = <2> (or introducing new exotic properties)
> > > > would mean supporting both formats in the driver: I'm trying to play nice here in
> > > > order to not break compatibility with downstream DTBs, which I think should be wise.
> > > > The header I'll add in v4 with the definitions for these flags at least makes the
> > > > device trees readable.
> > > as I said I don't have strong opinion about this.
> > > 
> > > Imho adding these configuration bits to the DREQ number was a downstream
> > > hack. Furthermore providing some kind of compatibility with downstream was
> > > never intended and cannot be guaranteed.
> > Fine then, let's move those flags to teh second dma cell.
> since I'm not a maintainer, maybe we should wait for at least one of them.

Agreed. Let's wait for an authoritative feedback.

Thanks,
Andrea

> 
> Best regards
> > 
> > Thanks,
> > Andrea
> > 
> > > Best regards
> > > > > >         const: 1
> > > > > > +  dma-channel-mask:
> > > > > > +    maxItems: 1
> > > > > > +
> > > > > I think, the dma-channel-mask stuff should be a separate change.
> > > > Ack.
> > > > 
> > > > Regards,
> > > > Andrea
> > > > 
> > > > > Best regards
> > > > > >       brcm,dma-channel-mask:
> > > > > >         $ref: /schemas/types.yaml#/definitions/uint32
> > > > > > +    deprecated: true
> > > > > >         description:
> > > > > >           Bitmask of available DMA channels in ascending order that are
> > > > > >           not reserved by firmware and are available to the
> > > > > >           kernel. i.e. first channel corresponds to LSB.
> > > > > > +      Use the generic dma-channel-mask property instead.
> > > > > >     unevaluatedProperties: false
> > > > > > @@ -54,7 +69,12 @@ required:
> > > > > >       - reg
> > > > > >       - interrupts
> > > > > >       - "#dma-cells"
> > > > > > -  - brcm,dma-channel-mask
> > > > > > +
> > > > > > +anyOf:
> > > > > > +  - required:
> > > > > > +      - dma-channel-mask
> > > > > > +  - required:
> > > > > > +      - brcm,dma-channel-mask
> > > > > >     examples:
> > > > > >       - |
> > > > > > @@ -96,7 +116,7 @@ examples:
> > > > > >                             "dma14",
> > > > > >                             "dma-shared-all";
> > > > > >             #dma-cells = <1>;
> > > > > > -        brcm,dma-channel-mask = <0x7f35>;
> > > > > > +        dma-channel-mask = <0x7f35>;
> > > > > >         };
> > > > > >     ...
> 
