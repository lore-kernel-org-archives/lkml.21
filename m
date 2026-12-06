Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575610;
	b=2dn3edxF/NCZMNPF1AlUmyNszdXe/G8bxtnCivMcpKwy90ebo52AnolHNe1h9cW8i/6a
	 hYPlecP7eefPnvaptEPkdsp/pqTRhrPS4L9JTMnDNBr5zyDIwRYkRJivW+Jyufmr7XMnV
	 6NXNB5MW4c2BVb2Zw6LRqGppNtPwVOY/YdGwt1lekwOgRswCd+7tziFAcOfNjYDZ9lKfC
	 PMh8PqccrWzy8InF4Ai/uzVdafdDTAEi7vNVoJ8+/Gw3O1n7h/iV3/ah+vQvKBhu0dfZt
	 rGZ+6J7UDhHn78I/W+OOoPXxvOt8cS7RbQ9/CsXPy0PCFxl2ZWelWg/VXgRK+qY4KPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=J99GAnp7o0RpiEw8zziRYKaShPzRNESoelEDq/F3Hls=;
	b=E3xNGFA/wJjytCS80Ari/SFSo5aRK1rCx88DPgXflgS7JreSqNHmcPnJXQQ6XjD+iqwC
	 i3oVoySYNP2gfBwAnlDjdfucsovn/CKQpbJd62dgqrw680994dKOELRmdh0zAPrYaz2qO
	 f0RbX2MW8dm51/GbiJ8faQZFa3kCe4LIgXul1vXVKd2U5/zyHkpYjLOjXGmh2dTfQua84
	 aJ4Piu9Eb2RxO7tXxRlrYJNu6qlGOBkqt07NiqCJ0CD6i+tmyri4e7D+32R0lVZEMhfWf
	 YgVk7sAOZjnEglUr4Z0eBzr6mMpz/kExEC8r0XV+3otKevPdQEx8jMsD4c+JRVkGANw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FAz7r+F6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EE3606A33F;
	Sun,  6 Dec 2026 16:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91EE3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FAz7r+F6
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CA444201E6E;
	Sun, 06 Dec 2026 17:46:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796575607;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=J99GAnp7o0RpiEw8zziRYKaShPzRNESoelEDq/F3Hls=;
	b=FAz7r+F6sgklT1xdDnhmDzmIluPfm5GgP8YXT1PKYLzGtJ9K/su7j4tS0sllFdpuS2xCev
	eZeIetTXEYSAJEA7EDili4KKpVFktXGZr0XfQZQPuCaetdNRO2hIVfc3j8V2KLN9GGxL+M
	jgrCFljk2d/gunnGEOR94qGmJRp9HcanuFI+RlSnVA+U9PFQzXE9DIqsHh8gAJ7iNjnaOh
	a4/q0uZsg2DW7YlIWcDfpWWmf7JDiESJ+CPLkzjft25ifL8ejXF/5lfq9hhtoMAtzjTzt9
	vrh+Og+LAEIwCZKCQcEzz5rTh1yeQpEkk4RvLJqwah0VDwn5dtf78jaZhxM6EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796575607;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=J99GAnp7o0RpiEw8zziRYKaShPzRNESoelEDq/F3Hls=;
	b=XoK2XlEySyfpPYjXrfV//qjz41/cWcmdvDtj9Qhzj2QVX/ASGns1UQZPYGA1734IkrCwTs
	7galVuZ5WXe4sgGwR2yQZ+UC4A3JVM/suKAsKKBXRyT1tnfFJTHxKm4sOkhTsG8bb8XJGr
	aK9/326Kx80qb70euV2Yh57gkj+LBHfhBDQaF05sht/P6vjCSZwCzBB22lEGy3xm/E+X4w
	npwfEUr+HwxyWCKTQIWHddRiuH6TwK9PRkqoEYjCUzYacSBxZmjaMrmg0OppJVrhJDxYJB
	WHVKivtuQ7tAXOaL8gVLOJEcZBgbzhgPH1+WprIwuNRymiXpdH6sDV0nwxbAhg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796575607; a=rsa-sha256;
	cv=none;
	b=SEdmxDgJS0ocROFXzZnbe3x2U3m+MkeH2b26QOGSjiGxQcKMy0kmmKvMnr2Fo6DT08/3nC
	8HrcCc7+C/UcQmISJPeAHyvEuG2rdfLkDfZRo9DkszmMkzr/XV6sDyHRpBNQP24qU1Vg+6
	/QsLFX10yCzm98xqMHNUetj+5DEx0frso6V+nIRUtGOFnt/CJWD7BlRcdkW7bH9k2lo0ea
	dU5PBArPaLSgyHwiTSQlUP1LL8thMmDHE7HkxwBlZ+sST3SXRyS9ssAJqgNuyFxfcL7JaO
	p4LJTOOhOrMdIV//qoU09774tGkbg6+cK3HmmhBhp17iHhYd/YdmhKiwkT/IGQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id B55541BF919; Sun, 06 Dec 2026 17:46:47 +0100 (CET)
Date: Sun, 6 Dec 2026 17:46:47 +0100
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
Subject: Re: [PATCH net-next 6/8] net: pse-pd: tps23881: Factor out power
 policy configuration
Message-ID: <axWRdwYviz_nqfL1@pengutronix.de>
References: <20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com>
 <20261202-feat_tps23861-v1-6-7d8320369817@bootlin.com>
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
In-Reply-To: <20261202-feat_tps23861-v1-6-7d8320369817@bootlin.com>

On Wed, Dec 02, 2026 at 03:08:13PM +0100, Kory Maincent (AddSecure) wrote:
> The sequence that enables the manual power policy and then programs the
> power policy limit is duplicated in tps23881_pi_disable() and
> tps23881_irq_event_over_current(). Factor it out into a new
> tps23881_pi_conf_pw_pol_limit() helper.
>
> Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>

Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
