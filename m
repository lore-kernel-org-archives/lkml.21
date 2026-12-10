Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897372;
	b=F+mSh+xN+OTolvufPWqC9ddDDHtPjdYo67F3GfwssHYpqJi3ck6tB/auSFMpSgXgo8I8
	 IVBHKTib0nK5uwB9NKkV26myuGxzmlc9IZZuKFl/Z92MHdJq1grtvtcjc/+0bZbir+VUa
	 UKdjIgEUGVQJKtssQ/QM5AfFGz+r679Dz1NmYZlJfEwxMeGGnVsOK+7lB6l/wVAtiTVdG
	 PR1NM8SOU1Li9eyf0hMnGbISSvFERYubkZqA3moWe9PCVMQBdVy1P14u18aHF/hL9yMoK
	 12xxxgngSnVSWaHbQ9sdjwIW+v9MzQ5mguJ5Jb+vLVi8QbrT40cUWRlUsGDxW844R2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897372;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=WTAj+Yp3oF3nL2InBA0CnDhhbZT+qPzGDpMSb2wo8E4=;
	b=pAW7Dlo7yKEmKXvk3KoWpKPw+HtUgiK71g/lLAKwKeWGG+cmHfA9bhUgKxngbtXQ5j2l
	 qbTLYKUsTmpouRbzxEx0hpY1/5GuiRZaJ6XPbN0XTmfGoo53Pis51xHBXFTC07OHAZkYm
	 +yUmbFqJvzJqxaEZ/rVwsk4SuzZR+GeEYhQ49JNkz/ny7iY7GOV5LozU+YBDlaDCJl33E
	 rPRa/B0O93q/De5stZW7r2KvOq/uznd40ayBnuzGxccWO0/8bNc85J8bxjnfCZWpkAZ6T
	 HKN5GeAEAA6mxLgc1bZd+IAls+/hGUAtmjCQgALy+L4K+A938w0zipbIc8mTQ/ehGSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=x5mpGUtF;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7139F606A6AF;
	Thu, 10 Dec 2026 10:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7139F606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=x5mpGUtF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EFDCF4E4194F;
	Thu, 10 Dec 2026 10:09:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C24C8604ED;
	Thu, 10 Dec 2026 10:09:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 61B2111ED1CBD;
	Thu, 10 Dec 2026 11:09:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796897368; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=WTAj+Yp3oF3nL2InBA0CnDhhbZT+qPzGDpMSb2wo8E4=;
	b=x5mpGUtFADoK8v5ejGLgcmv5yjsBc1koQZIvC4rOLbBC/7YbAiXP2pETB8Wcmp+k7DqKzk
	9zdhVqKebwgt0r5rGzh9VzKqZs13t+Ye54KtnSFdMn8dPeI9UYjIzzU92cUcu6xYmyPNC9
	FqK6V0yVcjux/bpgd9c1U857idUtb/mDfYxoNFuFDpttfSqRb97ELoFQueISXH5cGgWAja
	6LHu38ncnmpEMWvN8D6Pjof09TGh9Xg+9VgK4bwcrS9L5/Y0e+1n47OLVNW1TOTLD6jLqh
	jG3p0V2iM6C1WKApOODCmnA4IxCN/JFm0Pf+cUjbvABvp4gA34J8LHq78Rp+jA==
Message-ID: <1a13f9df-8bef-45c5-8d46-bb5f7ec3d7a4@bootlin.com>
Date: Thu, 10 Dec 2026 11:09:22 +0100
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
Subject: Re: [PATCH net-next v7 2/2] net: pse-pd: add LED triggers for each PI
To: Carlo Szelinsky <github@szelinsky.de>, netdev-bot+sashiko@kernel.org
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Jonas Jelonek <jelonek.jonas@gmail.com>, Ross Cawston <ross@r-sc.ca>,
 netdev@vger.kernel.org, linux-leds@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <179677684920.3148.12008346487296489577@kernel.org>
 <20261209221805.2048235-1-github@szelinsky.de>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261209221805.2048235-1-github@szelinsky.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/9/26 23:18, Carlo Szelinsky wrote:
> On Wed, 09 Dec 2026 00:40:49 +0000, netdev-bot+sashiko@kernel.org wrote:

...

>> Could this periodic read collide with a pd692x0 firmware upload?
> 
> Yes, but the race is older: "ethtool --show-pse" during an upload can
> hit it today. pd692x0_fw_prepare() changes fw_state without
> pcdev->lock. I will send a small pd692x0 fix that sets it under the
> lock. Then a read either ends before the upload starts, or sees it and
> stops.
> 
> Kory, can you test that fix? I don't have pd692x0 hardware.
> 
>> What happens when the read keeps failing, for example on a pd692x0 with
>> outdated or broken firmware?
> 
> Yes, this floods the log. In v8 a round stops at the first failed read,
> and the next round waits 10 s. I will also change pd692x0 to log a
> firmware problem only once, in the same fix series as the lock.
> 
> Kory, can you test this one too?

Ok, I will try to find time to test these both fixes when they land.
Regards,
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

