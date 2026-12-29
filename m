Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534041;
	b=goP9jyy5MYnpKFHUx5vpRH/RXKGqkwAQAyyGk7ovz562Vr6cIJyiSJmI/zStWofAsHde
	 0Sjs07sb95VwioRR6edXo/1wn7iSahIf/OYeZCacpIjR1i7FfsdO1oiBLNzjewDW4cATi
	 V7fahcvH8MAHW6nFTUB8/nvQ6bgi/eZAdv0l+65mgVQj/9jLCu0XbjbQSz8C3bPnsZD29
	 4DUHWv9bihU77uBrkliZsEsB0pZCLIkjy0AuWOXfU6lbZYrx1uVxJNEN/TDyLvrmYH+ig
	 yz9UgkR38ia53IGAd9eVWRXI0lwyKpsn7pX1cgO05/swL/t77rxj2OfPh+lbKIkqByA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534041;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=jrU+0zxMwxdpIcru6SEFyl3/+bAe383QEn0THZzLLwg=;
	b=jHep+MqSL77pOz8cUBX6UDOEQ4bmWvIw45dSf8Gyj62n1teI1nBasJK7H8dDrwxUj9Rm
	 Ug6s161c2EOBF/5VbKHMoljWXUuGc0QyTBtp3VCTCIsblgUtfm9q45dR8i+ml8jOo+zxQ
	 /AmlZqAuIJA8jg7PA/QSRgNoFC3jVfjqA26kYBYQ7OuunqAF01K1GeecTkaTJeLFbw6LP
	 MP6sr17deJqHwVVt9pAdXEIBgN6al8giXUhXypkPGKeakIThwDhD/6LTB4+ALs0e8oh+y
	 cyFQvJGbdARlsG9guMPc8WUExrrv9KGs2Cv8BPZYUq9h8X5ypldSViXqmC2ZddZ9U/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=P86X3NZb;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECD9606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ECD9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=P86X3NZb
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 261394E41AFB;
	Tue, 29 Dec 2026 08:47:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D583160772;
	Tue, 29 Dec 2026 08:47:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 892D911550051;
	Tue, 29 Dec 2026 09:47:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798534035; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=jrU+0zxMwxdpIcru6SEFyl3/+bAe383QEn0THZzLLwg=;
	b=P86X3NZbttQx69IJwlgI3BBn/uUwRlRe8L8KFFa3RyIYXSqqoa7h3VowUTaA3r5Oco+O32
	P7oTE2S9shD9gnX1tOHpt044ELF2h+jV0aP6fYC6VdVHZNnlzCLYFEB8rCoFbQsYU7a22H
	hFHxnohboBU7RV6pmGG340aeGKH8izFzEadRWkyDC4f/tFnELIL7ly+/aDzBhxdmSkUJZr
	RJ2OjDbjSgKQAGEmEeqkNeoo5R4ZMRRR/i4Qf7yOvMQFDLwDjQrOC/zN6laesqu8OlUKvv
	I14ZSb6UZkLaenc8+3J4APv2oxZj4lYDCK0r5psKtcqkaE5Zze/E0gClWnzzaQ==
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
Date: Tue, 29 Dec 2026 09:47:07 +0100
Message-Id: <DNX33Q4096XE.1DZJFPGMEACH6@bootlin.com>
Cc: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <ayushi.makhija@oss.qualcomm.com>,
 <rajeevny@qti.qualcomm.com>, "Salendarsingh Gaud" <sgaud@qti.qualcomm.com>
To: "Arpit Saini" <arpit.saini@oss.qualcomm.com>, "Neil Armstrong"
 <neil.armstrong@linaro.org>, "Dmitry Baryshkov" <lumag@kernel.org>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, "Robert Foss" <rfoss@kernel.org>,
 "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Xin Ji"
 <xji@analogixsemi.com>, "Heikki Krogerus" <heikki.krogerus@linux.intel.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v2] drm/bridge: anx7625: Fix register access in
 low-power mode
X-Mailer: aerc 0.22.0
References: <20261223-latest_tag-v2-1-e95c93d5c976@oss.qualcomm.com>
In-Reply-To: <20261223-latest_tag-v2-1-e95c93d5c976@oss.qualcomm.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello Arpit,

On Wed Dec 23, 2026 at 11:04 AM CET, Arpit Saini wrote:
> The INTERFACE_CHANGE_INT_MASK register was accessed outside the
> Type-C initialization path added for minimal Type-C support.
>
> On platforms without Type-C support, this causes the driver to access
> the RX-P0 I2C client while the ANX7625 is in its low-power configuration.
> The access fails during probe and results in errors such as:
>
> [drm:i2c_access_workaround.isra.0 [anx7625]] *ERROR* fail to access i2c i=
d=3D3f :39
> [drm:anx7625_i2c_probe [anx7625]] *ERROR* fail to write i2c id=3D3f :43
>
> Keep the interrupt-mask update within the low-power-mode check block.
>
> Fixes: f81455b2d332 ("drm: bridge: anx7625: implement minimal Type-C supp=
ort")
> Reported-by: Salendarsingh Gaud <sgaud@qti.qualcomm.com>
> Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Signed-off-by: Arpit Saini <arpit.saini@oss.qualcomm.com>
> ---
> This is a resend of v1 with no functional change.
> ---
> Changes in v2:
> - No functional change; resend of v1.

"No functional change" usually means "there are changes to the code, but
they have no functional effect", which is misleading here because the diff
is exactly the same.

> - Picked up Luca's Acked-by.

So you v2 only differs in this. No need to send a new version just to pick
the review trailers.

However I realize there are 2 issues reported by Sashiko. Can you please
fix them and send v3, or reply to themsaying why the patch does not need
fixing?

Thanks

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
