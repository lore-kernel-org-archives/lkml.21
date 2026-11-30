Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051381;
	b=MPRPYn5SFB4a9LnW83pk7ZiIg9hGvn/uz2GzqdsLYfg/cbORFm8p47AgLIF4pAiThsyR
	 pyJYaENRaKbeKuR/M9f87RyzYu1SqUYYoJzyDQ4ptQ94bqtCi5BdD/EIERZSJKvCuIJp7
	 s/WmtrrU5nTxD9KzKgjysfDQK1z5YNr8E6xXyuqyQwzu+dOfqTARlhDYvnJy+ixpGAzoN
	 XhAqf1UKHmAWqtCbtJHRCX67WkwNmI0WooCAdx3X7DxgULTiQ+TfK9eVYvzWZCb7Sx0UR
	 v0yju4o5fTnZbKcL1sy/A0vMEpbB9stETKqYERPqoWx/XEksScHM4jCOxv8wi6uqnmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051381;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=skPj4XuURWCZdRDlKoYVxz1KPGsDqmsUAc0XGGOZb/Y=;
	b=FYv90oegHOX+E4CJIiQatxZnlIRlDcue1aMWcOWOoVktqXxMxd5Wq3ChXOoMN3MHdsYg
	 FUAmqa5BefHdnw++jwl03Xy1PZH4/m8jNT3Nan4NbquEf5S5L45JUNpKbk4kbVsQtIAst
	 9WVTwxDjQHs+p43ZtzqOO195CPI2RkhNTqHuTRxZ19ULKSZrk2ljVCK9U1H4PiNXzPtF9
	 dwd9IL4r1g2TNAVZZonq8ojTXuKngiRnQTP1TD3dBBP/L5aYWXY2FsQr7fdn7oH5U4ZMT
	 8nnErPLeueNuPL9Je295Yk/t6oeDLiBc2D2nyInpgPGzGOp9XUKZiU+/xRMMWesVyJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tvr9rqCC;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83760606A333
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83760606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tvr9rqCC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9014C1A1891;
	Mon, 30 Nov 2026 15:09:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5D9746007C;
	Mon, 30 Nov 2026 15:09:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1BAB811EA024F;
	Mon, 30 Nov 2026 16:09:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796051370; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=skPj4XuURWCZdRDlKoYVxz1KPGsDqmsUAc0XGGOZb/Y=;
	b=tvr9rqCCIQGFG7iGmkeuEo8D83suAJOIijsX9kjlG9ooW31bJLOVqPp6sB3isbQS85ylUR
	ZCNLOEq7HcEOvmw22CWsbc+KuF2wUT9dPqCES4TLUnprRO/kKdg1KK0MDgvqHnBnfBYiyu
	cYnvhe+gAFmVyJ6iH9H6KxCU3gOxRpyBxbCtTbJL+ifRbGSFYzbDNysJTk5IBy9r99lU+M
	0/zuFZPffPC1vzF03mpuI7Onmuo7eKXpg9QCmnJh4IJ1SctTPXt7z5xiNwCO/evsrMFWGY
	7DNMvYNkx0pPGftPK73bYaHDHqRtyBEUlcZD8SsVOsxgaIshxGqu+AnPQqMRnA==
Message-ID: <e901e046-81b7-4fa3-9cfd-dd70a4d63712@bootlin.com>
Date: Mon, 30 Nov 2026 16:09:25 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net] net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic
 power management
To: Jonas Jelonek <jonas@jonasjelonek.de>,
 Oleksij Rempel <o.rempel@pengutronix.de>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Russell Senior <russell@personaltelco.net>
References: <20261129234635.3357243-1-jonas@jonasjelonek.de>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261129234635.3357243-1-jonas@jonasjelonek.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

On 11/30/26 00:46, Jonas Jelonek wrote:
> From: Russell Senior <russell@personaltelco.net>
> 
> The MCU may have any power management mode configuration by default
> but the driver should ensure that the MCU performs dynamic power
> management with priorities as advertised. On certain devices, the
> default MCU configuration ships with another default, possibly
> preventing any power delivery.
> 
> Both protocol generations define the mode-setting command, and no
> firmware lacking it is known. Fail probe if the command fails rather
> than register a controller advertising dynamic power management without
> having established that policy in the MCU.
> 
> Select the mode before deasserting the hardware port gate, so a failure
> to establish the management policy does not ungate the ports.

Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>

Thank you!
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

