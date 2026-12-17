Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527060;
	b=3aywViHCrIY+WHRdi4qtCmGm+J3YSAenxronLLSg/yaLPAt7pCytLTa1D/1ANxmuvBwe
	 6YRhhi/w6T3GEs3xno5DOzeLr95oCol0mBaihdqIjvhMidd460HfAYj9r2FN6yRKDM+9D
	 n56mxdg33EI3jy/PqqCl2GjUsWGcvW4sjq2DZaNEPMUgvHASlWh2uwAfauq/j3ImRxXhp
	 nfuUMi+daVuiw8Pjwo+w0X0E9COrc+zGQopmB6R7LsKxAAwSEpHryNvn4I5Pf4uYvGwiK
	 BlTa/ha+hT/PT+YJPp/qNxS9zyTlrWI27JaLXQNF7p+tulOEl1wkZIf/7a8FzvLr7Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527060;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8HOPRSIComsnvArQbb3s8mV3FnUqYPZBEnueB7otf9A=;
	b=LK6BGKsq99SS2l3HEh68E9moAyl9ZaMAfvnCGs4SMOtumFS5IsO48lAhHt+gBm8fNKye
	 qVNqafvwoieTwWAYBJvY7nuzuwWU/yw0t6y6+tlZVRghtLydiWFat+Bb+bkX3eu8XlD1M
	 Q0Z8OAaYnABnI9kZHMcP1JaxeY/UZUPZ/FoHLaVeiV5C8fSL8Jw20vjiZzNV5C6DsFMrF
	 +ySaDwlhikWGUoUY23gd0x9oOsd8iWyATvnpcPb60mx4lRLTQTSviQJNGTNyWQkk5Vx+w
	 hs0DoBEJmhPY5CWoFx5bOlpm7QCWKMFx3ttq98ZQ35DMzQpcjBqlcKxa2Zt8dF2i7JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UEcMrZ3b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73017606A336;
	Thu, 17 Dec 2026 17:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73017606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UEcMrZ3b
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 499AB205A82;
	Thu, 17 Dec 2026 18:04:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797527051;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8HOPRSIComsnvArQbb3s8mV3FnUqYPZBEnueB7otf9A=;
	b=UEcMrZ3bYA8adnCCUqvj2+RvgDhD9cUm12A3EG0ihXrI3behR1dwOiTkRu3Cx+sbEVuMrU
	tD8W9h/5GDxp3hQ4+PChnMzemaBTCH5DrLA+QoBqCs56zWc/hecZFhrqaz+m/A+Yw1RbdS
	s9N3HjJ5L2leAIjSKP0m24lAWpTeOU5nCcjmI/CxgiQ0WEQKjADxss2tXlHlR0DYqrk3yh
	FKgXCxHL+pwg1Bn/MUGQr6k+raYyOz0NmXHTjCbnebmcpq3vyntZxTNWCZ63teXiqZYUNn
	atWiumBXlqn5o/RCyRd22k4QBbsZmujsMlVYBmADV+9RdeFFDPNeou7YPON1cQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797527051; a=rsa-sha256;
	cv=none;
	b=fmULteoqpGUc3QBf6QFTKz0BvMRulBBToAy4T/zOnH59Zz03NNiVnTeUNoEztfqjFppHFY
	Po8i9VXFx62FqvhPk1AI5aHPGKGWYU/QXz3kKFgY2/JD+skRabtGITKhtHwiWQVTeyK3C6
	UAE9z1NgS9KanMXvd9WMUXTy3qC4akM30EuGtz9aagBGZmtV2PhEEKepQOGroXgvM5EbKl
	Y76OOx6ywKJmNmcat87kWnK1MFTotnB9KLMOeYv/0AQfuGeLruovxWYoPvx+zLS1WMn9eF
	BMlzpgaxu9pR+ZHtb6aBWNumCVU6cE6EDoM1y8EjTpQG7A9agLnz9i98sziXow==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797527051;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8HOPRSIComsnvArQbb3s8mV3FnUqYPZBEnueB7otf9A=;
	b=hAQuAMxc2slanF2i3KUbIWCJ9RDXa03ErCDUgtvLoYVQ77yzuDXG8m63bhNgIbYMiJ+p6L
	X6IEL68Kd5ZtWB960a5cIq3Ih3srFZP4ZtHy216jEsMAM8FhS7TAv/wFlvlzNHtMpLBX7E
	3dqOgUiwjRfLzMofvAxwXdqUcmNEDm/hQdWpVzs6MVOvYZRvBsUXg8HW6i6CAQj38Jvn9+
	YKXxcw3G2e+Jj2K/eoMmfZDNw/6y+yDmyk4a8C4o7aemRqy2X2c/GxCzaegNeYXYoXlMnw
	zTpat6gZK+KArHN8apip7hLCUS5uEE1yOygdleNG4clHNfDpRDlbO+3XQZpkJQ==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 323871BF719; Thu, 17 Dec 2026 18:04:11 +0100 (CET)
Date: Thu, 17 Dec 2026 18:04:11 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Carlo Szelinsky <github@szelinsky.de>
Cc: Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/4] net: pse-pd: pd692x0: check the firmware state
 in get_pw_limit
Message-ID: <ayQWC3fNRXcsN9dV@pengutronix.de>
References: <20261212203813.2704048-1-github@szelinsky.de>
 <20261212203813.2704048-2-github@szelinsky.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212203813.2704048-2-github@szelinsky.de>

On Sat, Dec 12, 2026 at 09:38:10PM +0100, Carlo Szelinsky wrote:
> All other PI ops that talk to the controller first check fw_state.
> pd692x0_pi_get_pw_limit() does not. So reading the PI regulator's
> current limit in sysfs during a firmware update sends a command to the
> controller, and the update can fail.
>
> Add the same check as in the other ops. The check alone still races
> with the start of an update. The commit
> "net: pse-pd: pd692x0: set the firmware state under the PSE lock"
> fixes that.
>
> Fixes: a87e699c9d33 ("net: pse-pd: pd692x0: Enhance with new current limit and voltage read callbacks")
> Signed-off-by: Carlo Szelinsky <github@szelinsky.de>

Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
