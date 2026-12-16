Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452310;
	b=Dxf5mVcLvWI6fO/CShjE154GKctSX59azvX5uSt5oOzobohViU86knZeNauikgBQjZNN
	 /jCtNmCpWpew9KksS+butpW3ddb+h2hNk2Y/ZmgSRWt9RbF/SESqCLkj9N3ZwjkJpxpzQ
	 Jk7E6S1iZsY84KbNkp3yP1pwbECQLWZjjcpJirF5LbmjpilC49nYANZotNaWXfiP3e0AJ
	 EF+WXQh/2i4bB6IkKft3odkpj0CAzLtE4G1mnk3TSWd7fmESBvLLIHUwX3OxmtbwoSQZQ
	 jn4pUPb/AaXqLj/qg1tpIs6y63Xew2uIIjW/9SDKjYV50roAARx3+F4eEq+CGf3j8bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452310;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=e8IrpwJuzvBCLQEalzxX9AvU5jI6Iu8UBc+YD0+7Dmc=;
	b=m0uQverAKaKZlnpfJVP/i2Gi3jASjOm1P2YQU4lUHefKML+/336eIIcQoORB1Tx03miz
	 UksBWBsM//oa9Vs6pzDKtK57MfBKutLjWAQ2vlmHyhcAHH4AyFqL3WSv5uqax+HhiUxFP
	 MfCih5cSLZwcnqPQWyQFXre9oucq8IQF2jKX33QQGio3Sc6VocCCl77aB88U9NNhr1rdu
	 1sG5RNG6oce2Vptim86fRPVjSRgk85ZyGKiBAOKCbMoNfaaNT14fZx+WtdNzevJZV3iw1
	 DihIkXFvpc88ZUMeZQ281o+0b2qtZhpLNphSdYUZ+AoekTVlJyV4mXAjDyJrHXH+5ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="N/8yE1tW";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB78E606A337;
	Wed, 16 Dec 2026 20:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB78E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=N/8yE1tW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=e8IrpwJuzvBCLQEalzxX9AvU5jI6Iu8UBc+YD0+7Dmc=; b=N/8yE1tW8zTO/r6sHiCZd2wmCe
	Kgli6uY0qToLRn5y2eNra+ISHQgerD20c67nacSkfcKeE6pw/4gGSKbb0qfzFMbHwBBe/xEb007e1
	TCAfk+4iOjMACe8Txvhdb6otzVLm1/848l80LnpoxJWiApV/70qKXzXQsQEuZWRJH8Fc=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdvRv-005Z6F-0S; Wed, 16 Dec 2026 21:18:07 +0100
Date: Wed, 16 Dec 2026 21:18:06 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Richard Cochran <richardcochran@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Giuseppe Cavallaro <peppe.cavallaro@st.com>,
	Jose Abreu <joabreu@synopsys.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 05/10] net: stmmac: qcom-ethqos: add
 DLL-bypass for PHY-managed RGMII delays
Message-ID: <3f400afe-e157-480c-a08f-e77e979d590a@lunn.ch>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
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
In-Reply-To: <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>

On Mon, Dec 14, 2026 at 08:23:12PM +0530, Mohd Ayaan Anwar wrote:
> When "rgmii-id" is selected the PHY supplies both TX and RX delays, so
> the MAC must not add its own. The driver currently falls through to the
> generic DLL initialisation path which programs it to add a delay.

This is only part of the story.

"rgmii-rx" and "rgmii-tx" mean the PCB provides some of the delays,
and the MAC/PHY combination needs to provide the other deal. "rgmii"
means the PCB provides both delays, and so the MAC/PHY should not
provide any delays.

> +	if (!ethqos->data->phy_managed_delays ||
> +	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID ||

So this is not fully correct. The value of ethqos->phy_mode should not
matter. Just don't do delays at all if phy_managed_delays is true,
pass ethqos->phy_mode as is to the PHY and it should do the correct
thing.

    Andrew

---
pw-bot: cr


