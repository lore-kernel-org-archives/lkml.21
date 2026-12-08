Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796719194;
	b=BzEDVwB5dwf+NwmStswaB9ATR8MOUyoaxiA62OXmj24xlaKcofRUuSD+o77F6mYRby38
	 F/Di3XcVxeK6jHnItBSY5FltwHhrpJejM3Y7o+PZSslJC41FWgGNpqj9sMQ94oD+mvlOj
	 hUr9cgdjXEWS4uXeyYtzBlnKiVvSw8zFo3/Bt83SfiLiBlcE+MOWJjgUznW9qwDhTQCU2
	 rkMGIwhML8n8m7wBJ7wM4pm5cBVEhfOI7qxWT3dxqjdGwXX1AqkMxSrK/qoOmaBKktLgd
	 x3rngzzvzpx5IY3CV+BfmekRabIxy+RUycHtuHIdEbpQpH+Y/wWzRYPOIJzXEGDSphA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719194;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=P/SRnDImaktSxyFvSiWyKCl2jCD+iJWHEjJdsn0JdQ0=;
	b=suY8abUlsQzH2C38nuUm6F1kzFizveVW6X2T5XdGlFPRwlHh4E735t/ACm29h+xnz/mZ
	 34EzS5LG9gSCcIcdPFiR7NH3l+yft3Ksp4/+K7h2Z3R5KFvNRFol+toBhurCcvFcFanoy
	 yAv/aspRaDyapV5hyzBK7wEj+K+w2M0XXhL9kcQVkSlu8PGfXA50XBisUn5UB7xgiduK4
	 s0GUNIu9oVfm1iUDt1BV3OT5MKM17AtHB0w4PqQwu2+h8S4K41hCHqF9nwBg98Dv6/yRg
	 0OzCxpB27bzvo8QcWzZPN9MYxiOMjKPDINM3AQS01S2d6RheoOYQeaLNle7LDRRn0OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PPy1UVT4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A574606A689;
	Tue,  8 Dec 2026 08:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A574606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PPy1UVT4
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E4B36205C5E;
	Tue, 08 Dec 2026 09:39:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796719191;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=P/SRnDImaktSxyFvSiWyKCl2jCD+iJWHEjJdsn0JdQ0=;
	b=PPy1UVT4kCGDioto/yKsldFFZJYWYPIoq7KMaqNKTlBjm/GVWUwY9aKlgxeNufluc06oMM
	AhERTJ3km0ugM9LqR5jYzykV3WkVFUdogscWM6G9eanpD2TP5RywGOdHDh1sR8HKhWDIV9
	kZnrGAYPsRwfKu4I4t41Z9K1d2TrPhiXfEnaW8f/K4qGcVx+JWmdcH0LZORgE2avop3uOZ
	+Efs28jWRVtcUXfrVwDZXOhkRST3GWCj1vUVs13TuK8sm16shMqqZEqr+vWqBcic4kTcXt
	7Sw0fL7F05VcaSoDlM8E0Zfkb30NceTbx1sANgOcnxc5gEn4CdUVMaQUcw4XQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796719191;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=P/SRnDImaktSxyFvSiWyKCl2jCD+iJWHEjJdsn0JdQ0=;
	b=JbwQaMtTuu+rTuVXCp7kNrkE9VA2+HsRG6fgwI3lusUv+q7keeiNRuzMxvc+/7QgSqNtdr
	vhggivkVFrisP8lE/Ma+oFxEatbO5U/poPhZPLe6u0sCjUizBn+bny8zAx8Y2rPNZJuVA/
	A4a9Pxrvcd14MTnXGctyefJ7xRWsXuC1XnpBTswKPPCaPV5hhunfn0GLemaeCxeTcWkyLG
	Onn8nIbtoId8arF82HXoCvK07hUPimMkKt8HCbEcju6qwfJpRGQcVvy8BkPZ/BPFUkRtr0
	va/jqv5/OSt4Bx0v9p+KRdTsKj957voVoJvEpU2gSV8++cMHhj0vKhRtNO8rCg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796719191; a=rsa-sha256;
	cv=none;
	b=UT3Pm8MKe4K4bd9FyKY0oJQ7w1T2SwVRflCKulzSUk3MzNmuEsiKI41Ark6abcDnHJClcw
	Vkcr6VdkC+pt9qrmxaTD2uy+X61JJ6mw/ZH38aT8lrZ4hlW37XftWZfRYLKAkr8yFbsnwh
	zI79vytvlITxYE4AtpTt2UOBUeom2yybg52hK0xXVcCZKNXjU82ZgkxHjDypPGMv6aBMON
	7Yxyu+nd2dasYtOvg9o8Jisyj6neY1iJcJiomAJUNgVfKFHnZeiTembQLwwny73osirHTO
	ZXdHQl9KzfXJKWL+JRbpaGA1flgAEiC0NPwPy2YlnzbwPQ2V6mPT1COjcaQ3cg==
Message-ID: <e54ccb54-214b-4f1e-936a-e892a21173d1@pengutronix.de>
Date: Tue, 8 Dec 2026 09:39:50 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] ARM/arm64: dts: imx: Fix stale board level PCIe Root
 Port nodes
To: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 sherry.sun@nxp.com
References: <20261021-imx-pcie-rp-stale-nodes-v1-0-db6590e972b6@nxp.com>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <20261021-imx-pcie-rp-stale-nodes-v1-0-db6590e972b6@nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello Sherry,

On 10/21/26 11:04 AM, Sherry Sun (OSS) wrote:
> Commits 9dc39532172c ("ARM: dts: imx6qdl: Add Root Port node and PERST
> property"), 37f53f50b36f ("arm64: dts: imx8mm: Add Root Port node and
> PERST property") and 396fbe9a028d ("arm64: dts: imx8mp: Add Root Port
> node and PERST property") added a Root Port node pcie@0 to the SoC
> level host bridge. However, several boards already described the Root
> Port in their board DT under a different node name:
>   ZII RDU2 (imx6q/imx6qp):               host@0
>   GE B450v3/B650v3/B850v3 (imx6q):       root@0,0 (label pci_root)
>   Gateworks Venice (imx8mm/imx8mp):      pcie@0,0
>   SolidRun HummingBoard Pulse (imx8mp):  root@0,0

[snip]


Thanks for fixing!

> Note that the ZII RDU2 i210 node has no alias in the kernel DT, so
> the barebox fixup on that board is the most likely to rely on a full
> path.
>
> Ahmad, could you please confirm how barebox finds the i210 node on
> ZII RDU2 to fix up the MAC address? If it uses a hard-coded path,
> barebox needs to be updated to the new path above.

barebox looks up the node to fix up in the kernel device tree by
"reproducible" name, which is a name that factors in the reg addresses
of the node and its parents, but not the node name.

Of course when there are duplicate nodes it won't work as intended, but
once your fix is merged (I see Frank picked it already, thanks!) and
synchronized to barebox, it should just resume working with no further
change necessary.

Given that v7.3 is likely to stay with us for a while, I think these
patches should be backported to stable when they are mainline.

Cheers,
Ahmad

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |

