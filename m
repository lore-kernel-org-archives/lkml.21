Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050700;
	b=fz3AjSYuNaYRgEq1ey46aM/biG4UubEaaEJic2ozszKLf2yds9IO4F8gdBEVf6La4ML3
	 dGcl/kmOEGRiHzcDaFI9Y7XV1VOLcuwYI3GZCGGPQWiTQoK4rXVIAsf/JAGES6M18C7R7
	 rxrmlz4v+FitVgaRW8uAzdlz5tm03D5B8/xduRzGbKmc9y9wPG3WsZiyv+XoEMmJbRzAx
	 cALci5QCcnCQ/i3n9/bwtNscjDJ5y9reELNOi91lcb/r50fQtW4XPY8QWuPqDu46rpQKS
	 88RTxAGsdcNwviQOKmd/4ub4eOEnRmcqJuKREJm1XZ36IohJ+g2ypL8bIYCebD0H4Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050700;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=nj72uDZtGr48bdIHCB4RuLlrK6fYA8XX9ElDRBzZ3j0=;
	b=bt8G8LMGkoJE9BRRodurnMz2xUKkylknby+3OamYtXfgyH8ItHugwDSf7r3FGNaUvK5q
	 1xfO0UJIWZdQPH1W7IBjCfw1U9q8NAGYjEG4GF9uIotLXBZZm/Vrb1hfffoiXMprTlxxO
	 Ld0kdpY87HqN1sEoKLeq0TcJMlZ1SzTFQHJ6dtTSXptXjR1IND8QYSTC7icxCn4+r/VxA
	 7igtlC7WR9qCxwc1hpD9Pnr+eFgaGMi8AIfqrqKx664lztjnZ+/BQdBD3ideNotjRzBg6
	 q7ZA0emgHVlbqa8hsihX9l5f37K8Z9BYg+y41RtA401KWKgGZHp+yKhQuQZltleQthQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LA5Xy5s/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F6A606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LA5Xy5s/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D75731F00896;
	Mon, 30 Nov 2026 14:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050700;
	bh=nj72uDZtGr48bdIHCB4RuLlrK6fYA8XX9ElDRBzZ3j0=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=LA5Xy5s/mlQfYzLYLgoNp1qkb7686uh6R89DaDMcxZfRahxNztjVE7kWqobexn6o/
	 7dX6G2YNDtcflMAuFDpZ+zPY1Pgu4FJNGsL6/P+UmQWTSeooKRjDhHt6rJAgk35oxj
	 Ltrl1ojWjY9RMYFwOsIyjAJrreVDixajblS8Zy6UUz0pITVR0eY1Io4Kz8tMzkzg1u
	 hqFf+Ky6K0khl+uFJS6Jcr13V+B1LWG5axr4/TJftPiIMpZhUQPDp9c/sCDot4GAMK
	 viEP4XJkWylmsfRYImMphB9ARVafDYNYOpPm9pxeFX7JUgSiJLLW1DC3/XeNx+1/VC
	 NNNwV9Et1G8ag==
Message-ID: <9c7cc2f32a96a91c6a8484f4f8bcfd3c@kernel.org>
Date: Mon, 30 Nov 2026 14:58:17 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: =?utf-8?b?SmFuIENsYXXDn2Vu?= <jan.claussen10@web.de>
Subject: Re: [PATCH v6 4/8] drm/bridge-connector: Pass supported colorspaces
 to the HDMI helpers
In-Reply-To: <20261121160725.6344-5-jan.claussen10@web.de>
References: <20261121160725.6344-5-jan.claussen10@web.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, "Andrzej
 Hajda" <andrzej.hajda@intel.com>, "David Airlie" <airlied@gmail.com>, "Javier
 Martinez Canillas" <javierm@redhat.com>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Jonas
 Karlman" <jonas@kwiboo.se>, "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>, "Robert
 Foss" <rfoss@kernel.org>, "Simona Vetter" <simona@ffwll.ch>, "Thomas
 Zimmermann" <tzimmermann@suse.de>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

On Sat, 21 Nov 2026 17:06:56 +0100, Jan Clau=C3=9Fen wrote:
> Add a supported_colorspaces field to struct drm_bridge so HDMI bridges
> can declare the colorimetries they support, and pass it on to
> drmm_connector_hdmi_init() so the colorspace property gets created.
>=20
> Suggested-by: Javier Martinez Canillas <javierm@redhat.com>
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
