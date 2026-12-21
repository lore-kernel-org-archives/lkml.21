Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871430;
	b=38yAHErxKEPLNCd5SwSD7XvpE7iaRfXP+wTYklgobRBJP1Bfczgg+o8Q4TGk5ksdOYZz
	 ODUf1UO7WL6Ay5Rbq0S+Bgzzjg//DIoN2yoR4xBSYgGTlb2dX009xjbkylp+31oSwiLcK
	 2HnoMAVP7YQXOeT3cM6BPMtM8MugUkZzFRil6X1OXTGqryT5EZC1bGu0K1IXPbDkGWbtX
	 0eiFmiWLQy7P6aw1zRtLqqlQ5FnHm8JV4vb7cB0y6OaBXa/SWYW4Exv1ilkYO0LE14+NV
	 kAYnPoRwe1Uw/s9gPFL7YKJPvVxwvWPtVocoOlODlDuYCh8qFM/e8lxhzN5VXpcUweQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871430;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=GANpaWHUG5kQTgbybSpbwFPdY23m+vML2fT8Ro8opSI=;
	b=WssaW3qQPcTWwLWGmlf6hkmFOq8vff09jQTEfbn3yZ2QN8M3yRTXVFqWj2X5k6WDUmEJ
	 26/6NrX6HVmpFRsVpyM1fxq+72IDV+qSPt8Igo437aKrUcU2uO5SnQxI7mnwIb9iWBQqr
	 smrvGp1i6byweelgZWTQ6q/4gPyKTbhB01oQr05XNCvTZ9DflJ1yrZmWplYVytphl6NeM
	 1YRmwMHr8NO0PSh9XCvh1NnQfHaFXxZ75p8/dXs2noBCwyQWRdVOInFN1u9yBhJ3axthF
	 Bafex26gOXk3pgCd0Y97NRZx/rqdTRenPhkiV+fcZzwbURSi1T/WkEzbdzCabEgc2dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=kFfGC3sR;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AD6606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18AD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=kFfGC3sR
Received: from francesco-nb (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 8A4CA287D1;
	Mon, 21 Dec 2026 17:43:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797871420;
	bh=GANpaWHUG5kQTgbybSpbwFPdY23m+vML2fT8Ro8opSI=; h=From:To:Subject;
	b=kFfGC3sRJZ3PUwnznW31fCJnieGRRx8PrOnHCVWlceWlsOsARornGVrGgkveQgQiB
	 hwaWpwLuPi6DO6fQiWHNVwjitn1abUtmUfacrJHRaGTn5KVjoyON+LXADa1yIoK7+9
	 L5F2twKQe2R6dee9G6hgmY6ScaXE81pgoiAEKES1cKaX8muLkP5x9KSitvf13wEBv0
	 cuB61ohvr8yHgjREph87E5QAj0Iy0gZoHMEiyO2VvSMVTXGav3fDOYR6oWGdfBW7uq
	 epoJTvpVPFp5a8nrxBCLkkMBnp2hpTK+6+GMy/yaNjsuT16s17xhYAson+TTxQshSx
	 /t5Jmqwt2CAvQ==
Date: Mon, 21 Dec 2026 17:43:35 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Max <max.oss.09@gmail.com>, Francesco Dolcini <francesco@dolcini.it>,
	Adrien Grassein <adrien.grassein@gmail.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>, Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/bridge: lontium-lt8912b: Do not generate HFP
Message-ID: <20261221164335.GA262087@francesco-nb>
References: <20250728150059.2642055-1-max.oss.09@gmail.com>
 <5bae156e-feda-4c7e-9e6c-7b2f672b438f@ideasonboard.com>
 <6f97318b1584081ba6fb6da2d98314ecf2706299.camel@gmail.com>
 <b1d2964f-9fff-4a83-ba7f-43a75b23d294@ideasonboard.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b1d2964f-9fff-4a83-ba7f-43a75b23d294@ideasonboard.com>

Hello Tomi (hello Max!),

On Thu, Dec 17, 2026 at 02:42:33PM +0200, Tomi Valkeinen wrote:
> On 17/12/2026 14:26, Max wrote:
> > Am Donnerstag, dem 17.12.2026 um 12:43 +0200 schrieb Tomi Valkeinen:
> > > Hi,
> > > 
> > > On 28/07/2025 18:00, max.oss.09@gmail.com wrote:
> > > > From: Max Krummenacher <max.krummenacher@toradex.com>
> > > > 
> > > > The datasheet of lontium-lt8912b doesn't require blanking during
> > > > the HFP period. Thus use LP during HFP.
> > > > 
> > > > Tested with a samsung-dsim (i.MX8 MM) and a tc358768 DPI to DSI bridge
> > > > as the DSI host.
> > > 
> > > I'm a bit curious about this change. I started looking at this, as it
> > > broke output with Renesas' DSI (rcar-dsi).
> > > 
> > > Studying the issue with a DSI analyzer showed me one issue with
> > > rcar-dsi: it didn't support MIPI_DSI_MODE_NO_EOT_PACKET, and always sent
> > > EoTp. lt8912b doesn't like EoTps, but looks like it didn't bother it
> > > when the EoTps are only in the vertical blanking. But when HFP was
> > > changed to LP blanking, we get EoTps after every line, and that wasn't
> > > ok with lt8912b.
> > > 
> > > Adding EoTp support to rcar-dsi helped there. However, I still see blank
> > > screens with certain modes, and I can't see what's wrong with the DSI
> > > transmission. So a few questions:
> > > 
> > > Where does the lt8912b datasheet say it supports LP-11 for horizontal
> > > blanking?

The datasheet says nothing specific on this regard, neither that is
supported, nor that is not supported. We know as a matter of facts it
supports it and the datasheet does not contradict this fact.

> > > And last, why was this change made? I feel using LP-11 blanking in
> > > horizontal blanking is a bit tricky with DSI. It requires quite exact
> > > timing calculations, involving analog HS-LP-HS times that are not at all
> > > obvious on most platforms. Does it really help with saving power? How much?
> > 
> > In the samsung-dsim case at least some modes didn't produce a
> > useful picture. IIRC the monitor showed output like it wasn't
> > able to sync.
> 
> Do you mean that without this change, some modes didn't work, but with the
> change all modes (from your monitor) worked?
> 
> > It for sure wasn't about saving power. I didn't do any measurements.
> 
> Alright.
> 
> Based on that, I'd almost lean towards reverting this change. lt8912b works
> fine with horizontal blanking packets. LP-11 blanking brings additional
> restrictions, not handled by rcar-dsi and, afaics (I haven't tested),
> samsung-dsim.
> 
> The behavior you saw suggests to me that there's an issue with samsung-dsim,
> and, somehow, using LP-11 for HFP helped with this particular encoder. This
> is just a guess, of course.
> 
> That said, the change is not wrong as such: lt8912b does support LP-11
> horizontal blanking, and possibly all the modes would work fine on rcar-dsi
> if the driver fell back to blanking packets when HFP gets small enough (but,
> I think, samsung-dsim would break if not improved similarly).
> 
> But my feeling is that LP-11 blanking in general is just more risky (wrt.
> drivers supporting it correctly) than blanking packets, and its only point
> is to save power.

I have not a hard reason to push back on reverting this change, but I
think we should not trade a regression for another one, no matter when
this is coming from. I'd like to do some test to verify if the issue is
still there or not. I should be able to find a little time this week
before leaving for vacations.

If we revert it I would not backport it to stable.


> And that said, if rcar-dsi doesn't support the LP-11 blanking limits
> correctly, maybe it should just ignore MIPI_DSI_MODE_VIDEO_NO_HFP (and the

In general, this to me looks like a reasonable approach. The tc358768
does just the opposite, because of similar HW constraints, and always
goes to LP.

Does this proposal works for you, Tomi?

Francesco

