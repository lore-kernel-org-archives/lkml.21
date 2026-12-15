Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319919;
	b=ZepGQsy9hhHRacbH5jodLnlnlOHYKyN/EH05SGlCiIT72LHurcMjrLa8IWmoTCU3ieTO
	 BwsoHEGVb/5MzNRJAKyuDDmTlLn+9qYjqNmr5yLlAdNReXswStu6Sa3ETayAeQsv8pTM2
	 UbqHSE9ImRDSTNJIBVrDY/Dj4m8LXNdSIK+JP/tUTBJi49TkjvWEWv3mfjxwyJ7yQbwq3
	 klbt9R6wTzaHNUjCL6LtNQxdmZjvcJyPI5RdPkoiWv8HlhbcHE/n6dTQj7FJDczR1ol0G
	 tGR3ugrbGcZQDOlKWz8UH+kbcFwK8oZxuqauhiIcrEjhYBiSKMpMm3s6YcckTaDqX4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319919;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=hK/Vvc65FWWhl6X7F/hT4Swqi9M5TKg77kQOFNq/AcQ=;
	b=GKEOBWrUY97O299wj971FOgIDHjNeGV1OI3LbtWYfRLRcFs53cIoH6m0uUZYFgQrkV8X
	 uG+GNI08ZePDga9bB83lky6sMUnkc20XUN0eZLkKWFEKmwqriwidUA6i1RibR3E1bJILp
	 IdJ5BcpiD0AbHtIB6dZeWkeJDGsFBLSDo+7kUkt7PWAw2Jzi9kbsxavXJGBYWPxHIZu0B
	 ns3yi/3dxbnrvX1KO8XV5qv2enmmNKMo6+jJ7V8LeWLg+gFV3JjgM2iMwKmqh4icetHy4
	 MrxgewgaJxmGRpYzg94quL1aVk0iUVmbw5vc7mEEBfpEeUnx0x51XcFWJF0Gtrzf5pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xsNRDxZw;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7BA606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xsNRDxZw
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5F2AE1A1AC5;
	Tue, 15 Dec 2026 07:31:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3280B60080;
	Tue, 15 Dec 2026 07:31:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7B502103C1C47;
	Tue, 15 Dec 2026 08:31:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797319914; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=hK/Vvc65FWWhl6X7F/hT4Swqi9M5TKg77kQOFNq/AcQ=;
	b=xsNRDxZwmvfgEHs4FvEhM3nJZF+A7xIqZTsF3bQQckkYRWrDKyXU4HFa5zOg504Za3FxyZ
	39HAEC8dAVYnbvzReKQRk1gkWi0WgIGcJs/dcthTIL4WuQPD+9Rnh/Jo1uQnV/Lt0KpWlj
	mLoSnamozC63vFGVlReol7fNqzk1Lx29fXOz8B+1d0QUMyJwpH1e15w8wlBOZlt6NsbGmj
	ek1c5/W9lh21NMjX2U5iKtV0amCasjRyfpRbKkVzHISJ6qfUmdBYF1aTvQywArfPTYeqyy
	NkTvyrLhzc7OWsSDSVxw7J/Ucxt9n5uUJmvCMQ7WuR9yNIfpl1VZfrTSo/8UXQ==
Message-ID: <1c679763-0a5f-4241-b100-d0c8c777ee04@bootlin.com>
Date: Tue, 15 Dec 2026 08:31:44 +0100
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
Subject: Re: [PATCH net-next 0/2] selftests: drv-net: Add a EEE kselftest
To: Willem de Bruijn <willemb@google.com>, Andrew Lunn <andrew@lunn.ch>,
 Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Heiner Kallweit <hkallweit1@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Florian Fainelli <f.fainelli@gmail.com>, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
 <willemb.b28a4a925e08@google.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <willemb.b28a4a925e08@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Willem,


> 
> This series failed to apply on current net-next; please rebase and repost
> as v2.

Yes it depends on this patch :

https://lore.kernel.org/netdev/b8b7363f-31de-459b-9afb-8d0055996709@bootlin.com/

I thought it was applied, but no, I'll resend.

Maxime

> pw-bot: cr

