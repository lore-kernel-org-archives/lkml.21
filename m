Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520579;
	b=Yg9oZXoqyyjFDITa9M2YjilcDP0/+JLryR4b22RYBmjG/2T0JWsyYs/QRqrnN+gSCxNZ
	 xDQldzBQhncCvCbxYjIa5nRsYFyvTvRNBMNxV9nBx+yBxsnMsYzQwLrJDi3MnbkP7OdBi
	 8hO7VystvFK7ny7dtajMYfeZzRZr0GvqHw3pn7QnP+pXWlkRqaw5JB0TouIlFpP8K78KS
	 xC0cLweGgkCvY2KUH5eCrgi92YQnI+MbCxjHCTs9NX//rgILHUlI50ZMaH3CGM4qw3hTJ
	 oE+iTFfMr7qRF1C3kOsa0OjhOSCeYHyGkn9Wl8vhzz8L7bWKaZf85rFgwZhPpczRrTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520579;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4MBhL7ZE656fyIKNOARYyOjsI87pVgOW2j2R3RxBMaw=;
	b=USPL9QhKCOKOQLsOYaLM8BPVDdpUXUgpDtjH2tRbN2PO0beP0LNs0l2ZdTXfnUHnK8jw
	 vy+rfMtxSQLqMFtjUXRyDorwnvais0mPo6Jm9SpXMc5FkcX4Uv61T9Vl2x5z2IQL0skRi
	 ULg4/MB+11xYOHNP64Q6SzQaZP/fxmbWAJBrCcnIxP5ZhDuYYqyHZiEh+hnTZrcJpxPwH
	 ITX3nGMxkVsxxWdZATv5KdSWkNyZ8FhpZBbdfA8sgt9ijfo+MYbRBtJrRJcAjLYZqQfut
	 67eE2eynZDj9r35Ydegb1YmnWK6h4YoCmsyZn/Q9HyRcJ60m66LnwzLOUDpAy1ZQAVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=seanlyon.dev;
	spf=pass smtp.mailfrom=seanlyon.dev;
	dkim=pass header.d=seanlyon.dev header.i=@seanlyon.dev header.a=rsa-sha256 header.s=fm2 header.b=pr4rDgcs;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tOS5lOCW;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEC5606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 01:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EEC5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=seanlyon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seanlyon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=seanlyon.dev header.i=@seanlyon.dev header.a=rsa-sha256 header.s=fm2 header.b=pr4rDgcs;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tOS5lOCW
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id EFD347A0116
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 20:29:38 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Sat, 05 Dec 2026 20:29:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=seanlyon.dev; h=
	cc:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796520578; x=1796606978; bh=4MBhL7ZE65
	6fyIKNOARYyOjsI87pVgOW2j2R3RxBMaw=; b=pr4rDgcseGUIODgYRDDiK1VV3r
	WsfLoTxTNXmQjN1b2w7yelV0Ar23GAgI3iHSCi/WGI5hj6Rr6GCwoxAJ4aDT57TD
	mLhAuX9gBxJ/6fP0T2n+8MIWoMb+NRaC5jR1gZV0YqATgZfuzeBX38AvwTo6Hjrj
	T8gj89xb5nR/abL6bm952ztNzqxHUPUL7yNxCrn9Yjh3/gQForURGKKvmbVDiIv9
	2cC+5jZeT5p7ie+yfSXVVtI3O9CRaGUZ+z4FW75dfflQbnikciwuSeDziAPVFjta
	zHsKEzna/Z4B1XoKm0fPCqOcETD42i6DRqRlpgJhFxsb3xoiH2wSRtGvLVMw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796520578; x=1796606978; bh=4MBhL7ZE656fyIKNOARYyOjsI87pVgOW2j2
	R3RxBMaw=; b=tOS5lOCWaAi04xPby31XSNvDn17U1a2jZC7Um166L0+oWS/qZvD
	dKBRZWVWyLlAlJoQ13hWiwWlfcXOyd/D/RFnZaSXu+zU+VYwfRHv6fsWc3rfjHXS
	zSSaX3L/KYTbXUwie/RdYdIaXRpZk8bG+vZAVh3Krp2PEqVEaDt9P4Z2k3Y3Ha9z
	2imOQ0C9zgUNESWmkkIUvwysy0PeVij/LalUxWSQDB1VaUmpRteiiffH7vT0BWzu
	I/JhXB8wOUKhwZU/oRbUqh5xO2FtbGnh423O5V4EDNVoIzJjPt9Ro/c1VfaYea1c
	7fV+aUkuE2GvJLqqTiz98prgUeffrkHASVg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=seanlyon.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796520578; d=seanlyon.dev;
	mf=PHNlYW5Ac2Vhbmx5b24uZGV2Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:E2tGoK7k4gYhhvW4+DAXqwxJcS7quuKsA1ciHWjqHFE56xg
	N6ZSU69Cs5BAgHzh6eT+GIp+8ufprFm5e4uUmGC/Ye1occZIpXBTx7NJHgbeuEtE
	NUYzinGhoeBVKkAz3mnqKP/JQvc+5USIi0JJcfUqEwmpx9IAgmZHq1Lzw5RrU+nH
	w35wMrzNpX/oknNH5ID5nubiCeVW9uspcAG8zUqfNxHZo8uxxaKOHO961gUN83Z5
	EtpvJSl8baxggKQ7boEYeoYFWdc6JRTjKkRNVe90OH5C/cIC9iP1tBcslH2ZB2ED
	vLWKfnzXFmy9iPj4lInfCFXv0XLRYJBS4ddGAcg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CJX5VpKUI9zWMhM5Ng3qNyjM+nIAm7L6wZLkKG+Wx3s=:X2Ti+W9tGGNPjT4fKanLWUJQPhujkl/P6zdZuktHdkc=;
X-ME-Sender: <xms:groUa0BlCuuuUpuiNhLsXTsb8X7EykiB6POpPLAaj2ctKaI7lKks0g>
    <xme:groUaybrZx2E7vh8yvjoDxVuLM3a2XsbvVrNS8D446eSeWhw-6vO1rae7zM6-iEn2
    jZ1xgMXVl-fhJ-5DbmSM0Vl6t7UhwRelEupQrJ8OOX3OIT7oTlyAA>
X-ME-Received: <xmr:groUazEqn6bp1V7abjhx0706o663KkxJaC4bDUHm04g9n2GaWYCZH6JPQmN0ZEe1IrNbYkQkwAgt49fOM10Bogr8iZc>
X-ME-Proxy-Cause: dmFkZTGOpFPkMaODXLNdpCSJyEbYX2VFl0ink43sVjl7Wpcd1VOjUxoRBLBS1VP9PsXkZF
    WgnjWsf3LHfDE6vGnyc3zQtw+hdlEaVQXyP/3cbgk0DvGyqcNP9UWNk0d5ndydxoLFmGRb
    bFReiwcvuGkh9IFpABeG+ejxnJUfdb51xMfnx94YBQXvHkvwlsuuV1tAIpFEEzLQuDrFu9
    uFBYpMaedWWioFZc93VRo14OXzCzoS24M+P8FQaYSKeKd++OCc8AVl9AGJXI3xbOsJp92T
    TadmGhTbT+W8oq8CHXS2g2yHjTGSVwkpuOWe//I/DPuSjPC+e4BPNpnpZ8AK6mV8qSn6sj
    is1N+ps/0VqeZOWtVi+LvOswPBPHUGGtQtFoKwQZ+3SmsUiF9tS9gSn8Ktcw08E0Sr0OVj
    Oad5DEmv3N08Ge+XMGYUNFTw3chuy6Evl6/RzP0cvd2Ch8n0yaPrzislRq8h7vkq4Mx2QD
    TS5uhbFpQlv7nKZMRh9sOkxbN7zkzJt+Bhb8ZSDBXhUJgTLvPiPjgF6sqx7HmGbK74k7H8
    sXUoKsBis7xAGRXTFM2PdKTYMTJ3awREcFGQKFSZXDgGXG3FpPgJiWgBplvWyBDzUBkTSr
    UfZ6lAxfnckaZbi8ss1G0Y7tD2C0Vx3eqHyPjt5dlRdXNUwpAqpX/Rhyx3ug
X-ME-Proxy: <xmx:groUa-vmS6iGYuTarIDAbXPOim51bXdzESNXHK_OADCHTehf3g910w>
    <xmx:groUaxIt2P9kuRPQ9f0Qp4oUnpYZZ2mEnMzAnQA6k74lVxdxXbENHA>
    <xmx:groUa0PzfBApFsZvxHOHF3u3Es-Dvafz_EBHMpkc5qPgoH21eFqLtg>
    <xmx:groUaxbnT60jawUTA2A_8PV5kp_G10zKVgVYYhefdpYtmAXcUOJlew>
    <xmx:groUa7UlaYB1Gg8L0tv5zQZJAImP4uVnUg6hgmn0TjkB7tl1VXI_vrjh>
Feedback-ID: i07c64b5b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 20:29:37 -0500 (EST)
Date: Sat, 5 Dec 2026 20:29:36 -0500
From: Sean Lyon <sean@seanlyon.dev>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
Message-ID: <axS6gGDpV-YOnVI7@ncase>
References: <20261204100603.988357525@linuxfoundation.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>

On Fri, Dec 04, 2026 at 07:00:43PM +0900, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Built, booted, and tested on hardware for x86_64:

- Intel N100

No regressions found.

Tested-by: Sean Lyon <sean@seanlyon.dev>

Thanks!
Sean
