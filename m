Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247545;
	b=1nt1o83evQmxqc8Q8RePTwYm9mRiw4Y1k+9nud37Jkc8DOOVXCCxnY1rm4yHGAAlepBJ
	 WRakGgjKfmj4qSSM8icTS6/XDoOIobO/Eg82aj2Tt7hhdRs1b7HNoP4ZswktFOAOpi6iQ
	 w7ouNf1Saz0dcvGO04JK9Y8sfi8Lmdocz41gVaenO08NeGB9AQx/hQ+SwAfQ7erZbyD/F
	 tkTyJQex2d+78jm1Z2QNE09n/SerdIYLrhLHwqi7b2zNxHQ8X9g+ZtzXNwnElTTNE33sR
	 uQ7UCv9Dk+FdFSnzyXC4DgaijHnpUWYwiY24Q4gHIdjH6l298MgclD/+GgW4Yn095hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247545;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zHMCPS7/c2r49YTyU5lqWNX8pJHkWUnL52Osorcc3oY=;
	b=cz6538McQZQk79Q/VURzjQrSTdQswOXaMiCWiR7vQRnWowJ5yKUZKOkh42Vnmxyi20on
	 CoMvhFg/HWR2oiNZ90SI/+t0AU81ACb0gTHkyq3oOiI1Q+KJ96UMP8MaHbyhv2RCFlUDn
	 ObXlYXys4YtlTFDigYeeD7r5qLq5fVkRfuDtNvkOkXhxc0MuiTiIULbfwhquwDd9Dhh7s
	 RDGZzAwZXyq2Anz36ckBxN4blSGo7fQ0+aGZ4d30JxAPNAhymtkWmdrLcssRuG3vkeKt/
	 GFNMEQ0K1XAj0ixoXG9y8wG+QmVLnzLF6EUOdtR5ZJKNXKq1ZFIuIHlJo08++wjKgeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=OJoOGjYU;
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9C6606A6A9
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD9C6606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=OJoOGjYU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797247542; x=1797506742;
	bh=zHMCPS7/c2r49YTyU5lqWNX8pJHkWUnL52Osorcc3oY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=OJoOGjYUcgYhWeLOhGcDIkeE7pcuBHgsI6DV4hZkCYctGoSWOfvB+Ch7kPH11XFaH
	 QFrCQ6D8Ff0nuAPNA9jY0tpwgaKT3G8TDKYHUWmGN/P1Q1XUDjAMiOU0zlOanJPSKM
	 W/kPG6RKmQgHKulRCAX9sekjEzstGgaLEQDu3uNMuFS03zuStKcqd4swt5tKTyk5xy
	 EcVzTFecRYQepBUNQ7S/k81qgAKKBoQ53lWK+YWKj6CwnZrnAdyw+4Y+GY6E+vER8C
	 I4o3AxbbMmY82n3MIzCfYtSoNLw/kuR6NaX2TV0ClyG/fLU99wENxGy5BEgiEivOS0
	 fXdjqYF8fbrBg==
Date: Mon, 14 Dec 2026 11:25:37 +0000
To: bengris32@protonmail.ch
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <mbrugger@suse.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org
Subject: Re: [PATCH 4/5] pmdomain: mediatek: Add support for MT6797
Message-ID: <WgtFZzztuTet4alqG0J9cFg3JfE52viFGxyfQ6Aj9cvJcOM8Mo5KLmFU4QVTbYEN2IrK7NTgwgN5NaksJ9_GITK-Miu2p06eAqEujyZhdZQ=@protonmail.com>
In-Reply-To: <20261213-mt6797-power-domains-v1-4-2bb5854f6ed2@protonmail.ch>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch> <20261213-mt6797-power-domains-v1-4-2bb5854f6ed2@protonmail.ch>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: f2a367b10923eba10e0d7aabc898fa31aaf290ee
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

On Sunday, December 13th, 2026 at 5:26 PM, Ben Grisdale via B4 Relay <devnu=
ll+bengris32.protonmail.ch@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
>=20
> Define the MT6797 power domains for the mtk-pm-domains driver.
>=20
> Compared to the legacy mtk-scpsys driver, this also adds the MFG and
> MFG_COREx domains. The MFG_COREx domains have their SRAM power-down
> bits in their own control registers, while their ACK bits, along with
> the SRAM power-down and ACK bits for the main MFG domain, reside in a
> shared MFG_SRAM_CON register.
>=20
> The MFG domains are kept off by default because MFG and MFG_ASYNC
> require the VGPU and GPU SRAM supplies, which are not yet supported
> in the tree. Later patches will add MTK_SCPD_DOMAIN_SUPPLY to these
> domains together with their regulators, but for now they are left
> without it so that the driver can still probe on existing boards.
>=20
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---

Tested-by: Roman Vivchar <rva333@protonmail.com> # Xiaomi Redmi Note 4 (MTK=
)

Best regards,
Roman
