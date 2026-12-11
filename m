Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975423;
	b=jXeo2f7iiCWkI/V/oE5b6ZpiTn+bsNrLOOJ0SmOjL2CS+ART+DvOwOiOboA0rszGqY4S
	 OBDg9U6zkvNftPE37z2qo91YsfS3ixm6ASsXnW6FomBor2LAOvsItfFHg7ly1y6F1u35G
	 hOKUaS0q2eEtIQdEBfogHtldGALfIPUmzPXdq2fNQxKzTwggNXBa6shJSbYA2O7k4ebzm
	 3fUj1g2GoPGtJjyyfUdF9m2tl1mYvKltIqmOEAL7qJ2lZyj0qY/PUoaUx/Vr12xMRE2IB
	 8gzX8vJ+GpiCY16eUo8Zbk5JpXIpWHC+uys+WRHHTVb/t6U2rKdD6RneaRDqiXqYJJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975423;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=yHvWYskdARglUDNsRMMud+l1361A83DmJk8Ckxog4lI=;
	b=c/HnxPJVVBt5yXn93Um9ScnAMUx9sO2qTKU1onpZh0moxoIvAn0O8S088BTGqcKwwkMm
	 5XTqJs7+b8Fzt/v+SrbRDLbj0CW1zInmBw65Tl0MWAkJMfOlon63RvUTwAE/O2/lTs80t
	 zgjWh/iP9o2YHoNKP33+TMuE4CV/A4owvK8tyacTHqcN/ZshM6I60RVuYtGCM3Y+PtYpM
	 D+4lxz4y1yEVH3RkoADHJ6NxB8CBFjTqLbhSXFAUK682yYtaMYGj4L+oWTYt7QH7T5iwA
	 568Pl3JTZ8EUBIqcdqmVP4heiR1STiLf39Jr3jlbgKGvL1LcSqAXtobHjE8RiQklbFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U1++u5PC;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1D9606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF1D9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U1++u5PC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1514FC026F3;
	Fri, 11 Dec 2026 07:50:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E587D60223;
	Fri, 11 Dec 2026 07:50:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 99F0911ED0856;
	Fri, 11 Dec 2026 08:50:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796975416; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=yHvWYskdARglUDNsRMMud+l1361A83DmJk8Ckxog4lI=;
	b=U1++u5PCkdbI0c4bLcRPgd1CMUj4HU+hNsFvNcajOEmKRH/jzxsU+W4Gflu13+562PpTsu
	ct8BpdEHETvOXgCi+dT0wJs+7COm8hNZkRTM2Z8B7aOXpWsCCRo36rOh1S2tYaRZaktuv3
	Vf7VBgbm6VQncJ+cu+fVpMZtAh1EKsWhOu8TJrcKWnMV+3cz4swk1j55m2YsvQnIsWA6bV
	4eV+PRykb91zqcEH/DBHqLYLhFirEkqhkSnJc2LIP/t/de6Hnu/ys+JgLEykGxMGraWjfK
	Gz1SY8VoOmIMZddQ8DxQ7kjKi0s8DhLHo6hKtBJVGv5sMOXiDLPv2X7R4mTUwg==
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
Date: Fri, 11 Dec 2026 08:50:10 +0100
Message-Id: <DNHQMAZ8U1N2.119Z37027AKVJ@bootlin.com>
Subject: Re: [PATCH] drm/bridge: ti-tdp158: stop using deprecated
 devm_drm_of_get_bridge()
Cc: "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman"
 <jonas@kwiboo.se>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
To: "Archit More" <architmore303@gmail.com>, "Andrzej Hajda"
 <andrzej.hajda@intel.com>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert Foss" <rfoss@kernel.org>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261211064810.26387-1-architmore303@gmail.com>
In-Reply-To: <20261211064810.26387-1-architmore303@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri Dec 11, 2026 at 7:48 AM CET, Archit More wrote:
> Switch from devm_drm_of_get_bridge() to of_drm_get_bridge_by_endpoint()
> as deprecated
>
> Since of_drm_get_bridge_by_endpoint() returns a refcounted bridge,
> store it in bridge.next_bridge instead of next in tdp158 struct,
> so the bridge reference is automatically put.
>
> Drop select DRM_PANEL_BRIDGE from Kconfig.
>
> Signed-off-by: Archit More <architmore303@gmail.com>

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
