Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645686;
	b=Tw+8pAQ01BbczffCRVjAexj+E4VNG3gh08pVgzccUdP/AJtwrhxD2HvTVx52JfRwidxP
	 5sQigwpv54JKWw2ibvey5OqBvIdpmBUfdzHIilbFa/nUYjEZLDJWcTIIV+iu28XSw17cF
	 OHU3fUKiXy97a7JlB2HNMfuMasJ9FJjD4PLo0FDrY/EqJGFt4wuUfexAomuXLhB/GSdhZ
	 8mD2dCpmAMwZ8xkjDcdVenn9aamMLI15LstaMtzCHP6xD8QKOJB4i8MMrHuDbOF+QjUDR
	 Vrr/rVorQrZxRaaDcHmWc9L4kkwoZefkVsTQaVpvJS5jG83ra6hbFdTsTtTzTqyx48A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645686;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=LXKDxs7zLNQd3pFClp3kCEXPgcJ0eY6i52qVvS4CGQM=;
	b=FJhdRJxmycYc40hU3PqLQDe/w+d1OrUhlnlXgRB0kXuDKvcktTalLacJLbZGtq5QtvNj
	 GeljBd00l765Ouldz4wFa5EHv6rbhiM3EEpgm1Mnq4/uS1j83S0AH77PHAubDzzvHuJyA
	 bnwEn93wGt4js4xCTOWUhrhbfwHH+htPDGZ/bdnZqxl8Uprt/FvjQGgsdp/HIUdIIvIui
	 qB3DvUdZGjt2mo1BpnQSxeS5e36YAH6V5KLT5CGiGUlxG/OnpDnp+brLyfL39pecJeZ4G
	 WdaXYx6AJayk3HchziiPkh7XXnWuyMGa+lHHHPeVO1PsGhMNBOWctrzuc8OgTa+7VTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=gmg4XClZ;
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA0D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA0D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=gmg4XClZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798645683; x=1798904883;
	bh=LXKDxs7zLNQd3pFClp3kCEXPgcJ0eY6i52qVvS4CGQM=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=gmg4XClZfMfSlwjBJHDYUcmi91gvLBIZpMvmqT7lmj1EKIygIYDUpGuUeVM9+d4qz
	 bhSGN+qwIMv61zOqrcsgFZQkdBZN1owYkqhfUCf3eZzXHIK/LlsA5905QIVbpdBG4L
	 eUpveFxvCpBVf9bKiXozsW+KStC1skjusk7+o+/5u3WN+f/zyhyX1jpXUwUjypcIs5
	 FhyIdnHjnEtDuHhhaxCYDpWq5STEPCMxzOXrm5keAaMQgWQ/67vbvdijpAD4YdYe82
	 oI4nYKyil1si4vx8YnBNixWOIBme1Yerz5/x8Tdozy/aZNPqEld5qeJkbxSfSoyv1F
	 /ygkT6GrbcgDQ==
Date: Wed, 30 Dec 2026 15:47:55 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, ChiYuan Huang <cy_huang@richtek.com>, Andy Shevchenko <andy.shevchenko@gmail.com>, ChiaEn Wu <chiaen_wu@richtek.com>, mfd@lists.linux.dev, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 0/2] mfd: mt6370: Allow boards without indicator LEDs
Message-ID: <4EQNE6RgNIP748DOVLnCMX2k67ws6Ce52yqOsUV2hz3gNpehttSaKCz3seEdfN1HflKJWZj8ekbTvdrewZrbQ5arWOcufSM7DCOcaNfZr4E=@protonmail.com>
In-Reply-To: <20261230151352.19935-1-erik.inkinen@erikinkinen.fi>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi> <l_QN1-_Peus6Q8ZQVCQeEjqrAfyrKgFEbjDtI29JMvL2OZYnybtf7Y2WX3nySqtw0LVFdCVtAULRI2Z0OCX4eYIthWQ444nz2CCsqzp305o=@protonmail.com> <20261230151352.19935-1-erik.inkinen@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: f605aa5cd6b9edbe2b3320a84b02e08dfe71960a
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

On Wednesday, December 30th, 2026 at 5:14 PM, Erik Inkinen <erik.inkinen@er=
ikinkinen.fi> wrote:

> Dear Roman,
>=20
> Thank you for reviewing the series. I included the Devicetree
> maintainers and mailing list in Cc. Could you please clarify which
> recipients you would expect in To for the binding patch?

The binding patch has only Lee in the To list, but there are also YAML
schema maintainer and general devicetree maintainers. Please consider
using scripts/get_maintainer.pl or b4.

> > Are you sure the chip is physically present on the board?
>=20
> Yes. On the Volla Phone, register 0x00 at I2C address 0x34 returned
> 0xe6 on five consecutive reads. The upper nibble identifies the MT6370.
> I verified that flash channel 1 drives the rear LED on both phones.
> On the Volla Phone X, I also tried all four indicator outputs. None
> produced any visible light.
>=20
> I should have been clearer about "downstream". I reproduced the probe
> failure on both phones and tested the same driver change as patch 2/2
> on both. The kernels were based on v7.4-rc7 for the Volla Phone and
> next-20261218 for the Volla Phone X, with out-of-tree board support.

Makes sense. That's usually called 'staging tree', while 'downstream'
in the phone context is vendor kernel.

> I tested the standalone series in User-Mode Linux (UML) with a
> simulated I2C adapter. I had no board with indicator LEDs fitted.
>=20
> > Perhaps, add mt6370.dtsi like most PMICs do, include it in your board,
> > [...]
>=20
> I agree that a separate check for each unused function would not scale.
> I tried adding an indicator node with status =3D "disabled" and no LED
> children to both board DTBs. That cleared the missing-indicator error
> with the existing binding.
>=20
> In UML with CONFIG_SYSFS=3Dy, the unmodified MFD core skipped the
> disabled indicator and the flash driver bound successfully.
>=20
> I did find one exception. With CONFIG_SYSFS=3Dn, CONFIG_OF_KOBJ is also
> off, so the kernel drops disabled nodes when unflattening the tree.
> In that configuration the MFD core registered the indicator device
> and the RGB driver failed to probe, just as when the node was absent.
>
> Both phones use CONFIG_SYSFS=3Dy, so a shared mt6370.dtsi with the
> indicator disabled by default looks sufficient for these boards.
>=20
> Would the MFD and Devicetree maintainers prefer the shared .dtsi
> approach, leaving the CONFIG_OF_KOBJ=3Dn case to be addressed separately?

I belive this affects every MFD_CELL_OF then. If I understand correctly,
the indicator driver failure shouldn't prevent other parts of PMIC
working? In any case, hiding the issue in mt6370 doesn't look correct.

I'll leave the final call to the MFD and DT maintainers though.

Best regards,
Roman
