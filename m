Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032425;
	b=hezjR00SdVMYyyTFl4uMxND89E3QXhNwKDSCzQjHWUgQBNRO3Tvp4e0carhvd2LhyBws
	 aLgsQc/ElZK6J2Fh0w1goBBxbBvA6fgs9G3t/kvLoqi+caIlrx6iKjmi2OdasfowrhQN/
	 E6NcRUu9+x3H6oP2oWoTx24M8xePNC4nthb9axUKhwP8jbI9+bho51FClpm6wMHWrXFDM
	 gNUnFj5LWgwYZCfdDb9LtF4gfDYuqT20gaHsVX+OMj4GDP7EqL5e0DKihq3TCwq2FpZN4
	 MRqBJdtJhlXex1tBF8QwxlLxEJbQ89IV39safcUWZAp2mtNjnIOZ5qD1PvxlffC+4+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032425;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=eNndQFfKuUi0Dj2y37lK1QQiIaY2ULQcZq372Uqz9u8=;
	b=ggsfF+M0X754/nlUFaI5wfvujqYwLpzUZBkSrG6eULfi3EbTZ+Ak985iDWzsejinbwN1
	 5KFm8he9wlaZoyVwkgtU5bryCE3o4ILISoqoGINEeqQTsnadTzqMXQQwaT0+pbwSkpSum
	 QtydmTyAPuadfLn6ZFJh07e/h7N6HfuCGFp5LzrVBiuz7Y/sJ8JLsKdaJNPiNlUXMRgxy
	 CTexCebaSxwtZpht1fu6U1Zo2jOIaEzPlnEreeagF+SRL8Y8dE6qo9OPz1sQmtVi8kln/
	 pemrGjaSRLSETPY8ZOgivEgn8DHNKQjc1BdW+kDudGkeOJ9qRf4fBt1RxAYofacgu6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oUHGl6iR;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B3E606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25B3E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oUHGl6iR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id AC84FC2AC64;
	Mon, 30 Nov 2026 09:53:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9AE6D6007C;
	Mon, 30 Nov 2026 09:53:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E4D4B11EA0D19;
	Mon, 30 Nov 2026 10:53:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796032420; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=eNndQFfKuUi0Dj2y37lK1QQiIaY2ULQcZq372Uqz9u8=;
	b=oUHGl6iR3Y4n4NbElzERxzZ2naBwkFpTAIds8DMfkHp85+/reaIDwJSx0eFVF+WhkjR98P
	KhMNBYM7rRlDZqi2+9MMK6/1FhmImfn97hP4IyYGSsrsQV904EDIojCaCtOPa8lSgvVzfC
	haW+4LpcvZiBdwh0aoi0GyuGVEzfzKE/MketqU1QNGPkyFQlpY3Fkm/wQmWj/iRiyAIABE
	E/zU/hHln3xt1Bxq+VpuXh4xFC1wOpTs/HszB2uCmcz0Lkuxs6Ne6+pTeiPUa0mQXrFK60
	wFLwKEe1FPZRx2jVqsIPVpQ5LkS+gP2wpfDD/+SlBDKE6eCNs5rjZDg0yl4xGw==
Message-ID: <80f86f05-c12c-445d-a7ad-e75888562081@bootlin.com>
Date: Mon, 30 Nov 2026 10:53:32 +0100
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
Subject: Re: [PATCH v4 1/4] drm/komeda: Use the bridge connector
To: Luo Liu <Luo.Liu@cixtech.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Liviu Dudau <liviu.dudau@arm.com>, Russell King <linux@armlinux.org.uk>,
 dri-devel@lists.freedesktop.org
Cc: Ayan Halder <Ayan.Halder@arm.com>, Andrzej Hajda
 <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org,
 cix-kernel-upstream@cixtech.com, Wuyi.Shen@cixtech.com
References: <20261130025520.766762-1-Luo.Liu@cixtech.com>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261130025520.766762-1-Luo.Liu@cixtech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Missing the cover letter?
Also please send fixes separate from new features. This won't be merged 
in the same tree.

On 11/30/26 03:55, Luo Liu wrote:
> Bridges following the new DRM bridge model no longer create a connector
> themselves: the display driver has to attach them with
> DRM_BRIDGE_ATTACH_NO_CONNECTOR and create one connector for the whole
> chain with drm_bridge_connector_init().
> 
> Convert komeda to that model, so it keeps working with bridges that
> have moved to the new one. The bridges komeda binds to in mainline
> support connector-less attach, so boards using them are unaffected.
> 
> Select DRM_BRIDGE_CONNECTOR for drm_bridge_connector_init() and
> DRM_DISPLAY_HELPER, as the bridge connector is only visible when the
> display helper is enabled.

Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>

Thank you!
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

