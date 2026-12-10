Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899316;
	b=hRGVOnXqmgm9wTQ1QTsKTf/ErSnqWzkvzE9rlj5TDP9bbPJYH71gthKHrCL9x4cho771
	 dGflNcpgpAHZLcpt9kcB5NWUMZGp24PTOKXlZUpWCl4SL7txG4KlBUmr+6VLWevlNOFts
	 mf2o/j7a4IxB1IbdIzzG7merG7z+5EnBWIuCI8hBOe3+BCjSNL5jJd1+pmNS3rmLeskXt
	 aEEVyDxfCW3TtuDgdBCRoSAvI/cxuSr8DvewAE8a0cY7qSzbzS6VVL3mbDR4ZHCTcgB20
	 soj5XyzDISLLmoVYSw69dxULLNADAuQMZlFCjEL9vMQtlJ1hQqhU9IAM9h5t6FISf2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899316;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=H1DZL6jskfH9bs+h9QagKbTPIgMH7723XOX8kntep2k=;
	b=4xXNb/iiPGV57nJ253pc+KureMXgeG4pKiNJuCfcAjxhe7QWftDal4VtF2bI22vw6eZn
	 63H6NybZLpwlMSA68wsoUFgsDZyuBGXiCz4q6ViWB3Mb4gNK8im/ZdA9DqZEM07XaHe6s
	 CCmXKJdYyyJ0zrSL1Y7lJnjqNqGqwvMLm6a7A6nYRvYy9s3z1lPofHzuHxrGP5iS1wKzg
	 nYVSRe3dloR9Z7P8Co2LWIIFy3jsdhJpWE6/D7tmDSm2JailrRBrMRcfPZL6xB6uBD6RV
	 m0fo5DC0vYrgPfpqt58uNrHe/38SEV6N920+kBnPZMSZOl7mKjN/F/AjWNV0BA/TTgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQ8Q3gi9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D74606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQ8Q3gi9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 059821F0092B;
	Thu, 10 Dec 2026 10:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796899316;
	bh=H1DZL6jskfH9bs+h9QagKbTPIgMH7723XOX8kntep2k=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=FQ8Q3gi9kaDNi5PxgZFNj3foigG9tH0ixetJwppp4hcUBywnsVhk3dXvcElrMYtLE
	 2B7miqwyAHQNVwrDu25RlOQRUy8gugE24ggTOYx6nqmb7G5PAMizJxiHoDbQ0PUlyU
	 DPmbm0EXrOHx1sI7b1+9t9q9c1CmFI749jJ8zRN1V48q3C8QJj+D17gc5T7XxTuMWx
	 dDH1Ko38FOtw0qYDzfYZq9dTBJkMW2QlyoClUIX/R8DgkI+fSgOxIlPbpk/uzifBIC
	 Yds/snqAGeXRiBs9ihKKbWkC2/s2bRjoJwKsl6Fw9mnQAWLBFIeek4dKL/sqOk/p/E
	 7NPWxSygY4V3A==
Message-ID: <c1be8df1cbd2a4f50cc4288c1c4e21d3@kernel.org>
Date: Thu, 10 Dec 2026 10:41:52 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: =?utf-8?b?TcOgeGltIFBlZHJhemEgUGFkaWxsYQ==?= <maximpedraza@gmail.com>
Subject: Re: [RFC PATCH v3 2/2] drm/panel: simple: Keep the enable GPIO as
 left by the bootloader
In-Reply-To: <20261201092651.240295-3-maximpedraza@gmail.com>
References: <20261201092651.240295-3-maximpedraza@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, "David
 Airlie" <airlied@gmail.com>, "Jessica Zhang" <jesszhan0024@gmail.com>, "Jyri
 Sarha" <jyri.sarha@iki.fi>, "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>, "Simona
 Vetter" <simona@ffwll.ch>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Tomi
 Valkeinen" <tomi.valkeinen@ideasonboard.com>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

On Tue, 1 Dec 2026 10:26:51 +0100, M=C3=A0xim Pedraza Padilla wrote:
> The enable GPIO is requested as output low at probe, which turns the
> panel off and blanks a splash screen the bootloader left on it, even
> when the display state is read out and kept.
>=20
> Request it with GPIOD_ASIS instead, and set it as output when the panel
>=20
> [ ... ]

Reviewed-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
