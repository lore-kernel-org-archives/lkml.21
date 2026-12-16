Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452739;
	b=rgzbYYFiGncAHjXiOPvaJlaDoEEQMIKXcbc9abmfGIz6ZvkcLPVmxYV4tRsrWXuUWsJN
	 NzoH9po+t8Vw3oa/ZrvgJ9skWdiHM7wLK/JudyFfWOE52dEs+LLJCmSleHO/wbh0Irm1f
	 V1L48sz+lnbANMwDO2zuAPZCfzNwSblD8ouLZ294dxkZlvnOgPC0/J9rMAWHTqFCDaMeS
	 an5jHQEVbVkTIYQWqeA8bZPYMimGBnv3CF1u0yW5xUoFYZWNGEudhpBiLLw3SFbWbbD0C
	 3obqQKJ5ptubt6XKL9fIKWwGDTFUy5+krABm2Ro4NEVLS73mxoczkqrN7Ej7UA70H+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452739;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=LkJO/UFX4yETD9+WAZqNZj2xwrGq2mEa4WATZOohReo=;
	b=O4+LUu3vWBdGeosAWanbkOQ/pDpeRKx0vFengl1rELL1dTxXhZYKRespfv8kaNGzFqpn
	 AsHhJT5H/ijC3yjFp+CCzkTcCd+ncKN0GkXK2gJZudkgBAyoRzbpZI4neko023X0am3km
	 lsMai2lULwscuI16lE8c93RYCEQWNGSmCR99PGHkWYOMJNdh+m3HsBlhVKtaMJN4ZjIAR
	 0dgjTyoAHXrvGT0WyAMGAMEnaiwea8+NTLM+dBLenCLYbM3wDfBLgzzV5iZvhyFk5r3F1
	 B+xpxwHv6kzoDUS+xIqsrjHj3Kzf5B8bOa1a7fwZfrfdVvBKrg+ZZ06ud+Fh294njXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=MBCQYhfX;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3DC606A33B;
	Wed, 16 Dec 2026 20:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D3DC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=MBCQYhfX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=LkJO/UFX4yETD9+WAZqNZj2xwrGq2mEa4WATZOohReo=; b=MBCQYhfXPT4wOavC1JygyZfJVL
	3WAHGvd/hxcP+NeDHs6R8kjQYYfu/WFlC554RteLIXcJSev2NUFFZKyHMAl+3ezSH3YbTg8LOsNoM
	iu13mV5b5Dg+m55aHKMkeRUU6S8UECh7sFsuxApktlcyNm1eV9JN92GFNTghTUxhE5Ow=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdvZ3-005ZDe-Uh; Wed, 16 Dec 2026 21:25:29 +0100
Date: Wed, 16 Dec 2026 21:25:29 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Luo Jie <jie.luo@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	lei.wei@oss.qualcomm.com, quic_kkumarcs@quicinc.com,
	quic_linchen@quicinc.com
Subject: Re: [PATCH net-next v2 2/2] net: mdio: Add AHB MDIO driver for
 IPQ5210 SoC
Message-ID: <73ba8762-f9b2-4289-b598-bdd8b58bc21e@lunn.ch>
References: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
 <20261215-qcom_ipq5210_ahb_mdio-v2-2-3f94c718e1d1@oss.qualcomm.com>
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
In-Reply-To: <20261215-qcom_ipq5210_ahb_mdio-v2-2-3f94c718e1d1@oss.qualcomm.com>

> +static int ipq5210_ahb_mdio_probe(struct platform_device *pdev)
> +{
> +	bus->name = "ipq5210_ahb_mdio";
> +	bus->read_c45 = ipq5210_ahb_mdio_read_c45;
> +	bus->write_c45 = ipq5210_ahb_mdio_write_c45;
> +	bus->parent = dev;
> +	snprintf(bus->id, MII_BUS_ID_SIZE, "%s", dev_name(dev));

You can set phy_mask here to limit which addresses will get scanned
for devices.

Otherwise this looks good.

	  Andrew
