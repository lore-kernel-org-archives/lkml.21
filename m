Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854699;
	b=rJVTmzW0Lj1efBH+cswUdgT2chnsrnuk36veFVtkyBEQg6uNcxVDKK+cSMz5gf/FdYSN
	 uq3tUSl11d2wlxnesDfa9sQE51DFGYTOCHhjHEtjDS4xHaaQfsdfCS4H0uUj9jWMbtX1i
	 5LWP8whYG5KWglubjEx0Z5JH0MPrm4rARv+y70Vgv9c8DQ5+bocXP2E9pzj7FpHXM0E+1
	 ORT0hF3rWa2jcerho0trj8szwpUjD7//0XeGX9RgGLdcwptfYfbneJuRCnqKrv7gMfOEf
	 lK7AGVSQvblvMxkAprAuA/lW9l0JSbR6iO8yHq91QEozXCZF/W1Kr7cmQViU5CzdT0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854699;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Nl9Q+sJx6OUUaIyl3nAqhkGt3MiwigG9t74utKMLE7w=;
	b=h6hzdJlLfHk0TgK15/x3VI4khfK2B8dKYrwL/oGseLGogrM0ofS2n6sJbWPSm9asp7In
	 PaQmQpMQHtw+XhO1jbJ6aDmXLWvptMp9tiTQrHUpG9h5BeGw4Fp7jhP9z2lGIg2N/U6b1
	 uMWkryMWpwmOKGBRDicyQ7qTxDYm8sPX7Ec5zQ7I+ZJXOca9ywla49wYQoiPwlOzortSC
	 UMmuMD9YzeReisG0dic6cPA9PQo7ni1mEMCNExFsv4SEjn73Z1diRZLjCZPWAL5muRxiu
	 y8P4eFKV3oUuNo9cNCiucPYJ0rPUweB7UMghQkJuyitYqW+IcKnGM8G0SzH5J2KGDyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=e7JVYjy7;
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52003606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52003606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=e7JVYjy7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797854696; x=1798113896;
	bh=Nl9Q+sJx6OUUaIyl3nAqhkGt3MiwigG9t74utKMLE7w=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=e7JVYjy7O1Ha2UyYULgK4ivfFWmABQ7//uM0DXm2n06KlR1/0Mw/Xj6NbWvRQz49D
	 fINIIJ+HQ4gy2dOrdQcFEWKFuesBUQD9yilz4KE5rAttlQT7fRapBcDF5vKbX+WFiD
	 92uuhp98hbufUnFAdKEZwV3t7Iv/qrmUzVDNJxt59BBu+uX9z7N1MI+1/n91kqplFe
	 KE4fSPB0ji/NQ1Ct42zce4aaE18QAf44SF5qY5Yvc25oHPDCTpGhKDUK81vwk67ZYL
	 MMNmIu3B7Y2+7xdJ2QkzU9WbAMt9wvpwyWD9KfOLtP88Ar9/UHHo1MOJzW6lPiiZcG
	 DgkKVLhszBvPA==
Date: Mon, 21 Dec 2026 12:04:50 +0000
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Wenbin Mei <wenbin.mei@mediatek.com>, linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] dt-bindings: mmc: mtk-sd: add mt6572
Message-ID: <z8H_7NNeeshPlh2dI_gORI8dGCSOq3YlBWwlNF7VGMEfz1OWFFzUAP95USwKzye8xPK53kA1k8Z59cLuqEfgOP58v9s4m4jKshEc-reDUcY=@protonmail.com>
In-Reply-To: <54d000a0-8d5b-4b79-8c67-3310b59767bc@collabora.com>
References: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com> <54d000a0-8d5b-4b79-8c67-3310b59767bc@collabora.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: a47b904548bb960568f96b733499e833eb8ee88c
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

Hi Angelo,

On Monday, December 21st, 2026 at 1:57 PM, AngeloGioacchino Del Regno <ange=
logioacchino.delregno@collabora.com> wrote:

> On 12/15/26 20:54, Roman Vivchar via B4 Relay wrote:
> > From: Roman Vivchar <rva333@protonmail.com>
> >
> > Add compatible string for the mt6572 MMC that is compatible with the
> > mt8135 IP, but doesn't have a source_cg clock input.
>=20
> I bet (and I'm 95% sure) that it does have one and that you did not find =
it yet :-)

I'm pretty sure it's correct and this SoC has no source_cg. Unlike
newer SoCs, topckgen muxes are pure muxes without gate. I have checked
a lot of downstream code, but I wasn't able to find any topckgen mux
with gate bit.

> Please add it along with the other ones that have it as optional - you ca=
n thank
> me later for that :-P

Do you mean add other SoCs in the same series instead of per-SoC patch?

Best regards,
Roman
