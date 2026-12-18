Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607841;
	b=yKnTNt/8IaUqyRhbp3cRi14XPK30ucRKxsEF//fpm5ILskg6KNq9ZzfLDt4r1PsBZIgp
	 XiKoShHMBD17ohWQfWJucUQQzARw7aFM15+j8+A1qhg61ZjKklkLDZTO8hPAHUPCLYHeU
	 rPWcfO/QV73RtZX+KeGFelPf5KCeWiA0cqopHtTCJMNOSFs8r4eQxyjjCmVVmN0f4Z+CP
	 XpHZN5FenNnXBLqs0XKjkVohGe74uWIc2v9PBzzaKimZQCS8324hvgZeyc9FOqn4+Mudm
	 SXoPHoZ0AC3Xs0ylblSA7dZrmKQgHCcDSOzjXKFp+Sm5uex36rR/bkCA2oDFIwqZEig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607841;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:From:
	 Subject:Cc:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=+LaTu6W1F1+EqjVtTd4uxLdPnvcj/zOkjL32lMMyans=;
	b=tCIuJK053KqyjOwQK2pEQypPmYljAyAq5zm0bbgaEl0X/lH12rHrftkD94uZ9n4389ds
	 V0MGIBFGp7iriebZ5XjOcT2Rhq1m7pM6PHrDIWwLhlZKXSA0q6gA2/g2QinHVh6CveHyb
	 9zXbmsvlW95dfWBLYvJioaIgoQTAONYGhIylAo3qWgVqxOH0P1hb6RRoTEHhQeHCwSidR
	 qrPk7DOAp6zRAVU1y8C8qflQl/Z9Fql3/GLRgvv3uBnZ0YYwhJEj56CJd8KwUlsyq//Mr
	 MogydY3z10GqDyc56vVkkj2ETQlD2R39P1bdNJGhb6upQBY8Nt4WzKD9aR/ew0owC0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gvOdvtfv;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1A0606A686
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1A0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gvOdvtfv
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A8A4A1A1B35;
	Fri, 18 Dec 2026 15:30:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 76FCC6044E;
	Fri, 18 Dec 2026 15:30:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E6E72103C1017;
	Fri, 18 Dec 2026 16:30:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797607836; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+LaTu6W1F1+EqjVtTd4uxLdPnvcj/zOkjL32lMMyans=;
	b=gvOdvtfvwa2GyDRq7VM9VGnq7ecLhd/eb41Ytr1wYfsj0bdKjPE9Yjod0rr+rOb+XX5ueC
	xZQW7/sfiPAgW4f0oFxVJPmNhP7eOZp1MPjMG08waUioPgs8Q356r9+ofVzSu7JP9daLn2
	pmrAN3O+PCkh8RGdhQ5IQNHApYYxuorfFHiL904rud/IclwTFW8+fogTNv3uxrlRPDVK/M
	V5klh6zh1ND4fziX4sb2z1K1tXXO+/Nj9/fHdnyuhq9h0J02OuqfjQRdS0n+Vz9wOB/+CN
	JgJfoM0zqm4SIVBrPK4vfFtanEHQD2esbPaEGxi7BrL14QxdTQkGOGA+mUsQ+Q==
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
Date: Fri, 18 Dec 2026 16:30:25 +0100
Message-Id: <DNNYSIPRFU3W.3HPKOPUU7126I@bootlin.com>
To: "Arpit Saini" <arpit.saini@oss.qualcomm.com>, "Andrzej Hajda"
 <andrzej.hajda@intel.com>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman" <jonas@kwiboo.se>,
 "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Xin Ji" <xji@analogixsemi.com>,
 "Heikki Krogerus" <heikki.krogerus@linux.intel.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH] drm/bridge: anx7625: Fix register access in low-power
 mode
Cc: <linux-arm-msm@vger.kernel.org>, <ayushi.makhija@oss.qualcomm.com>,
 <rajeevny@qti.qualcomm.com>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "Salendarsingh Gaud"
 <sgaud@qti.qualcomm.com>
X-Mailer: aerc 0.22.0
References: <20260924-latest_tag-v1-1-7150d373f042@oss.qualcomm.com>
In-Reply-To: <20260924-latest_tag-v1-1-7150d373f042@oss.qualcomm.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello Arpit,

On Thu Sep 24, 2026 at 12:33 PM CEST, Arpit Saini wrote:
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
> Signed-off-by: Arpit Saini <arpit.saini@oss.qualcomm.com>

I saw no follow-up or v2, is this patch still current, or obsolete?

In case it is still current:

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
