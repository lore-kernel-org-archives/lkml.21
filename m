Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825755;
	b=ScDjyWl7mexqLc8Yo4rzBlAYtV9BIkltieBrfCtzHGrBjau3x9qID/dK68KBK0H/6Xbl
	 gzn8cU9bph3+HybbNIyKUlAa+c/TkUFsDmWnRdyJhBbAtJd98jomq+NTPxM4BAP5WAjwB
	 MxTVY5eH+UrLcc57MMw0r1MaIAlgE1fQtDo7NPJ54WIbRYcT4gBZ2pGejZhqg0KPUs1Rh
	 3oilbum1xcHop0McO67JCDv2HCCIC9afwGoEhJZiiZWuHv/UllpJGZlimh2uFp1bgrHcO
	 Y1ELSGDkZtpYjnnvUtzSBDwnE72ARszW7odDVootCfmrEnXNr7/IWwkDReO2NRi/cbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825755;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=6NU8dupbF7Ese8O9csbXNug+q5cgqNl6+U5ZDf0jQqo=;
	b=Sn+Wp3owVg5t8end/KfYj1t7BOFNhzmt0+Mvy1UM9MdJIQsKyPKqqPLnoH64XL7NrADw
	 Y6exlhjVX4RsLSwLptowfSNkjaUIJMP8HL8LAuNH5GJn/JHokjOk10oJwwxWt+TZGyC25
	 RhoFbeLBZBCacROpkd9PDMmzPa0fEKP1rAhvU718BR/YFk8Ya6hwsOld+7o3SpBXxVWF1
	 00dhOjMaJVuDCKiNk543ciJWe6Hp9RGglmg8P4HZBlnPNWmW8Df5aFzJTQfYyivfg0mDK
	 SSO2C2JdAvG80u9F3h5sNwk+0AV5RmFEEcvWS2Cafr1x/7fbBz15pyGnDN3abOaaIcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Qvu9tF1G;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4957606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4957606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Qvu9tF1G
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5495F4E4192C;
	Wed,  9 Dec 2026 14:15:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 297B7601DE;
	Wed,  9 Dec 2026 14:15:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AA2C111ED18E0;
	Wed, 09 Dec 2026 15:15:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796825752; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6NU8dupbF7Ese8O9csbXNug+q5cgqNl6+U5ZDf0jQqo=;
	b=Qvu9tF1G+9PPIdbI0RCGTaRJELTwNHC6js25+x4n2rFLeKx58E04QwgN3CnjAMjQaQNZI1
	rHOofk88HUygTCah3EOmYfzlNJBZv5VXjPXJEZoNunbIi2jsjQm18pu/U3aubg4dVx/RXM
	cfYmueprz+/e5jYYdEXigouuiL9xJ6/QjzEvr6zz3TQ9A/prHe+YWE7bXnzeEng7V1rW+l
	T78w31F34drP/tt6tHcFOJ8QcXE6wJb88h+Tq4CEWDEjHgp6twEhdv7Rbr9zJM1SQCuzKx
	KqeBRd6DRElU0Bk28bdu9CvnPAM9XFrHCMwWEQM4LYU4dZiAPk35caPycwGYlg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Michael Walle <mwalle@kernel.org>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>,  Steam Lin <STLin2@winbond.com>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/17] mtd: spi-nor: winbond: Add support for the
 W35TxxNW family
In-Reply-To: <20261013-winbond-master-spi-nor-w35t-v3-0-6dde1d513df8@bootlin.com>
	(Miquel Raynal's message of "Tue, 13 Oct 2026 18:33:50 +0200")
References: <20261013-winbond-master-spi-nor-w35t-v3-0-6dde1d513df8@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 15:15:49 +0100
Message-ID: <877bhi35gq.fsf@bootlin.com>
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
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Hi Michael,

On 13/10/2026 at 18:33:50 +02, Miquel Raynal <miquel.raynal@bootlin.com> wr=
ote:

> First patches are misc fixes.
>
> Then there are core enhancements to support ODTR chips.
>
> Last set of patches is Winbond specific, where I add the bulk of the
> changes for supporting the new Winbond Octal-DTR SPI NOR chips in the
> winbond manufacturer driver, and then sparkle the ID table with the new
> IDs and their respective testing logs.

Do you think this can get in for the next MR? I stil do not plan another
revision, hopefully you are not waiting for one. I can of course make
changes if your answer to my openings require any.

Anyhow, before the Winbond additions, there are quite a few fixes which
I would prefer to see merged.

Thanks,
Miqu=C3=A8l

