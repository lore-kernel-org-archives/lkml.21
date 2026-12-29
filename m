Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534602;
	b=Iq3wm34vX6oVICpggltaBhUnSlRN51B834knzEArrWrdqy+jzdUDcrsIUvRA1rSG3nqc
	 hZzjkD//cwALzqbYSrFwWF/X6YMIAoZqo+BCgDfp47ufmsUsZRl2qjKZuzCZSoWFt0698
	 JOE287Lcl0mRAdQHHUray+1ZPt46feTujQSKyDuGpU45GlF/raIZcbqVRJk1vuSqgcvo2
	 ZM7fjyVLm6KUQdnJOjdlnoelniOGeUcLYHe4iuBOlIiIdlL13Wlb+qeWD0YNurv6C2q8+
	 nqJDWYMFQhQpVwEQO3el/QVT+HP3vzBrOkrqfkhB0QHB3opyIII/lRR+rlVJ0ybx4ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534602;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=NaQzlcs0iUxWZB4PMhLelXa8ssdLz+5ifZI+dF8oyGc=;
	b=rOLgkaXjwEHw/TrJl4vH1qjLRUfpl2PihnIGZgdwroS+3rcJ2gZu+tGxyQNkvoXsbPzH
	 gmHO+SUgJB7Tz5qGw7RIKsl73EoEeDQ/GMrPFC9B1dpgfbubtlxWMmEfqDC9PDsgCKgKX
	 eBfh4NV1GqUeA261JrlNPk/TSy+WiQBoSyezx4grsX2IEVMB0aMGtUprPIUainS1EcYcE
	 lUbNBoNdMQgyFfAkzLgzlhe1wjp06VoveerMdFuRgMbT/gAPTWeR55C84eU4tuJDbrq3n
	 P4hk0AQOhA19oatGUueaQzstLMwQBZQGZ7FgTy+r4lqwtonmjDIOeswMqzsYLwfPXxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DLw7sIod;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D78606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D78606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DLw7sIod
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2D8D74E41B0E;
	Tue, 29 Dec 2026 08:56:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D960160772;
	Tue, 29 Dec 2026 08:56:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2C61B11550051;
	Tue, 29 Dec 2026 09:56:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798534598; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NaQzlcs0iUxWZB4PMhLelXa8ssdLz+5ifZI+dF8oyGc=;
	b=DLw7sIodCbDZ1eJR4IYI0oO0s3Y83R0mFiRbIbof9aiQG05J/+lDIabscKnQxTeZNFHs9j
	xBva3b2P9NBO8tuoAJRD13oNLqZqOyAmJrFmQ75Mxd5VX3xUjyEo79BZHHtDIkTwIpNXOC
	uhnpqY0lQdM2eyUPBbUex12FHSH8OnfuAvkmIrUJlwymUNvDZiMza+0+CylXgQqkqkzqd4
	XwfnJbVBMPlrk68RWCV+0NpiXGrivF1X6piLxxYxi5UP4SdOl+RKoJApTXl4ACFLy8GeXu
	YgVRVXKpOMd6Zm0a35djM+r4Z3jp/sZWghkuZrVR0asjUd0xDI+VFv2bs2yaOg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 09:56:31 +0100
Message-Id: <DNX3AWV351I0.ROIT4KYHE995@bootlin.com>
Cc: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>,
 <hjc@rock-chips.com>, <heiko@sntech.de>, <airlied@gmail.com>,
 <daniel@ffwll.ch>, <dri-devel@lists.freedesktop.org>,
 <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>, <linux-kernel@vger.kernel.org>
To: "Sasha Levin" <sashal@kernel.org>, <patches@lists.linux.dev>,
 <stable@vger.kernel.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH AUTOSEL 7.3-6.18] drm/rockchip: rk3066_hdmi: Convert to
 devm_drm_bridge_alloc() API
X-Mailer: aerc 0.22.0
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-439-sashal@kernel.org>
In-Reply-To: <20261221171316.1184659-439-sashal@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Mon Dec 21, 2026 at 5:55 PM CET, Sasha Levin wrote:
> From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
>
> [ Upstream commit 5c0cdbee4fa4a621f871d6dc825e759db08a1a4a ]
>
> Bridge drivers are expected to use devm_drm_bridge_alloc() instead of
> devm_kzalloc() for allocating and partially initializing a private
> driver struct embedding a struct drm_bridge.
>
> Perform the API conversion and drop the now redundant manual
> initialization of the drm_bridge funcs pointer, following the pattern
> established by commit 9c399719cfb9 ("drm: convert many bridge drivers
> from devm_kzalloc() to devm_drm_bridge_alloc() API").
>
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
> Acked-by: Maxime Ripard <mripard@kernel.org>
> Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Link: https://patch.msgid.link/20261001-bridge-alloc-conv-v1-1-f0a1fe040a=
86@collabora.com
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>
> LLM Generated explanations, may be completely bogus:
>
> I've finished the investigation and am writing up the verdict. In v7.3.6
> this "conversion" is really the fix for a crash when the RK3066 HDMI
> driver binds.

Uh? I'm not aware of any bugs fixed by this patch and I don't see why it
should be in a stable branch. It's converting from an old to a new API, so
it's a good patch but not a fix AFAIK.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
