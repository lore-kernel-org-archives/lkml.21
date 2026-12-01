Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088674;
	b=vX9DL8h4m+ryFygbkE5YLZIhu4aEKuAQi/7LCSXKsdbAmKNhK2hlX26IYMn5ur8ARBHR
	 +WjretBQq+YtMqmuEEY4DtBsgHULO4rhUDdN+OKLlmEVMcsm/UD9PgX9X3wgSuve/VwH/
	 z47WaIRrxKF/hBvLlRqR6p0yIlxmNXlzgOqveiO0YOmTMOrnBmCs0frF+o2ExQF97z3Gs
	 5QaCKPGEW8O+pLWTX4g+qbhhENOFCn5s0ABi0FBmy4RiXqWJEherEu7Svq0Cz+ICmpWSM
	 Csk1WEgDVVYpWldXIegnv0iyrXaCqi+2UDumLVdGSqOWjHTrB5H+pjctqU3+Apypucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088674;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Qy+aeIUCI0vPhlJGUHV0Us4EgxL6CbURoIKOEbFdro0=;
	b=YvRjV7o88bsCBfQYfQafWvXwmGcFDuYNqlU+c2FhWcO8T/YAuVwyjmuLEvtpqyCsSuwd
	 s6neqcpVgb9rPxU9UtDMIqakztgQqZl/mFT0NsCMyw6KrZc63taczcekM2FwslET7oKS0
	 OwjR7Ivh2fAU8OL2cs7o1V6rCwxNmZNQm9RW+m0fUrYxTYBq4w740ZOcERSUevd8+T9YC
	 k05ANvqsKCYn5z/AIskq5mkZqPG6UG9rFmMvk7LwQsdnzc/2cL/vQm2o+u8hGQDmcRtwA
	 u2W7O/nyhztbU7TLI2gDLSZ0S0yuRqd8UJ9d0w/6W30zFbnzNV4qpxwTxvQ1vpCOZ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=vqa8KEHu;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04588606A31A;
	Tue,  1 Dec 2026 01:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04588606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=vqa8KEHu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=Qy+aeIUCI0vPhlJGUHV0Us4EgxL6CbURoIKOEbFdro0=; b=vqa8KEHu1SInrrAFVHThLvhMAG
	j5kRCLZdT4qEA/AAD8aFoGi+NEigZ0gUcNvUrj5fA9o+fm6IbmsMFA3Gqi2JSTs7Rq8UDs5D5VDIA
	4P2hqiCpzGxLKhuOi42I5mImYWTjwQ1sYQChwMRDjxEaBEND2zTNnT8M7tt4yJ/BSd8k=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xYChp-002U2c-Rb; Tue, 01 Dec 2026 02:30:53 +0100
Date: Tue, 1 Dec 2026 02:30:53 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Alexey Charkov <alchark@flipper.net>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ryan Leung <untilscour@protonmail.com>,
	Ricardo Pardini <ricardo@pardini.net>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/5] net: of_net: Derive MAC addresses from a unique
 device ID
Message-ID: <0a48577d-32e1-4f59-8b3d-4274174bfaf1@lunn.ch>
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
 <20261125-rk3576-otp-cpuid-mac-v5-3-b3125c9a5fc8@flipper.net>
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
In-Reply-To: <20261125-rk3576-otp-cpuid-mac-v5-3-b3125c9a5fc8@flipper.net>

> @@ -142,7 +239,11 @@ int of_get_mac_address(struct device_node *np, u8 *addr)
>  	if (!ret)
>  		return 0;
>  
> -	return of_get_mac_address_nvmem(np, addr);
> +	ret = of_get_mac_address_nvmem(np, addr);
> +	if (!ret || ret == -EPROBE_DEFER)
> +		return ret;

You need to be careful here. There might be devices which currently
work because they return EPROBE_DEFER here and try again later.

Also, none of the other sources of the MAC address in this function
special case it.


    Andrew

---
pw-bot: cr
