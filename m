Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699688;
	b=aL93m5CDdFNfsL/NxYpaIQgHV3ooBBwGfwdBwxoqSC093iEZkJCkknS4U8FjwkmBxUe4
	 IuPb/wyCKeYPzo9vdRfiwbh3GE9n56EFwjqHoXbJ6sQCbT4tATIIMNmpPyBEgt56gt8c4
	 goFhSx2/h7O7tAVZ5UhNPGuDERtwbFGdWf/pKBUux6jFr9RYTQMiUTSVPqO2TCJyJOnrI
	 KBXA5LFn76WKCrZIw6TatYQOg66B2AjRokdc0VuYQ7m9ZyFDQQd0K3LaYiyVzqS4FjWt9
	 aJX0H3ReoZTdhvJduuaixlxYj3OFt8x0WmilKLdTV68X/3mFkioOg3YQMh8GhtyDfjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699688;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=wq5VPBP+dQbRDY4O+SxQzi3VcHfsWOBy2CCvTEdNczk=;
	b=dpZDyv+4TAEDotdIy8yfyYZDqRVm4p07hJi+7RsA8aaGfLQnM2RLaJxGAsbJUWEuyShk
	 lMn8ky3tJjn9ddYQxtpgtr4QpI3BM0EJt6ccmHrwe34CGk6RLpatvRioGkbQygOpXtzRp
	 70ayxFBxXdtUwHyCtN+uTuJlRDARL5tCBwE5S8wflDReuamaX4WvsQsPmEsn6ueDQLW7P
	 +bb/k2hac9tn38j+kcdg/XTg/9tQczTiHXSB9VZ+Nyo1XoemOz+ezWZLm/O7hsX/Sm6YL
	 afLfMSWrtveLIvBy/OZPNI4PXrVwuLNIFGZZe05iP2IO6o+A5DlUEYr8pnx+C4tJOug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=L+UvKJrf;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28D2606A32F;
	Sat, 19 Dec 2026 17:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28D2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=L+UvKJrf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=wq5VPBP+dQbRDY4O+SxQzi3VcHfsWOBy2CCvTEdNczk=; b=L+UvKJrf+kbyoImEGCCEfLqciH
	oCqRI20H4IYf4SbaXxvjg5VeE1Xfclz9DFYxhYRTmvMhcEvxRamQzrsaurNb6GBdGieZPtVr62AzC
	trIVeqecrKuwCAH1eNs9590KgXRPKFyfZu5VRry/PBF3oY3COZh5o2TsiDiS6LltcfBg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xexo0-0066Jz-N4; Sat, 19 Dec 2026 18:01:12 +0100
Date: Sat, 19 Dec 2026 18:01:12 +0100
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
Message-ID: <bbe31b13-5410-42ba-872d-2850e2c5a3c3@lunn.ch>
References: <dcd788cbf24ec11bedb4a6b2791504ab@disroot.org>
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
In-Reply-To: <dcd788cbf24ec11bedb4a6b2791504ab@disroot.org>

> I did a test run by compiling kernel for econet using its defconfig
> and the fedora's mips compiler works as well. And then i found that
> to compile uImage, i had to append uImage.lzma when running make.
> And that is what the uboot should run from tftp to boot the kernel
> per my understanding.

Yes, them Makefile has a few options for converting the kernel binary
to different formats. Use whatever works for you.

> But that shouldn't be a problem compared to a proper config file...
> 
> [1] https://github.com/openwrt/openwrt/blob/main/target/linux/realtek/rtl960x/config-6.18

I don't know how OpenWRT organises its .config files. I've seen
hierarchical systems used, where there is a base .config which all
targets share, and then there might be a mips one, and than a target
specific one. You need to combine them.

If you have an OpenWRT build, and can stop it doing a clean after
building the kernel, you can use the .config from that. When you run
make oldconfig with a kernel configuration for an older kernel it will
ask you about all the new options. You can generally just say No.

    Andrew
