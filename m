Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599259;
	b=ijjTPHlwIxl6cVFfxlASee6MDblSvp4qm5SalNbsfhFwknbUx/EZIMFZZbdCkBwNhJNI
	 r980N/Uu/1AP8DGK4ywapx7S0gJ2TIfx9CSLYUP8trENX/sHB1VZgRz+dmXaQrz3+ccL7
	 1pROivFjj8Ix4SrDAd22I1UWD2CUNhHGyhxV9S5C+DcqHhYmaSz9yusew/A8B/seHvQt1
	 8x8vZ5+Fd4vVtGZz+nrqpABG8vvxC7AceqLSUjx7ubeHFC9FK15i43AJaZUj5ps7CpvXN
	 eEcxmvjauEFwXMErOgNQ7ccX3K7nQWxMmijwxRsVu+M9l3llDwg+GFExwVvA7zoj15Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599259;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=jbkg+NpLq8F8tCQ1YElZmuluxJDulJVvzK60Lj+WadE=;
	b=pIUyyOYB2l/riz+gZTKb8DwTZfd9HfteQF2vHs6pP2Ozw65+vrG+wbmC/AFfEZrkrjLk
	 YY31MkK7Y7UZhu1tmNhvPGynzPqBgkZT4hAODYwP7EdH4EbrMk0G28YnrKRMb+ngcD7Jt
	 4u38XQUnl5FszIuu+hFF42c4BawVX9pGAQxC1yxYjLTTSLGTFskNUcfCpS4exXpo0HywS
	 qbcr3y2PxE/sfPKAAm8nzwkcVhm8CV6DxXfRjQUFQj+bdBejBprWLrGlNlX0/feh+xGVP
	 1+E7xmmiS9A4l2tQPxz37zaSYeEtd4XGIXP8NKUI8yJs2AaF7vZ9chZnRvoLAUi3x9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HPJSn35h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84407606A31F;
	Sun,  6 Dec 2026 23:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HPJSn35h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8AC51F00A07;
	Sun,  6 Dec 2026 23:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796599259;
	bh=jbkg+NpLq8F8tCQ1YElZmuluxJDulJVvzK60Lj+WadE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HPJSn35hqeJEfGr3MGt26lTYFFBGIaawV5AusK0dvWhW67Dgao4RZRSM39l1xrBET
	 KjaOMTxLmCvoyS3pLzwhR/uyNZMnSRSgRJ+WGw3ldan8AtOxZX4kC5++yy+1deXBXM
	 55z3CkX4OXKE93KE6d7/pDZdz09bzU6UVkgidOxU=
Date: Mon, 7 Dec 2026 08:20:53 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Tapio Reijonen <tapio.reijonen@vaisala.com>
Cc: Peter Rosin <peda@lysator.liu.se>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH RESEND v5 0/2] mux: gpio: Add optional enable gpio
Message-ID: <2026120756-lying-turbulent-c0bd@gregkh>
References: <20261120-add-external-mux-enable-gpio-v5-0-0b622c1a76f7@vaisala.com>
 <5e599725-2623-4123-933b-c53c277bd7e9@vaisala.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <5e599725-2623-4123-933b-c53c277bd7e9@vaisala.com>

On Sun, Dec 06, 2026 at 10:58:12AM +0200, Tapio Reijonen wrote:
> Hi Greg,
> 
> A gentle ping on this series. The binding patch has Conor Dooley's
> Acked-by and both patches have Alvin Šipraga's Reviewed-by; there has
> been no reply since the resend of 2026-11-20.

There is no context here at all :(

> Peter has not replied to any of the five versions, which is why I sent
> it to you. Can you take it through char-misc, or should it go another
> way?

Who is the maintainer of this?  SHouldn't it go through them?  Why me?

greg k-h
