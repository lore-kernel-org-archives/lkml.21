Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527189;
	b=PSqQf2IT0hxQ3o0AXqdal50CknszHtZEwvafYgvG2WZinn7N0pXnP4R0DKfdj0LgtchK
	 goEsiRywAg966YAfwfNVfOXJtmlIs8mum5GdPFm9uAdQbvuq6fa5iUyDF6+FMx9TiTTkH
	 IrJ88bsc6y6OfY3MvqvlAgtABJROXE5M5yiXtkB4IJs1VuQv1PKyQKUQQ7Ux+ZLbBO/j4
	 bGPFYYYVzlpP6ZTJd5/opnpkrahuaLTLS8N46VXE23Erny/ZUbR8wZvBy5M9nFux1UIP8
	 +kzR4+UwpGYLsOtfo/3d4e4FiuAWmfVH6maKH8EpbHU++oYSJZmvByr+r7VKpBUI2VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bnJ9gbKjA3YUXEIbRIsERgO1f96ncxvjWFo7akEa90o=;
	b=DZ/F/5BswB+YK4BMQ/AoOhPDEo1I77l67yIovEPsCZLx9NjNgT6D3dLxduxJJspK9kkq
	 ZdZ7j0K9UCN1pbEJ4y0Z5uWl67VkkzbxfT99yDD7Lnz8SSYI90HabgCz8o6P1oaPJeqFd
	 ig0EaIqBYrzKMrBIaEKLofXky+11rRW30KrfRw3dooJQEjq7bwYsnZ/GAS+xdf0Fnl6d2
	 4vkeue42z4VG/ukFewR9EKuCRT0XvDwrXmLPeueOcHPCC2nodeXHR8mQbYwAV7KvAHrlQ
	 FBZ5kBv5S/16JBfchxqpzq0zNCeQjP2YjOfmj2Q7WzxuZ8jxF4piEsWpGzitbiJBb7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Pt1HpYAf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003DB606A31D;
	Thu, 17 Dec 2026 17:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 003DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Pt1HpYAf
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1C97A2001FC;
	Thu, 17 Dec 2026 18:06:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797527183;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bnJ9gbKjA3YUXEIbRIsERgO1f96ncxvjWFo7akEa90o=;
	b=Pt1HpYAfpqR16YHmXtYNisFA7stLV7xUy3qxkEhPPqVjl0VlneWRKNRbMujQyeD9UXC7Cj
	iP2upChDdVh/Fa5Cx6zX64PG6xG10a5lLhACIMfAwPRWVN5QaDPjH8WaVsZNFnYf0oWolh
	ZXUgaUNybQovkqz8TOowthgtyIF9IHWJm6SsVh+4hivZ5vfdriCCmbdmWiinPfqbP/ItHR
	X6hXCk+wKwrkY2XpwaQLs6wj6RIViV25wQhq8krdvs5KaL3DoylwM94fv8ICH3j4LfuTzC
	xFfXL09TSS/t9FuasSvaEUil9DflMOHRj/nssm3dmazzcYlr3Fnl689o3KawSA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797527183; a=rsa-sha256;
	cv=none;
	b=M/gOSi95cZWNO40htGAhyAb9fKMpKXB7biPP+lHt2oCo7yiQIRmYGfEqTHOBEFx+0LSu/d
	sEvQZv63rSgW0MOxtjlyI5HcfEYhCh3VKBoi6BkT66rLKfKKL048qa3VGEp8i1GzeiA66p
	cYwa4YGzpAWgyvX2H+y0bnkomF/ems0BlmCR5dTNaOyU5oZGp+DdEvuxle3uvJiGdz1mBR
	Ti2znZHsLyOyxi+ZZ1hai4WZBwhvfckAWu7PUO5dRasLJB5wat+YtP6GkoCsOUvOrGJSaz
	T5qige8iy9sJHDn/gxVPq6+e/0fexylqg/dbRCnRn0dEyVoJcNX/1MaGnTARwQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797527183;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bnJ9gbKjA3YUXEIbRIsERgO1f96ncxvjWFo7akEa90o=;
	b=HvIgLAuHRQ3OWX5R29QQcQ/XEAKNVByvXT1SDlMRaF3lrlrsv4NKIj52arsAbAq0zsZr+/
	MfaTOYuBSPThzUG2x/DvsCkIe2bmfWnePXLIaB5u1xCi19hpoIX1M3qbwxnGRRien/pAqb
	lHyHamMXJKi9SCsPPOaNHAcpu2nm6T2NHn450M6UIPJO1lD5qPvRBj5NdkfJlKLbpxivHW
	AI1cC65gdWl1ukDoBgIHsp/yNNMWALT+MV5yxf0M7OQDdczbMT74Noe8LohsB5rJuLgjyT
	xRwORLcNdrvWydvDFTl4p/L7lvTqhv1ujevQv20qtSmyWxeP9EhIdEzVzODvZA==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 012AB1BF719; Thu, 17 Dec 2026 18:06:22 +0100 (CET)
Date: Thu, 17 Dec 2026 18:06:22 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Carlo Szelinsky <github@szelinsky.de>
Cc: Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 2/4] net: pse-pd: hold the PSE lock when a PHY gets a
 PI
Message-ID: <ayQWjpwuJZ_nGve9@pengutronix.de>
References: <20261212203813.2704048-1-github@szelinsky.de>
 <20261212203813.2704048-3-github@szelinsky.de>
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
In-Reply-To: <20261212203813.2704048-3-github@szelinsky.de>

On Sat, Dec 12, 2026 at 09:38:11PM +0100, Carlo Szelinsky wrote:
> When the first PHY gets a PI, pse_control_get_internal() reads the
> PI's admin state from the controller without pcdev->lock. All other
> driver calls on a registered controller hold that lock. So this read
> can run in the middle of another operation on the same controller.
>
> On pd692x0 a command is a message plus its reply, and the driver has no
> lock of its own. So this read can mix its messages with another command
> and fail or get the wrong reply. It can also send a command while a
> firmware update starts, which can break the update. Together with this
> patch, the commit
> "net: pse-pd: pd692x0: set the firmware state under the PSE lock"
> fixes that case.
>
> Take pcdev->lock around the read and the update of
> admin_state_enabled, as pse_pi_is_enabled() does. Before the commit in
> the Fixes tag, this read went through regulator_is_enabled() and
> pse_pi_is_enabled(), which takes pcdev->lock.
>
> Fixes: ffef61d6d273 ("net: pse-pd: Add support for budget evaluation strategies")
> Signed-off-by: Carlo Szelinsky <github@szelinsky.de>

Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
