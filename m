Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575653;
	b=m7ga1hCtyf2++Pzk5FwtNptPzN23BoZ04q6pXz+1d6INxOUbqyPoHLwzVrHkyIpn8IkY
	 FpT55vkjABHAdOu+z81yG8JmYHdbpazGhBJxHq2SLI19YLw1YK1u66VPooXtnM0aRasTL
	 m9jQkEugbBl4i3JTdEwmrL15q1wPsFCDw5UlrRbQFFMWC5wIdKLJtjH4Ie8OU7f6tqWWi
	 6wwihrU8x9sLSFfZ37S+ckU9MGTobmshzz3o9cftYWSdinhEb6rg2UHTBLnc2jecCuO5X
	 KPQ5Qu70HFJtgpYISb3HKlT7/nzujoRfZ9U/a815Jz8KORWrvSYS23HLuKwlYdFMEig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575653;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=EEE0RhKz70iAQlG0YQcwJ8T0dIPlagE4194zfLfL/E0=;
	b=MuzTJTPrBc1GtioKLD19NQYEDQcwzzKFc8OY/WBlm6+Lpo4i3K2Ep2KPR/vP9ymx2IXA
	 b1RiCku2kXxYYF2f9J4xtOgfkEMf+1sboxEUO7lMKUAca5NSY6nKAun1VLy7HKWbhSh6t
	 TSIhGuEEF+LHTG7m6TYSR8MXSHpDTfEqaomsg6VqYGpg32Mr5juJyJxiLDUK1Ei+nhGAY
	 w1HIWB+UWj42QVv7TOPU11ot9aPnS4gfLiZsuKazbi36QAiCX4d9H6B0pPNbNsjqCMTwA
	 FZEhg+nmqN2fESmEdvfG+HyWpXQHD3Sd20PEhaAYYGoxb5+DnsCkJf+tpIiEjOYoQoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="GaHTtl/q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B193606A321;
	Sun,  6 Dec 2026 16:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B193606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GaHTtl/q
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 10C54201E6E;
	Sun, 06 Dec 2026 17:47:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796575651;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EEE0RhKz70iAQlG0YQcwJ8T0dIPlagE4194zfLfL/E0=;
	b=GaHTtl/qFn6OeWgMqN90AkNU5he1GGNNi4oJkGPU3DkImXe2nQlsyXEApRL0G4GEpDo9ai
	4+pwwmARImmRO0a4DitOrPWGjr1vRGgYoMj50uRwSIe6lTqJ/aQzgj2507k7+ZJekhXYjB
	gJI0jhCMuVe2MyLVjNJFDOxyj49GYiOgxUNmc9IZFIpl9P5Nkw2r4i1hOO83DVegSZLwYC
	oE6mzOIZ1kTKHo6HeHmbgia2R3OdyWiXDVljTbxR3caAIeiYmktqZ/njjX6oFjFQduDJ0e
	gojXMwfsEC7nkUJWfTmZmO8QXbV9bva0DpVk8iO+M6uHHVtXOo16C0QH/pI5Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796575651;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EEE0RhKz70iAQlG0YQcwJ8T0dIPlagE4194zfLfL/E0=;
	b=ceffNZDSEUoqtntnmse1ZzB1cfMUM4cEABZQMYh1i9MIRBmySVqUAAtw1PU6Q9hkRoJcfj
	QbIcR2TyTCrbu8aoN0xEt/JToya7mBYBUBZdRVIgjBCefBvHDGJV1n0h1atecjl4TieF7L
	E6FPOQqYWVjWK+YPnSQh+OGNKtRfJiwKrhMDwVaeqaGWXFCzvAPMGEmgiw3K5AvQ1068ER
	fOGXa44nvWJKLs+WCCntUXN4ieetghvdatYBGFzN75yxpnPLQG/spqvTrR7NL32s+poeWl
	ns3PWqda3rEjDR7T/WXErpA18jC/o3HuwcxyWliZNmYElGrvH/CFtpo7S61I6A==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796575651; a=rsa-sha256;
	cv=none;
	b=D9CELKChxLJnMXa7hsFq+juuhy2LLoN9exK5ozjzczPOZfHryb3duuuuW06aFs1CRDYhux
	0EOEmebdmNghngwT7srGzqoS1gNP1LiXyRXlVQmog7Eo3Q7KPP44/qU3I+jKmnn5gQR54z
	/KNjNiFbNrQgGcRdyNSmbThXM5FFa6yZECMein7bia+FM2vT+1aK6lPpYk43H1bLacF+XS
	my9Z8tzBvs27kUE/dHUtZ1+PdngTdKeVxYSe4bgos0MiWzdNjB+tjoGB5HKDZo/9aML9Pk
	49iFolZaGtgtBnrc+aSPKP55YKHCzZRWnaPWzBXXgmJRdAkimrsn3ID5duPCFg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id F01311BF919; Sun, 06 Dec 2026 17:47:30 +0100 (CET)
Date: Sun, 6 Dec 2026 17:47:30 +0100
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
Subject: Re: [PATCH net-next 7/8] net: pse-pd: tps23881: Use fsleep instead
 of mdelay
Message-ID: <axWRokRxDkjQY4iR@pengutronix.de>
References: <20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com>
 <20261202-feat_tps23861-v1-7-7d8320369817@bootlin.com>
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
In-Reply-To: <20261202-feat_tps23861-v1-7-7d8320369817@bootlin.com>

On Wed, Dec 02, 2026 at 03:08:14PM +0100, Kory Maincent (AddSecure) wrote:
> The code does not run in atomic context, so busy-waiting with mdelay()
> is unnecessary. Use fsleep() instead, which sleeps for the requested
> time instead of wasting CPU cycles.
>
> Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>

Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
