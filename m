Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608347;
	b=p+KaXKjB4MvVwtbudH5D18Baeh4Fvd1f15dASvYfOFhQdcNCczf1rtFpu7E0P7Nkpx2k
	 dJw9REhpe47sd5Km8Iscuqm/1wBDLM/tTuZpeByW0oJh27TFE0TDyMihTWA/2EmnBDQ+d
	 xekkgq876uF1bjh28HeaGL8plXlsb1yEoCBRrcmg+/BojNQDdKEzpzUHCuQ9S2ZqnB/0C
	 2Gprw6iw6FExCjpJwmNT/TGfRPoKus3Z7b3mjh8Ysgy6CGlGJZCY+WzeszVAhBTfXWxjZ
	 vhnV2dq4ie+aT3DR/XDSkJuEOF/hmrhfZqfinpS/fuNNtZScfKn96i4D/A0KB1y29Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608347;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=CghAtepUDTupbwalofhXcNxcWhSkyDoaExmCOwUyw2I=;
	b=2K5lzwfwPPUD7yrV7AgdUna0jXlPVghqinD99EbO7ynsdIxjd+zXnikfQFWnKoQY0OqT
	 YcnTpjWl01OGIoToou0dySzvs5gS0cd5i+WUFqbU5lqgid/Mu/yWG6PnufvrzHX1fI3sB
	 5uY+K3yvNCNJJnQ90fBVhu1oAIe4H7dYSWJ8fHUYvAYw3oTO31bh2KF2WlGvA0a7GJj+D
	 2kSoaKCR+GxJUJM8rVyt4ESkv8zfHkleRAUbX4iOizixYWR/e49j+ep4mOiGCKGmf+ZSC
	 uov7kBmZXU0vNGhCN9JBwKw6eMDHk/K9Pi2Xdv40gWQ+g8spqDIIF99ObMU3KCL+MQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GjJf0H6p;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D25A606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D25A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GjJf0H6p
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 054E4C072B9;
	Fri, 18 Dec 2026 15:39:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EAC446044E;
	Fri, 18 Dec 2026 15:39:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 336FA103C1A19;
	Fri, 18 Dec 2026 16:38:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797608342; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CghAtepUDTupbwalofhXcNxcWhSkyDoaExmCOwUyw2I=;
	b=GjJf0H6pIzULq11G2I5XKajrOrwnQnd6QpxQX4HMCSpxcloPLGRExdO7viRys3c+IVdHSa
	uiYI0C2OwZedvDnQohIc9pR1I/vxdNltdAFh9t5o5xgGD3lnUXvvdJPR4xjD+LHEnj5CBl
	sOrtrCxtNFi17Rh32uOTbJRkgrGr3ZAu+eknYC/c7ogEqj3GF3STqtk5GEjbCCVCR10j4a
	5NeC90uXMWqLoSkQn6M6YpzVN/uhROrr6jcgVJ7KbyWwMWadrKmf8iEJHS5iqiVTLX0NVA
	D/txxMUUZlEDKSzbk2a/JOJ7xh3uIPl7yKOgLpoTP8IZ5KF1AnwfkSXfgPQxHQ==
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
Date: Fri, 18 Dec 2026 16:38:54 +0100
Message-Id: <DNNYZ0NE4J3X.2BR05BNASJIHI@bootlin.com>
Subject: Re: [PATCH] drm/bridge: adv7511: Accept S32_LE I2S samples
Cc: <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Olivier Moysan"
 <olivier.moysan@foss.st.com>
To: "Joseph Telaak" <joseph@telaak.dev>, "Andrzej Hajda"
 <andrzej.hajda@intel.com>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman" <jonas@kwiboo.se>,
 "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261116-adv7511-s32-v1-1-40ae8228db42@telaak.dev>
In-Reply-To: <20261116-adv7511-s32-v1-1-40ae8228db42@telaak.dev>
X-Last-TLS-Session-Version: TLSv1.3

On Mon Nov 16, 2026 at 10:58 PM CET, Joseph Telaak wrote:
> Commit 7c3127e4814c ("drm: bridge: adv7511: remove s32 format from i2s
> capabilities") dropped S32_LE, which adv7511_hdmi_audio_prepare()
> rejected, as the ADV7511 takes at most 24 bits per I2S sample.
>
> A CPU DAI whose only format wider than 16 bits is S32_LE, and that puts
> no padding between words, then has no format for 32-bit slots. As
> hdmi-codec's I2S_FORMATS comment says, a 32-bit format gives such DAIs
> 24-bit precision. Advertise S32_LE again and program it like S24_LE: in
> I2S and left-justified modes the ADV7511 takes the top 24 bits of the
> slot, and hdmi-codec reports 24 significant bits. Right-justified it
> would take the low 24 bits, so a 32-bit sample is still refused there.
>
> Tested only on an ADV7513 fed 2 x 32-bit I2S slots by an OMAP3630
> McBSP, where a left-only and a right-only S32_LE tone at 44.1 kHz both
> play at full level.
>
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
