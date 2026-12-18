Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613044;
	b=bO16k/gk5n3Os+ipAhe/2yyr+Qhn8vuwmHRIdZT6mLU8vSfs9XMkgJjYNDV9Rzi7t/9X
	 JInv7D25t8aeLpQGr4ZJ/487mz2HA0UFbUhi5986HW1x0V25yhYqlinxyQkOucBTjrVPa
	 t/QZtOIxAeJkcxrBWLB1B3SrCI2SAXZ7nYOo8Jj674wfl4ICVUMF9tKNVvD4fmfp14IiN
	 DXjYZRbrXkU6kVugIBYM7NpwK3n6K3Cnj+fGRJv2X22S0TKXq96PF8WI4lSCjOzOdJ0aG
	 Z317PGJKsbSjhs/gRRrfPG/F8usbMbgeNwam4SsGnETVmHLrmH7kaGTBzkCDMPF9Tzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613044;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=c1CftNlNuOXfgaehLk+zRrQrMoU63s2XmdS17ZPgMho=;
	b=D+2uDX/qUqzw12WpDnCY1NKDSd4PNicDDqbmMKTfRpFaq3yldQRWtOPRdnikMoOgCzHJ
	 myigU8LyNQMhuloULODO0FCHc3XMHHCXiS+YTRI55VGNlL5G7eheHRVDMTpm4ZflSHxS5
	 8gKKsns8cLkkfByD7sKSMtmencc2A4gIIP1MKGLrjtkd6u3+uLu9doS97wIxn7GGKVmMf
	 fvEsig28DNYiMb6CVmddFcyZGMMoMEgyXJhN+A/hPtcGUDIw031Xr2W57qywyeX0pU6Y4
	 CVadNLmg6kPnzD4/yoXEZqUr060m6Z0Tgg/fiae5alUNM6FQVSXTVV0zMAELtUePONw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=G+phM14P;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1047606A32E;
	Fri, 18 Dec 2026 16:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1047606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=G+phM14P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=c1CftNlNuOXfgaehLk+zRrQrMoU63s2XmdS17ZPgMho=; b=G+phM14PXW3hs4vgQ24evn5ggy
	9J68DpxWRINV06tnaqliuF/Fbf9EnXaU6aqas9yFCSvhX1DGCah6FZqKRfkBkpsUNyDSiDvTUO4Hn
	6eYqmRToWfEBx9sLttC0qLWQ5UR2OSxujBqnH/JxVHBa/AQASQGMva5ZrXkpd7aksx7k=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xebGa-005vuu-2K; Fri, 18 Dec 2026 17:57:12 +0100
Date: Fri, 18 Dec 2026 17:57:12 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Rustam Adilov <adilov@disroot.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Luiz Angelo Daros de Luca <luizluca@gmail.com>,
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Taiga Ogawa <zectaiga@gmail.com>
Subject: Re: [RFC PATCH v2 net-next 1/6] net: dsa: tag_rtl8_4: add support
 for RTL9607C tag variant
Message-ID: <6846f55f-ead8-46e4-99cf-d929558dbcee@lunn.ch>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-2-adilov@disroot.org>
 <7482ab00-16ac-4335-990a-812f0c4cedb9@lunn.ch>
 <18f875f55868396d0849392ec30c5b47@disroot.org>
 <775b5c14-f21b-4cd2-ab52-17bad95bb8b7@lunn.ch>
 <b1a1a009f688121ac4580c3a174bf3fd@disroot.org>
 <dda39caf-e26e-429b-b682-95c7c4bb5f5d@lunn.ch>
 <aa325943985e5969fb1654086e7b87e1@disroot.org>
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
In-Reply-To: <aa325943985e5969fb1654086e7b87e1@disroot.org>

> I do know the basic gist is that i make a config and then run make to
> compile it. But obviously the config is a challenging part. I was looking
> through docs [1] [2] for more in depth but they are for compiling kernel
> for my host machine... There is make defconfig but not for realtek machine.
> And i can't seem to enable a specific config option like MACH_REALTEK_RTL
> because any attempt at make menuconfig overrides with my host's x86_64
> config file.

To cross compile the kernel, you need to set two variables. This is a
MIPS machine?

export ARCH=mips
export CROSS_COMPILE=mips-linux-gnu-

and you need to install the mips compiler:

sudo apt install gcc-mips-linux-gnu

for a Debian system.

If you can find the openwrt configuration file, you can call it
.config in the kernel sources and them do

make oldconfig
make -j <CPU cores>

and it will cross build the kernel using that configuration.

    Andrew
