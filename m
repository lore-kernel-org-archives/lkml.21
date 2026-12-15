Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322977;
	b=THAq2cpZatGufLobdNwLz1zjfzAP4M6zBOmzdn39WYOOaXgyDHK06jTUDkHTBJVLCCJs
	 opjE6zj+D0U2z2WGBP8nPIygF1ty1kKAyfDyMSuMVDYCIPUIodGjxyARP1v7GLivmVVaW
	 4lGOS5zEJ8eP/zVV052TxICnt3pXI8BYhO74CMyvTbGAVMjCsx0dshzHtkeZqAct41ohG
	 m64XZo9YpvBdVYdAoohmvsRLTLHVpS/9nqWbug1Cd7XD/dJJZratPBFKE6s8sDFmerMWT
	 niB3aIGq1g/Kkzy7wXzukkDFdvznzOD/ctyajJaRj/OHsxMRP24ScYnwdwSyaCHHT9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322977;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=RWxHPdtCFbQA+rLSt1z3EHapw68Z2WDAzGZ3UL6rVjY=;
	b=cqFYwSjYoFJ/F/a3VxO2f2EQBRiaF6ZwfomkdY3qMYDr+NBaSRFe31naYnuM5wKrUFme
	 kUeQuuAZfeQUUkURpR4DZbMCw7wxsGZ0+nqtkHL5QRbbbpUTX/HidT/AfwAqQaJaBFMN3
	 buXSlgWmL7YDIToT1k0tqJ7WTeK3Fom/pGD/TPPAWoLsfAxj39QBI/JN7esqBSh9ZbR+T
	 lxBJobyEIuMoXMnPTw6dFVmjOYHd+ntzD9Vo7ME2k6Mm4oEj+aRKTfcfooJ8V5wRFTQeu
	 KXc+ZR3jNEmk/Sp37EtMtDuz8J8w3Hs4JsabvVkXvfWxMtbNRbt7RtGA/Nrq9yQQFDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=nvu4e1pW;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA7D606A31D;
	Tue, 15 Dec 2026 08:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AA7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=nvu4e1pW
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6D0ADA1628;
	Tue, 15 Dec 2026 09:22:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1797322973; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=RWxHPdtCFbQA+rLSt1z3EHapw68Z2WDAzGZ3UL6rVjY=;
	b=nvu4e1pWk5y1YD7DydFRy8beOqyJszTMyIgiffyMIazjpvOKvdudi37vMwS71FQO3cRz5V
	qPUI8lo63Uo3+wz/CqMv5oDD1/fhn6mAngwPtOJ63Z1Y+Pv4k3OrftibVzC5XU3ThD/z55
	MPxUSJGwhR/4OlkpfLimgE/HjDL/5H5DzwPcye5pphJkluDleD53wHGCk8wgqoIQGUj+WY
	cotyrWGmikme/LqdwNivM7D2/Vh79dGXDPrcWN/Fs8GxcDSpIHnUiYt8rU/ZLY6FvIAcb9
	qLiABpsF6Qp8BptiwdkHBlxsl/7nYqhR1X6ESn9vWpuvOszd4mzaRDZXE7OY9g==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 09:22:52 +0100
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
Subject: Re: [PATCH net-next 1/2] selftests: drv-net: Move the link helpers to
 the hw library
In-Reply-To: <20261210155631.149671-2-maxime.chevallier@bootlin.com>
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
 <20261210155631.149671-2-maxime.chevallier@bootlin.com>
Message-ID: <cb27196cb0706a995140ede4a7ca00da@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Maxime

On 10.12.2026 16:56, Maxime Chevallier (Netdev Foundation) wrote:
> The EEE selftest reuse quite a lot of the ethtool link management
> helpers written for the pause test, some of them being non-trivial (the
> LP detection for example). Factor them out.
> 
> Signed-off-by: Maxime Chevallier (Netdev Foundation) 
> <maxime.chevallier@bootlin.com>

> [...]

With the rebased net-next:

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>

Thanks,
Nicolai
