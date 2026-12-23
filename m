Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064934;
	b=eeRvzrsCWHuFhSlOM6bi2Cf4xd5YcANqskEr376HVaxPEIm/CXt7Qto47rAc87GFRwY8
	 re/HZsC+WPj3ndtdy43SGFH59CLzyFRGbEOt3PxEgTS9LYsDvMWtvp7zR1f9moY8jZFvS
	 MZn3DBrQUw7kkfrAXqd2Ry/zSxDZD1nEaudFCeaKNBxN7DWqgIzT9tfzpu7TIC+WKARwa
	 0X09ntK/P9GKgBqqPkGuE6+kKpVVynwMtpgJR+/7SskqS4LjdYZKdTWC/IRABx43g22+t
	 7S8RUNQmoxwpAtDwKi0zT4a1lQgHeDPnJSC8ELR6D0f4KkDnDX6qXXJXyqrr/DJTLhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064934;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=2+SzcFYzNtLwc2g6RBec5bzXBChrF4Yf7hxfHPqR7Hs=;
	b=1y/tBpvEhFckifIlqCOfW8osPicJWODabxrKkTvRDb0NNaDp0KfdJ1ROb+EcOyTXt2js
	 7Hn8QcKPB9R/fAI7S9DU/xZeKMDHU0CW5+9dFt4Lp5ikUPVmDCxw1Ey3HbZRn7wMzcnaG
	 JvGAp8wtODF+uMGeYh8LlG0jZREY97TFAWVxglBkz28FwAtATfwOXf93NV7+GAg9hUzxJ
	 +4rgc0R4NzQOmAgCXb7GpOkzUiSkzhvk03Ze9KF3eEur1d9pczrd7yqFYLkdEgxfCDZ/Q
	 xdG+bXXg19FYXDLgHm8tdPn6Hz+W+NQFxpLsh92oeo+MU74Agl6knHP+mmthSjU2P3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=TaUZvon8;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1698C606A31A;
	Wed, 23 Dec 2026 22:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1698C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=TaUZvon8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=2+SzcFYzNtLwc2g6RBec5bzXBChrF4Yf7hxfHPqR7Hs=; b=TaUZvon8RNAEEuc9fgXHmGHH6E
	jCwyCt9bkHL/Yt0txuGseOXM/WYJSvp+WzgvZ0JIaBgtama/p5d6l3FaB3eaqkjbNLrwqMa/Q/hL5
	DEik2aKfCrBlYvT5Zz5xbWT8np5CowH0+6dG8WaUNbQKI2f1MCxAiTsk1SFQBOR1+sMo=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xgUow-006q0S-BZ; Wed, 23 Dec 2026 23:28:30 +0100
Date: Wed, 23 Dec 2026 23:28:30 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
	Willem de Bruijn <willemb@google.com>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next 0/2] selftests: drv-net: Add a EEE kselftest
Message-ID: <2ea51831-0b14-477f-a00e-d67efa3c6828@lunn.ch>
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
 <a73af348-88c4-4943-a1f1-e7e0907d674b@bootlin.com>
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
In-Reply-To: <a73af348-88c4-4943-a1f1-e7e0907d674b@bootlin.com>

> V2 will be sent when net-next re-opens, in the meantime I was wondering if
> we should also add a simple test that does :
> 
> set values -> down-up -> re-read the values
> 
> We've had lots of such issues especially with stmmac, it loses the lpi timer
> value for example.
> 
> Same goes for Pause, overall flipping the admin state of a device seems
> to be a consistent error cause.
> 
> It may very well be acceptable, but that should be documented properly then.
> 
> WDYT ?


I don't think i have seen it written down anywhere that down/up should
retain settings, but it is what i would expect.

In the past i've done bug driven testing. Whenever a bug is reported,
i first write a test to demonstrate it, and then fix the bug, and have
the test show it is fixed.

If you have found issues in stmmac, feel free to write a test to
demonstrate it.

	Andrew
