Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123364;
	b=BkiTYtRCOPqhmhWMnDauXCadqQDJTo5vGfP4r/EfHoX343KhRS3A12vBEv++MEhHLYsn
	 bYwi/gEJynNzBl9DJbRNfm3s5Txul4fIXARfnxE/ygY/+7+z7B2seNS1qETpcBmngTpCG
	 +kuaMLSr9a4qxXSfWIv6YKJhkrgI4jrO/G8M451RIZRxpGW+PVqHjLgTJleD7MEQvtcl3
	 QLslWFzat50ao1cYkjpR01o5/BH4v870A92hunK+XMFFU1wD0Xwh34/whkJLXUwa4fRau
	 0yzhTOOYOHvd7XT+7rpVMwPNuGe6ppD4Ng6x43OD0XV4dBCxIA0mdhaav7XzyJqAEGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123364;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=fvNChe0O9dnhxErJpCZs6HdRDrPjOfNrrHrMJsDC3Iw=;
	b=dbnAeM28CUanKm29xW0cJGseVvDRfKyO2V7LMTTaOsZahE8gNP/5DlCiHXXSwPmCv1tI
	 83KYI4D1tuRFTWAfUZKBgZw+HTpWbCB1b3KqsvebrzLQHFqFS8xD9VX/DEgXz6xhW/8Sw
	 ZPidBDfv/dU5zg+85Qkvqo7n4im9CsS7Gq9W1vtqiyTA+6Hqb/rADEmP8ATWMPTUBNpld
	 LYce31DXojaRyxXM0fh9JB6QY+vXqXcW3Z9Xi2ctQaIqJ2riprU7VCuXHFoZGEJ7OfMFW
	 W2lT/y0/MfbXNZk2o424LEjZtgZELBUnVADYdOZghi3icA9l5Q+2PuHL0yh1sX+f4ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=Rfuus9W0;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827DE606A320;
	Tue,  1 Dec 2026 11:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827DE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=Rfuus9W0
Received: from francesco-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch [83.173.201.248])
	by mail11.truemail.it (Postfix) with ESMTPA id 1148C1FB26;
	Tue,  1 Dec 2026 12:09:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796123353;
	bh=fvNChe0O9dnhxErJpCZs6HdRDrPjOfNrrHrMJsDC3Iw=; h=From:To:Subject;
	b=Rfuus9W0ATXgdFgf0nAgmSFneNunCYMEb0Gj2izwWlOpFl923UTuBcVD8eOMpjkrR
	 YIaikxQSxQQgUXp/v6iybjnkzrGp9LqlYwTl1JlTFEWYwQgFqFoviJXh9c2qk8IerI
	 5RY0ahw8I6jr6UKLFbWV1dBrGPt18DF0Ios8Cl1X0li41tn17bXKNFC51WdXjWesHx
	 O8NDpOxepoRb3N5VCYfzTrn/jPott5KLUcr/19TCXPJm2XmPmjk90KLAJvkbRIP+38
	 thiYsuHgTcJSERg0r3zF5YN4lI+lWiEVXFHtUqE2yb89qjRbSTDCTyiY2MUDi74GAW
	 0F/VbnhM0n56A==
Date: Tue, 1 Dec 2026 12:09:09 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Leonardo Costa <leoreis.costa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Roger Quadros <rogerq@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	Chintan Vankar <c-vankar@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Nora Schiffer <nora.schiffer@ew.tq-group.com>,
	Matheus Barbosa <matheus.barbosa@toradex.com>,
	linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, Leonardo Costa <leonardo.costa@toradex.com>
Subject: Re: [PATCH net-next 0/5] net: ethernet: ti: am65-cpsw: Add
 10GBASE-R/XFI support for J784S4
Message-ID: <20261201110909.GA305412@francesco-nb>
References: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>

On Mon, Nov 30, 2026 at 08:02:42AM -0300, Leonardo Costa wrote:
> This patch series adds support for the 10GBASE-R network protocol over
> XFI for the TI J784S4 SoC family. The J784S4 has a CPSW9G with support
> for USXGMII/XFI on ports 1 and 2.
> 
> The patches introduce the following changes:
> 
>  - Patch 1: Make phy-gmii-sel accept 10GBASE-R using the shared
>    USXGMII/XFI encoding, and enable it for J784S4.
> 
>  - Patch 2: Advertise asymmetric pause support for the CPSW MAC, this
>    applies to all CPSW instances, and allows phylink to bring up a link
>    when the PHY is connected to a lower-speed link partner.
> 
>  - Patches 3–4: Add support for 10GBASE-R on the CPSW driver and add a
>    PCS for 10GBASE-R ports, so that phylink can bring up a link when
>    running in in-band mode. The USXGMII portion of the code is left
>    unchanged.
> 
>  - Patch 5: Enable 10GBASE-R for the J784S4.
> 
> Patch 1 touches the TI gmii-sel PHY driver, while the rest of the series
> is for netdev. Vinod, if you ack the first patch, could it go through
> the net-next tree to simplify the merge process?
> 
> This series was tested on a Toradex Aquila AM69 mated with the Lotus
> Carrier Board. The Lotus Carrier Board has an SFP+ cage that connects to
> the J784S4 CPSW port 2, on SERDES2 lane 3. An SFP-10G-T copper module
> (AQR113C PHY) was plugged into the cage, and connected to a 10Gbit/s link
> partner.
> 
> The Device Tree for the Lotus Carrier Board with the Aquila AM69 will
> follow in a later patch series to the TI tree.
> 
> Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>

For the whole series

Reviewed-by: Francesco Dolcini <francesco.dolcini@toradex.com>

