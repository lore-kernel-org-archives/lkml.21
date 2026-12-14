Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262117;
	b=IryTFcZ8tfeHeDfj6gZtT+03V3GsqC3hq1Z+Ig2RNMmFKYBrztlkS79LrWPjIaUnc6XM
	 /dwXT7solnhcutuSM6mToRrat8+iitU7IY7xrZt4wKbb8akwrEJ0QpeS20r8RKcga9z7X
	 J0re96wkeVVai9JkYLkjQ16W09pXioIivHozaUg1C9J02KZzc/CWpkxsZmxKRQdGyR6+Y
	 1oxjeKa3Vykr05MV2RRegeP5NbohjGC0qpwBZpo24iJg1en+g2psWU29gJgyg8Nba+rFU
	 uC9j0DUaciciiE0wAoeEV7ROOBJcH4IDthGrdaq9u1ZezOYTVSpn/pen6BWYmpsTCFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262117;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=FTxf/oLcjmntMTRzwtF46Mu73TdcVJLzDfAYbzTCNEE=;
	b=E8w7f3JSH5z2jUGq7A402QF98xmuOeOWf5FiAHozt/Ae2VnKahwuFaKI2qKYQcgyuZPA
	 yJ38MOJvrNCGQgWIRQh1eKqq+pS8QN1a7xfB3Dv/3qLgJWt9rXUIuQ9binR1zFGREKKJP
	 s6HtXYskRriupJQiGsWVsQrpASXlUT07H9tIKcSLGw5F1aE+uGCfMx5uHry0PuZVX/Gbp
	 ZZsfVH5IeLjBVJ+GdZ6XRar2s4Jn6QiMJJuhv/zaZX+3SzbFM5VhkCCgmf1rBcs87PA3q
	 Q38e6pmW0IYK5hRQy9AmoaE22+y/K8N4afrqGLljOhCPKdjaC1CVaHM3EYsTaS5BelA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NBtrbJb7;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2E0606A31D;
	Mon, 14 Dec 2026 15:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B2E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NBtrbJb7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A824C1A1A3B;
	Mon, 14 Dec 2026 15:28:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7C7D360223;
	Mon, 14 Dec 2026 15:28:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2897E103C1BA5;
	Mon, 14 Dec 2026 16:28:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797262103; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=FTxf/oLcjmntMTRzwtF46Mu73TdcVJLzDfAYbzTCNEE=;
	b=NBtrbJb7xlgb2lKFcHPpfrhGn0Sm+kpZ7k82U1+Wad+fIks7SwLdN9AybMVFLKl8bIwMUj
	0FZ5AaQIg9TyqX0ca7hpG8kHLQcWX7zPNPtw+CbZzI9GkJH321u2v+qaw5MVlO1xTe0oO+
	7+4JbzHPKufZ++ZXyGHUzV5RqPaXaCDR4gWBz4CJLkHvDh3R0IL8/CeF6Zyd8btV3GFsis
	3J+RRGoB2INyT8oZJ/9bIlc+xF8p6d2vksRieXJlnreB197S6qqwIt/E4PUI7g+1Ysj08w
	91yQuxth/0eEGdpChRyctiuyjg8xejgdt9FgZ5VOg11ri80pBEopG7Rbwjxwwg==
Message-ID: <7bd285a2-3779-46af-9ef3-7ccc60eea79c@bootlin.com>
Date: Mon, 14 Dec 2026 16:28:19 +0100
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
To: Carlo Szelinsky <github@szelinsky.de>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <1a13f9df-8bef-45c5-8d46-bb5f7ec3d7a4@bootlin.com>
 <20261212211806.2715670-1-github@szelinsky.de>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261212211806.2715670-1-github@szelinsky.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/12/26 22:18, Carlo Szelinsky wrote:
> On 12/10/26 11:09, Kory Maincent wrote:
>> Ok, I will try to find time to test these both fixes when they land.
> 
> Thanks! Both are out now:
> 
> net (lock and firmware state fixes):
> https://lore.kernel.org/r/20261212203813.2704048-1-github@szelinsky.de
> 
> net-next (log a firmware problem only once):
> https://lore.kernel.org/r/20261212204117.2705444-1-github@szelinsky.de
> 
> I am also happy to get your feedback on this series. For patch 2, I am
> still waiting for Lee and Pavel to say which trigger design they want.

I have taken a quick look, this series seems good.
I will test it and add my R-by tag for next version as it seems you have 
to change a few little things following sashiko review.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

