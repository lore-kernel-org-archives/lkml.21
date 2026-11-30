Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043769;
	b=X5xOZoUgaijpaV73GmZ0i65jnn7AcweAxwTKGALPmYH/hBwAx/7erSaO0DAzgkbfAuuC
	 FNHz6DYnT1bX2K4NOJkqFHyah1FsNIBEOYTx2CIh0t3i6EQCTnF6xxWveX8hP5HcYptV1
	 +F/Rj0dKN8Oxndwm3ZRLu8BDYSpeHgWCV1ELnFRE62LvyBSL9CO506RJdMQEuZPrhsnn6
	 g1FlrN+IJ8sYYXZ4HyDbqMvmjzf83vmbIXZewFjwI7u5/n+KXxjgnSjaC9/IQQ9K7KyvI
	 djb0KTd4FOdbB4xQxZK07d/qhdX1D1VR00zwZRpIXg253649m8GKKBOAwLjcc4BNMYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043769;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=orkc8CTVXzyiyC36oe1k6bb7LNFiU0N6vGPkcjRAxp0=;
	b=0m5p9v2s+mprEt9gXrpB1oTG1ueJzi+2y0VKLqGe1g1r7/EQJSFt1M5xiO0cKDN4dBVt
	 19fHIHPBMXJBtPVnCv3t+O+DgHoq1RxDwHfHUSHhUHX71jhxEWJIJwIBvlHSzveMJwn+D
	 sR/hqoZ/oTi+V6Ke99+xuWcgLb30+q9cqz1K1cf6gkE5iq9GoRLHEd8IS/CM1FNQMuej/
	 Si1yqy8jU/mOqFShNCQEsx/zh78uJE6g2cIMNV7IBKkjX84YmInHm0D00lp3/M7VkMkkx
	 lae/jNHSz9/DwPfsKgKdVMeDTftUb/eNGiYKh/dhAxop9bKX/x/BRk3pDF01SWLaatQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TOzqLPsz;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8FF606A331
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D8FF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TOzqLPsz
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 686B54E41772;
	Mon, 30 Nov 2026 13:02:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3275C6007C;
	Mon, 30 Nov 2026 13:02:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2BBB311EA007F;
	Mon, 30 Nov 2026 14:02:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796043766; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=orkc8CTVXzyiyC36oe1k6bb7LNFiU0N6vGPkcjRAxp0=;
	b=TOzqLPszJI/lNt2gslehUL/ZJbxVlPUzBdZnwVtZGNLJOIu4jgqCoMx68ipPNeCqRLyB1c
	ThiVA/wpT4q6REieq3AxyuMIm52DV7MY1LFsQCy/EKlko1cPa5gfr5Vnt/0oMQJOtk9rm4
	97OVIlig2pVFnnbPobbfZuvidWMBPY+Hvsf2XoyJMqyie1rEPYSzJSNb78+9jPm8oI1DeO
	vfB6vS0j1MeVeSJCPTu7hpx9+oqmv9fjC895ev/tZeIv5iyXIoFeIWTnYN9Fgd8Kwt6+gT
	u3UNWP3pAq2RAdZbGaZQ0p1LhoRYT+J25bXy/+N52eMneO2DBUAUB/daDngzVQ==
Message-ID: <75a39c16008c803bf93bc35ba2873f7dce6b3348.camel@bootlin.com>
Subject: Re: [PATCH v2 0/4] i2c: octeon/thunderx: Fix DMA mask + improvements
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Robert Richter <rric@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, Thomas
 Petazzoni	 <thomas.petazzoni@bootlin.com>, Sunil Kovvuri Goutham
 <sgoutham@marvell.com>,  Umesh Kumar <ukumar@marvell.com>, Shashank Gupta
 <shashankg@marvell.com>, Tanmay Jagdale	 <tanmay@marvell.com>
Date: Mon, 30 Nov 2026 14:02:40 +0100
In-Reply-To: <20261113134128.58826-1-paul.cercueil@bootlin.com>
References: <20261113134128.58826-1-paul.cercueil@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3

Hi,

Any feedback on this patchset? It's been more than two weeks.

Cheers,
-Paul

Le vendredi 13 novembre 2026 =C3=A0 14:41 +0100, Paul Cercueil a =C3=A9crit=
=C2=A0:
> Hi Robert, Andi,
>=20
> This patchset adds a fix to the ThunderX driver where the DMA mask was
> not set, sometimes preventing MSI-X from being initialized properly.
>=20
> The v2 brings an extra patch that fixes an infinite loop in the clock
> divisor calculation.
>=20
> The other two patches improve error handling on the bus, and the latency
> in HS mode.
>=20
> Cheers,
> -Paul
>=20
> Changelog:
>=20
> v2:
> =C2=A0- [1/4]: New patch
> =C2=A0- Every other patch untouched.
>=20
> Tanmay Jagdale (4):
> =C2=A0 i2c: octeon: Fix infinite loop in clock divisor calculation
> =C2=A0 i2c: octeon: Add error state recovery
> =C2=A0 i2c: thunderx: Set DMA mask
> =C2=A0 i2c: thunderx: Use polling with delay in HS mode
>=20
> =C2=A0drivers/i2c/busses/i2c-octeon-core.c=C2=A0=C2=A0=C2=A0=C2=A0 | 35 +=
+++++++++++++----------
> =C2=A0drivers/i2c/busses/i2c-thunderx-pcidrv.c |=C2=A0 4 +++
> =C2=A02 files changed, 24 insertions(+), 15 deletions(-)
