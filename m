Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575421;
	b=pLY2xzgGN36ZRE/B4atUyshKRlG0aAHPOMtciMjP71m+8scR1tlxkM+MuUVZhVEsZvyi
	 zSa5IAkQNEeBpQcvcEAVtBx22K/ZrZ0E7C+P6t2IZvIWS0/GLzt7hsdJ5VG8QfWqbqqX2
	 U3MPhAZON4UyBEHV6qzrfCxZgrzIc1aMY3hYIXpMZMyiOsjGXV8VufJZgf4fQHWkMl6Nl
	 NNasa35HQkEL2uHmyHyt/4I1aNtdByVBrXrUlLjrfEkNoUq5Or3eqBqhsluAmATA5sCV8
	 zBDvnXnasRZrDIggxiL15nGgXr5TWl294MVoLxqzfc3viXRQkniKXzaejunK+YApL/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575421;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lK8TWfRqvnd4VqYZrjCRfDbDB7gdxKmW4d7PnhJaF7Q=;
	b=jOO7z4NjPAKmTueoydjTJ63Wg5rr/Xc9mVaU3Aseh1gopBRpJm+L0nstKpcW9Bo5JBxr
	 N6EZf4y2a/L2LNz3jpIoTPS74XQO7JFePI1dD0vjFU/FattcuqqTOFFhx1KvsIz0pJtv/
	 HY2vrLS7cE2Kqkt095NGssMu2jFa5WUTcsPfPQqIxPdwhrlvIt6kO7vlSBLg4qu9NtPS1
	 TyMRlJIue/rFjjezrLjWCcSp8GSe+gYsPxamtCQyYDLTQ6Zege/F/kLOpfMHFqjAeX4jj
	 SP7J3QOzie0xYt18stQrb7L451zf5hRIyEE7kIpHwCAAlbTUnQ3gi0ZnU7xpa7CoU8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bgQQa5dR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307FF606A31F;
	Sun,  6 Dec 2026 16:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bgQQa5dR
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 869D42001FC;
	Sun, 06 Dec 2026 17:43:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796575419;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lK8TWfRqvnd4VqYZrjCRfDbDB7gdxKmW4d7PnhJaF7Q=;
	b=bgQQa5dRqUCXKIPCzYUE3LGNSzoAaMBkKC2hZbw3ISidfCNuTza1cYz2DrHCsy99VlOsog
	PjodWiOqcMyEmtDN/VWXTnm9evGD1xV/UO3O6LfO30SMuMWXh/UXYhWVsnKIYwRdO5/W1n
	WwX4YjSAlCI3/sIkLT/Od79ybfI89RII3bfD7sex3N5MKjRfQqNUhP9YOJhAHlaDThSbY+
	wYJvv8+hhjrzfSwQwJu8SCxkzu6AQliT+zxByv04uFz9VHFKBusOTAXWzaoVcUrcZpvPgf
	lhQ5/IkUC/C09s214fd57S+OhOMFTwYX4Hbitc9lWhEXpAbgXAtb7eKUQtqXGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796575419;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lK8TWfRqvnd4VqYZrjCRfDbDB7gdxKmW4d7PnhJaF7Q=;
	b=VvSOcP/2AWoCG5B5U6HeXGU5sR9Gurg9LRAlJPfnSrXcBj0w47yFP1Ufwh8HQeTTjFj0ta
	WHf+ic6gRY5NEtqHfKhF96L2/4PrALs4CZ1ctBAfCR9l6HnxmSPB95JkqiuuDvr66TYlwq
	Yeza7Y20QSrc6A3PLnJuOVE2JOm5JuqiHSjkUGI7zwk5xSAA8pLz0itkUkfsOeLjpoaoUN
	DbE0Hv2QuO+dnqvg3t/R4nZqNU3nEYb47UszUaq2WfffL+SRhPqv0yKiXOaHF451S0AC4l
	Qz+WX0He/1aJBgDQ2zCHJtYhoAXYNwo0KzB52bLJsFZGU+YIYz5dus7Zlsx0Sg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796575419; a=rsa-sha256;
	cv=none;
	b=ge7kqbJMlJh3Zz3bjrlEZhYPVQ6yHEn1lx1DPEhv3msL10W2G8EDFXofyXK0/1BGgpumhf
	x9typMeWJ5Sa5OAkm5+HfpGhx/f9jhmYLDjromiXHnr0nIgjl4oVAu0P3B5HdwWz8oLkzh
	gmXSh1dcWF4c1Dn6C1ENlZvokav0qY7s9K5evEZNAlvLDbSvJleMvm4IUCV2I+cYFEv3s5
	f6ZtR8+FBAqxszw3twP76mCZZNWlJH2mYE0lUO8iocJ/OyZZTuV4Me/NEORA3cQNnJ4kJ+
	A60Spm7AeRvLaQ/Xgz/6PmIDH4t+RIqQky48sfcejRxTqa4Yj1JqQVgeFUReGg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 7A5CA1BF919; Sun, 06 Dec 2026 17:43:39 +0100 (CET)
Date: Sun, 6 Dec 2026 17:43:39 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, roman@damex.org,
	maxime.chevallier@bootlin.com,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
Subject: Re: [PATCH net-next 3/8] net: pse-pd: si3474: Use new mW/uA
 conversion helpers
Message-ID: <axWQu9LPjRC4a_Cs@pengutronix.de>
References: <20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com>
 <20261202-feat_tps23861-v1-3-7d8320369817@bootlin.com>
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
In-Reply-To: <20261202-feat_tps23861-v1-3-7d8320369817@bootlin.com>

On Wed, Dec 02, 2026 at 03:08:10PM +0100, Kory Maincent (AddSecure) wrote:
> Now that we have helpers for the mW/uA conversion, use them in the
> si3474 driver to avoid duplicating the code.
>
> Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>

Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
