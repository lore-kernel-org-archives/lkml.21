Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976885;
	b=Hh2oZOV99fEYd3ZlEl72QPhGtRWrPLtgBA6pySu/geEQzxsUMpyNeQYUcg3i0l8pYJGs
	 Ud/0g4vRYxrWDIukRbxVRVvLTilZ7M8E/bWQDWoAxV1Q0wBrbgSMxzDypN+JXc7qtb53M
	 G4c/QirOF6sRyfWiRsHxER6ZSxSQyoBRAFmfGT3CuMyFT/5RB3EerKLfx+VdrJNAXrsDi
	 LYSE2LhTqRmtCAWTqXho2enxnEyx9+gjW/mj20vsPcO7mAXdwVxJlgd2n68LJJ3K+x2x1
	 nARqIdAAwq+u2XPH7tvV9ynaqXTfrBhPzjc7fEjcQKKFyjt7XYQ76ASOoy8KiEdeOfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976885;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Z0ffn3q3663ens0ltZYcUiXtSpbXEdm973/jcXMebzI=;
	b=fKGXfZgS1dW9nGjGhYdOIK4quFUTO2Q7iubNsayYdd1MaXPTdRcgyKlNi+5NedIx/7g7
	 FQfrf079te011JBYj+UzTbKnzh0nI+UCdElD1L4HWGy5H8yE1hKsVVikrx9gT0R1o+sBP
	 KM/FJv01ovXS5Ug+8qSr9JZh3eG0FPeByyiczzffZvBJcZf5VWd3aLA5at3EUKBVXKN76
	 mkmJiJZRzmIlEKkqWCUYq4MbpFOiuUyW9GI0col/fmI4HLm/7fxboQEGXPpCv38wWrbXf
	 UW1Rm0j8Scwlu5TaKpHNtylkGQPYRDh8y4N2fBrVg889j7NWxKUDv1018krj/3Hyoqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=1X33iwY9;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95834606A329;
	Fri, 11 Dec 2026 08:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95834606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=1X33iwY9
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 077ACA1631;
	Fri, 11 Dec 2026 09:14:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796976881; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Z0ffn3q3663ens0ltZYcUiXtSpbXEdm973/jcXMebzI=;
	b=1X33iwY9eTOIKog215a+3l5naWuChOY/w2U8az0pGIHMqMBRlb8E6Ay2k8pXuqifVH1DRh
	AxrSpfA3aXoXOEKPtrKGlNjcnKqpekPk317oNT25ow+bWA8aXZVW6u0RaeyEaMCE6DWyx+
	aN7JS7p6ZmjTmujrj3HE1w4YxbPahRad9uY1Pw5ebyO0Lf+cMXZuDzJ1TYu6MuTk6fCte6
	KlJCSDlk581cqbPaynB7bNI9GKPEBLxgVt8PffaxnV037j0xrWgNZ8s9CGnMVcAKScjTUq
	D4ya9gpLOndek5EUcumQpFymkUBM/Ksz31j1ynF9ias5m4WJHYO1vcuTZxdu6Q==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 09:14:40 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Tristram.Ha@microchip.com
Cc: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, Conor Dooley
 <conor.dooley@microchip.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: macb: Fix MAC phylink capabilities so that it
 can activate rx flow control
In-Reply-To: <20261211025047.12777-1-Tristram.Ha@microchip.com>
References: <20261211025047.12777-1-Tristram.Ha@microchip.com>
Message-ID: <89c5557aa4c073cb7d2c9d641c3bbba1@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Tristram

On 11.12.2026 03:50, Tristram.Ha@microchip.com wrote:

> [...]

> Fixes: cc0a75eb0375 ("net: macb: convert to 
> phylink_generic_validate()")

Shouldn't this be d7739b0b6d15 ("net: macb: fix for pause frame receive
enable bit")? That one moved PAE to rx_pause.

> [...]

> @@ -1122,7 +1122,10 @@ static int macb_mii_probe(struct net_device 
> *netdev)
>  		bp->phylink_config.default_an_inband = true;
>  	}
> 
> -	bp->phylink_config.mac_capabilities = MAC_ASYM_PAUSE |
> +	/* MAC cannot send PAUSE frames so the correct advertisement is

It can, via NCR TPF. The driver just doesn't use it?

> +	 * MAC_SYM_PAUSE | MAC_ASYM_PAUSE.
> +	 */
> +	bp->phylink_config.mac_capabilities = MAC_ASYM_PAUSE | MAC_SYM_PAUSE 
> |

EMAC never sets PAE. So I'd make this conditional

> [...]

Thanks,
Nicolai
