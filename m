Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510413;
	b=qzQNpJIQxFj/6ZNjGGZ1g85c0/qbwS+dfLj3JTBFZWOvISiRLi8mcBCJXMb5qcxjHJG2
	 NrN0UlNyhBUji9EeZY1oB2IjjXgwRnPK8hgorRTEL/zD0FN9hTkcaaitkz0d5naFfTneJ
	 QjJox6Sjv/ViUyUcRNIKBMhTxI8IQCl4j6gZol0c8rfO1QQjlV906XbaDbauEXXqhocHw
	 Zq0MN1eu6OTa+oyORAdLcS3gyrXc6co7KVOsNl7AiRqbY9pgEIM4Lr2e8uWQMpD1ORmpM
	 H8ZK0eQTi+CQ5fjvZ6eI8pf+Emds+S7HEHsUj0jTLj3fVHAX1EWukVMUrkV2cpbMnZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Eg4hmTnTQue7Ol1oUKQ8spd/H1GHAwOon+2Qemr9ChU=;
	b=pRmUZ+dMkR2XLrqtq3ZijturPWDPBgeObw+TR9t4Wnp3MHNkBBHPhLoRckKEB+oZsLTG
	 KtbfJCntI5ufrcWKKCXxK4HYtUo1EtV4OS3MDhW9ASwhWkgwAr6mqmpB/PoBJ7xURA+Fl
	 mfusWgv8PQh7/s6DnLgk6itKilHjeFPtDSLbBZ4lMHYCdO0D3BSW6gRbjCeRZx6AAlrRy
	 7XqPN0OZmj7lN5PEmXMesDBrSrdSbL7+M4ecxGmIYFpEU4KSrBG74zVuYNP+m2t6cKl0W
	 Ajxn/DkanOVNNO5OcQm+7AaOuvdkwpXYFmYbAeZwdDhZHDG1iGvNYWwRwusMAVdvtUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dm7j7zbd;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897A7606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dm7j7zbd
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so334634f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510412; x=1798115212; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Eg4hmTnTQue7Ol1oUKQ8spd/H1GHAwOon+2Qemr9ChU=;
        b=Dm7j7zbdkTIntLhfl9R32S9MaW+7vfpURc19kEMYaq1d2tJ3K6M6ZWr5tdqY/+PIq6
         pKaCUWowB1VtXXXX13AiDTkNY9fsDjqwaiigjJ8bF9SUGWMtg/LTiCCK6SZYwEl09GY0
         Usr7PUyA3iD8EnTLKFNAQJUWU9bFfafpK5zdwLPQKEg62I7Bvs5uMNxKk4x0H+sayM7R
         iVjop4Ct7Lh3cr+FKaGYgDimo0wGvnSRnVlqAfTxkb0ZOHnKNUD+jjGgD2k8L8BijpLk
         BaQC5aI5nLezUbY0HsIOkOODW0UJ5PRDN1oWh+TJ9BBB65/srhilVnrfmDJY5Kmv+jgr
         z0uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510412; x=1798115212;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eg4hmTnTQue7Ol1oUKQ8spd/H1GHAwOon+2Qemr9ChU=;
        b=D5Y2Y1AC61ibnSCXqr4VW6nSfXUJ1KQ+cZf9TBa33VJFjdkXjbSeUUuNJ1W+SxbBuG
         Llv3EMpw/fRfWd12SIY3bQX+btL2JupyzhBVzdBo+KevAzg3r9+SbfGHwSy3cntN6oZy
         wlYNpU9BCrz9oKGBO7YIsft6EQM3S7Fno4uda7kANT5DTBdcLxvE1kV0ivuqsyHIS4wF
         GGEOn1dx1hM3x7dSXqEt9dQFa6916tXigxEoyonwTfB4CwQaUkR2wNDcvL1tC0fURHig
         HTNBK1uFt/5Pe0ZuHPS/cKIiAeiZEoMjQbGSAcFiXynI//ftm/r05aBk8/Eu2FjWnPDX
         lMrQ==
X-Forwarded-Encrypted: i=1; AL+hErF1ne7zDU4EEr7/I85mDQnqQ/VeYT7NliS+nlh5/ftiCWRo0oLz8s2dhJpsOyKfDfXp3H4LUJoYY0ZkrW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR/7z1KnyO+NqominjY/W7rSv+1MPfJQXBhAq5UonL029E8l+0
	q3oBzePvJBiZoeOzkY4kpHIXyE/rYhE7zmx5Ej0uaCnvx8wMOE1uxppv
X-Gm-Gg: AZFdTZdf8kboi6/vyTE43QjSBwsEEXRqHQv9lb2tFjgfoNIxBDDVOlaGRGlRlNzsvN5
	1Y8YLM5OR7V/kPTjPSMN5Y6jw4nQ3juSDLupiZJK5RX1OZ8bQUs2+6cxasWTWwySbTiAVnBC1o/
	cCwzuQnQ9LYwkX5Ejj8q5wCs+sfxRADu607AG0PEvgOcoeVed8Fyb+RCVri0aar9mAw1R5dFHhe
	8rylF0gn5kgdvP4oEugFunFPEgZGWAlGdcDSvStyUSJTLu/aY8zVnQIyFqYpid+sWLEQfOIoMtO
	3cdjDfaLExdu0yYlTWHXiMG258EGOT4iSN1zFA8DUpZgu0ONu+jaUDpV62VEijUpHTtGO7mmNuy
	hDPMmVzq3Zr5xX+eI9osfmT3Vi2yY8H19ic/lqSGAHAnX698/oE+hYftkZKlkY7pfLfCuBvD2rG
	U2SVuqW8soFs1/tQgD5/OIjBB5HMF1EAvvRiBUeCfvO5t3G8QfJDzMohp0fxkneB0dBNCBUtDLX
	g5fE6rd6op1MYdzCejwDtlltCgMfPUEIXxBv3r/LFGN64Vizgne5YvIukcp+z6bxbxtYZMOWj6W
	bN+Y8DNz/Q3efSkQXu7ksIaUVlOK0Du6jU3oxM5BXT7khGUGZo5vvXTdw1SnpLFbxbPQ8n4qyFi
	BvEU=
X-Received: by 2002:a5d:5e8d:0:b0:4e5:d5a4:a85c with SMTP id ffacd0b85a97d-4ec1f1aad83mr3484795f8f.43.1797510411421;
        Thu, 17 Dec 2026 04:26:51 -0800 (PST)
Received: from [192.168.0.7] (79-35-48-195.pool.dsl-net.ch. [195.48.35.79])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12750636f8f.40.2026.12.17.04.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:26:51 -0800 (PST)
Message-ID: <6f97318b1584081ba6fb6da2d98314ecf2706299.camel@gmail.com>
Subject: Re: [PATCH] drm/bridge: lontium-lt8912b: Do not generate HFP
From: Max <max.oss.09@gmail.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Francesco Dolcini
	 <francesco@dolcini.it>
Cc: Adrien Grassein <adrien.grassein@gmail.com>, Andrzej Hajda	
 <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>, Jernej Skrabec
	 <jernej.skrabec@gmail.com>, Jonas Karlman <jonas@kwiboo.se>, Laurent
 Pinchart	 <Laurent.pinchart@ideasonboard.com>, Maarten Lankhorst	
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Simona Vetter <simona@ffwll.ch>,  Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 13:26:50 +0100
In-Reply-To: <5bae156e-feda-4c7e-9e6c-7b2f672b438f@ideasonboard.com>
References: <20250728150059.2642055-1-max.oss.09@gmail.com>
	 <5bae156e-feda-4c7e-9e6c-7b2f672b438f@ideasonboard.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Tomi

As I'm retired I no longer have access to documentation
and HW. I added some notes below from memory and hope
Francesco can chime in with better information.

Am Donnerstag, dem 17.12.2026 um 12:43 +0200 schrieb Tomi Valkeinen:
> Hi,
>=20
> On 28/07/2025 18:00, max.oss.09@gmail.com wrote:
> > From: Max Krummenacher <max.krummenacher@toradex.com>
> >=20
> > The datasheet of lontium-lt8912b doesn't require blanking during
> > the HFP period. Thus use LP during HFP.
> >=20
> > Tested with a samsung-dsim (i.MX8 MM) and a tc358768 DPI to DSI bridge
> > as the DSI host.
>=20
> I'm a bit curious about this change. I started looking at this, as it=20
> broke output with Renesas' DSI (rcar-dsi).
>=20
> Studying the issue with a DSI analyzer showed me one issue with=20
> rcar-dsi: it didn't support MIPI_DSI_MODE_NO_EOT_PACKET, and always sent=
=20
> EoTp. lt8912b doesn't like EoTps, but looks like it didn't bother it=20
> when the EoTps are only in the vertical blanking. But when HFP was=20
> changed to LP blanking, we get EoTps after every line, and that wasn't=
=20
> ok with lt8912b.
>=20
> Adding EoTp support to rcar-dsi helped there. However, I still see blank=
=20
> screens with certain modes, and I can't see what's wrong with the DSI=20
> transmission. So a few questions:
>=20
> Where does the lt8912b datasheet say it supports LP-11 for horizontal=20
> blanking?
>=20
> tc358768 driver doesn't support MIPI_DSI_MODE_VIDEO_NO_HFP, so what is=
=20
> the value of testing with tc358768?

The patch addressed an issue we had with
samsung-dsim -> lt8912b -> monitor.
The other system where I had access was
RGB -> tc358768 -> lt8912b -> monitor.
So this was regression testing. It worked with and without the
patch.

>=20
> What video modes did you test? The EoTp fix on rcar helped with many=20
> modes, but I still see multiple modes failing, which get fixed if I=20
> change HFP blanking to blanking packet: 1680x1050@59.88,=20
> 1280x1024@75.02, 1280x1024@60.02.
>=20
> A quick look at samsung-dsim hints that it doesn't deal with the case=20
> where HFP size is too small for LP-11 blanking. Did you try with short=
=20
> HFPs to validate the functionality?

I only tested with modes the various monitors we use for testing
provided in their EDID.

>=20
> And last, why was this change made? I feel using LP-11 blanking in=20
> horizontal blanking is a bit tricky with DSI. It requires quite exact=20
> timing calculations, involving analog HS-LP-HS times that are not at all=
=20
> obvious on most platforms. Does it really help with saving power? How muc=
h?

In the samsung-dsim case at least some modes didn't produce a
useful picture. IIRC the monitor showed output like it wasn't
able to sync.
It for sure wasn't about saving power. I didn't do any measurements.

Regards
Max

>=20
>   Tomi
>=20
> > Signed-off-by: Max Krummenacher <max.krummenacher@toradex.com>
> >=20
> > ---
> >=20
> >   drivers/gpu/drm/bridge/lontium-lt8912b.c | 1 +
> >   1 file changed, 1 insertion(+)
> >=20
> > diff --git a/drivers/gpu/drm/bridge/lontium-lt8912b.c b/drivers/gpu/drm=
/bridge/lontium-lt8912b.c
> > index 3e49d855b364..760d89493276 100644
> > --- a/drivers/gpu/drm/bridge/lontium-lt8912b.c
> > +++ b/drivers/gpu/drm/bridge/lontium-lt8912b.c
> > @@ -494,6 +494,7 @@ static int lt8912_attach_dsi(struct lt8912 *lt)
> >  =20
> >   	dsi->mode_flags =3D MIPI_DSI_MODE_VIDEO |
> >   			  MIPI_DSI_MODE_LPM |
> > +			  MIPI_DSI_MODE_VIDEO_NO_HFP |
> >   			  MIPI_DSI_MODE_NO_EOT_PACKET;
> >  =20
> >   	ret =3D devm_mipi_dsi_attach(dev, dsi);
