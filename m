Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955889;
	b=LpMaIVufONKLoIbqVf7ykGgB/TQI8PAB2RnwHFwnIO7bpuAH4wzSHHA0K0A5nLdApBQE
	 psbawVfqlYjsT6GqIAKixWg8Xx1Rd4iNsEo3xz4sznBnFc/Aw01z8VrU4TC1j/uhFFJ2B
	 bOjGzLerN3LptyXTA0wKopkDomUEC2hIMdMoJnOuEyiZw1Od93pNb6IqoTMS6+3CQygfF
	 6kNylwKJSNyzGtop07TccsbEeqr6HrX38u4tdIXi59tkB5vlZAFdFo/aL7a66Mnduy8Zd
	 JpVOJs77gOGNfHPHk5e/wj+4bUNr7RN7hzTlfeTpeIRmwdy+L5mGJelqKDb73rQLq8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955889;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 CC:Subject:User-Agent:In-Reply-To:References:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=dg9DVfeOvokKvA0XVSHoQCiL9JCV+WfaY6UAcOCDvbA=;
	b=IpxhtvM9HZ0VHgzJgYWmKS0alG7QqqxB6F72Zj3sEWJT2WiWd2efVlNvjOiGi4UNCSjt
	 sKqEwGIwtIgjKEpEkmMpeNdEhT7h9+CXRujEFoCJ5bFpmU++tSp/6ENQbyzJm/r/IWTQe
	 EAeSpHYsBm9m4Y9gvjnceUfAf6Mt2Svb1HCwMoWs5WqNtm2Yf7hd9VlsfVZkxHEMZ0WBj
	 fyjvkJ1esMIU0o9kRTxBkbBrjOFNQvFYl33quf9RCUkjZYWvy44IVGxuqbWCOoyzjC3S2
	 kKQETxcP/fxKt2ltutWtuT2Rdt9MBjTDR1+a4FDH+tDF94wwMHjrNA9GhgYBWRMMrIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PistznXL;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B705606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B705606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PistznXL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 649041A186E;
	Sun, 29 Nov 2026 12:38:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 208D76075F;
	Sun, 29 Nov 2026 12:38:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B6C5711EA0D0A;
	Sun, 29 Nov 2026 13:37:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1795955884; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dg9DVfeOvokKvA0XVSHoQCiL9JCV+WfaY6UAcOCDvbA=;
	b=PistznXLjFahrLqDhD2/gZWqqubLpzooaifcUDl5MsZ+MxzoZvrjYohkbFM7OfENjw7w2X
	2z0KX45i9uSuRKroaP6PS0Ie3hPjuFnr6VXLHcF2qL/7y3qUCaKlED8R8Egfs3uory85DJ
	rmByNictWAWrTQy9HwRtD+r1Cf4yBL1DcmuBjx8UjCLrtQtNYd3QHUeVq90dPmPgu6ihRq
	DWQKoxg3vaB703B1zWMYtNscLU/qfLF43jUWLewpo0N0npaEHtbqFOMKE9sURyE8arWMI6
	29qFN/PfEqS/KKX87onwfzW9sJGOI1iv5l2OTxlipLy0Teo9ZSkIp1+ka1VQLQ==
Date: Sun, 29 Nov 2026 13:37:53 +0100
From: Louis Chauvet <louis.chauvet@bootlin.com>
To: Oarora Etimis <oaroraetimis@gmail.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Alex Hung <alex.hung@amd.com>,
 Robert Mader <robert.mader@collabora.com>,
 Harry Wentland <harry.wentland@amd.com>, Simon Ser <contact@emersion.fr>,
 Daniel Stone <daniels@collabora.com>
CC: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/7] drm/vkms: complete the plane color pipeline
User-Agent: Thunderbird for Android
In-Reply-To: <20261128-colorop-v1-0-dd79919f822b@gmail.com>
References: <20261128-colorop-v1-0-dd79919f822b@gmail.com>
Message-ID: <8B16DEA8-32FB-4720-B23B-32C8A360CAE6@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Thanks for the patches!

Le 28 novembre 2026 18:15:18 GMT+01:00, Oarora Etimis <oaroraetimis@gmail=
=2Ecom> a =C3=A9crit :
>The vkms plane pipeline has a fixed matrix, two 1D curves and two 3x4
>matrices=2E Userspace cannot supply its own LUT, do a 3D lookup, or apply
>a gain to the channels=2E
>
>Patches 1 to 3 fix three bugs in the pipeline plumbing=2E Patches 4 to 6
>add a 1D LUT, a 3D LUT and a multiplier=2E Patch 7 adds KUnit coverage fo=
r
>the 3D LUT and the multiplier; the 1D LUT gets its coverage in patch 4=2E
>
>The color math has KUnit coverage; there is no IGT test for the color
>pipeline yet, so the uAPI paths are not exercised end-to-end=2E

I am a bit suprised, Harry worked on some tests: https://lists=2Efreedeskt=
op=2Eorg/archives/igt-dev/2024-August/077102=2Ehtml

I don't have a computer on hand to check if it is merged or not, but you c=
an dig on lore to find relevant tests=2E

>The three new colorops are appended after the existing ones; their order
>is unchanged=2E
>
>---
>Oarora Etimis (7):
>      drm/vkms: add the colorops of a plane that is being enabled
>      drm/vkms: free the colorop whose initialization failed
>      drm/vkms: use the colorop states of the state being composed
>      drm/vkms: add a programmable 1D LUT colorop
>      drm/vkms: add a 3D LUT colorop
>      drm/vkms: add a multiplier colorop
>      drm/vkms: add KUnit coverage for the 3D LUT and multiplier colorops
>
> drivers/gpu/drm/vkms/tests/vkms_color_test=2Ec | 194 +++++++++++++++++
> drivers/gpu/drm/vkms/vkms_colorop=2Ec          |  61 +++++-
> drivers/gpu/drm/vkms/vkms_composer=2Ec         | 314 +++++++++++++++++++=
++++----
> drivers/gpu/drm/vkms/vkms_composer=2Eh         |   5 +
> drivers/gpu/drm/vkms/vkms_crtc=2Ec             |  59 ++++-
> drivers/gpu/drm/vkms/vkms_drv=2Eh              |  61 ++++++
> drivers/gpu/drm/vkms/vkms_plane=2Ec            |   2 +
> 7 files changed, 646 insertions(+), 50 deletions(-)
>---
>base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
>change-id: 20261113-colorop-693f016a156d
>
>Best regards,
>-- =20
>Oarora Etimis <oaroraetimis@gmail=2Ecom>
>
