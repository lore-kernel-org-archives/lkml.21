Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796393558;
	b=Gje/EkxeD5MrX1YvxYEJ26ZwCd04IR+i2057R98XZyvrRhBtfLyETpZJIL6KDTIq5482
	 hJl96HkEcsWLeuN6iZeII87zy0QNlhd+ops53dh3Hanl4GcD0RIvGJyqwvnF+IPjH86Ix
	 Gnd6c4hPCB259UopYCzxyQRVUCasBpvBPVbwHkifuj17YlK1hV23y7Q6UPxX0dBIx3XhD
	 odbOFNGYukbYtoUnZHQHo+L4GYImFCCRJW6p+ZuP2/S2LMjwiLSYaeTCx0X0foosyuqf4
	 pq3B1+w6rDd/Nr+Tkxt4fJg85nOdsbeVQBO6Z7ZHavm+OwNpAwYyNQykbp6kf2Xbhzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393558;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=OqflMvG4F8Y64XdICJi+z6Gr1iNnwzocuizAfh6qYMA=;
	b=3X+PFpcpXYB7sTXs2iGFLUDsJmii1vLvQ21lvIird5rYCYwOlhZTTffOXPkXSH6tcHkq
	 4plzhgY/z7NNA+Sk8WjmGGt48PiqtP0YzgtbbwBSgTj46k+pthrK72x1G5yh+F9ie55Vq
	 hVboorGD4SanFqxbHvkrGBFqjQ6yucuCiy7p463jWDebMLBm4wATn+qi7lIpqaEYxP6Sv
	 mrIaE3Umj6GJnro8LJh4fk1/3ljlMHFXJjB8NRhfHsj0sHIA6ZKqFt5qSc9oFqkzWzPlj
	 4bSrQYZ82tpF6sMV2ou6wE6GMoKfpLVwHMj4EkwHba/nQmzUAmRjRPrj1Hrz69mNRkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HPooSMto;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09471606A322;
	Fri,  4 Dec 2026 14:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09471606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HPooSMto
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 085362020B9;
	Fri, 04 Dec 2026 15:12:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796393545;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OqflMvG4F8Y64XdICJi+z6Gr1iNnwzocuizAfh6qYMA=;
	b=HPooSMto6cddkG4sEmuhA4S4+oW9JQLXW9hRLW9gCfIQ0iT+xmHBDtXXGPoAg/selqSIeh
	rB2LKnVpOZEgEHlxZ20CnAgNN8rug1fy5SpStzJtK0AUm7gQW1EAizkEt9MX7knM0yCWrk
	wvJfUplS0gre/pmrz5KCeSoDdpG5Pv8e20IBjigIayPkb8xbTqeLjiAOxAe0A8Kb7phAkH
	vqt+MyaQXhfekiXCftm82POjkNnDORH8DObDpc1+mSL87Fe2qWHaJR0sDnXz1R4+tOhJHm
	H1XsL0xbtkoZwwppVG5rihqQDfkliZxQOS+H/3iMxJAvsCyx7PTNrJ0mQ0eIhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796393545;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OqflMvG4F8Y64XdICJi+z6Gr1iNnwzocuizAfh6qYMA=;
	b=Bb+UhLLm5abhhLdhRofwi/zDTFLa2e8wFLrRu72NR7Qo3GidBF6s1P6hRN7KFNd5t4fSsO
	rhsJMaiFkauo1DvWeeJJ43/OHa7ta/vxUhYk56ZjiqEjVgbyL9R/mdtc194kv+CJ++s1ne
	y5swsm3L95r9/gHJdlcCSmSdoulPHGTYBp2xy+MHjvNa8Q+Og3FIzYJXEbJenTWQ9dNBEw
	atiXeAn6bdDQRgnpYr4DynN9ehTXp77wbx+uh/PV8QkjmXrgRbEb/pwPn1onY9GmkxLpA0
	MV/NeNVl/kKRJ8xBOGnZ47uQGkkHMy/5nZSGKnxaZ1nEKC0WODmgf0C2VZZFdA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796393545; a=rsa-sha256;
	cv=none;
	b=Qslw/fwleU/UnTai/G+dfVaBoA1L2cZ0RJ55xw9zd7LBmUfyv8NRaMw2w0KLMuTgTtv1VO
	k4/ELS1HN/4C885MtRzcoylY1fjTwr8znqj+PzFiQ8JSQEAf6eZF6WVCKBx0zgff2yuF6q
	IGjtoSQotKL1UBhb+2634oYNoOwY0D/bRmjcNvL+80VbzRRsIQcOMvbM1ezMRSdxPq45P3
	6Hs3nYinfnjtAdrtY9JOGTpGMypkx4LppVN1w4veqZn3/QJkgy19cFzzk/j+hUFPacWubC
	HAGtP5g4OmSDUNbHvgTY4q9+WkdccJg37x6YS2fBabirTX/gyhaSmb+TUU0GFQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
Message-ID: <c73aa4f627bc7c8b6e959c8dc03a592aba4cfa71.camel@pengutronix.de>
Subject: Re: [PATCH v8 2/4] dt-bindings: mtd: Add Cortina CS7542 NAND
 controller
From: Philipp Zabel <p.zabel@pengutronix.de>
To: filipp.dunsky@gmail.com, Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger
	 <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, Rob Herring
	 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	 <conor+dt@kernel.org>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 15:12:24 +0100
In-Reply-To: <20261204-b4-cs7542-nand-v8-2-bb068644f71f@gmail.com>
References: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
	 <20261204-b4-cs7542-nand-v8-2-bb068644f71f@gmail.com>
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

On Fr, 2026-12-04 at 17:03 +0300, Fil Dunsky via B4 Relay wrote:
> From: Fil Dunsky <filipp.dunsky@gmail.com>
>=20
> Describe the flash controller registers, optional banked data aperture,
> AXI bus clock, flash interrupt and shared flash reset. The controller
> supports two chip selects, 8/16-bit devices, Hamming with 256-byte or
> 512-byte steps, and BCH.
>=20
> Inherit the standard NAND chip ECC properties. The example selects the
> 256-byte Hamming layout used on Almond+.
>=20
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> ---
>  .../bindings/mtd/cortina,cs7542-nand.yaml          | 89 ++++++++++++++++=
++++++
>  1 file changed, 89 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.ya=
ml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
> new file mode 100644
> index 000000000..3bc5b1411
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
> @@ -0,0 +1,89 @@
[...]
> +
> +  resets:
> +    maxItems: 1
> +    description: Shared flash controller reset

How is the reset shared?

regards
Philipp
