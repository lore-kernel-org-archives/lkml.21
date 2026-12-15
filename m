Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357836;
	b=as7ZK9RtGy1fv0sO8tKi/QD2No7AvJbeREfowpwNzV67+0iAtajMt4vDooPxAvy5vwF9
	 xH2u8tYpY9opYK3k+5+9rYHaqPZJ7TNtXMTfsgQgVqzVjOrFzarUImXFPnh4Rhc47w3LO
	 KHi1Uo3VYKPGkcalfFOcdqOZAQaTFNq9lgU2X9tu1vm77E1v2CZmLfid9tdKj2a7XwaKV
	 I+bjbTzzg9GfdTvimST2+2q0s1ymDHlVoAXF2C0I/zBO2qcYvO+2+9mifej7hl4Wl+G9l
	 0xL3SsGyFTsCyiwpntVmzboPM7Z4KXYIHWUdexiNJXJHyJuDtnHtGg+Tb08nboBEf8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357836;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=bien3ze7dkCqIupimOpTximwyxkJ3aLPwMd83e7RSiA=;
	b=kAPnRu10on8QoNoy6uhc8zVIKgMNPPRVv44g1sCOQnVAKJSsP/2FwpfDNZpDjSFSjXt+
	 AKKOJvaX/qTtaz33AWa5aaoHDiCRXubZxOagIM/k9DxpURqdMquwwF88D/rnCg659XdWh
	 a51yQzeiNsxCCVRcMFt/QiAqneVyxYOwG0psgFmL+Mn99Vs505inS6YiOv3C1sc4O2qjM
	 ZFifcZevcFHnr93+hiDfrPwYu88uF765qtdnU0+DOJcHRqIT1v8z2908cFraYiDJMi8s1
	 3E9IrMX+zVH7Oznk27x44/9ptkHNE3OEPATSa1q/VK2i0QfK1iS6SRS7BBrGlF8rYwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g6WkI0Ws;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D33606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D33606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g6WkI0Ws
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E8FEFC08CBF;
	Tue, 15 Dec 2026 18:04:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1C19D60498;
	Tue, 15 Dec 2026 18:03:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C3771103C1589;
	Tue, 15 Dec 2026 19:03:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797357831; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=bien3ze7dkCqIupimOpTximwyxkJ3aLPwMd83e7RSiA=;
	b=g6WkI0WslRyC2c3ws5xCqyTk63OBtNKqePi+zK3RNDL6HOCo1mC6Rsi4c/9A+K4nbWgKly
	XRxFOaBe8097/LHpe9UpM3qAMIQuuzlBXCkgepj1w4Z0FjtVfdtVPc05T6VDv4EK7uCcxz
	LeV12UnrMqy1vl0/+NWLpPU6sG3En1GwPPiS1Rn+cuTLBDkfzJU/ovfHJn8nXV3aODySK4
	1hyxUhlYtRlWvzIaiRSfiU3azNZ9eZkhBPLkv490Foaz95hNGS1VAW+AdhYO0a1UFtEZrD
	nj5z9wKZMgtBkHeYXQQgdfhS2g028DwvGbDWQfItL5lz4O9zsU56hssfViyJUA==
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
Date: Tue, 15 Dec 2026 19:03:38 +0100
Message-Id: <DNLI674LV440.1H70PVO8UOBAO@bootlin.com>
Subject: Re: [PATCH v4 20/32] drm/bridge: add drm_bridge_get_next() and
 supporting func
Cc: "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Thomas
 Zimmermann" <tzimmermann@suse.de>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "Andrzej Hajda"
 <andrzej.hajda@intel.com>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman" <jonas@kwiboo.se>,
 "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Inki Dae"
 <inki.dae@samsung.com>, "Jagan Teki" <jagan@amarulasolutions.com>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Jessica Zhang"
 <jesszhan0024@gmail.com>, "Douglas Anderson" <dianders@chromium.org>,
 "Marek Vasut" <marex@denx.de>, "Stefan Agner" <stefan@agner.ch>, "Frank Li"
 <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>,
 "Javier Martinez Canillas" <javierm@redhat.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Hui Pu" <Hui.Pu@gehealthcare.com>,
 "Ian Ray" <ian.ray@gehealthcare.com>, "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <imx@lists.linux.dev>,
 <linux-arm-kernel@lists.infradead.org>
To: "Maxime Ripard" <mripard@kernel.org>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261125-drm-bridge-hotplug-v4-0-822722850492@bootlin.com>
 <20261125-drm-bridge-hotplug-v4-20-822722850492@bootlin.com>
 <aw6jSCngU3hWVUsD@houat>
In-Reply-To: <aw6jSCngU3hWVUsD@houat>
X-Last-TLS-Session-Version: TLSv1.3

On Tue Dec 1, 2026 at 11:40 AM CET, Maxime Ripard wrote:

>> +	DRM_BRIDGE_OP_GET_NEXT_BRIDGE =3D BIT(11),
>
> Acked-by: Maxime Ripard <mripard@kernel.org>
>
> Note that it's going to conflict with https://lore.kernel.org/all/2026112=
7-drm-state-readout-v10-23-0259582d45a8@kernel.org/

Ah, I see, your patch is adding a different new op using BIT(11). I'll use
BIT(12) in v2, OK?

Luca
