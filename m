Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351292;
	b=ne0z3UdFVO9e47LLzH3hQ7uEbahirsixItjWpNbCTOY9FA88xMATeQRGDHXo7qwXTOcP
	 H1wqa6PlbEkuN6H9qr09HzLJCI90T10c8w0ARmr21RQW2HyGcq9O7uvKFbZLKibHPpblc
	 Qqsn0xALQwyV7PxcsHhZ0g5+KweetiNZuc/uRMfjq9pL88lADF8BCR+abuYBkDeDY8hHa
	 T/V2/6M1liwMdoMkjLGuQK+9Orni7RuV7bWIjlVLkviOyhk8IBkegVu+jRBbtZ/NPDJ0O
	 SugdC6gkUYl7Lo//CaPdTYECjj51UNT7p6OpafJDVqNmgKnJvmtyLALERm1uBJnRX1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351292;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=WUrNyHLZ/l2xZQ9YwWQBty7zyrlsBwotZa3buEN9MCI=;
	b=v7kRvuyGEm1Lp84KCg9j0M42kLFLTp8seMagEbH2AsqNrwIaqHOPzU0m6ERLH7pknlNb
	 ZmAvMRAv/Xi5vvoZYCS/Cn3R7kvnGzMqIc5o9T46tJVyzXO5slWBOS6xUJUtqJixb8Kus
	 5GJ4Vh0ajk2ykIjWu4Thprd2EH7w/ygATKe2PrXElGdgiCEfR5wdKb0xi9p8MVUzbwyRR
	 71HxGEW96PMsJ0c6wbddLKIdX+cO3RdPy9buJsWFxavvo2Q9emIMvFO/71c6sPn2oV7XR
	 BvLSVMW/rn2zJ+n0UjajymGkdd6g3Qmk3nhnT6oSE/GTDK1Gd8a4uu2i0Zs4yRmcQog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hFjjlg+C;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC77606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hFjjlg+C
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id ECE754E419CE;
	Tue, 15 Dec 2026 16:14:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B09B660080;
	Tue, 15 Dec 2026 16:14:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 48948103C10B3;
	Tue, 15 Dec 2026 17:14:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797351281; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=WUrNyHLZ/l2xZQ9YwWQBty7zyrlsBwotZa3buEN9MCI=;
	b=hFjjlg+CAg+HyM0v2Fjpx4NwszrXaBZMVKkYPRoSqXyLLsjxs5LAv9G2Z1uvlXrfKUvxfN
	WhLmXyYblwKcpjC+GUNhafBHp+SioQ3gRhB4f3sIkyg6oMJA/UaG25eKmOiO/PXZXfgX6r
	3q1+Kov6uR9Mnm9+3K5kKT/VmAgH/r0chHo+BdLZZkwadBrrQq279CEoRWJOr9ChqqV3tg
	Im6C0I4PxkWZ+os6ZGVYcAuCgUbFdFHS32j0lJx6oHZ5RTnW6qEJpN3WRebyOefSUI9dvs
	gGiSIdb0jClEjNvQ9W0e7M4gDTML8SQ2iI/vdZnZt9+MaLsITL0dM98Kf4Dy8w==
Message-ID: <a0dfc4e5-52b8-4739-8dd6-9a4849620109@bootlin.com>
Date: Tue, 15 Dec 2026 17:14:36 +0100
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
Subject: Re: [net-next v3 0/7] net: z87: add MEN 16Z087 ethernet driver
To: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>,
 netdev@vger.kernel.org
Cc: dev-Felipe.Jensen@duagon.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mohsin.bashr@gmail.com, linux-kernel@vger.kernel.org
References: <20261214152855.68066-1-dev-josejavier.rodriguez@duagon.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261214152855.68066-1-dev-josejavier.rodriguez@duagon.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/14/26 16:28, Jose Javier Rodriguez Barbarin wrote:
> This series adds a driver for the MEN 16Z087 ethernet IP core, found in
> FPGAs exposed to the host through the MEN Chameleon Bus (MCB).
> 
> The MAC is based on the OpenCores ethernet design and connects to an
> external PHY over MII. It supports 10/100 Mbps in full duplex, and in
> half duplex when the IP core is configured for it. PHY and link
> management is handled by phylink. The MAC address is read from the
> board EEPROM through a bit-banged I2C adapter.

There's already a driver for the OpenCores IP :

drivers/net/ethernet/ethoc.c

from what I see, the register layout is the same as yours.

Did you consider re-using it, maybe extending it with some glue logic ?

We have a few drivers in-tree that have that same idea of a core IP
integrated in SoCs in various ways, and needing glue logic. stmmac and
macb are the big ones.

I haven't looked too deep, but I'd suggest looking this up.

Maxime

