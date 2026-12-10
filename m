Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933407;
	b=DY9cv1z1Y6DiuZdGgoAzHaQOyk5DE3PEyPXji+zroSs1HsH0iZP0NAIoe3wLP8xYCRgC
	 PQlMcc6i3O9qtBLjhn1+bfnYIVdQ5dee+/9UzOsG7pyewiXQemUCXkGyS+k+RkE69vRgQ
	 88pWFx7+9HsyLnsICXbTE0cfZRDvApXDBaRxZPcGFpGG5zl6WErh+/+N2Odf3AGDls5Yi
	 6Xpve6NXozY4ROJHgbfRyowUl75vFT/BpPcQpwCUDPnHgocHVh/s2vnBxnJcf3zjDlt8I
	 QFCs7OrHykCVgBvEziFZOLgvRl4cNxlvj6iimuc5VhThNkneX20OJA2LDiTbZH/HavA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933407;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=dk6Fk/JWRyycW9kIx0Kk8MSMs5RFBbc5TSsK63FpD9k=;
	b=dVsIXy4Kh1yUZTRF1V4E472MBOqKZjlkyZFIC28Zoh1wjk8M7Dys8iu3IekSkt/TiG+7
	 XMufEZqejMl1JGcWA010oosVfI6VLa+/+FoD4nyUfCq2ShKUyV3Z5CV2Veg/bC3FqK/oj
	 GWFGD3XvIUbKUVmGieWxY+czX6q39XTEpRN2tS4nNwLaVWxC33zavtc1Gk3DGe9LWV+ux
	 0uO0SR4Q51dag9aIUW7as24CVWItRtoKlrcKDBTkxpzN/W790Tj8G1QT70cH+rgUY6zpD
	 XGMHr6jQV6SVGQXIILhIrHZvPXzxjJ/fT/Ad3knMsF18bMDuq7nSME+pUtIj378eLFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fg9x0Qfx;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FDF606A336;
	Thu, 10 Dec 2026 20:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67FDF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fg9x0Qfx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id AF1EC4E41961;
	Thu, 10 Dec 2026 20:10:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7312C60861;
	Thu, 10 Dec 2026 20:10:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6731011ED136A;
	Thu, 10 Dec 2026 21:09:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796933399; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dk6Fk/JWRyycW9kIx0Kk8MSMs5RFBbc5TSsK63FpD9k=;
	b=fg9x0QfxqAkPmUSlSQav1YhxlMBWycDxrd5fDWPU4ThaUs6cugYUwwfDw16Kf1on22oURm
	by0eVqgxOmEmEpTjAsIarpnEyTkiZHscft7FIvS/zOYIl3M4Xlah8EgUw0K1xN9hLpofqu
	vMjz5MaB0ZBZGdKjPKRJiO7ZEZyllNSgtdqjo2u2ExfpzLg1fm512ub4WE5+9PBW2K/Dfm
	KyQDOpKhdh4m/LmhZIKF5oqLqlHNr/DkEuGHbrS/NQOmdyGDKx6idKaAp1DgAsW52kggsO
	vFVW+IbILKVhz6QV6JwJIwpWdZIuDBYWeWa/J08wpa6unK9N7+0gqTw6/ib5MA==
Date: Thu, 10 Dec 2026 21:09:52 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: Kieran Bingham <kieran.bingham@ideasonboard.com>
Cc: David Gibson <david@gibson.dropbear.id.au>, Riccardo Mereu
 <r.mereu.kernel@arduino.cc>, Srinivas Kandagatla <srini@kernel.org>, Loic
 Poulain <loic.poulain@oss.qualcomm.com>, l.rinaldi@arduino.cc, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, David Lechner <dlechner@baylibre.com>,
 Ayush Singh <ayush@beagleboard.org>, Geert Uytterhoeven
 <geert@linux-m68k.org>, Hui Pu <hui.pu@gehealthcare.com>, Ian Ray
 <ian.ray@gehealthcare.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 devicetree-compiler@vger.kernel.org, devicetree@vger.kernel.org,
 devicetree-spec@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 00/74] Add support for dtb metadata and addon
 device-trees
Message-ID: <20261210210952.33997d79@bootlin.com>
In-Reply-To: <20261210205617.0214da7e@bootlin.com>
References: <20260826094950.1088288-1-herve.codina@bootlin.com>
	<20261210164033.645863-1-r.mereu.kernel@arduino.cc>
	<20261210183801.247a46d1@bootlin.com>
	<179692772376.542836.16556701436276040902@ping.linuxembedded.co.uk>
	<20261210205617.0214da7e@bootlin.com>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Kieran,

On Thu, 10 Dec 2026 20:56:17 +0100
Herve Codina <herve.codina@bootlin.com> wrote:

...
> > Well - I guess I should share what I have worked on too.
> > 
> >  - https://git.ideasonboard.com/camera/dt-overlays/pulls/25
> > 
> > I got stuck for a while with things not compiling, but that pr now has a
> > compiling dt-addon for the imx708, but I haven't got as far as testing
> > on hardware or applying yet.  
> 
> Be careful, "FATAL ERROR: generation of symbols not supported without a root node"
> is related to the fact you compile your dtsa with -@ option.
> 
> You don't need the -@ option when you compile your dtsa (nor you dts).
> 
> The -@ option allows to add the __symbols__ node used in overlay context.
> No overlay, no -@. New keywords /export/ and /import/ replace overlays
> mechanism that need a __symbols__ node and so a root node as a parent of
> this __symbols__ node.
> 
> With -@ and so __symbols__ node, you export all possible symbols with a
> global visibility.
> 
> With /export/ you export only the set of symbols you want to export at a given
> node. On the addon side, you import (/import/) what your really need.
> 
> Remove your unneeded root node from your dtsa and remove the -@ option
> (probably set in DTC_FLAGS when you call dtc).
> 
> Best regards,
> Hervé

And don't forget the multiple /import/ you need in your dtsa :)
For each external symbol used by the dtsa, a /import/ is needed.

I use conn_5v symbol:
https://github.com/bootlin/dtc/blob/c68038e0ff4cde5de37a21419df8a082032ef994/tests/fdtaddon_realistic_addon.dtsa#L31

I import conn_5v symbol:
https://github.com/bootlin/dtc/blob/c68038e0ff4cde5de37a21419df8a082032ef994/tests/fdtaddon_realistic_addon.dtsa#L10

Without that the dtba will not apply.

Best regards,
Hervé
