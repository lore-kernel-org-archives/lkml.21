Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062945;
	b=NL8E093gG2PDRXdc3VO6NIT7AKOXZWw2fxq/O6xJG87oHXECJqMu7SE82v1dLn4HFGud
	 7dRn3KM4ycQVFtd5Yq4Y77UV1/hYxdnujvrkL2yUNqcDXNOkJAzOccoRC3JqXlCJm9P3z
	 3Bz3Ije7RPG8C7UJkvQUwMYjD4TAMf6xyTAycFiVbYhoqbWd5FNP/c3wTq7h6lwHrJWrL
	 1LwF+OuRBGla+q+2sMMkSV6uwdFU3jd5d7Am5tOkdlMiQwRCehSxvND8lNMWMWK82e3xv
	 P4bhFgLNyf9573aNaENuIge1gzNI4zAOIKqz5Ufq6+EN2J84F2D2BifaENcfWCdTHpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062945;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=LhNVU08I4h4GehTRE3oqJ8EyInKdJlROc5neeZRdgbo=;
	b=uVuDWog+5SfEGVEFDCSFt+aEA36rYmzNfqKW4SD0n3QQGKKRBz32I21lz8gArZr2absD
	 j2FRKKPEcDFrdLw5HinGM3ZMFogkrMUl9jf9HjVR9AJwkDE8DMxApkc7YpPMGSm9Yhz+I
	 vpl7ETySnVS+H0UVoC72B6BfDSApu3EthVsz3j9drtBspo+6n04lEwkHjv23FkpsdbjNw
	 7LLYElJQDRjwzaDvrfGBuEGCNmg5Rs4IvtKHnBPN+MdoV1gv7PE9P4+rFUIIavlk6Ixev
	 aAJGKd95CC+VyxcbZ/8dP4allToA99ihkkwqgYElzhpJmIxtvDJzNTUWZ1GmgTCYY4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wNSnxgtA;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF54606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wNSnxgtA
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id F24DFC0A294;
	Sat, 12 Dec 2026 08:09:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A0A7760439;
	Sat, 12 Dec 2026 08:08:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7B38511ED0CCC;
	Sat, 12 Dec 2026 09:08:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797062935; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=LhNVU08I4h4GehTRE3oqJ8EyInKdJlROc5neeZRdgbo=;
	b=wNSnxgtA37m5XC+sQoS0AazHUca4MZBczGZrDhhziaEokQjdSK1K1nWSDbTTOQdbAcO1dw
	irTNKmBP7y0QFAkZV3lZoxO75NbJlmfZRozKCp7NW+HHqkoB4FfQWE5022v/6qoXNu6BKW
	DCdDGyvg4Ur6Is7qAmacugKU63nVLx5Wy8ITToYW72MtbQasBAb1zecLpzRdjwtjp+gcZ6
	ibeiLsg+3yfC2Dy7dMRhBKg+XHG2EtlrdyabEogh7TNIAx1/xtOI2E3EEeDsGnpY/xKfMQ
	7IEpgzb7mbYJbuvUJd3/fTDeJk6EdZqbGZI2VGCLreqzYOiF3tWExJwh/D5EmQ==
Message-ID: <27ec1d88-276f-4659-a180-093e1098b5de@bootlin.com>
Date: Sat, 12 Dec 2026 09:08:50 +0100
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
Subject: Re: [PATCH net] net: macb: Fix MAC phylink capabilities so that it
 can activate rx flow control
To: Andrew Lunn <andrew@lunn.ch>, Tristram.Ha@microchip.com
Cc: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261211025047.12777-1-Tristram.Ha@microchip.com>
 <6f142d29-270b-45cf-8011-33021c34af78@lunn.ch>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <6f142d29-270b-45cf-8011-33021c34af78@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/12/26 02:13, Andrew Lunn wrote:
> On Thu, Dec 10, 2026 at 06:50:47PM -0800, Tristram.Ha@microchip.com wrote:
>> From: Tristram Ha <tristram.ha@microchip.com>
>>
>> MAC cannot send PAUSE frames but can handle receiving PAUSE frames when
>> PAE function bit is enabled.
> 
> Maxime has dug into pause recently, so i will let Maxime correct me if
> i'm wrong.
> 
> asymmetric pause allows the Rx and the Tx path to the configured
> independently. Symmetric pause has the Rx and the Tx path configured
> the same.
> 
>> I think the capabilities work like PHY advertisement.  Just asymmetric
>> pause means the MAC only sends PAUSE.  Having both symmetric pause and
>> asymmetric pause means the MAC only receives PAUSE.  It can send PAUSE
>> but it won't.
> 
> I would say you are wrong here. What you need is independent
> configuration of Rx and Tx. That means asymmetric pause.
> 
> Plus you need to return -EOPNOTSUPP when the user tries to enable
> pause on Tx, since your hardware does not support that. As far as i
> understand phylink, you cannot express this using capabilities. You
> need the macb set_pauseparam function to enforce this.

Yes indeed, there's no current way with phylink to express things like
"I can do RX pause but not TX". Further than that, phylink says :

 * If you set MAC_ASYM_PAUSE, the user may request any combination of
 * tx_pause and rx_pause. You do not have to support these
 * combinations.
 *
 * However, you should support combinations of tx_pause and rx_pause
 * which might be the result of autonegotation. For example, don't set
 * MAC_SYM_PAUSE unless your device can support tx_pause and rx_pause
 * at the same time.

(This is here: [1]) This goes further in Andrew's direction.

[1]: https://elixir.bootlin.com/linux/v7.3/source/include/linux/phylink.h#L69

To me the best course of action is tu actually implement TX pause on macb,
Nicolai suggest this is could be doable.

Maxime
