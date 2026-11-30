Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050600;
	b=Y78ZouMojhVyw5mkiR8Xa6Qmv+BBNd6vkyrJV7ZEmudpUDc5SAo2xBCzdn2VFitJTlhM
	 J0lJDtqUdB9efSeW8lfi2Fyix2cFZZKziaOrhOgXpUMbjgNGNqAdq2ptR4R+YsY/29hqP
	 TtfF/15oPGrlewMawo4fUxzbBjSL7Ya55DgKKIWMZLQCFL70TPAD1MalvlizKk4RPTDDW
	 McCF74t0nUoUXF5EJWQ9QIVBYAaOewcHWp21Hyp/af5Inzn2p/O+QaZ3JiWJmPP38FlJ2
	 /kTP0L5HTMcccZUSWiJNQ22eWz0b4D23wktAS184/VfZqH5Y1mfMe9O8ZGLOlGhojBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050600;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=tJKOTWI8cV9XgGRmXaQLd7UMhBvLlb5Mg1TuvIbp58c=;
	b=os6wiAN4qHWQLXZuFB7At4yoh94j5OBCCmPyPLN1GTSweIGNPdzVah95m4z0kJUYInVB
	 X8vBwdczGO6QOIv43qNmoy3fn9m1OkOry6y4n8AAhZz53dDRnxwmoG7JCFEpbEOSYdwTq
	 trYuOg58UCKDDOSMAajS0mCymBVAMQ8o+sB/Bfbq0b91F4DBMat8eL02gtmh9IsROC/38
	 9mOEGJyMD0j+WA7XjIpUzWixxqFn1JswrhjvOHp62hrWtM5YLfl/DRHzW2A8f68FuXig6
	 u1fMZJA7FkQ51M/1fEx9ENb2qUG5gw7TYxEHKTbqpVmK88zp/qHgWBlVixVKprTyr4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhJ4r9tD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137D9606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhJ4r9tD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A3CC1F00897;
	Mon, 30 Nov 2026 14:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050599;
	bh=tJKOTWI8cV9XgGRmXaQLd7UMhBvLlb5Mg1TuvIbp58c=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=AhJ4r9tDJM1/b6l/NFJlD/UqtvL4MCRZQxJCaqmLsC9PwfHVZxub3SOmSd2kGAQBo
	 e4ZSLEVO+/sMRQs/ebJAZ26LKCW1kfOloxlqjiSWdqWgaqcc2OnoCh4+uHlgvXYOBe
	 5lsHIUYNmEePZmcvjGNrhzAGpT8RthN33fJFECvdtuutO92oics1korgTAIumTUFyE
	 DdY/yMwoTbiafCPcDRRFE5LJ0Tvg923j+lOXPv4Q9IwPYT5nZ1ay1KTQh73xDbpDjp
	 CRhomxkOeIQ8/bw7u3qbJonFEyN7Y7s6Hnegwn6rbEindyXKV+VZAz28PcEF+t5Gt3
	 w6Fir/CLR8+cQ==
Message-ID: <577516389dd487dba9976746b75e36d1@kernel.org>
Date: Mon, 30 Nov 2026 14:56:36 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: =?utf-8?b?SmFuIENsYXXDn2Vu?= <jan.claussen10@web.de>
Subject: Re: [PATCH v6 2/8] drm/display: hdmi-state-helper: Force modeset on
 colorspace change
In-Reply-To: <20261121160725.6344-3-jan.claussen10@web.de>
References: <20261121160725.6344-3-jan.claussen10@web.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, "Cristian
 Ciocaltea" <cristian.ciocaltea@collabora.com>, "Daniel Stone" <daniels@collabora.com>, "David
 Airlie" <airlied@gmail.com>, "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "John
 Harrison" <John.Harrison@Igalia.com>, "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "Nicolas Frattaroli" <nicolas.frattaroli@collabora.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Thomas Zimmermann" <tzimmermann@suse.de>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

On Sat, 21 Nov 2026 17:06:54 +0100, Jan Clau=C3=9Fen wrote:
> The colorimetry signalled to the sink is part of the AVI infoframe,
> which is only updated on a modeset. A change of the colorspace
> property therefore never reaches the sink.
>=20
> Treat a colorspace change like a change of the Broadcast RGB, output
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
