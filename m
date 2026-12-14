Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258745;
	b=JjCJzakq/6JDM6jmOKgRdir6l3t4lJDs5Q40pAYUDLKETESLaCgAdE5bhniXr9OQYKQv
	 i7MVIGzR/bl7yfi4nmfSrGtii5uYh/xcckeqAoCMcWD7jW6z+fFbnHomsk/ub3ANzPrCf
	 +lizC2zIVXBhsuH+Jlh8Us8i+EIhfDYM3uEoGY1AVkO/V4rG6JbSUeLS83uYvuL3wh0Vx
	 XnR+zHQbbci4ioPXACR3p93a8QgIJUb9u8bVV8CqGDSC/5yFhIPF+Fr8XN8M1Mriz2MSz
	 YdRPdeMLb5WaGFznPL4KJbHoKnwjs9cE3aKB25skiWk0mAsymb2TmYlC0qIZm8T8nBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258745;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=TSoViAAWnPzaZFNHLjCzCJCRDaqO8gW4gi2YbxdZqWo=;
	b=IR7no/BLAD0xSYjIwvwSS8BwYr0t08mXp57XYOt3/Ndsdy4Gjjen3xBqRR/2hJL2fnjF
	 HrL0qpJjxbVWXq5CrT0gx4ljbGeUARKK/OwSkXf7noattJIVcam4pu1+O70TqW2OxEgud
	 xT6Q/F0CWR9L1GEQKKlaTotMMLTEpo3PAGX7Xp2qLa44UENouL6OgcGdfKpCpoBYnTwtr
	 NXYzuY6e0/6pRGdsgEvwuTCORQURtGs9W4lF5KkhBw/gtvjR+iOFpSAynhOvJSlGzFxXj
	 72ojLPyNdFGBWCebIK9xtpE9Iuo3bVCqrWnz7WsGIoP+1iAmXeEoawESi13st7VCCxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DKBW4M94;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB16606A32C;
	Mon, 14 Dec 2026 14:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB16606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DKBW4M94
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 918CB1A1A9C;
	Mon, 14 Dec 2026 14:32:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6368D60223;
	Mon, 14 Dec 2026 14:32:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B66F511ED2DC2;
	Mon, 14 Dec 2026 15:32:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797258741; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=TSoViAAWnPzaZFNHLjCzCJCRDaqO8gW4gi2YbxdZqWo=;
	b=DKBW4M94EQXZP6z65J9uA5D8UU7xXiZG0Tadkm9mKxD6eI5eCBpkWCbMaCTN/jWeCZZ/yK
	MZhdEGJcq0/EeKRqNJqs3tN+KLWtudhEiSzlnNLteMDCsRpG0dJVHo35iFVj71iFay6/y3
	ltJV70yP0yzg9KdM6USgw3WmT1DRaZ/933mGw2tnEQXrHSjMJemCL92NOwMEv08uT2kQo4
	mfdKEeQpjPr0U7x+Et27ApQv9fFNecfcZPRd1SOkJe5dIqF1j7P5NsvJl6QCnESLU8R8CN
	qAkQu32HgdUQIZGd1nBXRiIEVe1bZuIzM+LS3tAAwJlzxVpI9yo13lqJhAr9rg==
Message-ID: <eb0d529c-6b76-4404-92ec-1052e2936bcb@bootlin.com>
Date: Mon, 14 Dec 2026 15:32:15 +0100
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
Subject: Re: [PATCH net-next v2 2/8] net: pse-pd: Add helpers to convert
 between mW and uA
To: Roman Kuzmitskii <roman@damex.org>
Cc: netdev-bot+sashiko@kernel.org, o.rempel@pengutronix.de,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, maxime.chevallier@bootlin.com,
 thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com,
 devicetree@vger.kernel.org
References: <c13bed0e-4684-4401-a292-f710de933804@bootlin.com>
 <89BDB1B7-5D9D-4948-9B09-E6EEC7370A35@damex.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <89BDB1B7-5D9D-4948-9B09-E6EEC7370A35@damex.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/10/26 20:38, Roman Kuzmitskii wrote:
> Lets ignore passive poe
> 
> Many devices easily handle +/-20% ir similar spikes. I have devices that handle between 40v and 57v easily.
> 
> Those are rate for 48v on box. 802.3af seem to want 44-57v

Can you give me one chip example?
I have just verified and the one currently supported upstream follow the 
44V minimum standard.

Regards,
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

