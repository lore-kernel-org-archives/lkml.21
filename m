Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223003;
	b=G4NDm24hwFCJ9MDxWoHzgG80HTeySrqO8rLZDwXvK799dF/a+LLw0WTRShIHSfUrz+9M
	 /HBI5xq7gtipJhZesZPI7AdaEpu4cZMLEuumAG6MdWQy+bUQX4dv3184dNczIxrgO+oBu
	 s5juN9G36JeGLolTdcZ5y7etnzVyyq2k4DoxJ2r58QChiWRkYvHgVpOWSrDis6nVBjhZY
	 y5yIAInQBmYNuqqWpZA2WPkwUkj6lQP367LHBqvjnLPisiGxA/5hu27YPYPvuyNt7vKcN
	 yDTFdP0Q+NCJ6dUlVuHpzrl3XjmYho+Mh2IMyxWf3+6bkyu3sjP3BapRsiWpIV6bVZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223003;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=IT+CS3Tkl3SxKJGY2nSJ1EM4oIqDYkiqt7MLfedqwWc=;
	b=D1npWQrKNAijAsA8LjxvtoR7V5z5LMQdINMlz14s+uL3pseLCHN143pfNUCu5YJhewK3
	 SxUg2M3WMF+755EvQRnfX/soohgdzlYA4tWizVYrs0i6pWoU2Dvv+0y6Jpd18iXS2ANH9
	 GHuybdHoU8HdoWO+2PrfrbnOALzM4/aLU2YwJkmRj6M0nhwvLseOstUE07qpXIyb5uRhG
	 NQ0ilZ+NaIqBnFQ+sdx2gQRGIijgRzzSGg/Mu+wm5OJYlG8BGb+ONmDdGMJ1eGGa/mifd
	 IYRxosOV+mVzPZyFo16tZnkjGNTWvdSD3BLxBYf7OXg8hN8NDYqiBfifDqPVrrWI1IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cXaAQSJ0;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D3E606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D3E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cXaAQSJ0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1F1111A18D2;
	Wed,  2 Dec 2026 14:50:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E02F46075F;
	Wed,  2 Dec 2026 14:50:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A92E611EA1BAF;
	Wed, 02 Dec 2026 15:49:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796222999; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IT+CS3Tkl3SxKJGY2nSJ1EM4oIqDYkiqt7MLfedqwWc=;
	b=cXaAQSJ0b5u/MB5mtEfDz4IAI41mBhLpqTRtlahyngzMsJ8AYrcwKITcRU39Ip0WPAXky1
	PATMy3Y7bHF+e4lLFtXKnXQOP1Q5z4/uQa8uejWmhgUUA/1XECTiY06xYRhVTsg5mqLU1V
	uDhzeRt30fC0Ws3AnRjJB3a/egI0R3ojKeUnuB80GM7c7Df4Kc5xR4rH7dtYO6xJYzsSb9
	8KJL45LHOtjsLQi64aLLJsG//MB8/osMITe8S9sbwSFgNUk7Biscfz1ZR7WqRQhqFa1BLS
	m6ZEZE31f0za7GMGOm4kkcTfEAWx+oasoE7TgxcPbl0xukyw9Dw9BH4R/eps6Q==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 devarsht@ti.com, u-kumar1@ti.com, sjakhade@cadence.com,
 Abhash Kumar Jha <a-kumar2@ti.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Laurent.pinchart@ideasonboard.com, jonas@kwiboo.se, jernej.skrabec@gmail.com,
 s-jain1@ti.com, y-d@ti.com, tomi.valkeinen@ideasonboard.com
Subject:
 Re: [PATCH] drm/bridge: cdns-mhdp8546: Power on/off the PHY in probe/remove
Date: Wed, 02 Dec 2026 15:49:52 +0100
Message-ID: <PPfGxPlCTRuEDi5coBwaRg@bootlin.com>
In-Reply-To: <20261124101747.2432344-1-a-kumar2@ti.com>
References: <20261124101747.2432344-1-a-kumar2@ti.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

On Tuesday, November 24, 2026 at 11:17=E2=80=AFAM, Abhash Kumar Jha wrote:
> The driver currently calls phy_init()/phy_exit() but never
> phy_power_on()/phy_power_off().
>=20
> Follow the PHY API guide's recommendation to call phy_power_on and
> phy_power_off along with phy_init and phy_exit respectively to be
> compatible with different PHYs.
>=20
> Signed-off-by: Abhash Kumar Jha <a-kumar2@ti.com>
> ---
>  drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)

Tested on the J784S4XEVM TI board.

Tested-by: Benjamin Robin <benjamin.robin@bootlin.com>
Reviewed-by: Benjamin Robin <benjamin.robin@bootlin.com>

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



