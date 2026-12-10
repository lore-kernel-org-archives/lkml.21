Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867142;
	b=0ArT60ZMe4DDNX2NVEuc8BytQZ5OaIIvM/KhN2rj2ooKGHPW1jXC9z8Fx8UJm3JtxUSo
	 ywaKKaXmWNlC5RcovH3f9kWHSBFmpkSRSbLm0S/m7fFDjpl9+pCNphsAv4Td6cyAQxGXC
	 oTcdyGLKobvJPyjdtLaIt0lNCo6vyOB6l6gUxG4yDOuI0ELD5JmjwTm8tZCDZ3a2zxwDO
	 JEkNQ7Dmmj3cPMbug6nERV3l1zeXbAzUJmQ+iQry8CSn0Xjp23Qm5G0xZ9hZNYbzBUz1d
	 6124HCq2KdveOiMBgYh5PY2EzltO1impwVF5xboKntAgDqs87ESrv8mzI+LRDFlfblg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867142;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=acvPXPpIIrFe/Gzpdn6SePxnPzM/HCDpgCGOVi67g3E=;
	b=jFpn+CHeSm2ct6P0USIby2Db5Xj/j3EzhJTTiODUKcS8Sav59Wn7fEsoVdDe/Evmk1NB
	 UBrOJgIF7V1ixkCE7KdgAZa/lTnAZHbEOQsCjGaDZUKQ69y/lV7tKfAOAp+dp1WAS1bwC
	 1s1qYLL6T0nLGGBnyAkYsSuWzicE7hfED2zYHlpFlX8T3d60+q4UDeO8WAv0wfuN8DIXM
	 sWAFcpDd8BsHulkQJnDOQ0sxGCA8z0bYdpAMOkyCg3JlPa/8Yh2sW9+YSBcu4FWtOAM2U
	 I+t3xi4ZlYjxWXtOsfePcDu2p6UhENzXF+bjO/uk9PP6+Tl8VvBq5TH2v2KB6cGTLNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Ic9XTZrc;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F8A606A334;
	Thu, 10 Dec 2026 01:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F8A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Ic9XTZrc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796867139;
	bh=acvPXPpIIrFe/Gzpdn6SePxnPzM/HCDpgCGOVi67g3E=;
	h=Subject:From:To:Date:In-Reply-To:References;
	b=Ic9XTZrcHHx4HBSks2gCb6TCqafDKJwCogGT0IB8Dhd7ip97abHHvKQ2ONUEsvu5b
	 hGCqfnl6zZxhRigfiY4olqVHRZ1Xhg0IXh5mjCDoUPnGfUW+iRkSfv0GVcFoXWhl4H
	 BmIdQOcnRO1HHGB87B2JLTHVUJjWXQJncuKPkNJU5573fs6sng4i34Fr+HDaa1YotZ
	 5BByt1rHsFS4Xs/miNnBZJS6yR26rpaWNNg1pJy87WoKWZu/D3jXVh9IBqVDZjarKK
	 VWOVlT3qTcaCyatSKc5Gh9jYjIrtwJLhA6ZN51apfaDd6Yo+D9NK3dMrlRPrsA0zK2
	 n7KjPMBS+WXuA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id D433B6017F;
	Thu, 10 Dec 2026 09:45:37 +0800 (AWST)
Message-ID: <fa1283caf07353f82d814ed8589f5fb01fa09a94.camel@codeconstruct.com.au>
Subject: Re: [PATCH v3 0/5] ARM: dts: aspeed: santabarbara: Add system
 monitoring GPIOs
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Fred Chen <fredchen.openbmc@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 12:15:37 +1030
In-Reply-To: <20260807083415.672008-1-fredchen.openbmc@gmail.com>
References: <20260807083415.672008-1-fredchen.openbmc@gmail.com>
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

On Fri, 2026-08-07 at 16:34 +0800, Fred Chen wrote:
> Update Santabarbara Device Tree to include several GPIO expanders for
> NIC, Switch, and system monitoring.
>=20
> v2 -> v3:
> - Reword the system monitoring GPIOs commit message
> - Disable power monitor nodes for ICs that now have multiple vendor sourc=
es
> - Add GPIO line names for the JTAG CPU debug interface
> - Add SGPIO line names for MCIO thermal trip monitoring and UFM read-comp=
lete
> - Add a leak-cable-presence IO expander on the module boards
> - Link to v2: https://lore.kernel.org/all/20260421130344.2751662-1-fredch=
en.openbmc@gmail.com/
>=20
>=20
> v1 -> v2:
> - Add system power fault alert and E1S GPIO expander interrupt
> - Add switch board SKU IDs and power good monitoring
> - Add NIC1-4 power good monitoring, reset control, and fault detection
> - Update the commit message
> - Link to v1: https://lore.kernel.org/all/20260129073749.3155383-1-fredch=
en.openbmc@gmail.com/
>=20
> Fred Chen (5):
> =C2=A0 ARM: dts: aspeed: santabarbara: Add system monitoring GPIOs
> =C2=A0 ARM: dts: aspeed: santabarbara: Disable power monitor nodes
> =C2=A0 ARM: dts: aspeed: santabarbara: Add JTAG GPIO line names
> =C2=A0 ARM: dts: aspeed: santabarbara: Add SGPIO line names
> =C2=A0 ARM: dts: aspeed: santabarbara: Add leak cable present IO expander

Reading through the commit messages there are multiple mentions of
design changes. Can you please split support to provide a devicetree
for each specific design revision? This helps us be crisp about what's
supported where, and where we care about backwards compatibility.

I've asked the same of Colin Huang for the AMD Anacapa platform. Please
look through the discussions on the list.

Andrew
