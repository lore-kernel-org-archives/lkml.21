Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822462;
	b=fN4KVaRFiRgDDey9/7sREC/NkVYgspuuSU98w110AMFvU9s3yLULgzUW2AJKvOKNaKwj
	 JBEFyM/Dcvu5ycTZy7J2Tj+nnAaZEirsP/DD/Y/b6dW3BC21RVUz0AHwqQw1nXk3hxfhp
	 KY57m6SjBL+kyzAQDG8o0Itr8OfPwQp4ciQcY6MEJ/1TFjKL4cQWIR4orY2dtsIkdY4EO
	 UPAuxh9R13kLIGnV+8assTVekaOduLO/BAwXLUccg25/gTYJGSmSvF2XZNPDQYRXh3TpC
	 LFqlJd+Tkqo18VuvHvg1c4HmGCZ9fOqaiYNHsF7VmNQYPouNBxfen+UfTdoXjRe90NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822462;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=OAmgYCeaw6y0O25GGvzRuZdzgN8/OaeEfv3Y5p/sG6o=;
	b=FS8Uu7oR+Wd9cLcljwvUpmQspES9bKzSE6zKVpfbO8/tZzI2Yjbtd7aZh9T/UsRWUrog
	 QVGC0GGaDoERra8tL2mtAgVA5lj3ldyOJlaXxtsmMhvUO4nZsH88mHpXgjznrteW/bUBx
	 X6Q7BlzkRV8KrHfqyvTIPnXSFK9xi/S5NGaaS7eoQLZmx2QoNLhiDsP9o+qJBShtJbJ92
	 LL/mrnIBhwB/835lYDvBm6NfsSfpJRPosg9RFr/W4hQUkTcgqZfX1lPBMob4rakdAo2jH
	 wM6UVhz3r2dZajLRsDKQWMMSbN2L6d3a7Iqs8k9D8S/3egIWa2KLeusEUhqR41dLZqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="aN2DcoX/";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53340606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53340606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aN2DcoX/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BE2B01A19C9;
	Wed,  9 Dec 2026 13:21:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 85B22601DE;
	Wed,  9 Dec 2026 13:21:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9FEDC11ED1555;
	Wed, 09 Dec 2026 14:20:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796822459; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=OAmgYCeaw6y0O25GGvzRuZdzgN8/OaeEfv3Y5p/sG6o=;
	b=aN2DcoX/50R/h+12UPAL0U6c6ffHnbiWz1wq7YymYQELiwaPTuO4Wk9lNil2AgijKBTUAo
	4Es/W+tbG4ckUNmiZvhzDnnxV8PCz1r67I8V3XsaMXQk613Q5O098jPVudKerhU4Qvmqwh
	OnBjZpjlzi44MvbUxW0fw3gvhuUFrEuo0cpQHhDO4+V3DmbGVorhFreudfaqu8I2aYj1qD
	kTtVb6rQgBf1hnnMerae1bola69ZIa4qvTK8v3WVSnC2LTU/FKEti+YIhtH8OOBn6nA0M9
	j3F2eo4sNDS1hWkMYgqiVi8aUMoQ9kb8WZhnS6rGlch/Z6GK5TWOXmLK6cXIHw==
Message-ID: <1eab8ca2-d010-4312-bcf3-b5b674e669bf@bootlin.com>
Date: Wed, 9 Dec 2026 14:20:48 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 0/8] net: stmmac: Add support for the dcbnl
 interface
To: Daniel Thompson <daniel@riscstar.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, James Hilliard <james.hilliard1@gmail.com>,
 Russell King <linux@armlinux.org.uk>,
 Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>,
 Jakub Raczynski <j.raczynski@samsung.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Alex Elder <elder@kernel.org>
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Daniel,

+ Sagar and Jakub R.

On 12/9/26 13:18, Daniel Thompson wrote:
> This series provides support for the dcbnl interface. It is motivated
> by PFC. However since the PFC interfaces are not standalone a lot of
> additional infrastructure had to be added.
> 
> As a result this patchset is larger than I'd like but I've arrange
> it to introduce things gradually. In fact I think it could be partially
> applied anywhere in the patchset and still offer some improvements
> (especially patch #1 which is bug fix for something queued for the next
> kernel).
> 
> The first three patches are foundational fixes, although admitedly
> these fixes also make it easier to add dcbnl support on top. For
> these patches I hope the individual commit messages are sufficient
> to justify each change even if it was not laying foundations for
> the dcbnl code.

Thanks for this work :)

It seems some of it conflicts a bit with Sagar's ongoing work on
multi-queue support :

https://lore.kernel.org/r/20261124000415.4067701-1-sagar.cheluvegowda@oss.qualcomm.com

Mainly it seems your series has assumptions on the 1:1 mapping between
the queues and TCs, but it also will likely conflict a lot.

Sagar, do you plan to send a new iteration soon so that Daniel can base
his work on ? Or maybe Daniel you can pick these up ?

The rest looks quite good :)

Maxime

> 
> The final five patches fill out the dcbnl interface:
> 
> 4. Is a minimal implementation of dcbnl::ieee_set/get_ets that limits
>    support to strictly prioritized traffic only. Whilst not especially
>    useful on its own is a minimal way to show how dcbnl ops interact
>    with the rest of the system. On that basis #7 is the most important
>    patch to understand how I have integrated dcbnl ops.
> 5. Adds support for ETS
> 6. Adds support for mixed ETS/strict-priority traffic. This is
>    separated from patch #8 because it is XGMAC specific and supporting
>    it requires changes to the hwif. It also marks the point in the
>    series where we start adding capabilities that we could not emulate
>    with offloaded qdiscs.
> 7. Adds PFC support (yay)
> 8. Adds stats counters that can (and have) been used to verify the PFC
>     packets are being issued for the right priorities when the RX
>     queues are overwhelmed.
> 
> All testing has been on XGMAC 3.01a cell found on the Toshiba TC9564
> (which Alex Elder has been sending patches for separately). However
> this series is independent of the device support code. Other than
> providing a test platform there should be no other dependencies on the
> Toshiba hardware.
> 
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> ---
> Daniel Thompson (8):
>       net: stmmac: reset priority when a VLAN flow is deleted
>       net: stmmac: reapply the VLAN flow filters during open
>       net: stmmac: refuse to reinit queues when taprio is offloaded
>       net: stmmac: add strict priority dcbnl support
>       net: stmmac: add TSA ETS support to dcbnl
>       net: stmmac: add support for mixing strict and ETS in dcbnl
>       net: stmmac: add support for PFC in dcbnl ops
>       net: stmmac: add PFC per-priority counter reporting
> 
>  drivers/net/ethernet/stmicro/stmmac/Makefile       |   2 +
>  drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   7 +
>  drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |   1 +
>  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |  66 ++++-
>  drivers/net/ethernet/stmicro/stmmac/hwif.h         |  17 ++
>  drivers/net/ethernet/stmicro/stmmac/mmc.h          |  11 +
>  drivers/net/ethernet/stmicro/stmmac/mmc_core.c     |  27 ++
>  drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  35 ++-
>  drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c   | 294 +++++++++++++++++++++
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 192 +++++++++++---
>  drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c    |  49 +---
>  11 files changed, 612 insertions(+), 89 deletions(-)
> ---
> base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
> change-id: 20261208-stmmac-xgmac3-dcbnl-41d7a50241a0
> 
> Best regards,

