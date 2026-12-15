Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322629;
	b=wLwmNSRUVq4/7bJmabj/a/gW9iGjMCAbCmjJxDKXsObY9iNYR+i1GoihUAqIO68zDUsb
	 7MGVe7ayHOTR2OYI5Wujum/Q6xhTLjX/YyPq1W4vx372kMWGNu14D0iw6u/SYzlU4R/Vi
	 OEhXw9RpV6knrLoG8b3G9CDIFUFh7fxtaYLIHS0Sk7g0dJX8FII6ECAulbqkBxRFIZCH5
	 JBew92MAwBdL17RHHJUm7pKs4+jNnNNSFQOU17HPutARX0W9iH6ezZTfWTOZ0Mpd5Zmjd
	 6MJVEIjOEe9biKBFaYa89kTu8CBDC8FGXSVBNldneMwmRcXgsm0sPq1LxnJE2S5PtYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322629;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=i1zIevoPYIaxqm2KMZK271ZQJ7WQCaVzcGEOnaq3/Y8=;
	b=ZcdtsngL5RX0s27O6sYJpf4ZF5jK+diu01Blfh6XvGuOUgBZ8rFnQNF973Jg/N56puew
	 JixVYLk2Wpkk+rsO0RAv4cBlGSwILqVV5XExGn5vY/SiNSFKZnIGkeeKmF27z3IKvFwUb
	 r9cZiO9Z/iGasRFrWlF0mfKwHpM7eCYCChdT1siolBYl5ML7JgXFrkDQLlloPKq9fhfCV
	 nPTJZ4r0m40zyDXnkyKDc9I7DUNbnfIfAVMy/yp2qms4fyxOm0+6hLUs4dhS8ZExPg6Uv
	 HRY3V9u2pzb+M44u+ahL7XLVHv1nTeECQpNud6k1NT1b99PUArlo+5aFNsywgZkjxsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=GfYqHz57;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EC4606A31F;
	Tue, 15 Dec 2026 08:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38EC4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=GfYqHz57
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E4F92A159E;
	Tue, 15 Dec 2026 09:17:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1797322626; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=i1zIevoPYIaxqm2KMZK271ZQJ7WQCaVzcGEOnaq3/Y8=;
	b=GfYqHz57Mc0+qvnYu3ms68hxFtSOMOBIi1djWV0AGOTf6jMPNfLVcplWKYvx/rB21zvMG/
	WOnMMV5rwAL1LISH2n4iU9yOs8y8LhMxLIPDL7FVrETE7FHxAbLgw9CpiQr3N/E2s6KH0M
	4lFYCWeIHpm9mYwlJk3gd+6xEdUMAO2wHq+ybzEsb6JgMAwXB2H7VFFHv/uCx2x8o6z2Wr
	p2jKgZBzeM66NlITFAEszyTMgmmQLK4JWGXLs1DapqNJCiok9+EpGJAjGj7/SiHUZdhqeC
	8Xh6yoLl4HDBh08I8hb69jW2CD55p4XRodtlK4OLHiwEiJTWdvILxnwKY/SyIw==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 09:17:03 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: "Maxime Chevallier (Netdev Foundation)" <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 davem@davemloft.net, Willem de Bruijn <willemb@google.com>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
 <horms@kernel.org>, Russell King <linux@armlinux.org.uk>, Heiner Kallweit
 <hkallweit1@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Oleksij Rempel <o.rempel@pengutronix.de>,
 Vladimir Oltean <vladimir.oltean@nxp.com>, Florian Fainelli
 <f.fainelli@gmail.com>, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next 0/2] selftests: drv-net: Add a EEE kselftest
In-Reply-To: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
Message-ID: <42f689bd014de61d349801679a9509b8@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Maxime

On 10.12.2026 16:56, Maxime Chevallier (Netdev Foundation) wrote:

> [...]

> 8: eee_test_forced_link
>   Needs : local EEE, peer, an EEE mode supported by both ends at the
>   current speed (else skip). Skip if the link can't be forced, or 
> doesn't
>   come up when forced.
>   Steps and checks :
>    1. Set 'eee on', 'tx-lpi on', advertise all the supported EEE modes
>       -> EEE is active
>    2. Set link autoneg off on both ends, at the current speed and 
> duplex
>       -> EEE isn't active
>       -> 'eee', 'tx-lpi', tx-timer and the advertised EEE modes are
>          unchanged
>    3. Set link autoneg on on both ends
>       -> EEE is active
> 
> This test (test 8) currently fails on all devices that use phylink, as
> when we use forced link settings (so, disable aneg), EEE stays active.

I think this is a phylib bug. It doesn't check autoneg before reading
the partner's EEE register. Happy to send a fix.

> This may be a misunderstanding of 802.3 C78 from my side, but to me 
> with
> aneg off, we shouldn't be able to do EEE.

Which speed? AFAIU forced 1000 still negotiates inside the PHY.
Maybe only test 10/100?

> [...]

Regards
Nicolai
